"""Exact finite search for paradoxical Collatz prefixes.

A prefix of length j from n>2 is paradoxical when:
    3**q < 2**j and T**j(n) >= n,
where q counts odd inputs among the first j shortcut steps.
The scan follows each starting value until it reaches 1, or fails explicitly
on a nontrivial repeated state / configured step cap.
"""
from __future__ import annotations

import argparse
import csv
import json
from collections import defaultdict
from pathlib import Path


def shortcut_step(n: int) -> int:
    if n < 1:
        raise ValueError("n must be a positive integer")
    return (3 * n + 1) // 2 if n & 1 else n // 2


def paradoxical_prefixes_for_start(
    start: int, max_steps: int = 1_000_000
) -> tuple[list[dict], int]:
    """Return all paradoxical prefixes on the computed orbit from start.

    The stopping state 1 is included as the endpoint of the final step, but
    no further iteration around the trivial (1, 2) cycle is performed.
    """
    if start <= 2:
        raise ValueError("paradoxical prefixes are defined here only for n > 2")
    if max_steps < 1:
        raise ValueError("max_steps must be positive")

    x = start
    odd_count = 0
    coefficient_numerator = 1
    coefficient_denominator = 1
    seen: set[int] = set()
    records: list[dict] = []

    for j in range(1, max_steps + 1):
        if x in seen:
            raise RuntimeError(
                f"nontrivial repeated state {x} on orbit starting at {start}"
            )
        seen.add(x)

        coefficient_denominator <<= 1
        odd_input = bool(x & 1)
        if odd_input:
            odd_count += 1
            coefficient_numerator *= 3
            x = (3 * x + 1) // 2
        else:
            x //= 2

        # Exact comparison: 3**q / 2**j < 1, no floating-point logs.
        if coefficient_numerator < coefficient_denominator and x >= start:
            remainder_numerator = (
                x * coefficient_denominator - coefficient_numerator * start
            )
            if remainder_numerator < 0:
                raise ArithmeticError("paradoxical remainder unexpectedly negative")
            records.append({
                "n": start,
                "j": j,
                "endpoint": x,
                "odd_count_q": odd_count,
                "coefficient_numerator": coefficient_numerator,
                "coefficient_denominator": coefficient_denominator,
                "remainder_numerator": remainder_numerator,
                "remainder_denominator": coefficient_denominator,
                "delta": x - start,
            })

        if x == 1:
            return records, j

    raise TimeoutError(
        f"orbit from {start} did not reach 1 within {max_steps} shortcut steps"
    )


def run_scan(max_n: int, max_steps: int, out_dir: Path) -> dict:
    """Scan all starts 3..max_n and write exact paradoxical-prefix records."""
    if max_n < 3:
        raise ValueError("max_n must be at least 3")
    if max_steps < 1:
        raise ValueError("max_steps must be positive")
    out_dir.mkdir(parents=True, exist_ok=True)

    csv_path = out_dir / f"paradoxical_prefixes_3_to_{max_n}.csv"
    fields = [
        "n", "j", "endpoint", "odd_count_q",
        "coefficient_numerator", "coefficient_denominator",
        "remainder_numerator", "remainder_denominator", "delta",
    ]
    total_records = 0
    distinct_starts: set[int] = set()
    maximum_j = 0
    maximum_start = 0
    group: dict[tuple[int, int], dict] = defaultdict(
        lambda: {
            "count": 0, "n_min": None, "n_max": None,
            "delta_min": None, "delta_max": None,
        }
    )
    total_orbit_steps = 0
    max_orbit_steps = 0

    with csv_path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fields)
        writer.writeheader()

        for start in range(3, max_n + 1):
            records, orbit_steps = paradoxical_prefixes_for_start(start, max_steps)
            total_orbit_steps += orbit_steps
            max_orbit_steps = max(max_orbit_steps, orbit_steps)

            for row in records:
                writer.writerow(row)
                total_records += 1
                distinct_starts.add(start)
                maximum_j = max(maximum_j, row["j"])
                maximum_start = max(maximum_start, start)

                key = (row["j"], row["odd_count_q"])
                stats = group[key]
                stats["count"] += 1
                stats["n_min"] = (
                    start if stats["n_min"] is None else min(stats["n_min"], start)
                )
                stats["n_max"] = (
                    start if stats["n_max"] is None else max(stats["n_max"], start)
                )
                stats["delta_min"] = (
                    row["delta"] if stats["delta_min"] is None
                    else min(stats["delta_min"], row["delta"])
                )
                stats["delta_max"] = (
                    row["delta"] if stats["delta_max"] is None
                    else max(stats["delta_max"], row["delta"])
                )

    grouped = [
        {"j": j, "q": q, **values}
        for (j, q), values in sorted(group.items())
    ]
    summary = {
        "starting_values_inclusive": [3, max_n],
        "starting_values_scanned": max_n - 2,
        "max_steps_per_orbit": max_steps,
        "paradoxical_prefix_count": total_records,
        "distinct_starting_values": len(distinct_starts),
        "smallest_starting_value": min(distinct_starts) if distinct_starts else None,
        "largest_starting_value": max(distinct_starts) if distinct_starts else None,
        "maximum_paradoxical_prefix_length": maximum_j,
        "total_shortcut_steps_computed": total_orbit_steps,
        "maximum_single_orbit_length_to_1": max_orbit_steps,
        "groups_by_length_and_odd_count": grouped,
        "interpretation": (
            "Finite scan only. A hypothetical infinite Collatz stopping-time "
            "trajectory would force infinitely many paradoxical prefixes, but "
            "this finite enumeration does not prove that none exist above max_n."
        ),
        "csv": csv_path.name,
    }
    (out_dir / f"paradoxical_summary_3_to_{max_n}.json").write_text(
        json.dumps(summary, indent=2) + "\n", encoding="utf-8"
    )
    report = [
        f"PARADOXICAL PREFIX SCAN: 3 <= n <= {max_n:,}",
        f"Starting values scanned: {max_n - 2:,}",
        f"Paradoxical prefixes found: {total_records}",
        f"Distinct starting values: {len(distinct_starts)}",
        f"Starting-value range among records: "
        f"{summary['smallest_starting_value']}..{summary['largest_starting_value']}",
        f"Maximum prefix length: {maximum_j}",
        f"Total shortcut steps computed: {total_orbit_steps:,}",
        f"Maximum one-orbit length to 1: {max_orbit_steps}",
        "",
        "By (j, q):",
    ]
    for row in grouped:
        report.append(
            f"  ({row['j']}, {row['q']}): {row['count']} records, "
            f"starts {row['n_min']}..{row['n_max']}, "
            f"delta {row['delta_min']}..{row['delta_max']}"
        )
    report += [
        "",
        "Finite scan only; no universal conclusion follows.",
        "The Collatz implication from finiteness of paradoxical prefixes is",
        "a theorem of Rozier and Terracol (Discrete Mathematics, 2026).",
    ]
    (out_dir / f"paradoxical_report_3_to_{max_n}.txt").write_text(
        "\n".join(report) + "\n", encoding="utf-8"
    )
    return summary


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-n", type=int, default=100_000)
    parser.add_argument("--max-steps", type=int, default=1_000_000)
    parser.add_argument("--out-dir", type=Path, default=Path("results/paradoxical"))
    args = parser.parse_args()
    summary = run_scan(args.max_n, args.max_steps, args.out_dir)
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
