"""Finite-range comparison for Terras's coefficient stopping time conjecture."""
from __future__ import annotations

import argparse
import csv
import json
from pathlib import Path
from statistics import mean, median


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


def run(max_n: int, max_steps: int, out_dir: Path) -> dict:
    if max_n < 2:
        raise ValueError("max_n must be at least 2")
    out_dir.mkdir(parents=True, exist_ok=True)
    results = [compare_one(n, max_steps) for n in range(2, max_n + 1)]
    times = [r["coefficient_time"] for r in results]
    max_time = max(times)
    longest = [r["n"] for r in results if r["coefficient_time"] == max_time]
    max_runs = max(r["odd_runs_at_coefficient_time"] for r in results)
    most_runs = [r["n"] for r in results if r["odd_runs_at_coefficient_time"] == max_runs]
    failures = [r for r in results if not r["descent_at_first_crossing"]]
    unequal = [r for r in results if not r["times_equal"]]

    csv_path = out_dir / f"terras_first_crossing_2_to_{max_n}.csv"
    with csv_path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=list(results[0]))
        writer.writeheader()
        writer.writerows(results)

    summary = {
        "range_inclusive": [2, max_n],
        "tested_starting_values": len(results),
        "max_steps_per_orbit": max_steps,
        "first_crossing_failed_to_descend_count": len(failures),
        "coefficient_time_differed_from_first_descent_count": len(unequal),
        "mean_coefficient_time": mean(times),
        "median_coefficient_time": median(times),
        "maximum_coefficient_time": max_time,
        "starting_values_with_maximum_time": longest,
        "maximum_odd_runs_at_first_crossing": max_runs,
        "starting_values_with_maximum_odd_runs": most_runs,
        "maximum_odd_inputs_at_first_crossing": max(
            r["odd_inputs_at_coefficient_time"] for r in results
        ),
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
        f"Tested starts: {len(results):,}",
        f"First coefficient crossing failed to descend: {len(failures)}",
        f"Coefficient time differed from first descent: {len(unequal)}",
        f"Mean coefficient time: {mean(times):.6f}",
        f"Median coefficient time: {median(times):.6f}",
        f"Maximum coefficient time: {max_time} (starts: {longest})",
        f"Maximum odd runs at crossing: {max_runs} (starts: {most_runs})",
        f"Maximum odd inputs at crossing: {summary['maximum_odd_inputs_at_first_crossing']}",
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
