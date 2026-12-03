#!/usr/bin/env python3
"""Run frozen contracts serially or compare immutable JSONL without loading GGUF."""
import argparse
from collections import Counter
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import statistics
import subprocess
import sys
import uuid

CONTRACTS = ['flat-0.6.0.6', 'typed-v1', 'typed-v2', 'spans-v1', 'spans-v2']
CLASSES = ['PASS','SAFE_REJECTION','FALSE_REJECTION','WRONG_ACCEPTANCE','UNEXPECTED_SUCCESS','RUNTIME_FAILURE']

def mean(values):
    return statistics.mean(values) if values else None

def percentile(values):
    import math
    return sorted(values)[math.ceil(len(values)*.95)-1] if values else None

def summarize(rows):
    def metrics(key):
        return [r['diagnostic']['metrics'][key] for r in rows if r.get('mode') == 'native' and r.get('diagnostic') and r['diagnostic'].get('metrics',{}).get(key) is not None]
    def stage(key):
        values=[]
        for r in rows:
            value=(r.get('trace') or {}).get(key)
            if r.get('trace') is None and key=='decodeMS': value=(r.get('diagnostic') or {}).get('decodeMS')
            if value is not None: values.append(value)
        return values
    counts = Counter(r['classification'] for r in rows)
    codes = Counter(r.get('errorCode') or (r.get('error') or '').split(':')[0] for r in rows if r.get('error'))
    differences = Counter(d.split(':')[0] for r in rows for d in r['differences'])
    grounded = [r for r in rows if (r.get('trace') or {}).get('spansGrounded')]
    unsupported = sum(bool((r.get('trace') or {}).get('parserUnsupported')) for r in rows)
    json_rows = [r for r in rows if r.get('rawJSON') is not None]
    syntax = 0
    for r in json_rows:
        try: json.loads(r['rawJSON']); syntax += 1
        except (ValueError,TypeError): pass
    # Flat's existing decoder timing is set even on a failed decode. The stage and
    # error code determine schema acceptance, not the presence of that timer.
    def schema_accepted(r):
        trace=r.get('trace')
        if trace is not None: return bool(trace.get('schemaValid'))
        d=r.get('diagnostic') or {}
        return d.get('decodeMS') is not None and not (d.get('status')=='failed' and d.get('stage')=='jsonDecoding')
    schema = sum(schema_accepted(r) for r in json_rows)
    swift=[]
    for r in rows:
        if r.get('trace'):
            vals=[r['trace'].get(k) for k in ['decodeMS','resolveMS','validationMS']]
        else:
            d=r.get('diagnostic') or {}; vals=[d.get('decodeMS'),d.get('validationMS')]
        if any(v is not None for v in vals): swift.append(sum(v for v in vals if v is not None))
    return {**{c:counts[c] for c in CLASSES}, 'attempts':len(rows),
        'jsonSyntaxRate':syntax/len(json_rows) if json_rows else None,
        'schemaRate':schema/len(json_rows) if json_rows else None,
        'meanLatencyMS':mean(metrics('totalMS')), 'medianLatencyMS':statistics.median(metrics('totalMS')) if metrics('totalMS') else None,
        'p95LatencyMS':percentile(metrics('totalMS')),
        'meanEndToEndMS':mean([r['wallMS'] for r in rows if r['mode']=='native']),
        **{'mean'+k[0].upper()+k[1:]:mean(metrics(k)) for k in ['loadMS','prefillMS','generationMS','firstTokenMS','systemTokens','inputTokens','outputTokens','residentMB']},
        'meanSwiftMS':mean(swift), 'meanDecodeMS':mean(stage('decodeMS')), 'meanResolveMS':mean(stage('resolveMS')), 'meanValidationMS':mean(stage('validationMS')),
        'normalizations':sum(len((r.get('diagnostic') or {}).get('normalizations',[])) for r in rows),
        'groundedSpans':len(grounded), 'groundedButUnsupported':unsupported,
        'groundedButUnsupportedRate':unsupported/len(grounded) if grounded else None,
        'modelErrorsCorrected':None, 'swiftErrorsIntroduced':None,
        'errorCodes':dict(codes), 'fieldDifferences':dict(differences), 'errorCategories':dict(Counter(c for r in rows for c in r.get('errorCategories',[])))}

def compare(files, output):
    targets=[(Path(output)/name).resolve() for name in ['results.jsonl','comparison.json','comparison.md']]
    if any(Path(file).resolve() in targets for file in files): raise ValueError('Output would overwrite original evidence')
    if any(path.exists() for path in targets): raise ValueError('Output would overwrite existing comparison; choose a fresh directory')
    rows=[]
    for file in files:
        with Path(file).open() as stream:
            for i,line in enumerate(stream,1):
                try: rows.append(json.loads(line))
                except ValueError: raise ValueError(f'{file}:{i}: incomplete/corrupt JSONL; preserve original and supply complete lines')
    if not rows: raise ValueError('No saved attempts')
    # Never silently pool fixtures/native, retries, or differing model versions.
    for key in ['mode','modelSHA256','runtimeCommit','modelRevision']:
        if len({r[key] for r in rows}) != 1: raise ValueError('Incomparable '+key)
    samplers={(r.get('diagnostic') or {}).get('metrics',{}).get('sampler','greedy') for r in rows}
    if len(samplers)!=1: raise ValueError('Incomparable sampler settings')
    versions={}
    for r in rows:
        versions.setdefault(r['contract'],set()).add(r['promptVersion'])
    if any(len(v)!=1 for v in versions.values()): raise ValueError('Incomparable promptVersion within contract')
    by_contract={}
    for r in rows:
        c=r['contract']
        if c not in CONTRACTS: raise ValueError('Unknown contract '+c)
        group=by_contract.setdefault(c,{})
        if r['testID'] in group: raise ValueError('Duplicate attempt; compare each repeat separately')
        group[r['testID']]=r
    all_ids=sorted({r['testID'] for r in rows})
    for test in all_ids:
        subset=[g[test] for g in by_contract.values() if test in g]
        for r in subset[1:]:
            if any(r[k] != subset[0][k] for k in ['source','normalizedText','expected']): raise ValueError('Different oracle/source: '+test)
    # Contexts are retained in adjacent dataset snapshots. Validate where present.
    contexts={}
    manifests=[]
    for file in files:
        dataset=Path(file).parent/'dataset.json'
        if not dataset.exists(): raise ValueError('Missing dataset snapshot beside '+str(file))
        for c in json.loads(dataset.read_text())['cases']:
            fingerprint=json.dumps(c,sort_keys=True,ensure_ascii=False)
            if c['id'] in contexts and contexts[c['id']] != fingerprint: raise ValueError('Different fixed context/oracle: '+c['id'])
            contexts[c['id']]=fingerprint
        manifest=Path(file).parent/'build-info.json'
        if not manifest.exists(): raise ValueError('Missing build provenance beside '+str(file))
        manifests.append(json.loads(manifest.read_text()))
    # All shared domain/runtime/configuration inputs and CPU/toolchain must agree.
    provenance=[]
    for m in manifests:
        sources=m.get('sources',{})
        if 'Nudge/LlamaRuntime.swift' not in sources or 'experiments/llm-lab/build.py' not in sources:
            raise ValueError('Incomplete runtime provenance')
        shared={k:v for k,v in sources.items() if k.startswith('Nudge/') or k.endswith(('build.py','runtime.lock.json','control.lock.json','Inference.swift'))}
        provenance.append({'sources':shared, **{k:m.get(k) for k in ['mode','compiler','architecture','runtimeBinarySHA256']}})
    if any(p!=provenance[0] for p in provenance[1:]): raise ValueError('Incomparable shared runtime/build provenance')
    # Contract-specific source hashes stay visible, but naturally differ across contracts.
    summary={c:summarize(list(g.values())) for c,g in by_contract.items()}
    divergence=[]
    for test in all_ids:
        values={c:{k:g[test].get(k) for k in ['classification','actual','error','differences','trace']} if test in g else {'classification':'NOT_EXECUTED'} for c,g in by_contract.items()}
        fingerprints={json.dumps({k:v.get(k) for k in ['classification','actual']},sort_keys=True) for v in values.values()}
        if len(fingerprints)>1: divergence.append({'testID':test,'contracts':values})
    payload={'mode':rows[0]['mode'],'files':[str(Path(p).resolve()) for p in files], 'summary':summary, 'divergences':divergence, 'builds':manifests,
        'conditions':'Serial contract blocks, fresh process/cold first load per block; warm model reuse within block; fixed order flat/typed/spans. Compilation excluded. No retries. CPU is not an iPhone benchmark.',
        'limitations':['Causal Swift corrections/harm require independently annotated raw semantic intent; unavailable, never inferred from PASS.', 'Grounded spans are source-consistent annotations, not proof of correct model role classification.', 'Flat production diagnostics combine semantic resolution and validation; split timings unavailable for control.']}
    output=Path(output); output.mkdir(parents=True,exist_ok=True)
    (output/'comparison.json').write_text(json.dumps(payload,ensure_ascii=False,indent=2)+'\n')
    (output/'results.jsonl').write_text(''.join(json.dumps(r,ensure_ascii=False,separators=(',',':'))+'\n' for r in rows))
    columns=[c for c in CONTRACTS if c in summary]
    md='# Nudge contract comparison\n\nMode: '+payload['mode']+'\n\n'+payload['conditions']+'\n\n'
    md+='| Metric | '+' | '.join(columns)+' |\n|---|'+'---:|'*len(columns)+'\n'
    keys=['attempts']+CLASSES+['jsonSyntaxRate','schemaRate','meanLatencyMS','medianLatencyMS','p95LatencyMS','meanEndToEndMS','meanLoadMS','meanPrefillMS','meanGenerationMS','meanFirstTokenMS','meanSystemTokens','meanInputTokens','meanOutputTokens','meanResidentMB','meanSwiftMS','meanDecodeMS','meanResolveMS','meanValidationMS','normalizations','groundedButUnsupported','groundedButUnsupportedRate']
    def fmt(v): return 'unavailable' if v is None else f'{v:.3f}' if isinstance(v,float) else str(v)
    for key in keys: md+='| '+key+' | '+' | '.join(fmt(summary[c][key]) for c in columns)+' |\n'
    md+='\n'+'\n'.join('- '+v for v in payload['limitations'])+'\n\n## Divergent cases\n'
    for d in divergence:
        md+='\n### '+d['testID']+'\n'
        for c,v in d['contracts'].items(): md+='\n- '+c+': '+v['classification']+'; '+str(v.get('error') or '; '.join(v.get('differences') or []) or 'draft differs')+'\n'
    md+='\n## Error attribution\n\nDecode failures belong to model/schema output. Grounding failures belong to extraction. Parser unsupported is a Swift coverage limit; field mismatches remain visible without automatically attributing them to either stage.\n\n```json\n'+json.dumps({c:{k:summary[c][k] for k in ['errorCodes','fieldDifferences','errorCategories']} for c in columns},ensure_ascii=False,indent=2)+'\n```\n'
    (output/'comparison.md').write_text(md)
    print(md.split('## Divergent')[0]); print('Comparison:', output/'comparison.md')
    return payload

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--mode',choices=['fixture','native'],default='fixture')
    p.add_argument('--suite',choices=['smoke','regression'],default='regression')
    p.add_argument('--saved',action='append',help='results.jsonl path; repeat once per contract; no inference')
    p.add_argument('--output'); p.add_argument('--model')
    args=p.parse_args()
    root=Path(__file__).resolve().parent
    output=Path(args.output).resolve() if args.output else root/'Reports/runs'/('compare-'+datetime.now(timezone.utc).strftime('%Y%m%dT%H%M%SZ')+'-'+uuid.uuid4().hex[:8])
    files=args.saved or []
    if not files:
        for contract in ['flat','typed','spans']:
            directory=output/contract
            cmd=[str(root/'lab'),'test','--contract',contract,'--mode',args.mode,'--suite',args.suite,'--output',str(directory)]
            if args.model: cmd+=['--model',args.model]
            result=subprocess.run(cmd)
            if result.returncode not in (0,1): raise RuntimeError(f'{contract} setup failed: exit {result.returncode}; partial reports retained in {output}')
            reports=list(directory.glob('*/results.jsonl'))
            if len(reports)!=1: raise RuntimeError('Expected exactly one run directory')
            files.append(str(reports[0]))
    compare(files,output)

if __name__=='__main__':
    try: main()
    except (ValueError,RuntimeError,OSError) as e: print('Comparison: '+str(e),file=sys.stderr); sys.exit(2)
