"""Finite-range comparison for Terras's coefficient stopping time conjecture."""
from __future__ import annotations

import argparse
import csv
import json
from collections import Counter
from pathlib import Path


def shortcut_step(n: int) -> int:
    """T(n)=n/2 for even n, (3n+1)/2 for odd n."""
    if n < 1:
        raise ValueError("n must be a positive integer")
    return n // 2 if n % 2 == 0 else (3 * n + 1) // 2


def compare_one(n: int, max_steps: int = 10_000_000) -> dict:
    """Compute coefficient crossing and first descent for one n >= 2."""
    if n < 2:
        raise ValueError("starting value must be at least 2")
    if max_steps < 1:
        raise ValueError("max_steps must be positive")

    x = n
    odd_count = 0
    odd_runs = 0
    in_odd_run = False
    coefficient_time = None
    descent_time = None
    value_at_crossing = None
    odd_count_at_crossing = None
    runs_at_crossing = None
    coefficient_numerator = 1
    coefficient_denominator = 1

    for k in range(1, max_steps + 1):
        # The denominator is 2**k after every shortcut step, regardless
        # of whether this step's input is odd or even.
        coefficient_denominator <<= 1
        odd_input = bool(x & 1)
        if odd_input:
            odd_count += 1
            coefficient_numerator *= 3
            if not in_odd_run:
                odd_runs += 1
            in_odd_run = True
            x = (3 * x + 1) // 2
        else:
            in_odd_run = False
            x //= 2

        if coefficient_time is None and coefficient_numerator < coefficient_denominator:
            coefficient_time = k
            value_at_crossing = x
            odd_count_at_crossing = odd_count
            runs_at_crossing = odd_runs

        if descent_time is None and x < n:
            descent_time = k

        if coefficient_time is not None and descent_time is not None:
            break

    if coefficient_time is None:
        raise TimeoutError(f"n={n}: coefficient crossing not observed within {max_steps} steps")
    if descent_time is None:
        raise TimeoutError(f"n={n}: descent not observed within {max_steps} steps")

    return {
        "n": n,
        "coefficient_time": coefficient_time,
        "first_descent_time": descent_time,
        "value_at_coefficient_time": value_at_crossing,
        "odd_inputs_at_coefficient_time": odd_count_at_crossing,
        "odd_runs_at_coefficient_time": runs_at_crossing,
        "descent_at_first_crossing": value_at_crossing < n,
        "times_equal": coefficient_time == descent_time,
    }


def _median_from_counts(frequencies: Counter[int], count: int) -> float:
    """Compute the median without retaining all individual stopping times."""
    if count < 1:
        raise ValueError("cannot compute a median of an empty sample")
    positions = ((count - 1) // 2, count // 2)
    selected = []
    offset = 0
    for value, frequency in sorted(frequencies.items()):
        for position in positions:
            if offset <= position < offset + frequency:
                selected.append(value)
        offset += frequency
    return sum(selected) / 2


def run(max_n: int, max_steps: int, out_dir: Path) -> dict:
    """Run an inclusive scan and stream its per-integer rows to CSV."""
    if max_n < 2:
        raise ValueError("max_n must be at least 2")
    if max_steps < 1:
        raise ValueError("max_steps must be positive")

    out_dir.mkdir(parents=True, exist_ok=True)
    csv_path = out_dir / f"terras_first_crossing_2_to_{max_n}.csv"
    fields = [
        "n", "coefficient_time", "first_descent_time",
        "value_at_coefficient_time", "odd_inputs_at_coefficient_time",
        "odd_runs_at_coefficient_time", "descent_at_first_crossing", "times_equal",
    ]
    frequencies: Counter[int] = Counter()
    count = 0
    total_time = 0
    failures = 0
    unequal = 0
    max_time = -1
    max_time_starts = []
    max_runs = -1
    max_run_starts = []
    max_odd_inputs = 0

    with csv_path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fields)
        writer.writeheader()
        for n in range(2, max_n + 1):
            row = compare_one(n, max_steps)
            writer.writerow(row)
            count += 1
            tau = row["coefficient_time"]
            frequencies[tau] += 1
            total_time += tau
            failures += not row["descent_at_first_crossing"]
            unequal += not row["times_equal"]
            if tau > max_time:
                max_time = tau
                max_time_starts = [n]
            elif tau == max_time:
                max_time_starts.append(n)
            runs = row["odd_runs_at_coefficient_time"]
            if runs > max_runs:
                max_runs = runs
                max_run_starts = [n]
            elif runs == max_runs:
                max_run_starts.append(n)
            max_odd_inputs = max(max_odd_inputs, row["odd_inputs_at_coefficient_time"])

    summary = {
        "range_inclusive": [2, max_n],
        "tested_starting_values": count,
        "max_steps_per_orbit": max_steps,
        "first_crossing_failed_to_descend_count": failures,
        "coefficient_time_differed_from_first_descent_count": unequal,
        "mean_coefficient_time": total_time / count,
        "median_coefficient_time": _median_from_counts(frequencies, count),
        "maximum_coefficient_time": max_time,
        "starting_values_with_maximum_time": max_time_starts,
        "maximum_odd_runs_at_first_crossing": max_runs,
        "starting_values_with_maximum_odd_runs": max_run_starts,
        "maximum_odd_inputs_at_first_crossing": max_odd_inputs,
        "coefficient_definition": "3^d_k / 2^k, with d_k the number of odd inputs in the first k shortcut steps",
        "interpretation": (
            "Finite verification only. The results do not prove Terras's coefficient "
            "stopping time conjecture or the Collatz conjecture."
        ),
        "csv": csv_path.name,
    }
    (out_dir / f"terras_summary_2_to_{max_n}.json").write_text(
        json.dumps(summary, indent=2) + "\n", encoding="utf-8"
    )
    report = [
        f"TERRAS COEFFICIENT STOPPING-TIME CHECK: 2 <= n <= {max_n:,}",
        f"Tested starts: {count:,}",
        f"First coefficient crossing failed to descend: {failures}",
        f"Coefficient time differed from first descent: {unequal}",
        f"Mean coefficient stopping time: {summary['mean_coefficient_time']:.12f}",
        f"Median coefficient stopping time: {summary['median_coefficient_time']}",
        f"Maximum coefficient stopping time: {max_time} (starts: {max_time_starts})",
        f"Maximum odd runs at first crossing: {max_runs} (starts: {max_run_starts})",
        f"Maximum odd inputs at first crossing: {max_odd_inputs}",
        "",
        summary["interpretation"],
    ]
    (out_dir / f"terras_report_2_to_{max_n}.txt").write_text(
        "\n".join(report) + "\n", encoding="utf-8"
    )
    return summary


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-n", type=int, default=100_000)
    parser.add_argument("--max-steps", type=int, default=10_000_000)
    parser.add_argument("--out-dir", type=Path, default=Path("results/terras"))
    args = parser.parse_args()
    summary = run(args.max_n, args.max_steps, args.out_dir)
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
