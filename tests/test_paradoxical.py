import json
import unittest
from pathlib import Path
from tempfile import TemporaryDirectory

from collatz_research.paradoxical import (
    paradoxical_prefixes_for_start,
    run_scan,
    shortcut_step,
)


PUBLISHED_GROUP_COUNTS = {
    (8, 5): 5,
    (27, 17): 50,
    (46, 29): 231,
    (54, 34): 2,
    (65, 41): 244,
    (73, 46): 56,
    (92, 58): 5,
}


class ParadoxicalPrefixTests(unittest.TestCase):
    def test_shortcut_step(self):
        self.assertEqual(shortcut_step(7), 11)
        self.assertEqual(shortcut_step(8), 4)

    def test_small_published_example(self):
        records, _ = paradoxical_prefixes_for_start(7)
        self.assertIn((8, 8, 5), [
            (r["j"], r["endpoint"], r["odd_count_q"]) for r in records
        ])

    def test_reproduce_593_published_records(self):
        with TemporaryDirectory() as temporary:
            result = run_scan(5000, 100_000, Path(temporary))
            self.assertEqual(result["paradoxical_prefix_count"], 593)
            self.assertEqual(result["distinct_starting_values"], 550)
            self.assertEqual(result["smallest_starting_value"], 7)
            self.assertEqual(result["largest_starting_value"], 4614)
            self.assertEqual(result["maximum_paradoxical_prefix_length"], 92)

            actual = {
                (row["j"], row["q"]): row["count"]
                for row in result["groups_by_length_and_odd_count"]
            }
            self.assertEqual(actual, PUBLISHED_GROUP_COUNTS)

            saved = json.loads(
                (Path(temporary) / "paradoxical_summary_3_to_5000.json")
                .read_text(encoding="utf-8")
            )
            self.assertEqual(saved["paradoxical_prefix_count"], 593)


if __name__ == "__main__":
    unittest.main()
