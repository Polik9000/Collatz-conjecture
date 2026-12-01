"""Exact parity-word enumeration of paradoxical Collatz sequences.

This module works with *parity words* instead of starting integers.  It does
not assume that Collatz orbits converge.

Conventions (identical to Rozier--Terracol, arXiv:2502.00948):

* ``T(n) = n/2`` for even ``n`` and ``(3n+1)/2`` for odd ``n``.
* A parity word ``v = e_0 e_1 ... e_{j-1}`` is written as a string of ``'0'``
  and ``'1'`` with ``e_0`` (the parity of the start ``n``) first.
* ``q`` is the number of ones.  ``R`` is defined by ``R_0 = 0`` and
  ``R_{t+1} = R_t`` (``e_t = 0``) or ``R_{t+1} = 3 R_t + 2^t`` (``e_t = 1``).
  For every ``n`` whose first ``j`` parities are ``v``::

        2^j * T^j(n) = 3^q * n + R(v).

* The integers realizing ``v`` form one residue class modulo ``2^j``.  Its
  canonical representative ``n0`` lies in ``[1, 2^j]`` and solves
  ``3^q n0 + R == 0 (mod 2^j)``.
* A *paradoxical sequence* is a pair ``(n, j)`` with ``n > 2``,
  ``3^q < 2^j`` and ``T^j(n) >= n``.  For such a pair
  ``(2^j - 3^q) n <= R``.

Complexity.  The exhaustive enumerator visits every word of every length up
to ``J``: ``2^(J+1) - 1`` nodes, i.e. exponential in ``J``.  The pruned
enumerator uses only the proven-safe rule documented in
``docs/parity-word-enumerator.md`` and reports explored and eliminated nodes.
It remains exponential in ``J``: for ``J >= 44`` the measured node count is
below ``N_J = max Bmax(j, q)``, and ``N_J = 2^(0.369 J + O(log J))``.
"""
from __future__ import annotations

import argparse
import csv
import json
import time
from fractions import Fraction
from pathlib import Path
from typing import Iterator

__all__ = [
    "validate_word",
    "word_remainder",
    "word_ones",
    "canonical_residue",
    "word_record",
    "parity_word_of",
    "iterate_shortcut",
    "max_start_bound",
    "min_contracting_length",
    "start_bound_holds",
    "verify_start_below_power_of_two",
    "verify_lemma_b1",
    "iter_word_records",
    "paradoxical_sequences_up_to_length",
    "pruned_search",
    "exhaustive_search",
    "direct_scan_up_to_length",
    "global_start_bound",
    "near_cycle_residue",
    "paradox_by_residue_criterion",
    "odd_runs",
]


# ---------------------------------------------------------------------------
# Single words
# ---------------------------------------------------------------------------

def validate_word(word: str) -> str:
    if not isinstance(word, str) or any(bit not in "01" for bit in word):
        raise ValueError("parity word must be a string of '0' and '1'")
    return word


def word_ones(word: str) -> int:
    return validate_word(word).count("1")


def word_remainder(word: str) -> int:
    """Return the integer remainder ``R(v)`` (``R = 2^j * E_j``)."""
    validate_word(word)
    r = 0
    for t, bit in enumerate(word):
        if bit == "1":
            r = 3 * r + (1 << t)
    return r


def canonical_residue(word: str) -> int:
    """Return ``n0`` in ``[1, 2^j]`` realizing ``word`` (modular inverse)."""
    validate_word(word)
    j = len(word)
    modulus = 1 << j
    q = word.count("1")
    r = word_remainder(word)
    if modulus == 1:
        return 1
    n0 = (-r * pow(3**q, -1, modulus)) % modulus
    return n0 if n0 else modulus


def iterate_shortcut(n: int, steps: int) -> int:
    if n < 0 or steps < 0:
        raise ValueError("n and steps must be nonnegative")
    for _ in range(steps):
        n = (3 * n + 1) >> 1 if n & 1 else n >> 1
    return n


def parity_word_of(n: int, length: int) -> str:
    if n < 1 or length < 0:
        raise ValueError("n must be positive and length nonnegative")
    bits = []
    for _ in range(length):
        bits.append("1" if n & 1 else "0")
        n = (3 * n + 1) >> 1 if n & 1 else n >> 1
    return "".join(bits)


def _admissible_starts(r: int, modulus: int, q: int, j: int, R: int) -> list[int]:
    """All n >= 3, n == r (mod modulus), with (2^j - 3^q) n <= R."""
    d = (1 << j) - 3**q
    if d <= 0:
        return []
    limit = R // d
    n = r % modulus
    if n < 3:
        n += modulus * (-(-(3 - n) // modulus))
    out = []
    while n <= limit:
        out.append(n)
        n += modulus
    return out


def word_record(word: str) -> dict:
    """Exact data of one parity word.

    Keys: ``word, j, q, R, n0, m0`` (``m0 = T^j(n0)``),
    ``coefficient_numerator`` (``3^q``), ``coefficient_denominator``
    (``2^j``), ``contracting`` (``3^q < 2^j``), ``max_allowed_n``
    (``floor(R/(2^j-3^q))`` or ``None``), ``admissible_starts`` and
    ``endpoints`` (``T^j`` of each admissible start).
    """
    validate_word(word)
    j = len(word)
    q = word.count("1")
    R = word_remainder(word)
    modulus = 1 << j
    n0 = canonical_residue(word)
    numerator = 3**q * n0 + R
    if numerator % modulus:
        raise ArithmeticError("affine identity failed: endpoint not integral")
    m0 = numerator // modulus
    contracting = 3**q < modulus
    starts = _admissible_starts(n0, modulus, q, j, R) if contracting else []
    endpoints = [(3**q * n + R) // modulus for n in starts]
    return {
        "word": word,
        "j": j,
        "q": q,
        "R": R,
        "n0": n0,
        "m0": m0,
        "coefficient_numerator": 3**q,
        "coefficient_denominator": modulus,
        "contracting": contracting,
        "max_allowed_n": R // (modulus - 3**q) if contracting else None,
        "admissible_starts": starts,
        "endpoints": endpoints,
    }


# ---------------------------------------------------------------------------
# Milestone 1: every paradoxical start satisfies n < 2^j
# ---------------------------------------------------------------------------

def min_contracting_length(q: int) -> int:
    """Least ``j`` with ``2^j > 3^q`` (exact: the bit length of ``3^q``)."""
    if q < 0:
        raise ValueError("q must be nonnegative")
    return (3**q).bit_length()


def max_start_bound(j: int, q: int) -> int:
    """``Bmax(j,q) = floor(2^(j-q) (3^q-2^q) / (2^j-3^q))``.

    By Rozier--Terracol Theorem 2.4, ``R(v) <= 2^(j-q)(3^q-2^q)`` for every
    word with ``q`` ones, so every paradoxical start with parameters
    ``(j, q)`` is at most this value.  Requires ``3^q < 2^j``.
    """
    d = (1 << j) - 3**q
    if q < 0 or q > j or d <= 0:
        raise ValueError("requires 0 <= q <= j and 3^q < 2^j")
    return ((3**q - 2**q) << (j - q)) // d


def start_bound_holds(j: int, q: int) -> bool:
    """Exact check of ``(3^q - 2^q) < 2^q (2^j - 3^q)``.

    This is equivalent to ``E_max(q) < 2^j - 3^q`` and implies
    ``Bmax(j, q) < 2^j``.
    """
    return 3**q - 2**q < (2**q) * ((1 << j) - 3**q)


def verify_start_below_power_of_two(q_max: int) -> dict:
    """Exact verification of the n < 2^j inequality for ``1 <= q <= q_max``.

    For fixed ``q`` the inequality is monotone in ``j``, so it suffices to
    check ``j = min_contracting_length(q)``.  Returns a table with the
    exact margin for ``q <= 12`` and the overall result.
    """
    table = []
    for q in range(1, q_max + 1):
        j = min_contracting_length(q)
        ok = start_bound_holds(j, q)
        if not ok:
            raise AssertionError(f"n < 2^j inequality fails at q={q}, j={j}")
        if q <= 12:
            table.append({
                "q": q,
                "j_min": j,
                "two_pow_j_minus_three_pow_q": (1 << j) - 3**q,
                "E_max_numerator": 3**q - 2**q,
                "E_max_denominator": 2**q,
                "Bmax": max_start_bound(j, q),
                "two_pow_j": 1 << j,
            })
    return {"q_range": [1, q_max], "small_q_table": table,
            "result": "Bmax(j,q) < 2^j for every checked q at j=j_min(q); "
                      "larger j only increase 2^j - 3^q"}


def verify_lemma_b1(q_min: int, q_max: int) -> dict:
    """Exact check of R--T Lemma B.1 on the contracting side.

    For each ``q`` checks ``2 * 100^q * (2^j - 3^q) > 256^q`` at
    ``j = min_contracting_length(q)`` (the closest ``j`` with ``2^j > 3^q``).
    Also checks ``512^q > 2 * 300^q``, i.e. ``2.56^q/2 > (3/2)^q``.
    """
    checked = 0
    for q in range(q_min, q_max + 1):
        j = min_contracting_length(q)
        if not 2 * 100**q * ((1 << j) - 3**q) > 256**q:
            raise AssertionError(f"Lemma B.1 inequality fails at q={q}, j={j}")
        if q >= 2 and not 512**q > 2 * 300**q:
            raise AssertionError("2.56^q/2 > (3/2)^q fails")
        checked += 1
    return {"q_range": [q_min, q_max], "checked": checked,
            "scope": "finite exact check; the infinite tail is the published lemma"}


def near_cycle_residue(word: str) -> int:
    """``d(v)``: least nonnegative residue of ``R(v) * 3^(-q)`` mod ``D``.

    ``D = 2^j - 3^q`` must be positive.  Since ``2^j == 3^q (mod D)``, any
    start ``n`` realizing ``v`` satisfies ``R = D n + 2^j (T^j(n) - n)``, so
    ``T^j(n) - n == d(v) (mod D)``.  ``d(v) = 0`` is the cycle equation
    ``D | R`` (Boehm--Sontacchi).
    """
    j = len(validate_word(word))
    q = word.count("1")
    d = (1 << j) - 3**q
    if d <= 0:
        raise ValueError("requires 3^q < 2^j")
    if d == 1:
        return 0
    return word_remainder(word) * pow(3**q, -1, d) % d


def paradox_by_residue_criterion(word: str):
    """Exact criterion: ``v`` is paradoxical iff ``2^j d(v) <= R(v) - 3D``.

    Returns ``(n, delta)`` with ``n = (R - 2^j d)/D`` the unique paradoxical
    start and ``delta = T^j(n) - n = d(v)``, or ``None``.  Correctness uses
    the milestone-1 inequality ``E(v) < D`` (``docs/parity-word-enumerator.md``).
    """
    j = len(validate_word(word))
    q = word.count("1")
    D = (1 << j) - 3**q
    if D <= 0:
        return None
    R = word_remainder(word)
    dv = near_cycle_residue(word)
    if (dv << j) > R - 3 * D:
        return None
    n, rem = divmod(R - (dv << j), D)
    if rem:
        raise ArithmeticError("residue criterion: non-integral start")
    return n, dv


def odd_runs(word: str) -> int:
    """Number of maximal runs of ones in ``word``."""
    validate_word(word)
    return sum(1 for i, b in enumerate(word) if b == "1" and (i == 0 or word[i - 1] == "0"))


# ---------------------------------------------------------------------------
# Streaming tree enumeration
# ---------------------------------------------------------------------------
# A node is a prefix u of length t.  State (t, q, R, r, m):
#   r in [0, 2^t) is a representative of the residue class realizing u,
#   m = (3^q r + R) / 2^t = T^t(r) (exact integer).
# Appending bit b: if m % 2 != b, replace r by r + 2^t (then m increases by
# the odd number 3^q, flipping its parity); then apply one step of T.

def _child(t: int, q: int, R: int, r: int, m: int, b: int):
    if (m & 1) != b:
        r += 1 << t
        m += 3**q
    if b:
        return t + 1, q + 1, 3 * R + (1 << t), r, (3 * m + 1) >> 1
    return t + 1, q, R, r, m >> 1


def iter_word_records(j: int) -> Iterator[tuple[str, int, int, int, int]]:
    """Stream ``(word, q, R, n0, m0)`` for every word of length ``j``.

    Uses the incremental tree (no modular inverse).  ``n0`` is in
    ``[1, 2^j]`` and ``m0 = T^j(n0)``.  Memory is ``O(j)``.
    """
    if j < 0:
        raise ValueError("j must be nonnegative")
    stack = [(0, 0, 0, 0, 0, "")]
    while stack:
        t, q, R, r, m, w = stack.pop()
        if t == j:
            if r == 0:
                r = 1 << j
                m += 3**q
            yield w, q, R, r, m
            continue
        for b in (1, 0):
            nt, nq, nR, nr, nm = _child(t, q, R, r, m, b)
            stack.append((nt, nq, nR, nr, nm, w + ("1" if b else "0")))


def _node_paradoxes(t, q, R, r, m, word, out):
    """Record every admissible paradoxical start of the node's word."""
    modulus = 1 << t
    d = modulus - 3**q
    if d <= 0:
        return 0
    starts = _admissible_starts(r, modulus, q, t, R)
    for n in starts:
        endpoint = (3**q * n + R) >> t
        out.append((n, t, q, endpoint, word))
    return len(starts)


def _pruning_tables(J: int):
    """Integer data for the safe pruning rule (see module docs).

    For prefix length t and q_u ones, over all extensions with s >= 1 extra
    bits and p ones such that 3^(q_u+p) < 2^(t+s), any paradoxical start n
    satisfies n <= a(s,p) R(u) + b(s,p) with
        a = 3^p / (2^(t+s) - 3^(q_u+p)),
        b = 2^(t+s-p) (3^p - 2^p) / (2^(t+s) - 3^(q_u+p)).
    For fixed s both a and b are nondecreasing in p, so the maximum over p is
    at the largest admissible p.  We store A = max a, B = max b as exact
    fractions and use n <= A R(u) + B (an upper bound of the maximum).
    Entry is None when no extension is admissible.
    """
    tables = {}
    for t in range(0, J):
        for qu in range(0, t + 1):
            A = None
            B = None
            for s in range(1, J - t + 1):
                L = t + s
                two_L = 1 << L
                # largest p in [0, s] with 3^(qu+p) < 2^L
                p = s
                while p >= 0 and 3 ** (qu + p) >= two_L:
                    p -= 1
                if p < 0:
                    continue
                d = two_L - 3 ** (qu + p)
                a = Fraction(3**p, d)
                b = Fraction((3**p - 2**p) << (L - p), d)
                A = a if A is None or a > A else A
                B = b if B is None or b > B else B
            if A is None:
                tables[(t, qu)] = None
            else:
                ad, bd = A.denominator, B.denominator
                # prune iff nmin * ad * bd > A.num * bd * R + B.num * ad
                tables[(t, qu)] = (ad * bd, A.numerator * bd, B.numerator * ad)
    return tables


def _harmonic_tables(J: int):
    """Integer data for the optional harmonic-mean rule.

    If ``n >= 3`` is a paradoxical start of an extension ``uw`` (``s`` extra
    bits, ``p`` ones), then no term of the orbit before step ``t+s`` equals 1
    (otherwise ``T^(t+s)(n) <= 2 < n``), so every odd term ``m`` in the
    extension satisfies ``m >= 3`` and contributes a factor
    ``(3m+1)/(2m) <= (3/2)(10/9)``.  Hence
    ``n <= T^(t+s)(n) <= (10/3)^p 2^(-s) (3^q_u n + R(u)) / 2^t``, i.e.
    ``n (2^(t+s) 3^p - 10^p 3^q_u) <= 10^p R(u)``.  When the bracket is
    positive this gives ``n <= c(s,p) R(u)``; ``c`` is nondecreasing in ``p``
    so the maximum over ``p`` is at the largest admissible ``p``.  We store
    ``C = max_s c(s, p_max(s))`` (``None`` = no constraint, i.e. infinite).
    """
    tables = {}
    for t in range(0, J):
        for qu in range(0, t + 1):
            C = Fraction(0)
            unconstrained = False
            any_admissible = False
            for s in range(1, J - t + 1):
                L = t + s
                p = s
                while p >= 0 and 3 ** (qu + p) >= (1 << L):
                    p -= 1
                if p < 0:
                    continue
                any_admissible = True
                den = (1 << L) * 3**p - 10**p * 3**qu
                if den <= 0:
                    unconstrained = True
                    break
                C = max(C, Fraction(10**p, den))
            if not any_admissible or unconstrained:
                tables[(t, qu)] = None
            else:
                tables[(t, qu)] = (C.denominator, C.numerator)
    return tables


def _search(J: int, prune: bool, harmonic: bool = False) -> tuple[list[tuple], dict]:
    if J < 0:
        raise ValueError("J must be nonnegative")
    tables = _pruning_tables(J) if prune else None
    htables = _harmonic_tables(J) if (prune and harmonic) else None
    eliminated_by_harmonic = 0
    found: list[tuple] = []
    explored = [0] * (J + 1)
    eliminated = [0] * (J + 1)
    stack = [(0, 0, 0, 0, 0, "")]
    while stack:
        t, q, R, r, m, word = stack.pop()
        explored[t] += 1
        if t >= 1:
            _node_paradoxes(t, q, R, r, m, word, found)
        if t == J:
            continue
        if prune:
            entry = tables[(t, q)]
            if entry is None:
                eliminated[t] += 1
                continue
            den, a_num, b_num = entry
            modulus = 1 << t
            nmin = r % modulus
            if nmin < 3:
                nmin += modulus * (-(-(3 - nmin) // modulus))
            if nmin * den > a_num * R + b_num:
                eliminated[t] += 1
                continue
            if htables is not None:
                hentry = htables[(t, q)]
                if hentry is not None and nmin * hentry[0] > hentry[1] * R:
                    eliminated[t] += 1
                    eliminated_by_harmonic += 1
                    continue
        for b in (1, 0):
            nt, nq, nR, nr, nm = _child(t, q, R, r, m, b)
            stack.append((nt, nq, nR, nr, nm, word + ("1" if b else "0")))
    found.sort()
    stats = {
        "max_length": J,
        "pruned": prune,
        "harmonic_rule": bool(prune and harmonic),
        "eliminated_only_by_harmonic_rule": eliminated_by_harmonic,
        "explored_nodes_total": sum(explored),
        "eliminated_nodes_total": sum(eliminated),
        "explored_nodes_by_depth": explored,
        "eliminated_nodes_by_depth": eliminated,
        "full_tree_nodes": (1 << (J + 1)) - 1,
        "paradoxical_sequences": len(found),
    }
    return found, stats


def exhaustive_search(J: int) -> tuple[list[tuple], dict]:
    """Visit every word of every length ``<= J`` (no pruning)."""
    return _search(J, prune=False)


def pruned_search(J: int, harmonic: bool = False) -> tuple[list[tuple], dict]:
    """Search with the proven-safe residue/remainder pruning rule.

    With ``harmonic=True`` the optional (also proven-safe) harmonic-mean
    rule is applied after the remainder rule; the statistics report how many
    nodes only it eliminated.
    """
    return _search(J, prune=True, harmonic=harmonic)


def paradoxical_sequences_up_to_length(J: int, method: str = "pruned") -> list[tuple]:
    """All paradoxical ``(n, j, q, endpoint)`` with ``j <= J`` and any ``n``."""
    if method == "exhaustive":
        found, _ = exhaustive_search(J)
    elif method == "pruned":
        found, _ = pruned_search(J)
    elif method == "pruned_harmonic":
        found, _ = pruned_search(J, harmonic=True)
    elif method == "direct":
        return direct_scan_up_to_length(J)
    else:
        raise ValueError(
            "method must be 'exhaustive', 'pruned', 'pruned_harmonic' or 'direct'")
    return sorted((n, j, q, e) for n, j, q, e, _ in found)


# ---------------------------------------------------------------------------
# Independent comparison: direct orbit scan made complete by the start bound
# ---------------------------------------------------------------------------

def global_start_bound(J: int) -> int:
    """``max Bmax(j, q)`` over ``1 <= j <= J`` and ``1 <= q`` with
    ``3^q < 2^j`` (0 if there is none).  Every paradoxical sequence of length
    at most ``J`` starts at most here (Theorem 2.4 of Rozier--Terracol)."""
    best = 0
    for j in range(1, J + 1):
        for q in range(1, j + 1):
            if 3**q >= (1 << j):
                break
            best = max(best, max_start_bound(j, q))
    return best


def direct_scan_up_to_length(J: int, start_limit: int | None = None) -> list[tuple]:
    """Follow orbits of ``3 <= n <= start_limit`` for ``J`` steps.

    With the default ``start_limit = global_start_bound(J)`` the output is
    the complete list of paradoxical sequences of length ``<= J``.  The scan
    does not stop at 1 and does not assume convergence.
    """
    limit = global_start_bound(J) if start_limit is None else start_limit
    out = []
    for n in range(3, limit + 1):
        x = n
        q = 0
        three_q = 1
        for j in range(1, J + 1):
            if x & 1:
                q += 1
                three_q *= 3
                x = (3 * x + 1) >> 1
            else:
                x >>= 1
            if three_q < (1 << j) and x >= n:
                out.append((n, j, q, x))
    out.sort()
    return out


# ---------------------------------------------------------------------------
# CLI
# ---------------------------------------------------------------------------

def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--max-length", type=int, default=24)
    parser.add_argument("--method", choices=["pruned", "pruned_harmonic", "exhaustive"],
                        default="pruned")
    parser.add_argument("--out-dir", type=Path, default=Path("results/phase2"))
    args = parser.parse_args()
    args.out_dir.mkdir(parents=True, exist_ok=True)
    began = time.perf_counter()
    found, stats = _search(args.max_length, prune=args.method != "exhaustive",
                           harmonic=args.method == "pruned_harmonic")
    stats["seconds"] = round(time.perf_counter() - began, 3)
    stem = f"parity_word_{args.method}_J{args.max_length}"
    with (args.out_dir / f"{stem}.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["n", "j", "q", "endpoint", "R", "word"])
        for n, j, q, e, word in found:
            w.writerow([n, j, q, e, word_remainder(word), word])
    (args.out_dir / f"{stem}.json").write_text(json.dumps(stats, indent=2) + "\n",
                                               encoding="utf-8")
    print(json.dumps(stats, indent=2))


if __name__ == "__main__":
    main()
