#!/usr/bin/env python3
"""Offline aggregation only. Never starts a model or changes an interpretation."""
import argparse
from collections import Counter
import json
from pathlib import Path
import statistics
from compare import summarize


def load(path):return [json.loads(line) for line in path.read_text().splitlines()]
def mean(xs):return statistics.mean(xs) if xs else None
def p95(xs):return sorted(xs)[__import__('math').ceil(len(xs)*.95)-1] if xs else None

def kinds(notes,ids):
    found={}
    def walk(value,inherited=None):
        if isinstance(value,dict):
            id=value.get('id',value.get('testID',value.get('caseID',inherited)))
            kind=value.get('negativeKind',value.get('negative_kind'))
            if id in ids and isinstance(kind,str):found[id]=kind
            for key,child in value.items():walk(child,key if key in ids else id)
        elif isinstance(value,list):
            for child in value:walk(child,inherited)
    walk(notes);return found

def grouped(rows,key):
    out={}
    for name in sorted({key(r) for r in rows}):
        rs=[r for r in rows if key(r)==name]
        out[name]={'cases':len(rs),'classifications':dict(Counter(r['classification'] for r in rs)),
                   'falseRejectionValid':sum(r['classification']=='FALSE_REJECTION' and r['expected']['outcome']=='draft' for r in rs),
                   'wrongRejectionReason':sum(r['classification']=='FALSE_REJECTION' and r['expected']['outcome']=='rejection' for r in rs),
                   'meanDecisionOrInferenceMS':mean([r.get('decisionMS',(r.get('diagnostic') or {}).get('metrics',{}).get('totalMS')) for r in rs if r.get('decisionMS',(r.get('diagnostic') or {}).get('metrics',{}).get('totalMS')) is not None])}
    return out

def memory_summary(rows):
    out={}
    for key in ['rssBytes','footprintBytes']:
        peaks=[max([sample[key] for sample in r.get('memory',(r.get('diagnostic') or {}).get('metrics',{}).get('memory',[])) if sample.get(key) is not None],default=None) for r in rows]
        present=[value/1048576 for value in peaks if value is not None]
        out[key+'MeanSampledPeakMiB']=mean(present)
        out[key+'MaxSampledMiB']=max(present) if present else None
    return out

def analyze(root,dataset):
    output=root/'analysis'
    if output.exists():raise ValueError('Analysis is immutable; choose a fresh report directory')
    fast_files=list((root/'deterministic').glob('*/results.jsonl'))
    assert len(fast_files)==1
    fast=load(fast_files[0]);assert len(fast)==400
    source=json.loads((dataset/'dataset.json').read_text());ids={c['id'] for c in source['cases']}
    assert {r['testID'] for r in fast}==ids
    notes=json.loads((dataset/'oracle-notes.json').read_text());negative=kinds(notes,ids)
    negative.update({c['id']:c['negativeKind'] for c in source['cases'] if isinstance(c.get('negativeKind'),str)})
    native={}
    for p in (root/'chat-heldout-400').glob('*/*/results.jsonl'):
        rows=load(p);assert len(rows)==400 and {r['testID'] for r in rows}==ids
        native[rows[0]['contract']]=rows
    assert set(native)=={'flat-opt-v3','typed-v6','spans-v5'}
    handled=[r for r in fast if r['route'] in ['draft','rejected']]
    needed=[r for r in fast if r['route']=='needsLLM']
    correct=sum(r['classification'] in ['PASS','SAFE_REJECTION'] for r in handled)
    times=[r['decisionMS'] for r in fast]
    summary={'fastPath':{'cases':400,'routes':dict(Counter(r['route'] for r in fast)),
        'classifications':dict(Counter(r['classification'] for r in fast)),'handledWithoutLLM':len(handled),
        'coverage':len(handled)/400,'needsLLM':len(needed),'needsLLMRate':len(needed)/400,
        'accuracyAmongHandled':correct/len(handled) if handled else None,
        'decisionMeanMS':mean(times),'decisionMedianMS':statistics.median(times),'decisionP95MS':p95(times),
        'nativeCalls':0,'inputTokens':0,'outputTokens':0},'native':{},'byCategory':{},'byNegativeKind':{},
        'notes':['NEEDS_LLM is routing, not PASS/FALSE_REJECTION. No model used in fast path.',
                 'Balanced synthetic stress corpus is not a real-user failure prevalence estimate.',
                 'Hybrid replay uses SAME-CASE saved Spans answers, not additional inference; cold/warm/order would differ in a real routed run.'],
        'negativeKindMetadataCases':len(negative)}
    for c,rs in [('deterministic-spans-v1',fast)]+list(native.items()):
        if c!='deterministic-spans-v1':summary['native'][c]={**summarize(rs),**memory_summary(rs)}
        else:summary['fastPath'].update(memory_summary(rs))
        summary['byCategory'][c]=grouped(rs,lambda r:r['category'])
        summary['byNegativeKind'][c]=grouped([r for r in rs if r['expected']['outcome']=='rejection'],lambda r:negative.get(r['testID'],'UNSPECIFIED'))
    spans={r['testID']:r for r in native['spans-v5']};replay=[]
    for row in fast:
        used=row['route']=='needsLLM';chosen=spans[row['testID']] if used else row
        assert row['source']==chosen['source'] and row['expected']==chosen['expected']
        replay.append({'testID':row['testID'],'usedSavedSpans':used,'classification':chosen['classification'],
                       'actual':chosen.get('actual'),'errorCode':chosen.get('errorCode'),
                       'analyticalLatencyMS':row['decisionMS']+(chosen['wallMS'] if used else 0)})
    summary['hybridReplay']={'kind':'ANALYTICAL_REPLAY_NOT_NEW_INFERENCE','classifications':dict(Counter(r['classification'] for r in replay)),
        'hypotheticalLLMRequests':len(needed),'additionalActualLLMCalls':0,
        'analyticalMeanMS':mean([r['analyticalLatencyMS'] for r in replay]),
        'analyticalMedianMS':statistics.median(r['analyticalLatencyMS'] for r in replay),
        'analyticalP95MS':p95([r['analyticalLatencyMS'] for r in replay]),'latencyIsMeasuredHybridBenchmark':False}
    summary['actualNativeCalls']=sum(r.get('nativeCallStarted',False) for rs in native.values() for r in rs)
    summary['actualCompletedGenerations']=sum(r.get('nativeInferenceCompleted',False) for rs in native.values() for r in rs)
    output.mkdir()
    (output/'summary.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2)+'\n')
    (output/'hybrid-replay.jsonl').write_text(''.join(json.dumps(r,ensure_ascii=False)+'\n' for r in replay))
    md='# chat-heldout-400 results\n\nNo inference performed by this aggregation. See summary.json for category/negativeKind and mean/median/p95 timing/token/memory metrics.\n\n| Contract | PASS | SAFE | FR | WA | UNEXPECTED | RUNTIME |\n|---|---:|---:|---:|---:|---:|---:|\n'
    for c,rs in [('deterministic-spans-v1',fast)]+list(native.items()):
        counts=Counter(r['classification'] for r in rs);md+='| '+c+' | '+' | '.join(str(counts[k]) for k in ['PASS','SAFE_REJECTION','FALSE_REJECTION','WRONG_ACCEPTANCE','UNEXPECTED_SUCCESS','RUNTIME_FAILURE'])+' |\n'
    md+='\nFast path coverage='+str(summary['fastPath']['coverage'])+';needsLLM='+str(len(needed))+'/400 (not scored as a failure). Correctness among handled='+str(summary['fastPath']['accuracyAmongHandled'])+'.\n\nHybrid replay is analytical, not new inference or a measured end-to-end hybrid latency. No wrong fast-path result is rescued by replay.\n'
    (output/'summary.md').write_text(md)
    return summary

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--root',required=True);p.add_argument('--dataset',required=True);a=p.parse_args();analyze(Path(a.root),Path(a.dataset))
