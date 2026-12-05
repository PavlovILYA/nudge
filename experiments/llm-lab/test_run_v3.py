"""Runner bookkeeping only: mocked subprocesses never load a model."""
import importlib.util
import json
from pathlib import Path
import sys
import tempfile
import unittest
from unittest.mock import patch

spec=importlib.util.spec_from_file_location('serial_runner',Path(__file__).with_name('run-v3.py'))
runner=importlib.util.module_from_spec(spec);spec.loader.exec_module(runner)

class RunnerTests(unittest.TestCase):
    def test_quality_failures_continue_serially_and_persist_exit(self):
        calls=[]
        def fake(command,**kwargs):
            calls.append(command[command.index('--contract')+1])
            out=Path(command[command.index('--output')+1])/'mock-run';out.mkdir(parents=True)
            (out/'results.jsonl').write_text('{}\n'*10)
            return type('Completed',(),{'returncode':1})()
        with tempfile.TemporaryDirectory() as directory:
            with patch.object(runner.subprocess,'check_output',return_value='mock-source'),patch.object(sys,'argv',['runner','--stage','optimization','--output',directory]),patch.object(runner.subprocess,'run',fake):
                self.assertEqual(runner.main(),1)
            state=json.loads((Path(directory)/'runner-state.json').read_text())
            self.assertEqual(state['exitCode'],1)
            self.assertEqual(state['status'],'finished')
            self.assertGreater(state['pid'],0)
        self.assertEqual(calls,['flat-opt','typed','spans'])
    def test_full_regression_runs_all_three_then_separate_extras(self):
        calls=[]
        def fake(command,**kwargs):
            if 'grammar-check' in command: return type('Completed',(),{'returncode':0})()
            dataset=command[command.index('--dataset')+1]
            self.assertNotIn('heldout-next',dataset)
            count=67 if 'full-regression-67' in dataset else 2
            calls.append((command[command.index('--contract')+1],count))
            out=Path(command[command.index('--output')+1])/'mock-run';out.mkdir(parents=True)
            (out/'results.jsonl').write_text('{}\n'*count)
            return type('Completed',(),{'returncode':0})()
        with tempfile.TemporaryDirectory() as directory:
            with patch.object(runner.subprocess,'check_output',return_value='mock-source'),patch.object(sys,'argv',['runner','--stage','full-regression','--output',directory]),patch.object(runner.subprocess,'run',fake):
                self.assertEqual(runner.main(),0)
        self.assertEqual(calls,[(c,n) for n in [67,2] for c in ['flat-opt','typed','spans']])
    def test_full_preflight_failure_stops_before_any_native_attempt(self):
        with tempfile.TemporaryDirectory() as directory:
            with patch.object(runner.subprocess,'check_output',return_value='mock-source'),patch.object(sys,'argv',['runner','--stage','full-regression','--output',directory]),patch.object(runner.subprocess,'run',return_value=type('Completed',(),{'returncode':2})()) as run:
                with self.assertRaises(RuntimeError):runner.main()
                self.assertEqual(run.call_count,1)
                self.assertIn('grammar-check',run.call_args[0][0])
            self.assertEqual(json.loads((Path(directory)/'runner-state.json').read_text())['exitCode'],2)
    def test_chat_protocol_runs400_deterministic_then1200_real_slots(self):
        calls=[]
        def fake(command,**kwargs):
            if 'grammar-check' in command:return type('Completed',(),{'returncode':0})()
            fast='fast-path' in command
            name='deterministic' if fast else command[command.index('--contract')+1]
            calls.append(name)
            out=Path(command[command.index('--output')+1])/'mock-run';out.mkdir(parents=True)
            row={'nativeCallStarted':not fast,'nativeInferenceCompleted':not fast}
            (out/'results.jsonl').write_text((json.dumps(row)+'\n')*400)
            return type('Completed',(),{'returncode':0})()
        import heldout_summary
        with tempfile.TemporaryDirectory() as directory:
            with patch.object(runner,'verify_chat_freeze'),patch.object(runner.subprocess,'check_output',return_value='mock-source'),patch.object(sys,'argv',['runner','--stage','chat-heldout-400','--output',directory]),patch.object(runner.subprocess,'run',fake),patch.object(heldout_summary,'analyze',return_value={'actualNativeCalls':1200,'actualCompletedGenerations':1200}):
                self.assertEqual(runner.main(),0)
        self.assertEqual(calls,['deterministic','spans','typed','flat-opt'])
    def test_existing_state_is_never_overwritten_on_relaunch(self):
        with tempfile.TemporaryDirectory() as directory:
            state=Path(directory)/'runner-state.json';state.write_text('{"status":"finished","exitCode":1}')
            previous=state.read_bytes()
            with patch.object(runner.subprocess,'check_output',return_value='mock-source'),patch.object(sys,'argv',['runner','--stage','optimization','--output',directory]),patch.object(runner.subprocess,'run') as run:
                with self.assertRaises(ValueError):runner.main()
                run.assert_not_called()
            self.assertEqual(state.read_bytes(),previous)
    def test_setup_failure_stops_without_retry(self):
        with tempfile.TemporaryDirectory() as directory:
            with patch.object(runner.subprocess,'check_output',return_value='mock-source'),patch.object(sys,'argv',['runner','--stage','optimization','--output',directory]),patch.object(runner.subprocess,'run',return_value=type('Completed',(),{'returncode':2})()) as run:
                with self.assertRaises(RuntimeError):runner.main()
                self.assertEqual(run.call_count,1)
            state=json.loads((Path(directory)/'runner-state.json').read_text())
            self.assertEqual(state['exitCode'],2)
            self.assertEqual(state['status'],'failed')

if __name__=='__main__':unittest.main()
