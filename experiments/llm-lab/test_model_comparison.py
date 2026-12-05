import importlib.util
from pathlib import Path
import unittest

class ModelComparisonTests(unittest.TestCase):
    def test_identical_context_oracle_deduplicates_but_conflicts_survive(self):
        import model_comparison as m
        a={'text':'existing-source-placeholder','now':'context','expected':{'outcome':'rejection','errorCodes':['a','b']},'id':'one','fixture':'x','category':'c'}
        b={**a,'id':'two','category':'other','fixture':'y'}
        self.assertEqual(m.case_key(a),m.case_key(b))
        self.assertEqual(m.case_key(a),m.case_key({**b,'expected':{'outcome':'rejection','errorCodes':['b','a'],'draft':None}}))
        self.assertNotEqual(m.case_key(a),m.case_key({**b,'now':'another context'}))
        self.assertNotEqual(m.case_key(a),m.case_key({**b,'expected':{'outcome':'draft'}}))
    def test_reserve_accounts_for_download_budget(self):
        import model_comparison as m
        self.assertFalse(m.disk_safe(4*1024**3))
        self.assertTrue(m.disk_safe(5*1024**3))
