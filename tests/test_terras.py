import json
import unittest
from pathlib import Path
from tempfile import TemporaryDirectory

from collatz_research.terras import compare_one, run, shortcut_step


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

    def test_streaming_scan_writes_csv_and_summary(self):
        with TemporaryDirectory() as temporary:
            output = Path(temporary)
            summary = run(100, 1_000_000, output)
            self.assertEqual(summary["tested_starting_values"], 99)
            self.assertEqual(summary["first_crossing_failed_to_descend_count"], 0)
            self.assertEqual(summary["coefficient_time_differed_from_first_descent_count"], 0)
            csv_path = output / "terras_first_crossing_2_to_100.csv"
            json_path = output / "terras_summary_2_to_100.json"
            self.assertTrue(csv_path.exists())
            self.assertEqual(len(csv_path.read_text(encoding="utf-8").splitlines()), 100)
            saved = json.loads(json_path.read_text(encoding="utf-8"))
            self.assertEqual(saved["tested_starting_values"], 99)


if __name__ == "__main__":
    unittest.main()
