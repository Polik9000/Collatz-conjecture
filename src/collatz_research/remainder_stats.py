"""Exact conditional statistics of the affine remainder over parity words.

For a parity word ``v`` of length ``j`` with ``q`` ones, ``E_j(v)`` is the
affine remainder (``E(v0) = E(v)/2``, ``E(v1) = (3E(v)+1)/2``) and
``R(v) = 2^j E_j(v)`` is an integer.  This module computes, with exact
integer/rational arithmetic:

* ``S(j,q) = sum_{q(v)=q} E_j(v) = sum_{k<q} C(j,k) (1 - 3^k/2^j)``
  (closed form; see ``docs/remainder-generating-function.md``),
* the polynomial ``F_j(z) = sum_v E_j(v) z^{q(v)}`` from its closed form
  ``z/(z-1) [((1+3z)/2)^j - (1+z)^j]``,
* conditional power sums ``sum_{q(v)=q} R(v)^k`` by an exact recurrence,
* the closed form of the second-moment generating function,
* conditional means, variances, exact tail counts and deterministic
  (Markov-type) counting bounds.

Everything here is a statement about *words*.  None of it is a probability
statement about integers, and none of it by itself bounds paradoxical
sequences; see ``docs/phase2-report.md``.
"""
from __future__ import annotations

from fractions import Fraction
from math import comb

__all__ = [
    "conditional_sum_R",
    "conditional_sum_E",
    "conditional_mean_E",
    "conditional_sum_R2",
    "conditional_variance_E",
    "moment_sums_R",
    "gf_coefficients",
    "second_moment_gf_coefficients",
    "brute_force_sums",
    "exact_tail_counts",
    "markov_count_bound",
    "independence_expectation",
]


# ---------------------------------------------------------------------------
# Closed forms
# ---------------------------------------------------------------------------

def conditional_sum_R(j: int, q: int) -> int:
    """``sum_{|v|=j, q(v)=q} R(v) = sum_{k=0}^{q-1} C(j,k) (2^j - 3^k)``."""
    if j < 0 or not 0 <= q <= j:
        raise ValueError("requires 0 <= q <= j")
    return sum(comb(j, k) * ((1 << j) - 3**k) for k in range(q))


def conditional_sum_E(j: int, q: int) -> Fraction:
    """``S(j,q) = sum_{q(v)=q} E_j(v)``."""
    return Fraction(conditional_sum_R(j, q), 1 << j)


def conditional_mean_E(j: int, q: int) -> Fraction:
    return conditional_sum_E(j, q) / comb(j, q)


# ---------------------------------------------------------------------------
# Exact moment recurrence
# ---------------------------------------------------------------------------

def moment_sums_R(j: int, k_max: int) -> list[list[int]]:
    """``M[k][q] = sum_{|v|=j, q(v)=q} R(v)^k`` for ``0 <= k <= k_max``.

    Recurrence on the last bit: appending 0 keeps ``R``; appending 1 at
    position ``t`` maps ``R`` to ``3R + 2^t``, and
    ``(3R+2^t)^k = sum_i C(k,i) 3^i 2^{t(k-i)} R^i``.
    """
    if j < 0 or k_max < 0:
        raise ValueError("j and k_max must be nonnegative")
    M = [[1] + [0] * j] + [[0] * (j + 1) for _ in range(k_max)]
    for t in range(j):
        new = [[0] * (j + 1) for _ in range(k_max + 1)]
        for k in range(k_max + 1):
            coeffs = [comb(k, i) * 3**i * (1 << (t * (k - i))) for i in range(k + 1)]
            for q in range(t + 1):
                new[k][q] += M[k][q]
                new[k][q + 1] += sum(coeffs[i] * M[i][q] for i in range(k + 1))
        M = new
    return M


def conditional_sum_R2(j: int, q: int) -> int:
    """``sum_{q(v)=q} R(v)^2`` (exact)."""
    if not 0 <= q <= j:
        raise ValueError("requires 0 <= q <= j")
    return moment_sums_R(j, 2)[2][q]


def conditional_variance_E(j: int, q: int) -> Fraction:
    """Variance of ``E_j`` over the ``C(j,q)`` words with ``q`` ones."""
    M = moment_sums_R(j, 2)
    c = comb(j, q)
    s1 = Fraction(M[1][q], 1 << j)
    s2 = Fraction(M[2][q], 1 << (2 * j))
    return s2 / c - (s1 / c) ** 2


# ---------------------------------------------------------------------------
# Generating functions as exact polynomials (coefficient lists, low first)
# ---------------------------------------------------------------------------

def _pmul(a, b):
    out = [Fraction(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for k, y in enumerate(b):
                out[i + k] += x * y
    return out


def _ppow(a, n):
    out = [Fraction(1)]
    for _ in range(n):
        out = _pmul(out, a)
    return out


def _padd(a, b, sign=1):
    n = max(len(a), len(b))
    a = list(a) + [Fraction(0)] * (n - len(a))
    b = list(b) + [Fraction(0)] * (n - len(b))
    return [x + sign * y for x, y in zip(a, b)]


def _pdiv_exact(num, den):
    """Exact polynomial division; raises if the remainder is nonzero."""
    num = list(num)
    while len(den) > 1 and den[-1] == 0:
        den = den[:-1]
    out = [Fraction(0)] * max(1, len(num) - len(den) + 1)
    for i in range(len(num) - len(den), -1, -1):
        c = num[i + len(den) - 1] / den[-1]
        out[i] = c
        for k, d in enumerate(den):
            num[i + k] -= c * d
    if any(num):
        raise ArithmeticError("polynomial division is not exact")
    return out


def _trim(p, length):
    p = list(p) + [Fraction(0)] * max(0, length - len(p))
    if any(p[length:]):
        raise ArithmeticError("unexpected high-degree terms")
    return p[:length]


def gf_coefficients(j: int) -> list[Fraction]:
    """Coefficients of ``z/(z-1) [((1+3z)/2)^j - (1+z)^j]`` (degree <= j)."""
    a = [Fraction(1, 2), Fraction(3, 2)]
    g = [Fraction(1), Fraction(1)]
    num = _pmul([Fraction(0), Fraction(1)], _padd(_ppow(a, j), _ppow(g, j), -1))
    return _trim(_pdiv_exact(num, [Fraction(-1), Fraction(1)]), j + 1)


def second_moment_gf_coefficients(j: int) -> list[Fraction]:
    """Coefficients of the closed form of ``sum_v E_j(v)^2 z^{q(v)}``::

        6 z^2 (b^j - a^j) / ((z-1)(3z-1)) - z (5z+1) (b^j - g^j) / ((z-1)(5z-3))

    with ``a = (1+3z)/2``, ``b = (1+9z)/4``, ``g = 1+z``.
    """
    a = [Fraction(1, 2), Fraction(3, 2)]
    b = [Fraction(1, 4), Fraction(9, 4)]
    g = [Fraction(1), Fraction(1)]
    bj, aj, gj = _ppow(b, j), _ppow(a, j), _ppow(g, j)
    t1 = _pdiv_exact(_padd(bj, aj, -1), [Fraction(-1), Fraction(3)])
    t1 = _pmul([Fraction(0), Fraction(0), Fraction(6)], t1)
    t2 = _pdiv_exact(_padd(bj, gj, -1), [Fraction(-3), Fraction(5)])
    t2 = _pmul([Fraction(0), Fraction(1), Fraction(5)], t2)
    total = _pdiv_exact(_padd(t1, t2, -1), [Fraction(-1), Fraction(1)])
    return _trim(total, j + 1)


# ---------------------------------------------------------------------------
# Brute force and tails (exponential; for verification only)
# ---------------------------------------------------------------------------

def _iter_q_R(j: int):
    stack = [(0, 0, 0)]
    while stack:
        t, q, R = stack.pop()
        if t == j:
            yield q, R
            continue
        stack.append((t + 1, q, R))
        stack.append((t + 1, q + 1, 3 * R + (1 << t)))


def brute_force_sums(j: int) -> dict[int, tuple[int, int, int]]:
    """``q -> (count, sum R, sum R^2)`` by enumerating all ``2^j`` words."""
    out = {q: [0, 0, 0] for q in range(j + 1)}
    for q, R in _iter_q_R(j):
        row = out[q]
        row[0] += 1
        row[1] += R
        row[2] += R * R
    return {q: tuple(v) for q, v in out.items()}


def exact_tail_counts(j: int, thresholds: list[Fraction]) -> dict[int, list[int]]:
    """``q -> [#{v : q(v)=q, E_j(v) >= x} for x in thresholds]`` (exact)."""
    scaled = [Fraction(x) * (1 << j) for x in thresholds]
    out = {q: [0] * len(thresholds) for q in range(j + 1)}
    for q, R in _iter_q_R(j):
        row = out[q]
        for i, x in enumerate(scaled):
            if R >= x:
                row[i] += 1
    return out


def markov_count_bound(j: int, q: int, x: Fraction, k: int = 2) -> Fraction:
    """Deterministic bound ``#{v : q(v)=q, E >= x} <= sum E^k / x^k``."""
    x = Fraction(x)
    if x <= 0:
        raise ValueError("x must be positive")
    M = moment_sums_R(j, k)[k][q]
    return Fraction(M, 1 << (j * k)) / x**k


def independence_expectation(j: int, q: int) -> Fraction:
    """Heuristic ``sum_{q(v)=q} R(v) / (2^j (2^j - 3^q))``.

    This is the expected number of (word, start) pairs that would satisfy
    the paradox inequality if each canonical residue ``n0(v)`` were uniform
    on ``[1, 2^j]`` and independent of ``R(v)``.  HEURISTIC ONLY; the report
    shows this independence assumption is badly false.
    """
    d = (1 << j) - 3**q
    if d <= 0:
        raise ValueError("requires 3^q < 2^j")
    return Fraction(conditional_sum_R(j, q), (1 << j) * d)
