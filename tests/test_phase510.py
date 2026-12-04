import runpy
import unittest
from pathlib import Path


verifier = runpy.run_path(str(Path(__file__).resolve().parents[1]
                              / 'results' / 'phase5.10' / 'verify.py'))


class RepeatedWaveTests(unittest.TestCase):
    def test_return_and_exceptional_primes(self):
        # At k=4, 5 divides c. At k=3, 11 divides D.
        for k in (3, 4):
            verifier['check_returns'](k, 11, 1, (5, 7, 11))

    def test_clipping_and_alignment(self):
        trace = verifier['trace']
        verifier['check_clocks'](trace(31, 6), {0})
        # A leading even input shifts a five-input wave to offset one.
        verifier['check_clocks'](trace(62, 7), {1})
        verifier['check_clocks'](trace(124, 8), {2})
        verifier['check_clocks'](trace(1, 12), set())
        # The second odd input certifying this clipped wave is the output.
        verifier['check_clocks'](trace(124, 3), {2})

    def test_single_cell_and_empty_pool(self):
        self.assertEqual(verifier['canonical_source'](2, 1), 3)
        self.assertEqual(verifier['canonical_source'](5, 1), 31)
        verifier['check_threshold'](2, 8, ())


if __name__ == '__main__':
    unittest.main()
