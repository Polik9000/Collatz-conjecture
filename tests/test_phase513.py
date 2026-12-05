import runpy
import unittest
from pathlib import Path


subject = runpy.run_path(str(Path(__file__).resolve().parents[1]
                             / "results" / "phase5.13" / "verify.py"))


def remainder(word):
    odds = [i for i, bit in enumerate(word) if bit]
    return sum(2**i * 3**j for j, i in enumerate(reversed(odds)))


class WeightedCofactorTests(unittest.TestCase):
    def test_multi_prime_hits_and_crossing_weight(self):
        for modulus in (5, 25, 35, 77):
            n, d = subject["repeated_source"](modulus, 2)
            # Independent order by differences of integer powers.
            expected = next(j for j in range(1, modulus + 1)
                            if (9**j - 8**j) % modulus == 0)
            self.assertEqual(d, expected)
            word = (1, 1, 0) * (2 * d + 1)
            for a in (0, 3 * d, 6 * d):
                prefix = word[:a]
                numerator = 3**sum(prefix) * n + remainder(prefix)
                x, rem = divmod(numerator, 2**a)
                self.assertEqual((rem, x % modulus, x % 8), (0, 0, 3))
            values = subject["trace"](n, 6 * d)
            starts = subject["wave_starts"](values, 6 * d + 1)
            marks = (0, 3 * d, 6 * d)
            self.assertEqual(sum(starts[a] for a in marks), 6)
            self.assertEqual(sum(min(starts[a], len(values) - a) for a in marks), 5)

    def test_unequal_edges_in_cocycle(self):
        values = subject["trace"](27, 44)
        word = [x % 2 for x in values[:-1]]
        marks = [i for i in range(len(word) - 1)
                 if word[i:i + 2] == [1, 1] and (i == 0 or not word[i - 1])]
        self.assertGreaterEqual(len(marks), 4)
        start, end = marks[0], marks[-1]
        combined = sum(2**(i - start) * 3**sum(word[j:end]) * remainder(word[i:j])
                       for i, j in zip(marks, marks[1:]))
        self.assertEqual(combined, remainder(word[start:end]))
        self.assertEqual(combined, 2**(end - start) * values[end]
                         - 3**sum(word[start:end]) * values[start])

    def test_deepest_plus_one_retains_exact_depth(self):
        values = [155, 233, 350, 175, 263, 395, 593, 890]
        stride = subject["lift_stride"](values, [0, 3], (2, 5, 7))
        self.assertEqual(stride, 2**7 * 5**3 * 7**2)
        for a in (0, 3):
            odd_count = sum(x % 2 for x in values[:a])
            x = values[a] + 3**odd_count * (stride >> a)
            for power in (5, 25, 125, 7, 49):
                self.assertEqual(x % power, values[a] % power)
