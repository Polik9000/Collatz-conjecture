"""Phase 2 experiments: parity words, remainders and paradoxical sequences.

Reproducible driver writing CSV/JSON files under ``results/phase2``.  Every
comparison between powers of 2 and 3 is done with exact integers.  Floats
appear only in clearly labelled descriptive columns (``*_float``) and in
timings; no decision depends on them.

Run::

    python -m collatz_research.investigation_c --max-length 64 --out-dir results/phase2
"""
from __future__ import annotations

import argparse
import csv
import json
import platform
import subprocess
import sys
import time
from collections import Counter, defaultdict
from decimal import Decimal, ROUND_CEILING, getcontext
from fractions import Fraction
from math import comb
from pathlib import Path

from . import parity_words as pw
from . import remainder_stats as rs


# ---------------------------------------------------------------------------
# Milestone 1 constants (directed rounding with 60-digit Decimal logarithms)
# ---------------------------------------------------------------------------

def exponent_constants(digits: int = 60) -> dict:
    """Constants of the start bound, rounded *upwards* to 6 decimals.

    kappa = log2(5.12/3) / log2(3); case (ii) exponent is
    (1 - kappa) j + (1 + kappa).  lam = log2(3/2)/log2(3) is the case (i)
    slope.  Rounding direction is explicit (ROUND_CEILING on the quantities
    that appear as upper bounds).
    """
    getcontext().prec = digits
    ln2, ln3 = Decimal(2).ln(), Decimal(3).ln()
    kappa = (Decimal("5.12") / 3).ln() / ln3
    lam = (Decimal(3) / 2).ln() / ln3
    q6 = Decimal("0.000001")
    return {
        "kappa_exact_60_digits": str(kappa),
        "lambda_exact_60_digits": str(lam),
        "case_i_slope_upper": str(lam.quantize(q6, rounding=ROUND_CEILING)),
        "case_ii_slope_upper": str((1 - kappa).quantize(q6, rounding=ROUND_CEILING)),
        "case_ii_offset_upper": str((1 + kappa).quantize(q6, rounding=ROUND_CEILING)),
        "log2_3_60_digits": str(ln3 / ln2),
    }


def start_bound_table(j_max: int) -> list[dict]:
    """Per admissible (j, q): Bmax, case, and exact checks of the bounds.

    case 'i'  : 3^q < 2^(j-1); claim n <= Bmax < 2 (3/2)^q
                 exact check: Bmax * 2^q < 2 * 3^q.
    case 'ii' : 2^(j-1) <= 3^q < 2^j; for q > 12 claim
                 Bmax < 2^(j+1) (3/5.12)^q, exact check:
                 Bmax * 512^q < 2^(j+1) * 3^q * 100^q.
    All rows also check Bmax < 2^j.
    """
    rows = []
    for j in range(1, j_max + 1):
        for q in range(1, j + 1):
            if 3**q >= (1 << j):
                break
            b = pw.max_start_bound(j, q)
            case = "i" if 3**q < (1 << (j - 1)) else "ii"
            if case == "i":
                ok_case = b * 2**q < 2 * 3**q
            elif q > 12:
                ok_case = b * 512**q < (1 << (j + 1)) * 3**q * 100**q
            else:
                ok_case = None  # finite exceptions handled by enumeration
            rows.append({
                "j": j, "q": q, "case": case, "Bmax": b,
                "Bmax_bits": b.bit_length(),
                "Bmax_lt_2pow_j": b < (1 << j),
                "case_bound_holds": ok_case,
            })
    return rows


# ---------------------------------------------------------------------------
# Orbit-minimum / harmonic-mean data for found sequences
# ---------------------------------------------------------------------------

def min_odd_term(n: int, j: int) -> int:
    x, best = n, None
    for _ in range(j):
        if x & 1:
            best = x if best is None or x < best else best
            x = (3 * x + 1) >> 1
        else:
            x >>= 1
    return best


def max_min_odd_term(j: int, q: int) -> int:
    """Largest odd ``m >= 1`` with ``2^j m^q <= (3m+1)^q`` (0 if none).

    By R--T Cor. 4.3 (with m <= harmonic mean) the smallest odd term of a
    paradoxical sequence of type (j, q) is at most this value.  The left
    minus right side is eventually positive and the condition is monotone in
    m ((1+1/(3m))^q decreases), so a linear/doubling search is exact.
    """
    def ok(m):
        return (1 << j) * m**q <= (3 * m + 1) ** q
    if not ok(1):
        return 0
    hi = 1
    while ok(hi):
        hi *= 2
    lo = hi // 2  # ok(lo) true, ok(hi) false
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if ok(mid):
            lo = mid
        else:
            hi = mid
    return lo if lo & 1 else lo - 1


# ---------------------------------------------------------------------------
# Joint (n0, R) structure, exhaustive for small j
# ---------------------------------------------------------------------------

def joint_structure(j: int) -> list[dict]:
    """Per q with 3^q < 2^j, exact counts over all words of length j.

    * words: C(j,q)
    * R_ge_3D: words with R >= 3 (2^j - 3^q), the necessary condition for a
      paradoxical start n >= 3 (an order ideal in the R--T partial order
      because E is antitone, Lemma 2.3)
    * n0_le_bound: words with n0 <= R / D (includes n0 in {1, 2})
    * paradoxical: words with 3 <= n0 and D n0 <= R
    * heuristic_expectation_float: sum_v R/(2^j D) (independence heuristic)
    * n0 statistics among the top-1% of R and overall (descriptive floats)
    """
    two_j = 1 << j
    per_q = defaultdict(list)
    for word, q, R, n0, m0 in pw.iter_word_records(j):
        if 3**q < two_j:
            per_q[q].append((R, n0))
    rows = []
    for q in sorted(per_q):
        d = two_j - 3**q
        data = per_q[q]
        ge = sum(1 for R, _ in data if R >= 3 * d)
        le = sum(1 for R, n0 in data if d * n0 <= R)
        par = sum(1 for R, n0 in data if n0 >= 3 and d * n0 <= R)
        data_sorted = sorted(data, key=lambda x: -x[0])
        top = data_sorted[: max(1, len(data) // 100)]
        rows.append({
            "j": j, "q": q, "words": len(data), "R_ge_3D": ge,
            "n0_le_bound": le, "paradoxical": par,
            "heuristic_expectation_float": float(rs.independence_expectation(j, q)),
            "mean_n0_over_2j_all_float": sum(n0 for _, n0 in data) / len(data) / two_j,
            "mean_n0_over_2j_top1pct_R_float": sum(n0 for _, n0 in top) / len(top) / two_j,
        })
    return rows


# ---------------------------------------------------------------------------
# Driver
# ---------------------------------------------------------------------------

def _write_csv(path: Path, rows: list[dict]) -> None:
    if not rows:
        path.write_text("", encoding="utf-8")
        return
    with path.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        w.writeheader()
        w.writerows(rows)


def _git_hash() -> str:
    try:
        return subprocess.check_output(["git", "rev-parse", "HEAD"], text=True).strip()
    except Exception:  # pragma: no cover
        return "unknown"


def run(max_length: int, out_dir: Path, exhaustive_max: int = 20,
        joint_max: int = 20, bound_j_max: int = 400, q_check_max: int = 3000) -> dict:
    out_dir.mkdir(parents=True, exist_ok=True)
    manifest = {
        "command": " ".join(sys.argv),
        "git_commit_at_run": _git_hash(),
        "python": platform.python_version(),
        "platform": platform.platform(),
        "parameters": {
            "max_length": max_length, "exhaustive_max": exhaustive_max,
            "joint_max": joint_max, "bound_j_max": bound_j_max,
            "q_check_max": q_check_max,
        },
        "files": {},
    }
    t0 = time.perf_counter()

    # 1. Milestone 1: n < 2^j ------------------------------------------------
    m1 = pw.verify_start_below_power_of_two(q_check_max)
    b1 = pw.verify_lemma_b1(13, q_check_max)
    table = start_bound_table(bound_j_max)
    assert all(r["Bmax_lt_2pow_j"] for r in table)
    case_failures = [r for r in table if r["case_bound_holds"] is False]
    assert not case_failures, case_failures
    exceptions = [r for r in table if r["case_bound_holds"] is None]
    milestone = {
        "statement": "every paradoxical (n,j), n>2, satisfies n <= Bmax(j,q) < 2^j",
        "exact_check_j_min_q_1_to": q_check_max,
        "small_q_table": m1["small_q_table"],
        "lemma_b1_exact_check": b1,
        "start_bound_table_j_max": bound_j_max,
        "case_ii_small_q_rows_handled_by_enumeration": [(r["j"], r["q"], r["Bmax"]) for r in exceptions],
        "constants": exponent_constants(),
    }
    (out_dir / "milestone1_start_bound.json").write_text(json.dumps(milestone, indent=2) + "\n")
    _write_csv(out_dir / f"start_bound_by_jq_j{bound_j_max}.csv", table)
    manifest["files"]["milestone1_start_bound.json"] = "PROVEN statement + exact finite checks"
    manifest["files"][f"start_bound_by_jq_j{bound_j_max}.csv"] = "exact Bmax table"

    # 2. Enumeration: exhaustive vs pruned vs direct ---------------------------
    bench = []
    for J in range(4, exhaustive_max + 1, 2):
        s = time.perf_counter(); ex, se = pw.exhaustive_search(J); te = time.perf_counter() - s
        s = time.perf_counter(); pr, sp = pw.pruned_search(J); tp = time.perf_counter() - s
        s = time.perf_counter(); di = pw.direct_scan_up_to_length(J); td = time.perf_counter() - s
        a = sorted(x[:4] for x in ex); b = sorted(x[:4] for x in pr)
        assert a == b == di, f"enumerators disagree at J={J}"
        bench.append({"J": J, "sequences": len(a), "exhaustive_nodes": se["explored_nodes_total"],
                      "exhaustive_seconds": round(te, 3), "pruned_explored": sp["explored_nodes_total"],
                      "pruned_eliminated": sp["eliminated_nodes_total"], "pruned_seconds": round(tp, 3),
                      "direct_starts": pw.global_start_bound(J), "direct_seconds": round(td, 3),
                      "methods_agree": True})
    pruned_rows = []
    final = None
    for J in sorted(set(list(range(24, max_length + 1, 4)) + [max_length])):
        s = time.perf_counter(); pr, sp = pw.pruned_search(J); tp = time.perf_counter() - s
        s = time.perf_counter(); _, sh = pw.pruned_search(J, harmonic=True) if J <= 50 else (None, None); th = time.perf_counter() - s
        groups = Counter((x[1], x[2]) for x in pr)
        pruned_rows.append({
            "J": J, "sequences": len(pr),
            "groups": ";".join(f"({a},{b}):{c}" for (a, b), c in sorted(groups.items())),
            "explored": sp["explored_nodes_total"], "eliminated": sp["eliminated_nodes_total"],
            "full_tree_nodes": sp["full_tree_nodes"], "global_start_bound_N_J": pw.global_start_bound(J),
            "seconds": round(tp, 3),
            "harmonic_explored": sh["explored_nodes_total"] if sh else "",
            "harmonic_extra_eliminated": sh["eliminated_only_by_harmonic_rule"] if sh else "",
        })
        if J == max_length:
            final = (pr, sp)
    _write_csv(out_dir / f"enumeration_benchmark_exhaustive_J{exhaustive_max}.csv", bench)
    _write_csv(out_dir / f"enumeration_benchmark_pruned_J{max_length}.csv", pruned_rows)
    manifest["files"][f"enumeration_benchmark_exhaustive_J{exhaustive_max}.csv"] = \
        "COMPUTATIONALLY VERIFIED agreement of three methods"
    manifest["files"][f"enumeration_benchmark_pruned_J{max_length}.csv"] = "node counts and timings"

    # 3. Complete list of paradoxical sequences with j <= max_length ----------
    pr, sp = final
    seq_rows = []
    for n, j, q, endpoint, word in pr:
        m = min_odd_term(n, j)
        mb = max_min_odd_term(j, q)
        assert m is not None and 3 <= m <= mb
        assert (1 << j) * m**q <= (3 * m + 1) ** q
        assert pw.parity_word_of(n, j) == word and pw.canonical_residue(word) == n
        seq_rows.append({"n": n, "j": j, "q": q, "endpoint": endpoint,
                         "delta": endpoint - n, "R": pw.word_remainder(word),
                         "n0_equals_n": True, "min_odd_term": m,
                         "max_min_odd_term_bound": mb, "word": word})
    _write_csv(out_dir / f"paradoxical_sequences_complete_J{max_length}.csv", seq_rows)
    (out_dir / f"pruned_search_stats_J{max_length}.json").write_text(json.dumps(sp, indent=2) + "\n")
    manifest["files"][f"paradoxical_sequences_complete_J{max_length}.csv"] = \
        f"COMPUTATIONALLY VERIFIED complete list for 1 <= j <= {max_length}, all n"

    # 4. Heuristic vs actual per j ------------------------------------------
    actual = Counter(r["j"] for r in seq_rows)
    heur = []
    cumulative = Fraction(0)
    for j in range(1, max_length + 1):
        h = sum((rs.independence_expectation(j, q) for q in range(1, j + 1) if 3**q < (1 << j)),
                Fraction(0))
        cumulative += h
        heur.append({"j": j, "independence_heuristic_float": float(h),
                     "cumulative_heuristic_float": float(cumulative),
                     "actual_paradoxical_n_ge_3": actual.get(j, 0)})
    _write_csv(out_dir / f"heuristic_vs_actual_J{max_length}.csv", heur)
    manifest["files"][f"heuristic_vs_actual_J{max_length}.csv"] = "HEURISTIC (shown to fail)"

    # 5. Joint (n0, R) structure, exhaustive -----------------------------------
    joint = []
    for j in range(2, joint_max + 1):
        joint.extend(joint_structure(j))
    _write_csv(out_dir / f"joint_n0_R_j{joint_max}.csv", joint)
    manifest["files"][f"joint_n0_R_j{joint_max}.csv"] = "COMPUTATIONALLY VERIFIED exact counts"

    # 6. Conditional moments (secondary track) ------------------------------
    mom = []
    for j in range(1, 31):
        M = rs.moment_sums_R(j, 2)
        for q in range(j + 1):
            c = comb(j, q)
            mean = Fraction(M[1][q], c << j)
            var = Fraction(M[2][q], c << (2 * j)) - mean**2
            assert M[1][q] == rs.conditional_sum_R(j, q)
            mom.append({"j": j, "q": q, "words": c, "sum_R": M[1][q], "sum_R2": M[2][q],
                        "mean_E": f"{mean.numerator}/{mean.denominator}",
                        "mean_E_float": float(mean), "var_E_float": float(var),
                        "contracting": 3**q < (1 << j)})
    _write_csv(out_dir / "remainder_moments_j30.csv", mom)
    tails = []
    for j in range(2, 21):
        thresholds = []
        qs = [q for q in range(1, j + 1) if 3**q < (1 << j)]
        for q in qs:
            x = Fraction(3 * ((1 << j) - 3**q), 1 << j)  # E >= 3(1 - 3^q/2^j)
            thresholds.append((q, x))
        counts = rs.exact_tail_counts(j, [x for _, x in thresholds])
        for i, (q, x) in enumerate(thresholds):
            tails.append({"j": j, "q": q, "threshold_E": f"{x.numerator}/{x.denominator}",
                          "words": comb(j, q), "exact_count_E_ge_threshold": counts[q][i],
                          "markov_k1_bound_float": float(rs.markov_count_bound(j, q, x, 1)),
                          "markov_k2_bound_float": float(rs.markov_count_bound(j, q, x, 2))})
    _write_csv(out_dir / "tail_counts_paradox_threshold_j20.csv", tails)
    manifest["files"]["remainder_moments_j30.csv"] = "PROVEN closed forms, exact sums"
    manifest["files"]["tail_counts_paradox_threshold_j20.csv"] = "exact counts vs moment bounds"

    manifest["seconds_total"] = round(time.perf_counter() - t0, 2)
    manifest["summary"] = {
        "paradoxical_sequences_with_j_le_max_length": len(seq_rows),
        "groups": {f"({a},{b})": c for (a, b), c in sorted(Counter((r['j'], r['q']) for r in seq_rows).items())},
        "max_start": max((r["n"] for r in seq_rows), default=None),
        "all_starts_below_2_pow_j": all(r["n"] < (1 << r["j"]) for r in seq_rows),
        "pruned_explored_nodes": sp["explored_nodes_total"],
        "pruned_eliminated_nodes": sp["eliminated_nodes_total"],
    }
    (out_dir / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
    return manifest


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--max-length", type=int, default=64)
    parser.add_argument("--exhaustive-max", type=int, default=20)
    parser.add_argument("--joint-max", type=int, default=20)
    parser.add_argument("--bound-j-max", type=int, default=400)
    parser.add_argument("--q-check-max", type=int, default=3000)
    parser.add_argument("--out-dir", type=Path, default=Path("results/phase2"))
    args = parser.parse_args()
    manifest = run(args.max_length, args.out_dir, args.exhaustive_max, args.joint_max,
                   args.bound_j_max, args.q_check_max)
    print(json.dumps(manifest["summary"], indent=2))


if __name__ == "__main__":
    main()
