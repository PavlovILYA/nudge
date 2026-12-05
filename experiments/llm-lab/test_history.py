import json
from pathlib import Path
import tempfile
import unittest
from history import append_history

class HistoryTests(unittest.TestCase):
    def test_append_is_immutable_and_retains_unknowns(self):
        with tempfile.TemporaryDirectory() as temporary:
            root=Path(temporary); run=root/'run'; run.mkdir()
            row={'contract':'typed-v2','runID':'run-1','classification':'PASS','mode':'native','nativeInferenceCompleted':True,'differences':[], 'diagnostic':{'metrics':{'totalMS':10,'outputTokens':3}},'wallMS':11}
            saved=run/'results.jsonl'; saved.write_text(json.dumps(row)+'\n')
            entries=append_history([saved],root/'index',experiment_id='v2',git_sha='abc',hypothesis='test',conclusion='measured',suite='smoke')
            entry=entries[0]; self.assertEqual(entry['summary']['nativeCalls'],1)
            self.assertIsNone(entry['build']['sourceCommit'])
            self.assertEqual(entry['summary']['meanOutputTokens'],3)
            immutable=list((root/'index/entries').glob('*.json'))[0]; original=immutable.read_bytes()
            with self.assertRaisesRegex(ValueError,'Duplicate'):
                append_history([saved],root/'index',experiment_id='v2',git_sha='abc',hypothesis='changed',conclusion='changed',suite='smoke')
            self.assertEqual(immutable.read_bytes(),original)
    def test_missing_run_id_requires_explicit_metadata(self):
        with tempfile.TemporaryDirectory() as temporary:
            root=Path(temporary); saved=root/'results.jsonl'; saved.write_text('{"contract":"flat-0.6.0.6"}\n')
            with self.assertRaisesRegex(ValueError,'runID'):
                append_history([saved],root/'index',experiment_id='v1',git_sha='abc',hypothesis='x',conclusion='x',suite='smoke')

    def test_legacy_config_derivation_has_separate_provenance(self):
        from compare import LEGACY_BUILD, LEGACY_RUNTIME, FIXED_CONFIG
        with tempfile.TemporaryDirectory() as temporary:
            root=Path(temporary); saved=root/'results.jsonl'
            saved.write_text(json.dumps({'contract':'typed-v2','runID':'legacy','mode':'fixture','classification':'PASS','differences':[]})+'\n')
            (root/'build-info.json').write_text(json.dumps({'sources':{'experiments/llm-lab/build.py':LEGACY_BUILD,'Nudge/LlamaRuntime.swift':LEGACY_RUNTIME}}))
            entry=append_history([saved],root/'index',experiment_id='v2',git_sha='abc',hypothesis='x',conclusion='x',suite='smoke')[0]
            self.assertIsNone(entry['build']['inferenceConfig'])
            self.assertEqual(entry['effectiveInferenceConfig'],FIXED_CONFIG)
            self.assertIn('derived',entry['inferenceConfigProvenance'])

    def test_same_run_can_have_separate_contracts_and_missing_pins_remain_null(self):
        with tempfile.TemporaryDirectory() as temporary:
            root=Path(temporary); saved=root/'results.jsonl'
            row={'testID':'same','contract':'typed-v2','runID':'shared','mode':'fixture','classification':'PASS','differences':[]}
            saved.write_text(json.dumps(row)+'\n')
            first=append_history([saved],root/'index',experiment_id='v2',git_sha='abc',hypothesis='x',conclusion='x',suite='smoke')[0]
            self.assertEqual(first['pins']['modelSHA256'],[None])
            row['contract']='spans-v2'; saved.write_text(json.dumps(row)+'\n')
            append_history([saved],root/'index',experiment_id='v2',git_sha='abc',hypothesis='x',conclusion='x',suite='smoke')
            self.assertEqual(len(list((root/'index/entries').glob('*.json'))),2)

    def test_request_strings_are_hashed_and_json_index_materialized(self):
        import hashlib
        with tempfile.TemporaryDirectory() as temporary:
            root=Path(temporary); run=root/'run'; run.mkdir()
            row={'testID':'same','contract':'typed-v3','runID':'2026-12-03T00-00-00Z-a','classification':'PASS','mode':'fixture','differences':[]}
            saved=run/'results.jsonl'; saved.write_text(json.dumps(row)+'\n')
            requests=run/'Requests'; requests.mkdir()
            (requests/'same.json').write_text(json.dumps({'system':'prompt','user':'input','grammar':'root ::= "ok"'}))
            entry=append_history([saved],root/'index',experiment_id='v3',git_sha='fixed',hypothesis='x',conclusion='x',suite='smoke')[0]
            self.assertEqual(entry['promptHashes'],[hashlib.sha256(b'prompt').hexdigest()])
            self.assertEqual(entry['date'],'2026-12-03')
            self.assertTrue((root/'index/history.json').exists())
