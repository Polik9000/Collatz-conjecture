import unittest
from collatz_research.terras import compare_one, shortcut_step


class TerrasComparisonTests(unittest.TestCase):
    def test_shortcut_map(self):
        self.assertEqual(shortcut_step(7), 11)
        self.assertEqual(shortcut_step(8), 4)

    def test_known_examples(self):
        self.assertEqual(compare_one(2)["coefficient_time"], 1)
        self.assertEqual(compare_one(3)["coefficient_time"], 4)
        self.assertEqual(compare_one(5)["coefficient_time"], 2)
        self.assertEqual(compare_one(7)["coefficient_time"], 7)

    def test_first_crossing_descends_for_small_sample(self):
        for n in range(2, 5001):
            result = compare_one(n)
            self.assertTrue(result["descent_at_first_crossing"], result)
            self.assertEqual(result["coefficient_time"], result["first_descent_time"], result)


if __name__ == "__main__":
    unittest.main()
