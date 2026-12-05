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

CONTRACTS = ['flat-0.6.0.6', 'typed-v1', 'typed-v2', 'typed-v3', 'spans-v1', 'spans-v2', 'spans-v3']
CLASSES = ['PASS','SAFE_REJECTION','FALSE_REJECTION','WRONG_ACCEPTANCE','UNEXPECTED_SUCCESS','RUNTIME_FAILURE']

def mean(values):
    return statistics.mean(values) if values else None

def percentile(values):
    import math
    return sorted(values)[math.ceil(len(values)*.95)-1] if values else None

def native_generation_witness(row):
    return row.get('mode')=='native' and (row.get('nativeInferenceCompleted') is True or ((row.get('diagnostic') or {}).get('metrics',{}).get('outputTokens') or 0)>0)


def native_call_witness(row):
    return row.get('mode')=='native' and (row.get('nativeCallStarted') is True or native_generation_witness(row))


def effective_inference_config(build):
    if build.get('inferenceConfig') is not None:
        return build['inferenceConfig'], 'recorded in original build-info.json'
    sources=build.get('sources',{})
    if sources.get('experiments/llm-lab/build.py')==LEGACY_BUILD and sources.get('Nudge/LlamaRuntime.swift')==LEGACY_RUNTIME:
        return dict(FIXED_CONFIG), 'derived from audited build.py '+LEGACY_BUILD+' and LlamaRuntime.swift '+LEGACY_RUNTIME+' at pinned git 2e0c0de; original manifest has no inferenceConfig'
    return None, 'unavailable; original build has no inferenceConfig and audited legacy hashes do not match'


def summarize(rows):
    def metrics(key):
        return [r['diagnostic']['metrics'][key] for r in rows if native_call_witness(r) and r.get('diagnostic') and r['diagnostic'].get('metrics',{}).get(key) is not None]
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
    split={}
    for label, predicate in [
        ('Successful',lambda r:r['classification']=='PASS'),
        ('Accepted',lambda r:r.get('actual') is not None or not r.get('error')),
        ('Rejected',lambda r:bool(r.get('error')))
    ]:
        values=[(r.get('diagnostic') or {}).get('metrics',{}).get('totalMS') for r in rows if native_call_witness(r) and predicate(r)]
        values=[v for v in values if v is not None]
        split.update({label.lower()+'NativeCalls':len(values), 'mean'+label+'LatencyMS':mean(values), 'median'+label+'LatencyMS':statistics.median(values) if values else None, 'p95'+label+'LatencyMS':percentile(values)})
    return {**split, 'nativeCalls':sum(native_call_witness(r) for r in rows), 'attemptedRuntimeCalls':sum(native_call_witness(r) for r in rows), 'nativeGenerationCalls':sum(native_generation_witness(r) for r in rows), 'completedNativeGenerations':sum(r.get('mode')=='native' and r.get('nativeInferenceCompleted') is True for r in rows), 'nativeCountSemantics':'nativeCalls/attemptedRuntimeCalls require nativeCallStarted or completed/output-token witness; nativeGenerationCalls requires completed/output-token witness; completedNativeGenerations requires explicit completion. Legacy attempts without witnesses are unavailable and not counted.', 'meanPreparationMS':mean([r['preparationMS'] for r in rows if r.get('preparationMS') is not None]), **{c:counts[c] for c in CLASSES}, 'attempts':len(rows),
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


# Historical defaults are admitted only for these audited archived source hashes.
LEGACY_BUILD = '8375d4a5732296462cecff12d468f779845e568b0863b9db6cb5689001de6c2f'
LEGACY_RUNTIME = 'dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b'
LEGACY_ADAPTER = '5ae5875b3f4424196caee6b98c024c230d6d02534252dfb9c480cab7cfcefb02'
FIXED_CONFIG = dict(cpu=True, sampling='greedy', context=2048, input=1536, output=512, batch=64, microbatch=64, threads=4)


SCORER_PATH = 'experiments/llm-lab/Sources/LLMLab/Comparison.swift'
SCORING_SHA256 = 'd99fbd7a5d34e55aa3f738632b9732845c2b09028b1e3ad4da900d37820949cb'
AUDITED_SCORERS = {
    '897db290acb0c659d5b399ad4fc16013be87bb3a2fa8e919ef5cf59de91a05f5',
    '62046d1a2998ca78e899e61aa8b10165b2bb75665e8af9633de7f8564e3f520c',
}
# Exact v3 experimental changes only. Unknown files remain frozen, including
# evaluators, dataset definitions, ContractCore, FlatContract, and production.
HISTORY_SOURCE_DRIFT = {'experiments/llm-lab/'+path for path in [
    'build.py', 'Sources/Contracts/TypedScheduleContract.swift',
    'Sources/Contracts/TemporalSpansContract.swift', 'Sources/Contracts/SourceGrammarHints.swift',
    'Sources/LLMLab/Main.swift', 'Sources/LLMLab/Report.swift',
    'Sources/LLMLab/RequestCapture.swift', 'Sources/LLMLab/GrammarValidation.swift',
    'Tests/ContractTests.swift', 'Tests/SelfTests.swift', 'Tests/GenerationTests.swift',
]}


def validate_provenance(manifests, history=False):
    shared=[]; configs=[]; notes=[]
    for m in manifests:
        sources=m.get('sources',{})
        if 'Nudge/LlamaRuntime.swift' not in sources or 'experiments/llm-lab/build.py' not in sources:
            raise ValueError('Incomplete runtime provenance')
        config=m.get('inferenceConfig')
        adapter=m.get('runtimeAdapterSHA256')
        adapter_version=m.get('adapterVersion')
        if history:
            required=['experiments/llm-lab/runtime.lock.json','experiments/llm-lab/control.lock.json','experiments/llm-lab/Sources/LLMLab/Inference.swift']
            if any(not sources.get(k) for k in required): raise ValueError('Incomplete runtime provenance')
            if not config:
                if sources.get('experiments/llm-lab/build.py')!=LEGACY_BUILD or sources.get('Nudge/LlamaRuntime.swift')!=LEGACY_RUNTIME:
                    raise ValueError('Unavailable inference configuration provenance')
                config=FIXED_CONFIG
                notes.append('Legacy configuration derived from audited build.py '+LEGACY_BUILD+' and LlamaRuntime.swift '+LEGACY_RUNTIME+' at pinned git 2e0c0de; exact prompt/grammar hashes and sourceCommit unavailable unless separately reconstructed.')
            if not adapter:
                if sources.get('experiments/llm-lab/build.py')!=LEGACY_BUILD or sources.get('Nudge/LlamaRuntime.swift')!=LEGACY_RUNTIME:
                    raise ValueError('Unavailable runtime adapter provenance: reconstruct legacy adapter from pinned git 2e0c0de')
                adapter=LEGACY_ADAPTER; adapter_version='mac-cpu-v1'
                notes.append('Legacy CPU adapter SHA256 '+LEGACY_ADAPTER+' reconstructed from 2e0c0de:LlamaRuntime.swift using the exact audited build.py simulator-to-macOS CPU substitution; original manifest remains untouched.')
            if m.get('mode')=='native' and not m.get('runtimeBinarySHA256'): raise ValueError('Incomplete native runtime provenance')
        configs.append(config)
        frozen={k:v for k,v in sources.items() if not history or k not in HISTORY_SOURCE_DRIFT}
        scorer=sources.get(SCORER_PATH)
        scoring=m.get('scoringSHA256')
        if history and scorer in AUDITED_SCORERS:
            if scoring is not None and scoring!=SCORING_SHA256:
                raise ValueError('Incomparable scoring provenance')
            scoring=SCORING_SHA256
            frozen[SCORER_PATH]='audited-scoring-prefix:'+scoring
            notes.append('Comparison.swift '+scorer+' has audited unchanged evaluate/classification prefix '+scoring+' at pinned git 41d410c/2e0c0de; only descriptive diagnostic categories differ.')
        shared.append({'sources':frozen, 'scoringSHA256':scoring,
                       'runtimeAdapterSHA256':adapter,'adapterVersion':adapter_version, **{k:m.get(k) for k in ['mode','compiler','architecture','runtimeBinarySHA256']}})
    if any(p!=shared[0] for p in shared[1:]) or any(c!=configs[0] for c in configs[1:]):
        raise ValueError('Incomparable shared runtime/build provenance')
    drift={}
    for key in sorted({k for m in manifests for k in m.get('sources',{})}):
        hashes=[m.get('sources',{}).get(key) for m in manifests]
        if len(set(hashes))>1: drift[key]=hashes
    return {'policy':'history' if history else 'strict','sameCode':not bool(drift), 'allowedSourceDrift':drift if history else {}, 'notes':notes,
            'missingExactArtifacts':'Legacy exact prompt/grammar hashes remain unavailable where absent.'}


def case_evidence(row, new_runs):
    if row is None: return None
    result={k:row.get(k) for k in ['nativeCallStarted','nativeInferenceCompleted','classification','rawJSON','actual','rawFields','errorCode','error','differences','trace','wallMS','preparationMS','promptBytes','grammarBytes','provenance','runID']}
    result['metrics']=(row.get('diagnostic') or {}).get('metrics')
    try: result['scheduleType']=json.loads(row.get('rawJSON') or '{}').get('schedule',{}).get('type')
    except (ValueError,TypeError,AttributeError): result['scheduleType']=None
    result['evidenceOrigin']='new' if row.get('runID') in new_runs or row.get('evidenceOrigin')=='new' else 'saved'
    return result


def version_changes(groups, summary, new_runs, incompatible=None):
    incompatible=incompatible or {}
    transitions=[]; deltas={}
    good={'PASS','SAFE_REJECTION'}
    unsafe={'WRONG_ACCEPTANCE','UNEXPECTED_SUCCESS'}
    for family in ['typed','spans']:
        old,new=family+'-v2',family+'-v3'
        if old not in groups or new not in groups: continue
        pair=[]
        for test in sorted(set(groups[old])|set(groups[new])):
            before=groups[old].get(test); after=groups[new].get(test)
            if before is None or after is None or test in incompatible: status='NOT_COMPARABLE'
            elif before['classification'] in unsafe and after['classification'] not in unsafe: status='IMPROVED'
            elif after['classification'] in unsafe and before['classification'] not in unsafe: status='REGRESSED'
            elif (before['classification'] in good)==(after['classification'] in good): status='UNCHANGED'
            else: status='IMPROVED' if after['classification'] in good else 'REGRESSED'
            item={'testID':test,'from':old,'to':new,'transition':status,'notComparableReason':incompatible.get(test) if test in incompatible else ('Missing case' if before is None or after is None else None),'before':case_evidence(before,new_runs),'after':case_evidence(after,new_runs)}
            pair.append(item)
        transitions.extend(pair)
        paired=(set(groups[old]) & set(groups[new])) - set(incompatible)
        matched={c:summarize([groups[c][test] for test in sorted(paired)]) for c in [old,new]}
        numeric={k:matched[new][k]-matched[old][k] if matched[new].get(k) is not None and matched[old].get(k) is not None else None
                 for k in matched[old] if isinstance(matched[old][k],(int,float)) or matched[old][k] is None}
        numeric['oldErrorsFixed']=[p['testID'] for p in pair if p['transition']=='IMPROVED' and p['after']['classification'] in good]
        numeric['newRegressions']=[p['testID'] for p in pair if p['transition']=='REGRESSED']
        numeric['oldErrorsFixedCount']=len(numeric['oldErrorsFixed'])
        numeric['newRegressionsCount']=len(numeric['newRegressions'])
        numeric['transitionPolicy']='Correct task/refusal is preferred; introducing unsafe acceptance is REGRESSED even from FALSE_REJECTION; otherwise equally unsuccessful outcomes are UNCHANGED. Raw outcomes/errors remain separate.'
        numeric['pairedCases']=sum(p['transition']!='NOT_COMPARABLE' for p in pair)
        numeric['populationWarning']='Deltas use identical matched IDs only; per-version summary retains all cases. Unmatched IDs are NOT_COMPARABLE.'
        deltas[old+' -> '+new]=numeric
    return transitions,deltas


def compare(files, output, *, history=False, new_runs=None):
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
    incompatible={}
    for test in all_ids:
        subset=[g[test] for g in by_contract.values() if test in g]
        for r in subset[1:]:
            if any(r[k] != subset[0][k] for k in ['source','normalizedText','expected']):
                if not history: raise ValueError('Different oracle/source: '+test)
                incompatible[test]='Different oracle/source'
    # Contexts are retained in adjacent dataset snapshots. Validate where present.
    contexts={}
    manifests=[]
    for file in files:
        dataset=Path(file).parent/'dataset.json'
        if not dataset.exists(): raise ValueError('Missing dataset snapshot beside '+str(file))
        for c in json.loads(dataset.read_text())['cases']:
            fingerprint=json.dumps(c,sort_keys=True,ensure_ascii=False)
            if c['id'] in contexts and contexts[c['id']] != fingerprint:
                if not history: raise ValueError('Different fixed context/oracle: '+c['id'])
                incompatible[c['id']]='Different fixed context/oracle'
            contexts[c['id']]=fingerprint
        manifest=Path(file).parent/'build-info.json'
        if not manifest.exists(): raise ValueError('Missing build provenance beside '+str(file))
        manifests.append(json.loads(manifest.read_text()))
    provenance_report = validate_provenance(manifests, history)
    for row in rows:
        if row['testID'] not in contexts: raise ValueError('Missing fixed context: '+row['testID'])
    # All shared domain/runtime/configuration inputs and CPU/toolchain must agree.
    # Contract-specific source hashes stay visible, but naturally differ across contracts.
    summary={c:summarize(list(g.values())) for c,g in by_contract.items()}
    divergence=[]
    for test in all_ids:
        values={c:{k:g[test].get(k) for k in ['classification','actual','error','differences','trace']} if test in g else {'classification':'NOT_EXECUTED'} for c,g in by_contract.items()}
        fingerprints={json.dumps({k:v.get(k) for k in ['classification','actual']},sort_keys=True) for v in values.values()}
        if len(fingerprints)>1: divergence.append({'testID':test,'contracts':values})
    transitions, deltas = version_changes(by_contract, summary, set(new_runs or []), incompatible)
    payload={'transitions':transitions, 'versionDeltas':deltas, 'provenance':provenance_report, 'mode':rows[0]['mode'],'files':[str(Path(p).resolve()) for p in files], 'summary':summary, 'divergences':divergence, 'builds':manifests,
        'conditions':'Serial native blocks; explicit saved/new origin and original run IDs retained. Cold/warm reloads are recorded per attempt (failures can unload the model). Compilation excluded; no retries. CPU is not an iPhone benchmark.',
        'limitations':['Causal Swift corrections/harm require independently annotated raw semantic intent; unavailable, never inferred from PASS.', 'Grounded spans are source-consistent annotations, not proof of correct model role classification.', 'Flat production diagnostics combine semantic resolution and validation; split timings unavailable for control.']}
    output=Path(output); output.mkdir(parents=True,exist_ok=True)
    (output/'comparison.json').write_text(json.dumps(payload,ensure_ascii=False,indent=2)+'\n')
    (output/'results.jsonl').write_text(''.join(json.dumps(r,ensure_ascii=False,separators=(',',':'))+'\n' for r in rows))
    columns=[c for c in CONTRACTS if c in summary]
    md='# Nudge contract comparison\n\nMode: '+payload['mode']+'\n\n'+payload['conditions']+'\n\n'
    md+='| Metric | '+' | '.join(columns)+' |\n|---|'+'---:|'*len(columns)+'\n'
    keys=['attempts','nativeCalls','attemptedRuntimeCalls','nativeGenerationCalls','completedNativeGenerations','successfulNativeCalls','acceptedNativeCalls','rejectedNativeCalls','meanSuccessfulLatencyMS','medianSuccessfulLatencyMS','p95SuccessfulLatencyMS','meanAcceptedLatencyMS','medianAcceptedLatencyMS','p95AcceptedLatencyMS','meanRejectedLatencyMS','medianRejectedLatencyMS','p95RejectedLatencyMS','meanPreparationMS']+CLASSES+['jsonSyntaxRate','schemaRate','meanLatencyMS','medianLatencyMS','p95LatencyMS','meanEndToEndMS','meanLoadMS','meanPrefillMS','meanGenerationMS','meanFirstTokenMS','meanSystemTokens','meanInputTokens','meanOutputTokens','meanResidentMB','meanSwiftMS','meanDecodeMS','meanResolveMS','meanValidationMS','normalizations','groundedButUnsupported','groundedButUnsupportedRate']
    def fmt(v): return 'unavailable' if v is None else f'{v:.3f}' if isinstance(v,float) else str(v)
    for key in keys: md+='| '+key+' | '+' | '.join(fmt(summary[c][key]) for c in columns)+' |\n'
    md+='\n## Version deltas\n\n| Pair | PASS delta | FR delta | WA delta | Fixed | Regressed | Mean ms delta |\n|---|---:|---:|---:|---:|---:|---:|\n'
    for pair,d in deltas.items(): md+='| '+pair+' | '+' | '.join(fmt(d.get(k)) for k in ['PASS','FALSE_REJECTION','WRONG_ACCEPTANCE','oldErrorsFixedCount','newRegressionsCount','meanLatencyMS'])+' |\n'
    md+='\nUnsafe acceptance introduced from a refusal is REGRESSED; all per-case raw JSON, traces, and provenance are in comparison.json.\n\n## Version transitions\n\n| Case | Pair | Before | After | Change |\n|---|---|---|---|---|\n'
    for item in transitions: md+='| '+item['testID']+' | '+item['from']+' → '+item['to']+' | '+str((item['before'] or {}).get('classification','unavailable'))+' | '+str((item['after'] or {}).get('classification','unavailable'))+' | '+item['transition']+' |\n'
    md+='\n## Provenance\n\nPolicy: '+provenance_report['policy']+'; identical code: '+str(provenance_report['sameCode'])+'. Every allowed source hash difference is retained in comparison.json.\n'
    for note in dict.fromkeys(provenance_report['notes']): md+='\n- '+note+'\n'

    md+='\n'+'\n'.join('- '+v for v in payload['limitations'])+'\n\n## Divergent cases\n'
    for d in divergence:
        md+='\n### '+d['testID']+'\n'
        for c,v in d['contracts'].items(): md+='\n- '+c+': '+v['classification']+'; '+str(v.get('error') or '; '.join(v.get('differences') or []) or 'draft differs')+'\n'
    md+='\n## Error attribution\n\nStages identify where a failure surfaced, not its causal owner. Schema/grounding failures may originate in model output or source-aware grammar preparation. Parser unsupported is a Swift coverage limit; manual raw/request annotations distinguish correct refusals, extraction errors, and Swift defects. Field mismatches remain unassigned without that evidence.\n\n```json\n'+json.dumps({c:{k:summary[c][k] for k in ['errorCodes','fieldDifferences','errorCategories']} for c in columns},ensure_ascii=False,indent=2)+'\n```\n'
    (output/'comparison.md').write_text(md)
    print(md.split('## Version deltas')[0]); print('Comparison:', output/'comparison.md')
    return payload

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--mode',choices=['fixture','native'],default='fixture')
    p.add_argument('--suite',choices=['smoke','regression'],default='regression')
    p.add_argument('--saved',action='append',help='results.jsonl path; repeat once per contract; no inference')
    p.add_argument('--history','--cross-version',action='store_true',help='Allow disclosed experiment source changes; require runtime/config parity')
    p.add_argument('--new-run',action='append',default=[],help='Explicit runID whose evidence was newly executed')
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
    compare(files,output,history=args.history,new_runs=args.new_run)

if __name__=='__main__':
    try: main()
    except (ValueError,RuntimeError,OSError) as e: print('Comparison: '+str(e),file=sys.stderr); sys.exit(2)
