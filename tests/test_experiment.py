import unittest
from fractions import Fraction
from collatz_research.experiment import coefficient_contraction_probability


class ExperimentTests(unittest.TestCase):
    def test_exact_probabilities(self):
        self.assertEqual(coefficient_contraction_probability(1), Fraction(1, 2))
        self.assertEqual(coefficient_contraction_probability(2), Fraction(1, 2))
        self.assertEqual(coefficient_contraction_probability(3), Fraction(11, 16))


if __name__ == "__main__":
    unittest.main()
