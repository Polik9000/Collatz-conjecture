import runpy
import unittest
from pathlib import Path


verify = runpy.run_path(str(Path(__file__).resolve().parents[1]
                            / 'results' / 'phase5.11' / 'verify.py'))


class VaryingJunctionTests(unittest.TestCase):
    def test_loss_retention_and_singleton(self):
        for start, lengths, target in [(55, [3, 2], 47), (155, [2, 1], 175),
                                       (31, [5, 1, 1, 1], 91)]:
            x = start
            for length in lengths:
                actual, x = verify['check_run'](x)
                self.assertEqual(actual, length)
            self.assertEqual(x, target)
            self.assertEqual(x % 4, 3)

    def test_prime_three_inside_and_outside_pool(self):
        for pool in [(), (2,), (3, 5), (5, 7)]:
            verify['check_trace'](3**7 * 5, 24, pool)

    def test_equal_values_and_equal_depth_cancellation(self):
        verify['check_pair'](5, 0, 5, (5,), 5)
        verify['check_pair'](5, 0, 7, (), 2)
        verify['check_pair'](25, 0, 100, (5,), 5)

    def test_long_odd_and_even_runs(self):
        self.assertEqual(verify['check_run'](2**87 - 1), (87, 3**87 - 1))
        self.assertEqual(verify['check_run'](7 * 2**100), (100, 7))
