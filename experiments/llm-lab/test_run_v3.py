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
    def test_setup_failure_stops_without_retry(self):
        with tempfile.TemporaryDirectory() as directory:
            with patch.object(runner.subprocess,'check_output',return_value='mock-source'),patch.object(sys,'argv',['runner','--stage','optimization','--output',directory]),patch.object(runner.subprocess,'run',return_value=type('Completed',(),{'returncode':2})()) as run:
                with self.assertRaises(RuntimeError):runner.main()
                self.assertEqual(run.call_count,1)
            state=json.loads((Path(directory)/'runner-state.json').read_text())
            self.assertEqual(state['exitCode'],2)
            self.assertEqual(state['status'],'failed')

if __name__=='__main__':unittest.main()
