import unittest
from fractions import Fraction

from collatz_research.paradoxical_bounds import (
    coefficient_from_parity_word,
    parity_word_of_start,
    remainder_from_parity_word,
    theorem_2_4_bounds,
    verify_remainder_bounds,
)


class ParadoxicalRemainderBoundsTests(unittest.TestCase):
    def test_published_example_7(self):
        word = parity_word_of_start(7, 8)
        self.assertEqual(word, "11101000")
        self.assertEqual(coefficient_from_parity_word(word), Fraction(243, 256))
        self.assertEqual(remainder_from_parity_word(word), Fraction(347, 256))
        self.assertEqual(
            7 * coefficient_from_parity_word(word) + remainder_from_parity_word(word),
            8,
        )

    def test_theorem_2_4_extremal_words(self):
        word = "00111"
        remainder = remainder_from_parity_word(word)
        lower, upper = theorem_2_4_bounds(word)
        self.assertEqual(remainder, upper)

        word = "11100"
        remainder = remainder_from_parity_word(word)
        lower, upper = theorem_2_4_bounds(word)
        self.assertEqual(remainder, lower)

    def test_adjacent_01_to_10_decreases_remainder(self):
        for prefix in ("", "0", "1", "001", "1101"):
            for suffix in ("", "0", "1", "101", "0011"):
                left = remainder_from_parity_word(prefix + "01" + suffix)
                right = remainder_from_parity_word(prefix + "10" + suffix)
                self.assertGreater(left, right)

    def test_all_parity_words_are_realized_by_residues(self):
        for length in range(1, 9):
            words = {
                parity_word_of_start(n, length)
                for n in range(1, 2**length + 1)
            }
            self.assertEqual(len(words), 2**length)

    def test_exhaustive_rational_bounds(self):
        result = verify_remainder_bounds(12)
        self.assertEqual(result["words_checked"], 8191)

    def test_invalid_word(self):
        with self.assertRaises(ValueError):
            remainder_from_parity_word("0102")


if __name__ == "__main__":
    unittest.main()
