"""Run-growth bounds for paradoxical Collatz sequences (Phase 3).

Proofs and labels are in ``docs/run-growth-bounds.md``; the report is
``docs/phase3-report.md``.  Conventions are those of ``parity_words``:

* ``T(x) = x/2`` (x even), ``(3x+1)/2`` (x odd); a paradoxical sequence is a
  pair ``(n, j)`` with ``n >= 3``, ``3^q < 2^j`` and ``T^j(n) >= n``.
* ``x_t = T^t(n)``, ``z_t = x_t + 1``; ``k`` is the number of maximal runs of
  ones of the parity word.

Every decision in this module is made with exact integers or with certified
rational enclosures (``Fraction`` lower/upper bounds).  Floats appear only in
values whose names end in ``_float``; they are descriptive.
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import json
import platform
import subprocess
import sys
import time
from fractions import Fraction
from pathlib import Path

from collatz_research.parity_words import (
    near_cycle_residue,
    odd_runs,
    parity_word_of,
    word_remainder,
)

# ---------------------------------------------------------------------------
# Word structure
# ---------------------------------------------------------------------------


def one_runs(word: str) -> list[tuple[int, int]]:
    """Maximal runs of ones as (start, length)."""
    return _runs(word, "1")


def zero_runs(word: str) -> list[tuple[int, int]]:
    """Maximal runs of zeros as (start, length)."""
    return _runs(word, "0")


def _runs(word: str, bit: str) -> list[tuple[int, int]]:
    out = []
    i, j = 0, len(word)
    while i < j:
        if word[i] == bit:
            k = i
            while k < j and word[k] == bit:
                k += 1
            out.append((i, k - i))
            i = k
        else:
            i += 1
    return out


def orbit(n: int, j: int) -> list[int]:
    """[x_0, ..., x_j] with x_t = T^t(n)."""
    xs = [n]
    for _ in range(j):
        n = (3 * n + 1) >> 1 if n & 1 else n >> 1
        xs.append(n)
    return xs


# ---------------------------------------------------------------------------
# Lemma P3.1 / PO-2: zero-run ends and the small time s
# ---------------------------------------------------------------------------


def zero_run_end_values(n: int, j: int) -> list[tuple[int, int]]:
    """(end time eps_r, x_{eps_r}) for every maximal zero-run of V_j(n)."""
    xs = orbit(n, j)
    word = "".join("1" if x & 1 else "0" for x in xs[:j])
    return [(u + c, xs[u + c]) for u, c in zero_runs(word)]


def small_time_bound(j: int, q: int, k: int) -> int:
    """X(j,q,k) = ceil((k+1) 2^j / D) - 1 (PO-2(c)); requires D > 0."""
    D = (1 << j) - 3**q
    if D <= 0:
        raise ValueError("requires 3^q < 2^j")
    return -(-(k + 1) * (1 << j) // D) - 1


# ---------------------------------------------------------------------------
# PO-3: exact integer chain bound
# ---------------------------------------------------------------------------


def B(Z: int) -> int:
    """floor(log2 Z) for Z >= 1."""
    if Z < 1:
        raise ValueError("Z must be positive")
    return Z.bit_length() - 1


def phi(Z: int) -> int:
    """phi(Z) = floor(3^B Z / 2^B) with B = floor(log2 Z)."""
    b = B(Z)
    return (3**b * Z) >> b


def chain(Z: int, r: int) -> tuple[list[int], list[int]]:
    """Return (Ones(Z, 0..r), Reach(Z, 0..r)) for the chain Z_{i+1} = phi(Z_i)."""
    ones, reach = [0], [Z]
    total = 0
    for _ in range(r):
        total += B(Z)
        Z = phi(Z)
        ones.append(total)
        reach.append(Z)
    return ones, reach


def chain_bound(Zs: int, k: int) -> tuple[int, int]:
    """(Q, start_bound) of PO-4 for z_s <= Zs and k runs.

    Q = max over k1 + k2 = k of Ones(Reach(Zs, k2), k1) + Ones(Zs, k2) bounds
    q; Reach(Zs, k) bounds n + 1.
    """
    ones_s, reach_s = chain(Zs, k)
    best = 0
    for k2 in range(k + 1):
        k1 = k - k2
        ones_0, _ = chain(reach_s[k2], k1)
        best = max(best, ones_0[k1] + ones_s[k2])
    return best, reach_s[k]


def max_dp(Z: int, r: int, _memo: dict | None = None) -> tuple[int, int]:
    """Exact maximization DP (Ones*, Reach*) used only to cross-check ``chain``.

    Ones*(Z, r) = max(0, max_{1<=b<=B(Z)} b + Ones*(3^b floor(Z/2^b), r-1)).
    """
    memo = {} if _memo is None else _memo
    key = (Z, r)
    if key in memo:
        return memo[key]
    best_ones, best_reach = 0, Z
    if r > 0:
        for b in range(1, B(Z) + 1):
            o, rc = max_dp(3**b * (Z >> b), r - 1, memo)
            best_ones = max(best_ones, b + o)
            best_reach = max(best_reach, rc)
    memo[key] = (best_ones, best_reach)
    return memo[key]


# ---------------------------------------------------------------------------
# Certified rational enclosures
# ---------------------------------------------------------------------------

_PREC = 160  # bits; enclosures are rounded outward to denominators 2^_PREC


def _down(x: Fraction) -> Fraction:
    return Fraction((x.numerator << _PREC) // x.denominator, 1 << _PREC)


def _up(x: Fraction) -> Fraction:
    return Fraction(-((-x.numerator << _PREC) // x.denominator), 1 << _PREC)


def ln_enclosure(x: Fraction) -> tuple[Fraction, Fraction]:
    """Certified (lo, hi) with lo <= ln(x) <= hi, for rational x >= 1.

    ln x = 2 sum_{m>=0} y^(2m+1)/(2m+1), y = (x-1)/(x+1) in [0, 1); the tail
    after M terms lies in [0, 2 y^(2M+1) / ((2M+1)(1 - y^2))].
    """
    x = Fraction(x)
    if x < 1:
        raise ValueError("x must be >= 1")
    if x == 1:
        return Fraction(0), Fraction(0)
    e = 0
    while x >= 2:  # reduce to [1, 2) using ln 2 (computed with y = 1/3)
        x /= 2
        e += 1
    lo2, hi2 = _ln_series(Fraction(2)) if e else (Fraction(0), Fraction(0))
    lo, hi = _ln_series(x)
    return _down(lo + e * lo2), _up(hi + e * hi2)


def _ln_series(x: Fraction) -> tuple[Fraction, Fraction]:
    """Enclosure of ln x for rational 1 <= x <= 2 (so 0 <= y <= 1/3).

    The powers y^(2m+1) are kept exact; each term is rounded down into the
    lower sum and up into the upper sum, and the exact tail bound is added to
    the upper sum.  Hence lo <= ln x <= hi rigorously.
    """
    if not 1 <= x <= 2:
        raise ValueError("x must lie in [1, 2]")
    y = (x - 1) / (x + 1)
    y2 = y * y
    s_lo = s_hi = Fraction(0)
    p = y
    m = 0
    eps = Fraction(1, 1 << (_PREC + 8))
    while True:
        term = p / (2 * m + 1)
        s_lo += _down(term)
        s_hi += _up(term)
        p *= y2
        m += 1
        tail = 2 * p / ((2 * m + 1) * (1 - y2))  # bounds 2 * sum_{i>=m} y^(2i+1)/(2i+1)
        if tail < eps:
            break
    return 2 * s_lo, 2 * s_hi + _up(tail)


LN2 = ln_enclosure(Fraction(2))
LN3 = ln_enclosure(Fraction(3))
THETA = (LN3[0] / LN2[1], LN3[1] / LN2[0])  # log2 3


def log2_upper(x: Fraction) -> Fraction:
    return _up(ln_enclosure(Fraction(x))[1] / LN2[0])


def G_upper(k: int) -> Fraction:
    """Upper bound for G_k = sum_{i<k} theta^i."""
    t = THETA[1]
    return _up(sum((t**i for i in range(k)), Fraction(0)))


def G_lower(k: int) -> Fraction:
    t = THETA[0]
    return _down(sum((t**i for i in range(k)), Fraction(0)))


def theta_integer_checks() -> list[dict]:
    """Integer certificates for convergents of log2 3 bracketing THETA."""
    out = []
    for a, b in [(1, 2), (2, 3), (5, 8), (12, 19), (41, 65), (53, 84), (306, 485),
                 (665, 1054), (15601, 24727)]:
        upper = 3**a < 2**b  # theta < b/a
        out.append({"a": a, "b": b, "theta_lt_b_over_a": upper,
                    "consistent_with_enclosure": (THETA[1] < Fraction(b, a)) if upper
                    else (THETA[0] > Fraction(b, a))})
    return out


# ---------------------------------------------------------------------------
# PO-5: certified Rhin threshold J(k)
# ---------------------------------------------------------------------------

RHIN = Fraction(133, 10)


def F_lower(j: int, k: int) -> Fraction:
    """Certified lower bound for
    F_k(j) = (j ln2 - (k+1))/ln3 - G_k (log2(k+2) + 13.3 log2 j)."""
    num = j * LN2[0] - (k + 1)
    if num < 0:
        return Fraction(-1)
    first = num / LN3[1]
    second = G_upper(k) * (log2_upper(Fraction(k + 2)) + RHIN * log2_upper(Fraction(j)))
    return first - second


def j_mono_upper(k: int) -> Fraction:
    """Upper bound for 13.3 theta G_k / ln 2 (F_k increasing beyond it)."""
    return RHIN * THETA[1] * G_upper(k) / LN2[0]


def certified_rhin_threshold(k: int) -> dict:
    """Smallest J >= ceil(j_mono) found with F_lower(J, k) > 0 (binary search).

    Certification: F_k(j) >= F_k(J) >= F_lower(J, k) > 0 for every j >= J,
    since F_k is increasing for j > j_mono.  So every paradoxical sequence with
    at most k runs has j < J.
    """
    jm = j_mono_upper(k)
    lo = max(2, -(-jm.numerator // jm.denominator))
    hi = lo
    while F_lower(hi, k) <= 0:
        hi *= 2
    if F_lower(lo, k) > 0:
        J = lo
    else:
        a, b = lo, hi  # F_lower(a) <= 0 < F_lower(b)
        while b - a > 1:
            mid = (a + b) // 2
            if F_lower(mid, k) > 0:
                b = mid
            else:
                a = mid
        J = b
    val = F_lower(J, k)
    assert val > 0 and J >= jm
    return {"k": k, "j_mono_upper": float(jm), "J": J, "F_lower_at_J_float": float(val)}


# ---------------------------------------------------------------------------
# PO-6: certified run lower bounds
# ---------------------------------------------------------------------------


def k_excluded_by_rhin(j: int, k: int) -> bool:
    """True if a paradoxical sequence of length j with exactly k runs is
    impossible by PO-2(a) + P3.2 + Rhin (certified)."""
    return F_lower(j, k) >= 0


def certified_min_runs(j: int, k_cap: int = 200) -> int:
    """Smallest k >= 1 not excluded by ``k_excluded_by_rhin``; all k below it
    are certified impossible for length j."""
    for k in range(1, k_cap + 1):
        if not k_excluded_by_rhin(j, k):
            return k
    return k_cap + 1


def asymptotic_constant() -> dict:
    """Certified C with k > log_theta j - log_theta log2 j - C for j >= 32.

    C = log_theta(28.6 ln3 / ((theta - 1) ln 2)); returns an upper bound.
    """
    inner_hi = Fraction(286, 10) * LN3[1] / ((THETA[0] - 1) * LN2[0])
    ln_inner_hi = ln_enclosure(_up(inner_hi))[1]
    ln_theta_lo = ln_enclosure(_down(THETA[0]))[0]
    C_hi = _up(ln_inner_hi / ln_theta_lo)
    # side conditions at j = 32 (both sides increasing beyond, see the proof):
    # (a) log_theta 32 + 1 <= 32 ln2 / 2 ; (b) log2(log_theta 32 + 2) <= 5
    ln_theta_lo2 = ln_theta_lo
    log_theta_32_hi = 5 * LN2[1] / ln_theta_lo2
    cond_a = log_theta_32_hi + 1 <= 16 * LN2[0]
    cond_b = log_theta_32_hi + 2 <= 32
    return {"C_upper": float(C_hi), "C_upper_exact": str(C_hi), "j1": 32,
            "side_condition_a": bool(cond_a), "side_condition_b": bool(cond_b)}


# ---------------------------------------------------------------------------
# PO-7: classification of paradoxical sequences with at most K runs
# ---------------------------------------------------------------------------


def exclude_cells(K: int, J: int, forced: tuple[tuple[int, int], ...] = ()) -> dict:
    """Test every cell (j, q) with 1 <= j < J, 3^q < 2^j, 3^(q+K+1) > 2^j.

    Returns counts and the list of surviving cells (q <= Q) plus forced cells.
    """
    survivors = []
    checked = 0
    q_max = 0
    p3 = 1  # 3^q_max
    for j in range(1, J):
        p2 = 1 << j
        while p3 * 3 < p2:
            p3 *= 3
            q_max += 1
        # q range: largest q with 3^q < 2^j is q_max; smallest with 3^(q+K+1) > 2^j
        pw = p3
        q = q_max
        while q >= 1 and pw * 3 ** (K + 1) > p2:
            D = p2 - pw
            Zs = -(-(K + 1) * p2 // D)
            Q, start = chain_bound(Zs, K)
            checked += 1
            if q <= Q:
                survivors.append({"j": j, "q": q, "X": Zs - 1, "Q": Q, "forced": False})
            q -= 1
            pw //= 3
    have = {(c["j"], c["q"]) for c in survivors}
    for j, q in forced:
        if (j, q) not in have:
            Zs = small_time_bound(j, q, K) + 1
            Q, _ = chain_bound(Zs, K)
            survivors.append({"j": j, "q": q, "X": Zs - 1, "Q": Q, "forced": True})
    return {"K": K, "J": J, "cells_checked": checked, "survivors": survivors}


def orbit_max(m: int, steps: int) -> int:
    best = m
    for _ in range(steps):
        m = (3 * m + 1) >> 1 if m & 1 else m >> 1
        if m > best:
            best = m
    return best


def scan_cells(cells: list[dict], K: int) -> tuple[list[dict], list[dict]]:
    """Exhaustive scan of every surviving cell.

    For a cell (j, q) every paradoxical (n, j) with at most K runs satisfies
    n <= N = max{T^l(m): 1 <= m <= X, 0 <= l <= j} (PO-7(iii)).  All starts
    3 <= n <= N are examined exactly.  Cells of the same j share one scan.
    Returns (found sequences, per-cell scan records).
    """
    by_j: dict[int, list[dict]] = {}
    for c in cells:
        by_j.setdefault(c["j"], []).append(c)
    found, records = [], []
    for j in sorted(by_j):
        group = by_j[j]
        Xmax = max(c["X"] for c in group)
        omax = [0] + [orbit_max(m, j) for m in range(1, Xmax + 1)]
        prefix = [0] * (Xmax + 1)
        for m in range(1, Xmax + 1):
            prefix[m] = max(prefix[m - 1], omax[m])
        for c in group:
            c["N"] = prefix[c["X"]] if c["X"] >= 1 else 0
        N = max(c["N"] for c in group)
        qset = {c["q"] for c in group}
        hits_any_q = []
        for n in range(3, N + 1):
            x, ones, runs, prev = n, 0, 0, 0
            for _ in range(j):
                if x & 1:
                    ones += 1
                    if not prev:
                        runs += 1
                    prev = 1
                    x = (3 * x + 1) >> 1
                else:
                    prev = 0
                    x >>= 1
            if x >= n and 3**ones < (1 << j) and runs <= K:
                hits_any_q.append((n, ones, runs, x))
        for n, ones, runs, end in hits_any_q:
            if ones not in qset or n > next(c["N"] for c in group if c["q"] == ones):
                raise AssertionError(f"proof violated: {(n, j, ones, runs)} outside surviving cells")
            found.append({"n": n, "j": j, "q": ones, "runs": runs, "endpoint": end,
                          "word": parity_word_of(n, j)})
        for c in group:
            records.append({"j": j, "q": c["q"], "X": c["X"], "Q": c["Q"], "N": c["N"],
                            "forced": c["forced"],
                            "found": sum(1 for h in hits_any_q if h[1] == c["q"])})
    return found, records


def classify_up_to_runs(K: int, forced=((92, 58),)) -> dict:
    thr = certified_rhin_threshold(K)
    ex = exclude_cells(K, thr["J"], tuple(forced))
    found, records = scan_cells(ex["survivors"], K)
    return {"threshold": thr, "cells_checked": ex["cells_checked"], "cells": records,
            "sequences": sorted(found, key=lambda r: (r["j"], r["n"]))}


# ---------------------------------------------------------------------------
# Per-sequence diagnostics (checks of PO-1, PO-2, PO-4 on concrete data)
# ---------------------------------------------------------------------------


def sequence_diagnostics(n: int, j: int) -> dict:
    word = parity_word_of(n, j)
    q = word.count("1")
    k = odd_runs(word)
    xs = orbit(n, j)
    ends = zero_run_end_values(n, j)
    # PO-1(b) per zero-run, exact rationals: sum_{t in run} 1/z_t < 1/x_end
    for u, c in zero_runs(word):
        s = sum(Fraction(1, xs[t] + 1) for t in range(u, u + c))
        assert s < Fraction(1, xs[u + c]), (n, j, u, c)
    X = small_time_bound(j, q, k)
    s_time, x_s = min(ends, key=lambda e: e[1])
    Q, start = chain_bound(X + 1, k)
    return {"n": n, "j": j, "q": q, "runs": k, "zero_runs": len(ends),
            "s": s_time, "x_s": x_s, "X": X, "Q": Q, "start_bound": start,
            "x_s_le_X": x_s <= X, "q_le_Q": q <= Q, "n_plus_1_le_start_bound": n + 1 <= start,
            "int_lambda_lt_k_plus_1": 3 ** (q + k + 1) > (1 << j)}


# ---------------------------------------------------------------------------
# Direction A identities (PO-8)
# ---------------------------------------------------------------------------


def rotation_covariance_holds(word: str) -> bool:
    """d(sigma v) == 3^{e0} * 2^{-1} * d(v) (mod D), D = 2^j - 3^q > 1."""
    j, q = len(word), word.count("1")
    D = (1 << j) - 3**q
    if D <= 1:
        return True
    d = near_cycle_residue(word)
    dr = near_cycle_residue(word[1:] + word[0])
    return dr == (3 ** int(word[0]) * d * pow(2, -1, D)) % D


def defect_decomposition_holds(n: int, j: int) -> bool:
    """T^i(n) = R(sigma^i v)/D - (d/D) 3^{q_i} 2^{j-i} for 0 <= i <= j."""
    word = parity_word_of(n, j)
    q = word.count("1")
    D = (1 << j) - 3**q
    xs = orbit(n, j)
    d = xs[-1] - n
    qi = 0  # number of ones among e_0..e_{i-1}
    for i in range(j + 1):
        rot = word[i:] + word[:i]
        rhs = Fraction(word_remainder(rot), D) - Fraction(d * 3**qi * 2 ** (j - i), D)
        if rhs != xs[i]:
            return False
        if i < j and word[i] == "1":
            qi += 1
    return True


# ---------------------------------------------------------------------------
# CLI
# ---------------------------------------------------------------------------


def _git_hash() -> str:
    try:
        return subprocess.check_output(["git", "rev-parse", "HEAD"], text=True).strip()
    except Exception:  # pragma: no cover
        return "unknown"


def _write_csv(path: Path, rows: list[dict]) -> None:
    with path.open("w", newline="", encoding="utf-8") as f:
        if not rows:
            return
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()), lineterminator="\n")
        w.writeheader()
        w.writerows(rows)


def _sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def run(max_runs: int, out_dir: Path, census: Path, min_runs_js: list[int]) -> dict:
    out_dir.mkdir(parents=True, exist_ok=True)
    began = time.perf_counter()
    manifest = {
        "command": "python -m collatz_research.run_bounds " + " ".join(sys.argv[1:]),
        "git_commit_at_run": _git_hash(),
        "python": platform.python_version(),
        "platform": platform.platform(),
        "parameters": {"max_runs": max_runs, "census": str(census),
                       "min_runs_js": min_runs_js, "enclosure_bits": _PREC},
        "files": {},
    }
    # C1: certified constants
    thresholds = [certified_rhin_threshold(k) for k in range(1, max_runs + 1)]
    _write_csv(out_dir / "rhin_thresholds.csv", thresholds)
    asym = asymptotic_constant()
    lower = [{"j": j, "certified_min_runs": certified_min_runs(j)} for j in min_runs_js]
    _write_csv(out_dir / "run_lower_bounds.csv", lower)
    constants = {
        "ln2_lo": str(LN2[0]), "ln2_hi": str(LN2[1]), "ln3_lo": str(LN3[0]),
        "ln3_hi": str(LN3[1]), "theta_lo_float": float(THETA[0]),
        "theta_hi_float": float(THETA[1]), "theta_integer_checks": theta_integer_checks(),
        "asymptotic": asym,
    }
    (out_dir / "certified_constants.json").write_text(json.dumps(constants, indent=2) + "\n",
                                                      encoding="utf-8")
    # C2 + C3: classification for each K' <= max_runs
    summary = []
    all_cells = []
    seqs = None
    for K in range(1, max_runs + 1):
        t0 = time.perf_counter()
        res = classify_up_to_runs(K)
        summary.append({"K": K, "J": res["threshold"]["J"],
                        "cells_checked": res["cells_checked"],
                        "surviving_cells": sum(1 for c in res["cells"] if not c["forced"]),
                        "max_surviving_j": max([c["j"] for c in res["cells"] if not c["forced"]],
                                               default=0),
                        "sequences_with_at_most_K_runs": len(res["sequences"]),
                        "seconds": round(time.perf_counter() - t0, 2)})
        for c in res["cells"]:
            all_cells.append({"K": K, **c})
        seqs = res["sequences"]
    _write_csv(out_dir / "classification_summary.csv", summary)
    _write_csv(out_dir / "surviving_cells.csv", all_cells)
    _write_csv(out_dir / f"paradoxical_at_most_{max_runs}_runs.csv", seqs)
    # (92,58) exhaustive scan at K = max_runs is part of the last classification;
    # C4/C5: diagnostics on every known sequence (census j <= 80 + scan at (92,58))
    known = []
    with census.open(encoding="utf-8") as f:
        for r in csv.DictReader(f):
            known.append((int(r["n"]), int(r["j"])))
    # A word of length 92 with 58 ones has at most min(58, 92-58+1) = 35 runs,
    # so the scan with k = 35 covers every word of the cell.
    k_all = min(58, 92 - 58 + 1)
    cell = [{"j": 92, "q": 58, "X": small_time_bound(92, 58, k_all), "Q": 0, "forced": True}]
    scan9258, rec9258 = scan_cells(cell, k_all)
    known += [(r["n"], r["j"]) for r in scan9258]
    diag = [sequence_diagnostics(n, j) for n, j in known]
    _write_csv(out_dir / "known_sequences_diagnostics.csv", diag)
    (out_dir / "scan_92_58.json").write_text(json.dumps({
        "note": "exhaustive exact scan of the cell (j,q)=(92,58) for ALL words "
                "(any word there has at most 35 runs); every paradoxical start of "
                "the cell satisfies n <= N by PO-7(iii)",
        "k_used": k_all, "X": rec9258[0]["X"], "N": rec9258[0]["N"],
        "sequences": scan9258}, indent=2) + "\n", encoding="utf-8")
    # census agreement for j <= 80
    census_small = {(n, j) for n, j in known if j <= 80}
    our_small = {(r["n"], r["j"]) for r in seqs if r["j"] <= 80}
    cen_k = {(n, j) for (n, j), d in zip(known, diag) if j <= 80 and d["runs"] <= max_runs}
    manifest["summary"] = {
        "classification": summary,
        "sequences_with_at_most_max_runs": [(r["n"], r["j"], r["runs"]) for r in seqs],
        "census_agreement_j_le_80": our_small == cen_k,
        "census_size_checked": len(census_small),
        "all_diagnostics_pass": all(d["x_s_le_X"] and d["q_le_Q"] and d["n_plus_1_le_start_bound"]
                                    and d["int_lambda_lt_k_plus_1"] for d in diag),
        "scan_92_58_count": len(scan9258),
        "scan_92_58_min_runs": min((r["runs"] for r in scan9258), default=None),
    }
    manifest["seconds_total"] = round(time.perf_counter() - began, 2)
    for p in sorted(out_dir.iterdir()):
        if p.name != "manifest.json" and p.suffix in {".csv", ".json"}:
            manifest["files"][p.name] = _sha256(p)
    (out_dir / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n",
                                           encoding="utf-8")
    return manifest


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--max-runs", type=int, default=6)
    parser.add_argument("--out-dir", type=Path, default=Path("results/phase3"))
    parser.add_argument("--census", type=Path,
                        default=Path("results/phase2/parity_word_pruned_J80.csv"))
    parser.add_argument("--min-runs-js", type=int, nargs="*",
                        default=[10**e for e in range(2, 13)])
    args = parser.parse_args()
    m = run(args.max_runs, args.out_dir, args.census, args.min_runs_js)
    print(json.dumps(m["summary"], indent=2))


if __name__ == "__main__":
    main()
