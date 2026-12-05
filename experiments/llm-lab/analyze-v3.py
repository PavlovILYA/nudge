#!/usr/bin/env python3
"""Derive v3 reports/history from saved attempts; never starts GGUF or rewrites evidence."""
import argparse
from collections import Counter
import contextlib
import hashlib
import io
import json
from pathlib import Path
import sys
from compare import compare, summarize
from history import append_history


def rows(path):
    return [json.loads(line) for line in path.read_text().splitlines()]


def sampled_memory(attempts):
    result={}
    for key in ['rssBytes','footprintBytes']:
        peaks=[max([sample[key] for sample in (r.get('diagnostic') or {}).get('metrics',{}).get('memory',[]) if sample.get(key) is not None],default=None) for r in attempts]
        present=[value/1048576 for value in peaks if value is not None]
        result[key+'MeanSampledPeakMiB']=sum(present)/len(present) if present else None
        result[key+'MaxSampledMiB']=max(present) if present else None
    result['coldLoads']=sum((r.get('diagnostic') or {}).get('metrics',{}).get('coldStart') is True for r in attempts)
    result['warmCalls']=sum((r.get('diagnostic') or {}).get('metrics',{}).get('coldStart') is False for r in attempts)
    return result


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root',default=str(Path(__file__).resolve().parent/'Reports/contract-comparison-v3'))
    parser.add_argument('--output',required=True,help='Fresh derived analysis directory')
    parser.add_argument('--allow-partial',action='store_true')
    args=parser.parse_args()
    root=Path(args.root).resolve(); output=Path(args.output).resolve()
    if output.exists(): raise ValueError('Analysis already exists; choose a fresh directory')
    reports=root.parent
    stages={'native-smoke':(2,8),'heldout':(3,16),'native-regression':(2,51)}
    payload={'stages':{},'sources':{},'limitations':['CPU timings are not iPhone Metal predictions.','Sampled memory peaks are maxima over recorded phases, not continuous process peaks.','Correct tasks (PASS) are separated from accepted-but-wrong drafts and rejections.','Historical Flat/v2 smoke is saved evidence, not new inference.']}
    current=[]
    for stage,(contracts,count) in stages.items():
        files=sorted(root.glob(stage+'/*/*/results.jsonl'))
        if not args.allow_partial and (len(files)!=contracts or any(len(rows(p))!=count for p in files)):
            raise ValueError('Incomplete stage '+stage+'; preserve partial evidence, use --allow-partial explicitly')
        payload['stages'][stage]={}
        for file in files:
            attempts=rows(file)
            if not attempts: continue
            contract=attempts[0]['contract']
            summary=summarize(attempts); summary.update(sampled_memory(attempts))
            summary['validOracles']=sum(r['expected']['outcome']=='draft' for r in attempts)
            summary['rejectionOracles']=sum(r['expected']['outcome']=='rejection' for r in attempts)
            summary['promptBytes']=sorted({r['promptBytes'] for r in attempts if r.get('promptBytes') is not None})
            grams=[r['grammarBytes'] for r in attempts if r.get('grammarBytes') is not None]
            summary['meanGrammarBytes']=sum(grams)/len(grams) if grams else None
            summary['maxGrammarBytes']=max(grams) if grams else None
            payload['stages'][stage][contract]=summary
            payload['sources'][stage+'/'+contract]={'path':str(file),'sha256':hashlib.sha256(file.read_bytes()).hexdigest(),'runID':attempts[0]['runID']}
            current.append((stage,file,attempts))
    output.mkdir(parents=True)
    old=sorted((reports/'contract-comparison-v2-native-smoke').glob('*/*/results.jsonl'))
    smoke=[file for stage,file,_ in current if stage=='native-smoke']
    if len(smoke)==2:
        new={rows(p)[0]['runID'] for p in smoke}
        with contextlib.redirect_stdout(io.StringIO()): comparison=compare(old+smoke,output/'smoke-versions',history=True,new_runs=new)
        payload['smokeVersionDeltas']=comparison['versionDeltas']
    for stage in ['heldout','native-regression']:
        files=[file for current_stage,file,_ in current if current_stage==stage]
        if files:
            with contextlib.redirect_stdout(io.StringIO()): compare(files,output/stage,new_runs={rows(p)[0]['runID'] for p in files})
    # Distinct repeated attempts are inspected, never pooled into quality denominators.
    stability={}
    for family in ['typed-v3','spans-v3']:
        selected={stage:{r['testID']:r for r in attempts} for stage,_,attempts in current if attempts[0]['contract']==family}
        before=selected.get('native-smoke',{}); after=selected.get('native-regression',{})
        common=sorted(set(before)&set(after))
        stability[family]={'pairedCases':len(common),'identicalRawJSON':sum(before[k]['rawJSON']==after[k]['rawJSON'] for k in common),'caseIDs':common,'note':'Independent suite attempts, no hidden retries; full regression order differs from smoke.'}
    payload['repeatedSmokeStability']=stability
    (output/'analysis.json').write_text(json.dumps(payload,ensure_ascii=False,indent=2)+'\n')
    existing=[]
    if (reports/'entries').exists(): existing=[json.loads(p.read_text()) for p in (reports/'entries').glob('*.json')]
    for stage,file,attempts in current:
        expected=stages[stage][1]
        if len(attempts)!=expected or not (file.parent/'report.md').exists(): continue
        eid='contract-comparison-v3-'+stage
        key=(eid,attempts[0]['runID'],attempts[0]['contract'])
        if any((e['experimentID'],e['runID'],e['contract'])==key for e in existing): continue
        build=json.loads((file.parent/'build-info.json').read_text())
        append_history([file],reports,experiment_id=eid,git_sha=build['sourceCommit'],hypothesis='Contrastive examples and structural/source-candidate GBNF; strict independent Swift resolvers unchanged after freeze.',conclusion='Observed '+json.dumps(dict(Counter(r['classification'] for r in attempts)),sort_keys=True)+'; no prompt/resolver tuning or hidden regeneration.',suite=stage,evidence_origin='new')
    print('Derived analysis:',output/'analysis.json')
    for stage,contracts in payload['stages'].items():
        for contract,summary in contracts.items():print(stage,contract,{k:summary[k] for k in ['attempts','PASS','SAFE_REJECTION','FALSE_REJECTION','WRONG_ACCEPTANCE','UNEXPECTED_SUCCESS','RUNTIME_FAILURE']})

if __name__=='__main__':
    try: main()
    except (ValueError,OSError) as error:print(str(error),file=sys.stderr);sys.exit(2)
