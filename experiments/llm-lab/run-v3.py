#!/usr/bin/env python3
"""Frozen v3 protocol: serialized native smoke, sealed held-out, full regression."""
import argparse
import json
from pathlib import Path
import subprocess
import sys


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--stage',choices=['all','smoke','heldout','regression'],default='all')
    parser.add_argument('--output',required=True)
    args=parser.parse_args()
    root=Path(__file__).resolve().parent
    output=Path(args.output).resolve()
    # Native evidence must never share/overwrite an already used stage directory.
    output.mkdir(parents=True,exist_ok=True)
    stages=[('smoke',['typed','spans'],8),('heldout',['flat','typed','spans'],16),('regression',['typed','spans'],51)]
    record=[]
    for stage,contracts,count in stages:
        if args.stage not in ('all',stage): continue
        directory=output/('native-smoke' if stage=='smoke' else 'heldout' if stage=='heldout' else 'native-regression')
        if directory.exists(): raise ValueError('Stage already exists; choose a fresh experiment output: '+str(directory))
        directory.mkdir()
        for contract in contracts:
            command=[str(root/'lab'),'test','--mode','native','--contract',contract,'--suite','smoke' if stage=='smoke' else 'regression','--output',str(directory/contract)]
            if stage=='heldout': command+=['--dataset',str(root/'Datasets/heldout-v3.json'),'--catalog',str(root/f'Fixtures/heldout-v3-{contract}.json')]
            print('START',stage,contract,'expected',count,'(one process; no retry)',flush=True)
            with (directory/(contract+'.log')).open('x') as stream:
                result=subprocess.run(command,stdout=stream,stderr=subprocess.STDOUT)
            files=list((directory/contract).glob('*/results.jsonl'))
            rows=[json.loads(line) for line in files[0].read_text().splitlines()] if len(files)==1 else []
            entry={'stage':stage,'contract':contract,'expectedCases':count,'completedCases':len(rows),'exitCode':result.returncode,'results':str(files[0]) if files else None}
            record.append(entry)
            with (output/'protocol-progress.json').open('w') as stream:json.dump(record,stream,ensure_ascii=False,indent=2)
            print('FINISH',stage,contract,'completed',len(rows),'exit',result.returncode,flush=True)
            if result.returncode not in (0,1) or len(rows)!=count: raise RuntimeError('Technical/incomplete run; partial artifacts retained, no automatic retry')
    print('Protocol finished. Quality failures remain in original JSONL; no tuning performed.',flush=True)

if __name__=='__main__':
    try: main()
    except (ValueError,RuntimeError,OSError) as error:print(str(error),file=sys.stderr);sys.exit(2)
