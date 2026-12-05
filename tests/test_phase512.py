import runpy
import unittest
from pathlib import Path


verify = runpy.run_path(str(Path(__file__).resolve().parents[1]
                            / "results" / "phase5.12" / "verify.py"))


class QuantitativeRecurrenceTests(unittest.TestCase):
    def test_strict_cofactor_range_and_relaxed_valuation(self):
        # 5*3+1 has depth 4 even when testing divisibility at depth 2.
        self.assertEqual(verify["check_cofactor_cell"](5, 2), 3)
        self.assertEqual(verify["check_cofactor_cell"](1, 8), 255)

    def test_deepest_class_does_not_replace_local_conditions(self):
        # 155 -> 175 over 110. Both have a 5, only the second has 25.
        matches = verify["source_matches"]
        self.assertTrue(matches(155, "11011", [0, 3], [1, 2], 5))
        self.assertFalse(matches(155, "11011", [0, 3], [2, 2], 5))
        self.assertFalse(matches(155, "11011", [3, 0], [2, 2], 5))
        self.assertTrue(matches(155, "11011", [0, 3], [0, 0], 5))
        self.assertFalse(matches(155 + 32, "11011", [0, 3], [1, 2], 5))

    def test_three_marks_on_same_source(self):
        self.assertEqual(verify["check_anchors"](27, 60), 2 * 3 * 3**3)

    def test_sparse_horizon_boundary(self):
        masses = verify["sparse_masses"]
        self.assertEqual(masses(112), (0, 0, 0))
        self.assertEqual(masses(113), (1, 2, 1))
        self.assertEqual(masses(114), (1, 2, 2))
        self.assertEqual(masses(225), (2, 4, 3))
