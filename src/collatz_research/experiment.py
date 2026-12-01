"""Reproducible finite-range experiments for the Collatz/Syracuse map."""
from __future__ import annotations
import argparse, csv, json, math, platform
from collections import Counter
from fractions import Fraction
from pathlib import Path
from statistics import mean, median
from .core import accelerated_step, first_exponents


def coefficient_contraction_probability(r: int) -> Fraction:
    """Exact 2-adic Haar-model probability that 2**A > 3**r."""
    if r < 1:
        raise ValueError("r must be positive")
    threshold = r
    while (1 << threshold) <= 3 ** r:
        threshold += 1
    noncontract = sum(
        (Fraction(math.comb(A - 1, r - 1), 1 << A) for A in range(r, threshold)),
        Fraction(0, 1),
    )
    return 1 - noncontract


def iterate_accelerated(n: int, count: int) -> tuple[int, int]:
    if n < 1 or n % 2 == 0 or count < 0:
        raise ValueError("n must be positive odd and count non-negative")
    total_a = 0
    for _ in range(count):
        n, a = accelerated_step(n)
        total_a += a
    return n, total_a


def run_experiment(max_n: int, max_r: int, pattern_length: int, out_dir: Path,
                   max_path_steps: int = 10_000_000) -> dict:
    if min(max_n, max_r, pattern_length, max_path_steps) < 1:
        raise ValueError("all parameters must be positive")
    out_dir.mkdir(parents=True, exist_ok=True)
    stopping = {1: 0}
    for start in range(2, max_n + 1):
        if start in stopping:
            continue
        x, path, seen = start, [], set()
        while x not in stopping:
            if len(path) >= max_path_steps:
                raise TimeoutError(f"trajectory from {start} exceeded path cap")
            if x in seen:
                raise RuntimeError(f"non-1 cycle detected from {start} at {x}")
            seen.add(x)
            path.append(x)
            x = x // 2 if x % 2 == 0 else 3 * x + 1
        steps = stopping[x]
        for value in reversed(path):
            steps += 1
            stopping[value] = steps

    odd_starts = range(1, max_n + 1, 2)
    n_odd = len(odd_starts)
    counts = Counter(first_exponents(n, pattern_length) for n in odd_starts)
    pattern_path = out_dir / f"exponent_patterns_first_{pattern_length}_max_{max_n}.csv"
    with pattern_path.open("w", newline="", encoding="utf-8") as f:
        fields = ["pattern", "sum_A", "observed_count", "observed_fraction",
                  "2adic_probability", "expected_count_in_range", "observed_over_expected"]
        w = csv.DictWriter(f, fieldnames=fields)
        w.writeheader()
        for p, count in sorted(counts.items(), key=lambda item: (sum(item[0]), item[0])):
            probability = Fraction(1, 1 << sum(p))
            expected = n_odd * float(probability)
            w.writerow({
                "pattern": ",".join(map(str, p)), "sum_A": sum(p),
                "observed_count": count, "observed_fraction": f"{count/n_odd:.12g}",
                "2adic_probability": f"{float(probability):.12g}",
                "expected_count_in_range": f"{expected:.6f}",
                "observed_over_expected": f"{count/expected:.6f}" if expected else "",
            })

    descent = []
    for r in range(1, max_r + 1):
        coefficient_count = actual_count = total_a = 0
        for n in odd_starts:
            xr, A = iterate_accelerated(n, r)
            total_a += A
            coefficient_count += (1 << A) > 3 ** r
            actual_count += xr < n
        descent.append({
            "accelerated_steps_r": r,
            "observed_coefficient_contracting_fraction": coefficient_count / n_odd,
            "2adic_model_coefficient_contracting_probability": float(coefficient_contraction_probability(r)),
            "observed_actual_descent_fraction": actual_count / n_odd,
            "mean_A": total_a / n_odd,
            "mean_A_per_step": total_a / (n_odd * r),
        })
    descent_path = out_dir / f"descent_by_block_length_max_{max_n}.csv"
    with descent_path.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(descent[0]))
        w.writeheader()
        w.writerows(descent)

    times = [stopping[n] for n in range(1, max_n + 1)]
    max_start = max(range(1, max_n + 1), key=lambda n: stopping[n])
    summary = {
        "project": "Collatz binary and accelerated-map exploration",
        "max_starting_value_inclusive": max_n,
        "positive_integer_starts_tested": max_n,
        "odd_starting_values_tested": n_odd,
        "maximum_total_stopping_time": {
            "starting_value": max_start, "steps_to_first_1": stopping[max_start]},
        "mean_total_stopping_time": mean(times),
        "median_total_stopping_time": median(times),
        "max_path_steps_per_start": max_path_steps,
        "accelerated_block_lengths_tested": max_r,
        "exponent_prefix_length": pattern_length,
        "descent_summary": descent,
        "interpretation": [
            "All stopping-time results are finite checks over the specified interval.",
            "2-adic probabilities describe Haar-random odd 2-adic inputs, not every positive integer orbit.",
            "Coefficient contraction is not the same as actual descent; the affine additive term matters.",
        ],
        "environment": {"python": platform.python_version(), "platform": platform.platform()},
    }
    (out_dir / f"summary_max_{max_n}.json").write_text(json.dumps(summary, indent=2) + "\n")
    lines = [
        f"COLLATZ EXPERIMENT: starting values 1..{max_n:,}",
        "Finite computations only; this report is not a proof of the conjecture.",
        f"Positive starting values checked: {max_n:,}",
        f"Odd starting values used for residue-prefix experiment: {n_odd:,}",
        f"Largest total stopping time: T({max_start}) = {stopping[max_start]}",
        f"Mean stopping time: {mean(times):.6f}",
        f"Median stopping time: {median(times):.6f}", "",
        "r, observed coefficient contraction, 2-adic model probability, actual descent, mean A/r",
    ]
    for row in descent:
        lines.append(", ".join(str(row[k]) for k in (
            "accelerated_steps_r", "observed_coefficient_contracting_fraction",
            "2adic_model_coefficient_contracting_probability",
            "observed_actual_descent_fraction", "mean_A_per_step")))
    lines += ["", "Finite sample only; no universal conclusion follows.",
              pattern_path.name, descent_path.name, f"summary_max_{max_n}.json"]
    (out_dir / f"report_max_{max_n}.txt").write_text("\n".join(lines) + "\n")
    return summary


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-n", type=int, default=100_000)
    parser.add_argument("--max-r", type=int, default=15)
    parser.add_argument("--pattern-length", type=int, default=3)
    parser.add_argument("--max-path-steps", type=int, default=10_000_000)
    parser.add_argument("--out-dir", type=Path, default=Path("results/generated"))
    args = parser.parse_args()
    result = run_experiment(args.max_n, args.max_r, args.pattern_length,
                            args.out_dir, args.max_path_steps)
    print(f"Checked n=1..{args.max_n:,}; max T(n)={result['maximum_total_stopping_time']}")
    print(f"Results written to: {args.out_dir.resolve()}")


if __name__ == "__main__":
    main()
