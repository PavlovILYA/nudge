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

if __name__=='__main__': unittest.main()
