import itertools
import unittest
from collatz_research.core import accelerated_step, affine_constant, affine_iterate, alternating_binary_suffix_length, collatz_step, exact_first_exponent_residue, first_exponents, pattern_occurs, pattern_residue_class, total_stopping_time, v2


class CoreTests(unittest.TestCase):
    def test_examples(self):
        self.assertEqual(collatz_step(7), 22)
        self.assertEqual(total_stopping_time(7), 16)
        self.assertEqual(total_stopping_time(27), 111)
        self.assertEqual(accelerated_step(7), (11, 1))
        self.assertEqual(v2(96), 5)

    def test_binary_suffix(self):
        for n in range(1, 20001, 2):
            self.assertEqual(alternating_binary_suffix_length(n), v2(3*n + 1))

    def test_exact_exponent_classes(self):
        expected = {1: (3, 4), 2: (1, 8), 3: (13, 16), 4: (5, 32), 5: (53, 64)}
        for k, pair in expected.items():
            self.assertEqual(exact_first_exponent_residue(k), pair)
            self.assertEqual(v2(3 * pair[0] + 1), k)

    def test_patterns_exhaustively(self):
        patterns = [p for r in range(1, 4) for p in itertools.product(range(1, 4), repeat=r)]
        for p in patterns:
            residue, modulus = pattern_residue_class(p)
            matches = [n for n in range(1, modulus, 2) if pattern_occurs(n, p)]
            self.assertEqual(matches, [residue])
            for q in range(4):
                n = residue + q * modulus
                self.assertEqual(first_exponents(n, len(p)), p)
                self.assertEqual(affine_iterate(n, p), _direct(n, len(p)))

    def test_affine_constant(self):
        self.assertEqual(affine_constant((1, 1, 1)), 19)
        self.assertEqual(affine_iterate(15, (1, 1, 1)), 53)


def _direct(n, count):
    for _ in range(count):
        n, _ = accelerated_step(n)
    return n


if __name__ == "__main__":
    unittest.main()
