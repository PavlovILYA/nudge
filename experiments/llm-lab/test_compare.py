import contextlib
import copy
import io
import json
from pathlib import Path
import tempfile
import unittest
from compare import compare

class SavedComparisonTests(unittest.TestCase):
    def setUp(self):
        self.temp=tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root=Path(self.temp.name)
        self.files=[]
        for contract in ['flat-0.6.0.6','typed-v2','spans-v2']:
            folder=self.root/contract; folder.mkdir()
            row={'contract':contract,'testID':'same','mode':'fixture','modelSHA256':'pinned','runtimeCommit':'pinned','modelRevision':'pinned',
                 'source':'купить хлеб','normalizedText':'купить хлеб','expected':{'outcome':'draft'}, 'classification':'PASS','actual':{'title':'Купить хлеб'},
                 'promptVersion':contract,'rawJSON':'{"title":"Купить хлеб"}','diagnostic':None,'trace':None,'error':None,'differences':[],'wallMS':1}
            (folder/'build-info.json').write_text(json.dumps({'sources':{'Nudge/LlamaRuntime.swift':'same','experiments/llm-lab/build.py':'same'},'architecture':'x86_64','compiler':'test','mode':'fixture'}))
            (folder/'dataset.json').write_text(json.dumps({'cases':[{'id':'same','now':'fixed','timeZone':'Europe/Moscow'}]}))
            file=folder/'results.jsonl'; file.write_text(json.dumps(row)+'\n'); self.files.append(file)
    def run_compare(self):
        with contextlib.redirect_stdout(io.StringIO()): return compare(self.files,self.root/'output')
    def test_missing_metrics_stay_unavailable_and_same_results_do_not_diverge(self):
        result=self.run_compare()
        self.assertEqual(result['divergences'],[])
        self.assertIsNone(result['summary']['typed-v2']['meanLatencyMS'])
        self.assertIsNone(result['summary']['typed-v2']['modelErrorsCorrected'])
    def test_duplicate_attempt_is_not_silently_pooled(self):
        self.files.append(self.files[0])
        with self.assertRaisesRegex(ValueError,'Duplicate attempt'): self.run_compare()
    def test_different_contexts_cannot_compare(self):
        dataset=self.files[0].parent/'dataset.json'
        dataset.write_text(json.dumps({'cases':[{'id':'same','now':'different','timeZone':'Europe/Moscow'}]}))
        with self.assertRaisesRegex(ValueError,'Different fixed context'): self.run_compare()
    def test_different_drafts_are_listed_even_if_classification_agrees(self):
        file=self.files[1]; row=json.loads(file.read_text()); row['actual']['title']='Wrong'; file.write_text(json.dumps(row)+'\n')
        self.assertEqual(len(self.run_compare()['divergences']),1)
    def test_native_and_fixture_cannot_pool(self):
        file=self.files[1]; row=json.loads(file.read_text()); row['mode']='native'; file.write_text(json.dumps(row)+'\n')
        with self.assertRaisesRegex(ValueError,'Incomparable mode'): self.run_compare()

    def test_output_must_not_overwrite_source_evidence(self):
        original=self.files[0].read_bytes()
        with contextlib.redirect_stdout(io.StringIO()), self.assertRaisesRegex(ValueError,'overwrite'):
            compare(self.files,self.files[0].parent)
        self.assertEqual(self.files[0].read_bytes(),original)
    def test_sampler_must_match(self):
        file=self.files[1]; row=json.loads(file.read_text()); row['diagnostic']={'metrics':{'sampler':'random'}}; file.write_text(json.dumps(row)+'\n')
        with self.assertRaisesRegex(ValueError,'sampler'): self.run_compare()
    def test_runtime_source_provenance_must_match(self):
        file=self.files[1].parent/'build-info.json'; manifest=json.loads(file.read_text()); manifest['sources']['Nudge/LlamaRuntime.swift']='different'; file.write_text(json.dumps(manifest))
        with self.assertRaisesRegex(ValueError,'provenance'): self.run_compare()
    def test_flat_decode_failure_is_schema_failure_even_for_recurrence_code(self):
        file=self.files[0]; row=json.loads(file.read_text()); row['diagnostic']={'stage':'jsonDecoding','status':'failed','decodeMS':0.1,'metrics':{}}; row['errorCode']='recurrence_unsupported'; file.write_text(json.dumps(row)+'\n')
        summary=self.run_compare()['summary']['flat-0.6.0.6']
        self.assertEqual(summary['schemaRate'],0)
        self.assertEqual(summary['meanDecodeMS'],0.1)


class HistoryComparisonTests(SavedComparisonTests):
    def history_pair(self):
        self.files=self.files[1:2]
        old=self.files[0]
        folder=self.root/'typed-v3'; folder.mkdir()
        for name in ['dataset.json','build-info.json']:
            (folder/name).write_bytes((old.parent/name).read_bytes())
        row=json.loads(old.read_text()); row['contract']='typed-v3'; row['promptVersion']='typed-v3'
        row['classification']='FALSE_REJECTION'; row['errorCode']='unsupported'
        new=folder/'results.jsonl'; new.write_text(json.dumps(row)+'\n'); self.files.append(new)
        for file in self.files:
            path=file.parent/'build-info.json'; m=json.loads(path.read_text()); m['inferenceConfig']={'cpu':True,'sampling':'greedy','context':2048,'input':1536,'output':512,'batch':64,'microbatch':64,'threads':4}
            m['runtimeAdapterSHA256']='same'
            m['sources'].update({'experiments/llm-lab/runtime.lock.json':'same','experiments/llm-lab/control.lock.json':'same','experiments/llm-lab/Sources/LLMLab/Inference.swift':'same'})
            path.write_text(json.dumps(m))
        return old,new
    def test_v3_transition_and_delta(self):
        old,new=self.history_pair()
        with contextlib.redirect_stdout(io.StringIO()): result=compare(self.files,self.root/'output',history=True,new_runs=[])
        self.assertEqual(result['transitions'][0]['transition'],'REGRESSED')
        self.assertEqual(result['versionDeltas']['typed-v2 -> typed-v3']['PASS'],-1)
        self.assertEqual(result['transitions'][0]['before']['rawJSON'],'{"title":"Купить хлеб"}')
    def test_history_does_not_allow_runtime_drift(self):
        self.history_pair()
        p=self.files[1].parent/'build-info.json'; m=json.loads(p.read_text()); m['runtimeAdapterSHA256']='changed'; p.write_text(json.dumps(m))
        with self.assertRaisesRegex(ValueError,'provenance'):
            compare(self.files,self.root/'output',history=True)
    def test_history_allows_disclosed_build_changes_only_explicitly(self):
        self.history_pair()
        p=self.files[1].parent/'build-info.json'; m=json.loads(p.read_text()); m['sources']['experiments/llm-lab/build.py']='new'; p.write_text(json.dumps(m))
        with self.assertRaisesRegex(ValueError,'provenance'): self.run_compare()
        with contextlib.redirect_stdout(io.StringIO()): result=compare(self.files,self.root/'output',history=True)
        self.assertTrue(result['provenance']['allowedSourceDrift'])
    def test_missing_case_is_not_comparable(self):
        self.history_pair()
        row=json.loads(self.files[1].read_text()); row['testID']='new-case'; self.files[1].write_text(json.dumps(row)+'\n')
        dataset=self.files[1].parent/'dataset.json'; d=json.loads(dataset.read_text()); d['cases'][0]['id']='new-case'; dataset.write_text(json.dumps(d))
        with contextlib.redirect_stdout(io.StringIO()): result=compare(self.files,self.root/'output',history=True)
        self.assertEqual({r['transition'] for r in result['transitions']},{'NOT_COMPARABLE'})

    def test_context_drift_is_never_an_improvement(self):
        self.history_pair()
        p=self.files[1].parent/'dataset.json'; d=json.loads(p.read_text()); d['cases'][0]['now']='changed'; p.write_text(json.dumps(d))
        with contextlib.redirect_stdout(io.StringIO()): result=compare(self.files,self.root/'output',history=True)
        self.assertEqual(result['transitions'][0]['transition'],'NOT_COMPARABLE')
        self.assertEqual(result['versionDeltas']['typed-v2 -> typed-v3']['pairedCases'],0)

class ProvenanceTests(unittest.TestCase):
    def test_legacy_reconstruction_is_explicit_and_pinned(self):
        from compare import validate_provenance, LEGACY_BUILD, LEGACY_RUNTIME, LEGACY_ADAPTER, FIXED_CONFIG
        manifest={'mode':'native','architecture':'x86_64','compiler':'swift','runtimeBinarySHA256':'binary', 'sources':{
            'Nudge/LlamaRuntime.swift':LEGACY_RUNTIME,'experiments/llm-lab/build.py':LEGACY_BUILD,
            'experiments/llm-lab/runtime.lock.json':'lock','experiments/llm-lab/control.lock.json':'control',
            'experiments/llm-lab/Sources/LLMLab/Inference.swift':'inference'}}
        current=copy.deepcopy(manifest); current.update(runtimeAdapterSHA256=LEGACY_ADAPTER,adapterVersion='mac-cpu-v1',inferenceConfig=FIXED_CONFIG)
        current['sources']['experiments/llm-lab/build.py']='new-builder'
        result=validate_provenance([manifest,current],True)
        self.assertFalse(result['sameCode']); self.assertTrue(result['notes'])
        current['inferenceConfig']=dict(FIXED_CONFIG,threads=8)
        with self.assertRaisesRegex(ValueError,'provenance'): validate_provenance([manifest,current],True)
    def test_unknown_legacy_builder_cannot_claim_defaults(self):
        from compare import validate_provenance
        manifest={'sources':{'Nudge/LlamaRuntime.swift':'unknown','experiments/llm-lab/build.py':'unknown',
            'experiments/llm-lab/runtime.lock.json':'lock','experiments/llm-lab/control.lock.json':'control',
            'experiments/llm-lab/Sources/LLMLab/Inference.swift':'inference'}}
        with self.assertRaisesRegex(ValueError,'configuration provenance'): validate_provenance([manifest],True)


class NativeWitnessTests(unittest.TestCase):
    def test_default_metrics_do_not_prove_native_generation(self):
        from compare import summarize
        row={'mode':'native','classification':'FALSE_REJECTION','error':'preflight','differences':[], 'wallMS':1,
             'diagnostic':{'metrics':{'totalMS':0,'outputTokens':0,'inputTokens':0}}}
        result=summarize([row])
        self.assertEqual(result['nativeCalls'],0)
        self.assertEqual(result['nativeGenerationCalls'],0)
        self.assertEqual(result['attemptedRuntimeCalls'],0)
        self.assertIsNone(result['meanLatencyMS'])
        row['nativeCallStarted']=True
        result=summarize([row])
        self.assertEqual(result['attemptedRuntimeCalls'],1)
        self.assertEqual(result['nativeCalls'],1)
        self.assertEqual(result['nativeGenerationCalls'],0)
        row['diagnostic']['metrics']['outputTokens']=1
        self.assertEqual(summarize([row])['nativeGenerationCalls'],1)
        self.assertEqual(summarize([row])['completedNativeGenerations'],0)
        row['nativeInferenceCompleted']=True
        self.assertEqual(summarize([row])['completedNativeGenerations'],1)


class SourceDriftTests(unittest.TestCase):
    def manifest(self):
        from compare import FIXED_CONFIG
        return {'inferenceConfig':FIXED_CONFIG,'runtimeAdapterSHA256':'same','sources':{
            'Nudge/LlamaRuntime.swift':'same','experiments/llm-lab/build.py':'same','experiments/llm-lab/runtime.lock.json':'same',
            'experiments/llm-lab/control.lock.json':'same','experiments/llm-lab/Sources/LLMLab/Inference.swift':'same'}}
    def test_unknown_scorer_or_evaluator_drift_is_rejected(self):
        from compare import validate_provenance
        for path in ['Sources/LLMLab/Comparison.swift','Sources/LLMLab/Evaluator.swift','Sources/Contracts/ContractCore.swift','Sources/LLMLab/Dataset.swift','Sources/Contracts/FlatContract.swift']:
            first=self.manifest(); second=copy.deepcopy(first)
            second['sources']['experiments/llm-lab/'+path]='unknown-new'
            with self.subTest(path=path), self.assertRaisesRegex(ValueError,'provenance'):
                validate_provenance([first,second],True)
    def test_legacy_scorer_change_requires_known_whole_file_and_equal_scoring_hash(self):
        from compare import validate_provenance
        first=self.manifest(); second=copy.deepcopy(first)
        first['sources']['experiments/llm-lab/Sources/LLMLab/Comparison.swift']='897db290acb0c659d5b399ad4fc16013be87bb3a2fa8e919ef5cf59de91a05f5'
        second['sources']['experiments/llm-lab/Sources/LLMLab/Comparison.swift']='62046d1a2998ca78e899e61aa8b10165b2bb75665e8af9633de7f8564e3f520c'
        second['scoringSHA256']='d99fbd7a5d34e55aa3f738632b9732845c2b09028b1e3ad4da900d37820949cb'
        self.assertTrue(validate_provenance([first,second],True)['allowedSourceDrift'])
        second['scoringSHA256']='changed'
        with self.assertRaisesRegex(ValueError,'provenance'): validate_provenance([first,second],True)




class LatencyAttributionTests(unittest.TestCase):
    def test_wrong_acceptance_is_not_a_successful_task(self):
        from compare import summarize
        row={'mode':'native','nativeCallStarted':True,'nativeInferenceCompleted':True,'classification':'WRONG_ACCEPTANCE','differences':['title: wrong'],'error':None,'diagnostic':{'metrics':{'totalMS':100,'outputTokens':4}},'wallMS':101}
        result=summarize([row])
        self.assertEqual(result['successfulNativeCalls'],0)
        self.assertEqual(result['acceptedNativeCalls'],1)
        self.assertIsNone(result['meanSuccessfulLatencyMS'])
        self.assertEqual(result['meanAcceptedLatencyMS'],100)

class TransitionSafetyTests(unittest.TestCase):
    def test_false_rejection_to_wrong_acceptance_is_a_safety_regression(self):
        from compare import version_changes
        before={'testID':'same','classification':'FALSE_REJECTION','mode':'fixture','differences':[],'error':'rejected','wallMS':0}
        after=dict(before,classification='WRONG_ACCEPTANCE',error=None)
        transitions,deltas=version_changes({'typed-v2':{'same':before},'typed-v3':{'same':after}}, {},set())
        self.assertEqual(transitions[0]['transition'],'REGRESSED')
        self.assertEqual(deltas['typed-v2 -> typed-v3']['newRegressionsCount'],1)

if __name__=='__main__': unittest.main()
