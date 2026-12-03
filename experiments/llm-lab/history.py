#!/usr/bin/env python3
"""Append immutable experiment/run/contract records from saved evidence; no inference."""
import argparse
import hashlib
import json
import os
import re
from pathlib import Path
import sys
from compare import summarize, effective_inference_config


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def append_history(files, output, *, experiment_id, git_sha, hypothesis, conclusion, suite, run_id=None, evidence_origin='saved', legacy_requests=None):
    output=Path(output); directory=output/'entries'
    existing=[]
    if directory.exists(): existing=[json.loads(p.read_text()) for p in directory.glob('*.json')]
    entries=[]; keys=set()
    for file in files:
        file=Path(file).resolve()
        rows=[json.loads(line) for line in file.read_text().splitlines()]
        if not rows: raise ValueError('No saved attempts: '+str(file))
        groups={}
        for row in rows:
            rid=row.get('runID') or run_id
            if not rid: raise ValueError('Missing runID: supply --run-id for historical evidence')
            groups.setdefault((rid,row['contract']),[]).append(row)
        manifest=file.parent/'build-info.json'
        build=json.loads(manifest.read_text()) if manifest.exists() else {}
        config, config_provenance=effective_inference_config(build)
        for (rid,contract), group in groups.items():
            for field in ['mode','modelSHA256','runtimeCommit','modelRevision']:
                if len({r.get(field) for r in group})!=1: raise ValueError('Incomparable '+field)
            ids=[r.get('testID') for r in group]
            if len(ids)!=len(set(ids)): raise ValueError('Duplicate attempt; do not pool repeats')
            key=(experiment_id,rid,contract)
            if key in keys or any((e['experimentID'],e['runID'],e['contract'])==key for e in existing):
                raise ValueError('Duplicate experimentID/runID/contract; entries are immutable')
            keys.add(key)
            metadata=request_metadata(file,group,build,legacy_requests)
            entries.append({**metadata,'date':rid[:10] if re.match(r'^\d{4}-\d{2}-\d{2}',rid) else None,'schemaVersion':1,'experimentID':experiment_id,'runID':rid,'contract':contract,
                'declaredGitSHA':git_sha,'hypothesis':hypothesis,'conclusion':conclusion,'suite':suite,'evidenceOrigin':evidence_origin,
                'effectiveInferenceConfig':config,'inferenceConfigProvenance':config_provenance,
                'summary':summarize(group),'pins':{k:sorted({r.get(k) for r in group},key=lambda value:(value is not None,str(value))) for k in ['mode','modelSHA256','runtimeCommit','modelRevision','promptVersion']},
                'build':{k:build.get(k) for k in ['sourceCommit','sourceDirty','inferenceConfig','compiler','architecture','runtimeBinarySHA256','runtimeAdapterSHA256','scoringSHA256','sources']},
                'artifacts':{k:{'path':str(path),'sha256':digest(path)} if path.exists() else None for k,path in [('results',file),('dataset',file.parent/'dataset.json'),('buildInfo',manifest)]},
                'requests':[{'path':str(p),'sha256':digest(p)} for p in sorted((file.parent/'Requests').glob('*.json'))] or None,
                'unavailable':'Null fields are unavailable in original evidence; declaredGitSHA is supplied metadata, not reconstructed artifact provenance.'})
    directory.mkdir(parents=True,exist_ok=True)
    for entry in entries:
        name=hashlib.sha256(json.dumps([entry[k] for k in ['experimentID','runID','contract']]).encode()).hexdigest()+'.json'
        with (directory/name).open('x') as stream: stream.write(json.dumps(entry,ensure_ascii=False,indent=2)+'\n')
    rebuild(output)
    return entries


def request_metadata(file, rows, build, legacy_requests):
    details=[]; reconstruction=None
    for row in rows:
        request=file.parent/'Requests'/(row.get('testID','')+'.json')
        origin='recorded-before-inference'
        if not request.exists() and legacy_requests:
            base=Path(legacy_requests)
            request=base/row['contract'].split('-')[0]/(row.get('testID','')+'.json')
            origin='reconstructed-no-inference'
            proof_file=base/'provenance.json'
            proof=json.loads(proof_file.read_text())
            sources=proof['measuredManifestSourceProof'][row['contract'].split('-')[0]]['exactSources']
            if any(not entry['matches'] or build.get('sources',{}).get(path)!=entry['measuredSHA256'] for path,entry in sources.items()):
                raise ValueError('Historical request source proof does not match recorded build')
            reconstruction={'path':str(proof_file.resolve()),'sha256':digest(proof_file),'inferencePerformed':False}
        if request.exists():
            value=json.loads(request.read_text())
            detail={'testID':row.get('testID'),'path':str(request.resolve()),'origin':origin,'sha256':digest(request)}
            detail.update({key+'Hash':hashlib.sha256(value[key].encode()).hexdigest() for key in ['system','user','grammar']})
            details.append(detail)
    return {'requestMetadata':details or None,'requestReconstruction':reconstruction,
            'promptHashes':sorted({d['systemHash'] for d in details}) or None,
            'grammarHashes':sorted({d['grammarHash'] for d in details}) or None,
            'resolverSourceHashes':{k:v for k,v in build.get('sources',{}).items() if '/Sources/Contracts/' in k or k.startswith('Nudge/')},
            'decoderResolverVersion':rows[0]['contract']}


def rebuild(output):
    output=Path(output)
    entries=[json.loads(p.read_text()) for p in sorted((output/'entries').glob('*.json'))]
    text='# Experiment history\n\nGenerated from immutable entries. Unavailable values remain null in JSON.\n\n| Experiment | Run | Contract | Suite | Origin | Native calls | PASS | FR | WA | Mean ms | Evidence |\n|---|---|---|---|---|---:|---:|---:|---:|---:|---|\n'
    for entry in entries:
        s=entry['summary']; values=[entry['experimentID'],entry['runID'],entry['contract'],entry['suite'],entry['evidenceOrigin'],s['nativeCalls'],s['PASS'],s['FALSE_REJECTION'],s['WRONG_ACCEPTANCE'],s['meanLatencyMS'], '[JSONL]('+os.path.relpath(entry['artifacts']['results']['path'],output)+')']
        text+='| '+' | '.join(str(v).replace('|','\\|').replace('\n',' ') if v is not None else 'unavailable' for v in values)+' |\n'
    (output/'history.md').write_text(text)
    (output/'history.json').write_text(json.dumps({'schemaVersion':1,'entries':entries},ensure_ascii=False,indent=2)+'\n')


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--saved',action='append',required=True)
    parser.add_argument('--output',required=True)
    for name in ['experiment-id','git-sha','hypothesis','conclusion','suite']: parser.add_argument('--'+name,required=True)
    parser.add_argument('--legacy-requests',help='Source-verified reconstructed historical request directory; never new inference')
    parser.add_argument('--run-id',help='Explicit missing legacy runID; never replaces a saved runID')
    parser.add_argument('--evidence-origin',choices=['saved','new'],default='saved')
    args=vars(parser.parse_args()); files=args.pop('saved'); output=args.pop('output')
    append_history(files,output,**args)


if __name__=='__main__':
    try: main()
    except (ValueError,OSError) as error: print('History: '+str(error),file=sys.stderr); sys.exit(2)
