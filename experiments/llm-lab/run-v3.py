#!/usr/bin/env python3
"""Frozen v3 protocol: serialized native smoke, sealed held-out, full regression."""
import argparse
import json
import os
from datetime import datetime, timezone
from pathlib import Path
import subprocess
import sys


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--stage',choices=['all','smoke','heldout','regression','optimization','full-regression'],default='all')
    parser.add_argument('--output',required=True)
    parser.add_argument('--iteration',type=int,choices=[1,2,3],default=1,help='Optimization iteration, never an automatic loop')
    args=parser.parse_args()
    root=Path(__file__).resolve().parent
    output=Path(args.output).resolve()
    # Native evidence must never share/overwrite an already used stage directory.
    output.mkdir(parents=True,exist_ok=True)
    stages=[('smoke',['typed','spans'],8),('heldout',['flat','typed','spans'],16),('regression',['typed','spans'],51)]
    if args.stage=='optimization':
        stages=[('optimization',['flat-opt','typed','spans'],10)]
    elif args.stage=='full-regression':
        stages=[('full-regression',['flat-opt','typed','spans'],67),('optimization-extras',['flat-opt','typed','spans'],2)]
    statefile=output/'runner-state.json'
    if statefile.exists(): raise ValueError('Runner state already exists; choose a fresh output directory')
    state={'iterationID':output.name,'iterationNumber':args.iteration if args.stage=='optimization' else None,'pid':os.getpid(),'startedAt':datetime.now(timezone.utc).isoformat(),'status':'running','exitCode':None,'sourceCommit':subprocess.check_output(['git','rev-parse','HEAD'],cwd=root,text=True).strip()}
    statefile=output/'runner-state.json'
    def save_state():
        temporary=statefile.with_suffix('.tmp');temporary.write_text(json.dumps(state,indent=2)+'\n');temporary.replace(statefile)
    save_state()
    record=[]
    exit_code=0
    try:
        if args.stage=='full-regression':
            state.update(activeStage='grammar-preflight');save_state()
            (output/'protocol-progress.json').write_text(json.dumps({'activeContract':None,'phase':'grammar-preflight','completed':[]},indent=2)+'\n')
            print('START pinned grammar preflight (no GGUF); Native datasets queued after success',flush=True)
            with (output/'grammar-preflight.log').open('x') as stream:
                checked=subprocess.run([str(root/'lab'),'grammar-check','--mode','native'],stdout=stream,stderr=subprocess.STDOUT)
            if checked.returncode!=0: raise RuntimeError('Grammar/build preflight failed; no model calls or retry')
        for stage,contracts,count in stages:
            if args.stage not in ('all','full-regression',stage): continue
            directory=output/{'smoke':'native-smoke','regression':'native-regression'}.get(stage,stage)
            if directory.exists(): raise ValueError('Stage already exists; choose a fresh experiment output: '+str(directory))
            directory.mkdir()
            for contract in contracts:
                command=[str(root/'lab'),'test','--mode','native','--contract',contract,'--suite','smoke' if stage=='smoke' else 'regression','--output',str(directory/contract)]
                if stage=='optimization':
                    command+=['--dataset',str(root/f'Datasets/optimization-{args.iteration}/dataset.json'),'--catalog',str(root/f'Datasets/optimization-{args.iteration}/{"flat" if contract=="flat-opt" else contract}.json')]
                if stage in ('full-regression','optimization-extras'):
                    dataset='full-regression-67' if stage=='full-regression' else 'optimization-extras'
                    key='flat' if contract=='flat-opt' else contract
                    command+=['--dataset',str(root/f'Datasets/{dataset}/dataset.json'),'--catalog',str(root/f'Datasets/{dataset}/{key}.json')]
                if stage=='heldout': command+=['--dataset',str(root/'Datasets/heldout-v3.json'),'--catalog',str(root/f'Fixtures/heldout-v3-{contract}.json')]
                state.update(activeContract=contract,activeStage=stage);save_state()
                (output/'protocol-progress.json').write_text(json.dumps({'activeContract':contract,'completed':record},indent=2)+'\n')
                print('START',stage,contract,'expected',count,'(one process; no retry)',flush=True)
                with (directory/(contract+'.log')).open('x') as stream:
                    result=subprocess.run(command,stdout=stream,stderr=subprocess.STDOUT)
                files=list((directory/contract).glob('*/results.jsonl'))
                rows=[json.loads(line) for line in files[0].read_text().splitlines()] if len(files)==1 else []
                entry={'stage':stage,'contract':contract,'expectedCases':count,'completedCases':len(rows),'exitCode':result.returncode,'results':str(files[0]) if files else None}
                record.append(entry)
                with (output/'protocol-progress.json').open('w') as stream:json.dump({'activeContract':None,'completed':record},stream,ensure_ascii=False,indent=2)
                print('FINISH',stage,contract,'completed',len(rows),'exit',result.returncode,flush=True)
                if result.returncode==1: exit_code=1
                if result.returncode not in (0,1) or len(rows)!=count: raise RuntimeError('Technical/incomplete run; partial artifacts retained, no automatic retry')
    except BaseException:
        exit_code=2
        raise
    finally:
        state.update(status='finished' if exit_code<2 else 'failed',exitCode=exit_code,finishedAt=datetime.now(timezone.utc).isoformat(),activeContract=None)
        save_state()
    print('Protocol finished. Quality failures remain in original JSONL; no tuning performed.',flush=True)
    return exit_code

if __name__=='__main__':
    try: sys.exit(main())
    except (ValueError,RuntimeError,OSError) as error:print(str(error),file=sys.stderr);sys.exit(2)
