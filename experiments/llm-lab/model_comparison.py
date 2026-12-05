#!/usr/bin/env python3
"""One-shot model comparison using the existing Lab CLI; no token-generation loop."""
import collections
from datetime import datetime, timezone
import fcntl
import hashlib
import json
import os
from pathlib import Path
import shutil
import signal
import subprocess
import sys
import time

LAB = Path(__file__).resolve().parent
REPO = LAB.parent.parent
RESERVE = 4*1024**3 + 512*1024**2

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def disk_safe(free):return free >= RESERVE

def case_key(case):
    # No oracle/source normalization: different expected fields remain distinct.
    def canonical(value, key=None):
        if isinstance(value,dict):return {k:canonical(v,k) for k,v in value.items() if v is not None}
        if isinstance(value,list):
            items=[canonical(v) for v in value]
            return sorted(items) if key in ['errorCodes','weekdays','requiredNormalizations'] else items
        return value
    return json.dumps(canonical({k:v for k,v in case.items() if k not in ['id','fixture','category']}),ensure_ascii=False,sort_keys=True,separators=(',',':'))

def atomic(path, value):
    tmp=path.with_suffix('.tmp');tmp.write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n');tmp.replace(path)

def resource_sample():
    return {'at':datetime.now(timezone.utc).isoformat(),'freeBytes':shutil.disk_usage(REPO).free,
            'swap':subprocess.check_output(['sysctl','vm.swapusage'],text=True).strip()}

def source_files():
    return sorted(set(list((LAB/'Sources').rglob('*.swift')) + list((LAB/'Tests').glob('*.swift')) +
        [LAB/x for x in ['build.py','model_comparison.py','run-v3.py','models.lock.json','runtime.lock.json','control.lock.json']] +
        [REPO/'Nudge'/x for x in ['LlamaRuntime.swift','LLMReminderIntent.swift','ReminderInterpreter.swift','RecurrenceRule.swift','TaskDateRules.swift','LLMDiagnostics.swift','AlarmSound.swift']]))

def freeze(output):
    files=source_files()
    tracked=subprocess.check_output(['git','status','--porcelain','--untracked-files=all','--']+[str(p.relative_to(REPO)) for p in files],cwd=REPO,text=True)
    if tracked:raise ValueError('Commit implementation before freeze')
    proof={'sourceCommit':subprocess.check_output(['git','rev-parse','HEAD'],cwd=REPO,text=True).strip(),
           'createdAt':datetime.now(timezone.utc).isoformat(),'sources':{str(p.relative_to(REPO)):digest(p) for p in files},
           'independent20ReadBeforeFreeze':False}
    atomic(output/'source-freeze.json',proof)
    return proof

def verify(proof):
    for path,sha in proof['sources'].items():
        if digest(REPO/path)!=sha:raise ValueError('Frozen source changed: '+path)

def prepare_corpus(output):
    primary=[LAB/'Datasets'/p for p in ['chat-heldout-400/dataset.json','full-regression-67/dataset.json','optimization-extras/dataset.json']]
    independent=LAB/'Datasets/heldout-next-20/dataset.json'
    historical=[p for p in sorted((LAB/'Datasets').rglob('*.json')) if p not in primary+[independent]]
    development=[];heldout=[];seen={};origins={};inputs={};duplicates=[]
    # heldout20 is only opened after source-freeze.json exists; place its unique cases last.
    assert (output/'source-freeze.json').exists()
    for path in primary+historical+[independent]:
        doc=json.loads(path.read_text())
        if not isinstance(doc,dict) or not isinstance(doc.get('cases'),list):continue
        inputs[str(path.relative_to(REPO))]=digest(path)
        for case in doc['cases']:
            key=case_key(case)
            if key in seen:
                duplicates.append({'origin':str(path.relative_to(LAB)),'id':case['id'],'retainedID':seen[key]});continue
            original=case['id'];item=dict(case)
            if original in origins:item['id']='historical_'+hashlib.sha256(key.encode()).hexdigest()[:16]
            item['fixture']=item['id'];seen[key]=item['id'];origins[item['id']]={'path':str(path.relative_to(REPO)),'originalID':original}
            (heldout if path==independent else development).append(item)
    for path in [LAB/'Datasets/chat-heldout-400/seal.json',LAB/'Datasets/heldout-next-20/seal.json']:
        seal=json.loads(path.read_text());inputs[str(path.relative_to(REPO))]=digest(path)
        for name,value in seal.get('sha256',{}).items():
            if digest(path.parent/name)!=value:raise ValueError('Dataset seal mismatch: '+name)
    combined=development+heldout
    catalog={c['fixture']:{'provenance':'Native case registration only; never a model response','json':'null'} for c in combined}
    for name,cases in [('all',combined),('development',development),('independent20',heldout)]:
        atomic(output/(name+'.json'),{'schemaVersion':1,'contract':'flat-0.6.0.6','cases':cases})
    atomic(output/'catalog.json',catalog)
    atomic(output/'corpus-manifest.json',{'cases':len(combined),'developmentCases':len(development),'independentUniqueCases':len(heldout),'inputSHA256':inputs,'duplicatesSkipped':duplicates,'origins':origins,'allSHA256':digest(output/'all.json'),'catalogSHA256':digest(output/'catalog.json'),'heldoutRunsLast':True})
    return combined

def read_rows(directory):
    files=list(directory.glob('*/results.jsonl'))
    if not files:return []
    if len(files)!=1:raise ValueError('Multiple run attempts detected')
    rows=[]
    for line in files[0].read_bytes().splitlines():
        try:rows.append(json.loads(line))
        except ValueError:break # An interrupted last write stays preserved on disk.
    return rows

def run_block(output, proof, model, cases, name, state):
    verify(proof)
    command=[str(LAB/'lab'),'test','--mode','native','--contract','flat-semantic','--model-id',model,'--artifacts','compact','--min-free-bytes',str(RESERVE),
             '--dataset',str(output/name),'--catalog',str(output/'catalog.json'),'--output',str(output/model)]
    if cases is not None:command+=['--case',cases]
    directory=output/model
    with (output/(model+'.log')).open('x') as log:
        child=subprocess.Popen(command,cwd=REPO,stdout=log,stderr=subprocess.STDOUT,start_new_session=True)
        state.update(activeModel=model,childPID=child.pid)
        stopped=None
        try:
            with (output/'resources.jsonl').open('a') as resource:
                while True:
                    sample=resource_sample();resource.write(json.dumps(sample)+'\n');resource.flush()
                    rows=read_rows(directory)
                    state.update(updatedAt=sample['at'],freeBytes=sample['freeBytes'],currentCases=len(rows),currentNativeCalls=sum(r.get('nativeCallStarted',False) for r in rows),currentClassifications=dict(collections.Counter(r['classification'] for r in rows)))
                    atomic(output/'progress.json',state)
                    if not disk_safe(sample['freeBytes']):
                        stopped='disk_reserve';os.killpg(child.pid,signal.SIGTERM);break
                    try:code=child.wait(timeout=5);break
                    except subprocess.TimeoutExpired:pass # Autonomous resource/progress monitoring, not generation retries.
        except BaseException:
            os.killpg(child.pid,signal.SIGTERM);raise
        finally:
            if child.poll() is None:
                try:child.wait(timeout=10)
                except subprocess.TimeoutExpired:os.killpg(child.pid,signal.SIGKILL);child.wait()
        rows=read_rows(directory)
        entry={'model':model,'exitCode':child.returncode,'cases':len(rows),'nativeCalls':sum(r.get('nativeCallStarted',False) for r in rows),'completedGenerations':sum(r.get('nativeInferenceCompleted',False) for r in rows),'stopReason':stopped,'results':str(next(directory.glob('*/results.jsonl'),''))}
        state.update(currentCases=len(rows),currentNativeCalls=entry['nativeCalls'],currentClassifications=dict(collections.Counter(r['classification'] for r in rows)))
        state['completed'].append(entry);atomic(output/'progress.json',state)
        if stopped:raise RuntimeError('disk_reserve: partial results retained, no retry')
        if child.returncode not in (0,1):raise RuntimeError('Native CLI failed; partial results retained, no retry')
        return rows

def summarize_rows(rows):
    from compare import summarize
    from heldout_summary import memory_summary
    from statistics import mean, median
    import math
    result={**summarize(rows),**memory_summary(rows)}
    result['byCategory']={c:dict(collections.Counter(r['classification'] for r in rows if r['category']==c)) for c in sorted({r['category'] for r in rows})}
    result['falseRejectionsValid']=sum(r['expected']['outcome']=='draft' and r['classification']=='FALSE_REJECTION' for r in rows)
    result['wrongRejectionReason']=sum(r['expected']['outcome']=='rejection' and r['classification']=='FALSE_REJECTION' for r in rows)
    result['strictEndToEndAccuracy']=sum(r['classification'] in ['PASS','SAFE_REJECTION'] for r in rows)/len(rows)
    for cold in [True,False]:
        times=[r['wallMS'] for r in rows if (r.get('diagnostic') or {}).get('metrics',{}).get('coldStart')==cold]
        result['cold' if cold else 'warm']={'count':len(times),'meanMS':mean(times) if times else None,'medianMS':median(times) if times else None,'p95MS':sorted(times)[math.ceil(len(times)*.95)-1] if times else None}
    return result

def run(output, smoke=False):
    output=Path(output).resolve();output.mkdir(parents=True,exist_ok=True)
    lock_path=REPO/'build/llm-lab/model-comparison/experiment.lock'
    lock_path.parent.mkdir(parents=True,exist_ok=True)
    lock=lock_path.open('a')
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    if (output/'progress.json').exists():raise ValueError('Never overwrite previous attempts')
    if not disk_safe(shutil.disk_usage(REPO).free):raise RuntimeError('Insufficient disk reserve')
    state={'status':'running','pid':os.getpid(),'startedAt':datetime.now(timezone.utc).isoformat(),'completed':[],'noRetries':True,'resourceStopBytes':RESERVE}
    atomic(output/'progress.json',state);code=2
    try:
        proof=freeze(output);state['sourceCommit']=proof['sourceCommit']
        atomic(output/'system.json',{'ramBytes':int(subprocess.check_output(['sysctl','-n','hw.memsize'])),'memoryPressure':subprocess.check_output(['memory_pressure'],text=True),'initial':resource_sample()})
        if smoke:
            # Reuse known original development input, without opening independent20.
            doc=json.loads((LAB/'Datasets/regression.json').read_text());ids=json.loads((LAB/'Datasets/smoke.json').read_text())['caseIDs'][:2]
            doc['cases']=[next(c for c in doc['cases'] if c['id']==id) for id in ids]
            atomic(output/'smoke.json',doc);atomic(output/'catalog.json',json.loads((LAB/'Fixtures/flat.json').read_text()))
            rs=run_block(output,proof,'qwen-2b-q4km',None,'smoke.json',state)
            if len(rs)!=2 or not all(r.get('nativeInferenceCompleted') for r in rs):raise RuntimeError('2B compatibility smoke incomplete: no full run permitted')
            atomic(output/'metrics.json',{'qwen-2b-q4km':summarize_rows(rs)})
            code=0
        else:
            cases=prepare_corpus(output);state['expectedCasesPerModel']=len(cases);state['expectedNativeCalls']=2*len(cases)
            summaries={}
            for model in ['qwen-2b-q4km','qwen-0.8b-q4km']:
                rs=run_block(output,proof,model,None,'all.json',state)
                if len(rs)!=len(cases) or len({r['testID'] for r in rs})!=len(cases):raise RuntimeError('Incomplete/duplicate attempts; no automatic retry')
                if sum(r.get('nativeCallStarted',False) for r in rs)!=len(cases):raise RuntimeError('Not all real calls started; no dummy generations')
                summaries[model]=summarize_rows(rs);atomic(output/'metrics.json',summaries)
            verify(proof)
            manifest=json.loads((output/'corpus-manifest.json').read_text())
            for p,sha in manifest['inputSHA256'].items():
                if digest(REPO/p)!=sha:raise ValueError('Dataset changed during experiment')
            code=0
    except BaseException as error:
        state['error']=str(error);raise
    finally:
        state.update(status='finished' if code==0 else 'stopped',exitCode=code,finishedAt=datetime.now(timezone.utc).isoformat(),activeModel=None)
        atomic(output/'progress.json',state)
    return code

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--output',required=True);p.add_argument('--smoke',action='store_true');args=p.parse_args()
    sys.exit(run(args.output,args.smoke))
