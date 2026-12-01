"""Arithmetic of run realizers (Phase 4).

Proofs and labels: ``docs/run-realizer-arithmetic.md``.  Report:
``docs/phase4-report.md``.

Conventions follow ``run_bounds`` and ``parity_words``:

* ``T(x) = x/2`` (x even), ``(3x+1)/2`` (x odd); ``x_t = T^t(n)``,
  ``z_t = x_t + 1``.
* A parity word of length ``j`` with ``k >= 1`` maximal runs of ones is
  written ``0^{a_0} 1^{b_1} 0^{a_1} ... 1^{b_k} 0^{a_k}``, with internal gaps
  ``a_i >= 1`` and boundary gaps ``a_0, a_k >= 0``.  In code, ``alphas`` has
  length ``k``: ``alphas[i]`` is the gap after run ``i`` (0-based), so
  ``alphas[-1]`` is the trailing gap ``a_k``.
* The realizer of run ``i`` is the positive integer ``y_i`` with
  ``z_{s_i} = 2^{b_i} y_i``.

Every decision uses exact integers.  Floats appear only in descriptive
columns whose names end in ``_float``.
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import json
import math
import platform
import subprocess
import sys
import time
from dataclasses import dataclass
from fractions import Fraction
from math import comb
from pathlib import Path

from collatz_research.parity_words import canonical_residue, word_remainder
from collatz_research.run_bounds import one_runs, orbit

# ---------------------------------------------------------------------------
# L1: the exact run-realizer model
# ---------------------------------------------------------------------------


@dataclass(frozen=True)
class RunData:
    """Run decomposition of the window ``(n, j)``."""

    n: int
    j: int
    q: int
    alpha0: int
    betas: tuple[int, ...]
    alphas: tuple[int, ...]
    ys: tuple[int, ...]
    starts: tuple[int, ...]

    @property
    def k(self) -> int:
        return len(self.betas)


def word_shape(word: str) -> tuple[int, tuple[int, ...], tuple[int, ...]]:
    """``(a_0, (b_1..b_k), (a_1..a_k))`` of a word with at least one 1."""
    runs = one_runs(word)
    if not runs:
        raise ValueError("word has no run of ones")
    betas = tuple(b for _, b in runs)
    alphas = []
    for i, (s, b) in enumerate(runs):
        end = s + b
        nxt = runs[i + 1][0] if i + 1 < len(runs) else len(word)
        alphas.append(nxt - end)
    return runs[0][0], betas, tuple(alphas)


def run_decomposition(n: int, j: int) -> RunData:
    """Exact run data of the window of length ``j`` starting at ``n >= 1``."""
    if n < 1 or j < 1:
        raise ValueError("need n >= 1 and j >= 1")
    xs = orbit(n, j)
    word = "".join("1" if x & 1 else "0" for x in xs[:j])
    a0, betas, alphas = word_shape(word)
    starts = tuple(s for s, _ in one_runs(word))
    ys = []
    for s, b in zip(starts, betas):
        z = xs[s] + 1
        if z % (1 << b):
            raise AssertionError("Lemma L1(a) violated")  # never happens
        ys.append(z >> b)
    return RunData(n, j, sum(betas), a0, betas, alphas, tuple(ys), starts)


def check_realization(alpha0: int, betas, alphas, ys) -> tuple[bool, str]:
    """Theorem L1: necessary and sufficient conditions for run data.

    Returns ``(True, "")`` exactly when ``n = 2^{a0}(2^{b_1} y_1 - 1)`` has
    parity word ``0^{a0} 1^{b_1} 0^{a_1} ... 1^{b_k} 0^{a_k}`` and the given
    realizers.  Otherwise the string names the first failed condition.
    """
    k = len(betas)
    if k < 1 or len(alphas) != k or len(ys) != k:
        return False, "shape"
    if alpha0 < 0 or alphas[-1] < 0:
        return False, "boundary gap negative"
    if any(b < 1 for b in betas):
        return False, "beta < 1"
    if any(a < 1 for a in alphas[:-1]):
        return False, "internal gap < 1"
    if any(y < 1 for y in ys):
        return False, "y < 1"
    for i in range(k - 1):
        if ys[i] % 2 == 0:
            return False, f"y_{i+1} even"
        a, b, b2 = alphas[i], betas[i], betas[i + 1]
        if (ys[i + 1] << (a + b2)) != 3**b * ys[i] + (1 << a) - 1:
            return False, f"recurrence {i+1}"
    ak = alphas[-1]
    if ak >= 1 and (3 ** betas[-1] * ys[-1] - 1) % (1 << ak):
        return False, "final divisibility"
    return True, ""


def start_from_realizers(alpha0: int, betas, ys) -> int:
    return (((1 << betas[0]) * ys[0]) - 1) << alpha0


def endpoint_z(betas, alphas, ys) -> int:
    """``z_j = (3^{b_k} y_k + 2^{a_k} - 1) / 2^{a_k}`` (exact division)."""
    num = 3 ** betas[-1] * ys[-1] + (1 << alphas[-1]) - 1
    if num % (1 << alphas[-1]):
        raise ValueError("final divisibility fails")
    return num >> alphas[-1]


def is_paradoxical_from_realizers(alpha0: int, betas, alphas, ys) -> bool:
    """Exact paradox test from run data (Def. 1.1): n >= 3, 3^q < 2^j, z_j >= z_0."""
    ok, _ = check_realization(alpha0, betas, alphas, ys)
    if not ok:
        raise ValueError("not a realization")
    j = alpha0 + sum(betas) + sum(alphas)
    q = sum(betas)
    n = start_from_realizers(alpha0, betas, ys)
    return n >= 3 and 3**q < (1 << j) and endpoint_z(betas, alphas, ys) >= n + 1


# ---------------------------------------------------------------------------
# L2: congruence completeness and the realizer progression
# ---------------------------------------------------------------------------


def three_adic_endpoint_class(word: str) -> tuple[int, int]:
    """``(c, 3^q)`` with ``T^j(n) == c (mod 3^q)`` for every realizer ``n``.

    From ``2^j T^j(n) = 3^q n + R(v)``: ``c = R(v) 2^{-j} mod 3^q``.
    """
    j, q = len(word), word.count("1")
    M = 3**q
    return (word_remainder(word) * pow(2, -j, M)) % M, M


def backward_start(word: str, m: int) -> int | None:
    """The unique ``n`` with parity word ``word`` and ``T^j(n) = m``, or None.

    Inverse branches: ``e = 0`` gives ``2m``; ``e = 1`` needs ``3 | 2m - 1``
    and gives ``(2m-1)/3`` (automatically odd and positive).
    """
    if m < 1:
        raise ValueError("m must be positive")
    x = m
    for bit in reversed(word):
        if bit == "0":
            x = 2 * x
        else:
            if (2 * x - 1) % 3:
                return None
            x = (2 * x - 1) // 3
    return x


def realizer_progression(word: str) -> tuple[tuple[int, ...], tuple[int, ...]]:
    """Theorem L2(c): all realizer vectors of ``word`` are ``y0 + t * step``.

    ``step_i = 3^{Q_i} 2^{J_i}`` with ``Q_i = b_1 + ... + b_{i-1}`` and
    ``J_i = j - s_i - b_i``; ``t >= 0`` indexes ``n = n_0 + t 2^j``, where
    ``n_0`` in ``[1, 2^j]`` is the canonical realizer.
    """
    j = len(word)
    n0 = canonical_residue(word)
    rd = run_decomposition(n0, j)
    steps = []
    Q = 0
    for s, b in zip(rd.starts, rd.betas):
        steps.append(3**Q << (j - s - b))
        Q += b
    return rd.ys, tuple(steps)


# ---------------------------------------------------------------------------
# L3: per-run linear forms and realizer floors
# ---------------------------------------------------------------------------


def floor3(alpha: int, beta: int, beta2: int) -> int:
    """Least positive ``y'`` with ``3^beta | 2^{alpha+beta2} y' - 2^alpha + 1``.

    Every internal transition has ``y_{i+1} == floor3 (mod 3^{b_i})``.
    """
    M = 3**beta
    r = (((1 << alpha) - 1) * pow(2, -(alpha + beta2), M)) % M
    return r if r else M


def floor2(alpha: int, beta: int, beta2: int, next_odd: bool = True) -> int:
    """Least positive odd ``y`` realizing the transition ``(beta, alpha, beta2)``.

    With ``next_odd`` the next realizer must be odd, so the class is modulo
    ``2^{alpha+beta2+1}``; otherwise (final run reaching the window end) it is
    modulo ``2^{alpha+beta2}``.
    """
    if next_odd:
        M = 1 << (alpha + beta2 + 1)
        target = (1 << (alpha + beta2)) + 1 - (1 << alpha)
    else:
        M = 1 << (alpha + beta2)
        target = 1 - (1 << alpha)
    return (target * pow(3, -beta, M)) % M


def linear_form_holds(alpha: int, beta: int, beta2: int, y: int, y2: int) -> bool:
    """Exact check of Lemma L3(a):
    ``1 < 2^{a+b'} y' / (3^b y) < 1 + 2^a / (3^b y)`` and
    ``1 - 2^{-b'}/y' < 3^b y / (2^{a+b'} y') < 1``.
    """
    L = y2 << (alpha + beta2)
    R = 3**beta * y
    identity = L - R == (1 << alpha) - 1  # Lemma 3.1(a), exact
    lower2 = ((L - R) << beta2) * y2 < L  # (L - R)/L < 2^{-b'}/y'
    return identity and L > R and lower2


def transition_rows(rd: RunData) -> list[dict]:
    """One row per internal transition ``i -> i+1`` of ``rd``."""
    rows = []
    for i in range(rd.k - 1):
        a, b, b2 = rd.alphas[i], rd.betas[i], rd.betas[i + 1]
        y, y2 = rd.ys[i], rd.ys[i + 1]
        final_even = (i + 1 == rd.k - 1) and rd.alphas[-1] == 0
        rows.append(dict(
            i=i + 1, alpha=a, beta=b, beta2=b2, y=y, y2=y2,
            floor3=floor3(a, b, b2), floor2=floor2(a, b, b2, not final_even),
            next_may_be_even=final_even,
        ))
    return rows


# ---------------------------------------------------------------------------
# Run-count distribution of uniformly random words (exact)
# ---------------------------------------------------------------------------


def runs_count(j: int, q: int, k: int) -> int:
    """Number of words with q ones, j-q zeros and exactly k runs of ones."""
    if q == 0:
        return 1 if k == 0 else 0
    if k < 1 or k > q:
        return 0
    return comb(q - 1, k - 1) * comb(j - q + 1, k)


def run_percentile(j: int, q: int, k: int) -> tuple[Fraction, Fraction]:
    """``(P(K < k), P(K <= k))`` for K = runs of a uniform word with (j, q)."""
    total = comb(j, q)
    below = sum(runs_count(j, q, r) for r in range(k))
    return Fraction(below, total), Fraction(below + runs_count(j, q, k), total)


def expected_runs(j: int, q: int) -> Fraction:
    """E[K] = q (j - q + 1) / j for a uniform word with q ones."""
    return Fraction(q * (j - q + 1), j)


# ---------------------------------------------------------------------------
# L4: relaxed chains (barrier constructions)
# ---------------------------------------------------------------------------


def floor_log2_3pow_times_2pow(beta: int, ell: int) -> int:
    """floor(log2(3^beta * 2^ell)) exactly."""
    return (3**beta).bit_length() - 1 + ell


def storage_chain(beta1: int, ell1: int, k: int) -> list[tuple[int, int]]:
    """Greedy integer chain saturating the 2-adic storage bound with eps = 0.

    ``b_{i+1} = l_i`` and ``l_{i+1} = floor(log2(3^{b_i} 2^{l_i})) - b_{i+1}``.
    Returns ``[(b_1, l_1), ..., (b_k, l_k)]``.
    """
    chain = [(beta1, ell1)]
    for _ in range(k - 1):
        b, l = chain[-1]
        b2 = max(1, l)
        l2 = floor_log2_3pow_times_2pow(b, l) - b2
        if l2 < 0:
            raise ValueError("chain dies")
        chain.append((b2, l2))
    return chain


def size_chain(L1: int, k: int) -> list[tuple[int, int]]:
    """Phase 3 extremal chain (all of L in the run, l = 0)."""
    chain = [(L1, 0)]
    for _ in range(k - 1):
        b, _ = chain[-1]
        chain.append(((3**b).bit_length() - 1, 0))
    return chain


def check_relaxed_chain(chain, eps2: int | None, eps3: int | None) -> bool:
    """Exact check of the relaxed constraints (docs §5) along a chain.

    size: ``2^{b_{i+1} + l_{i+1}} <= 3^{b_i} 2^{l_i}``;
    S2(eps2): ``b_{i+1} <= l_i + eps2``;
    S3(eps3): ``3^{b_i} <= 2^{l_{i+1} + eps3}``.
    """
    for (b, l), (b2, l2) in zip(chain, chain[1:]):
        if (1 << (b2 + l2)) > (3**b << l):
            return False
        if eps2 is not None and b2 > l + eps2:
            return False
        if eps3 is not None and 3**b > (1 << (l2 + eps3)):
            return False
    return True


# ---------------------------------------------------------------------------
# Experiments
# ---------------------------------------------------------------------------

THETA = math.log2(3)


def _known(path: Path) -> list[tuple[int, int]]:
    with path.open(encoding="utf-8") as f:
        return [(int(r["n"]), int(r["j"])) for r in csv.DictReader(f)]


def experiment_e1(known: list[tuple[int, int]], jmax: int) -> dict:
    """L1 and L2 identities on the known sequences and on every word, j <= jmax."""
    checked = 0
    for n, j in known:
        rd = run_decomposition(n, j)
        ok, why = check_realization(rd.alpha0, rd.betas, rd.alphas, rd.ys)
        assert ok, (n, j, why)
        assert start_from_realizers(rd.alpha0, rd.betas, rd.ys) == n
        assert endpoint_z(rd.betas, rd.alphas, rd.ys) == orbit(n, j)[-1] + 1
        assert is_paradoxical_from_realizers(rd.alpha0, rd.betas, rd.alphas, rd.ys)
        checked += 1
    words = 0
    for j in range(1, jmax + 1):
        for n in range(1, 1 << j):
            xs = orbit(n, j)
            if not any(x & 1 for x in xs[:j]):
                continue
            rd = run_decomposition(n, j)
            ok, why = check_realization(rd.alpha0, rd.betas, rd.alphas, rd.ys)
            assert ok, (n, j, why)
            word = "".join("1" if x & 1 else "0" for x in xs[:j])
            c, M = three_adic_endpoint_class(word)
            assert xs[-1] % M == c
            assert backward_start(word, xs[-1]) == n
            y0, step = realizer_progression(word)
            for y, y0i, st in zip(rd.ys, y0, step):
                assert y >= y0i and (y - y0i) % st == 0
            words += 1
    return {"known_checked": checked, "windows_checked": words, "jmax": jmax,
            "exhaustive": f"every n in [1, 2^j) for every j <= {jmax}"}


def experiment_e2(known, n_max: int, j: int) -> tuple[dict, list[dict]]:
    """Storage defects on known sequences and on all windows (n < n_max, length j)."""
    def defects(rows, acc, label, extra):
        for r in rows:
            b, a, b2, y, y2 = r["beta"], r["alpha"], r["beta2"], r["y"], r["y2"]
            d2 = b2 - math.log2(y)
            d2b = d2 - math.log2(b)
            d3 = b * THETA - math.log2(y2)
            d3b = d3 - math.log2(a + b2)
            for key, val in (("S2_raw", d2), ("S2_minus_log2_beta", d2b),
                             ("S3_raw", d3), ("S3_minus_log2_gap", d3b)):
                k2 = f"{label}:{key}"
                if k2 not in acc or val > acc[k2]["value_float"]:
                    acc[k2] = {"value_float": val, "witness": dict(extra, **r)}
            assert y2 >= r["floor3"] and (y2 - r["floor3"]) % 3**b == 0
            M = 1 << (a + b2 + (0 if r["next_may_be_even"] else 1))
            assert y >= r["floor2"] and (y - r["floor2"]) % M == 0

    acc: dict = {}
    n_trans_known = 0
    for n, jj in known:
        rows = transition_rows(run_decomposition(n, jj))
        n_trans_known += len(rows)
        defects(rows, acc, "known", {"n": n, "j": jj})
    # Lean pass over all windows; floors are checked on E1 and the known set.
    n_trans = 0
    best: dict = {}
    log2 = math.log2
    for n in range(1, n_max):
        x, t, gap, prev = n, 0, 0, None
        while t < j:
            if x & 1:
                z = x + 1
                b = (z & -z).bit_length() - 1
                if b > j - t:  # run truncated by the window end
                    break
                y = z >> b
                if prev is not None:
                    pb, py = prev
                    n_trans += 1
                    d2 = b - log2(py)
                    d3 = pb * THETA - log2(y)
                    for key, val in (("S2_raw", d2),
                                     ("S2_minus_log2_beta", d2 - log2(pb)),
                                     ("S3_raw", d3),
                                     ("S3_minus_log2_gap", d3 - log2(gap + b))):
                        if key not in best or val > best[key][0]:
                            best[key] = (val, n, t, pb, gap, b, py, y)
                x = 3**b * y - 1
                t += b
                prev, gap = (b, y), 0
            else:
                x >>= 1
                t += 1
                gap += 1
    for key, (val, n, t, pb, gap, b2, py, y) in best.items():
        acc[f"orbits:{key}"] = {"value_float": val, "witness": {
            "n": n, "j": j, "run_start": t, "beta": pb, "alpha": gap,
            "beta2": b2, "y": py, "y2": y}}
    summary = {"known_transitions": n_trans_known, "orbit_windows": n_max - 1,
               "orbit_window_length": j, "orbit_transitions": n_trans,
               "maxima": acc}
    return summary, []


def experiment_e3(bmax: int, amax: int) -> list[dict]:
    """Smallest 3-adic floor next to a run of length beta, over b' <= ceil(theta b)+1."""
    out = []
    for b in range(1, bmax + 1):
        best = None
        bp_max = (3**b).bit_length() + 1
        for a in range(1, amax + 1):
            for b2 in range(1, bp_max + 1):
                f = floor3(a, b, b2)
                if best is None or f < best[0]:
                    best = (f, a, b2)
        f, a, b2 = best
        out.append({"beta": b, "min_floor3": f, "alpha": a, "beta2": b2,
                    "log2_3pow_beta_float": b * THETA,
                    "deficit_bits_float": b * THETA - math.log2(f)})
    return out


def experiment_e4(L1: int, kmax: int) -> list[dict]:
    """Relaxed chains: Phase 3 size-only vs storage-saturating (exact)."""
    sc = size_chain(L1, kmax)
    st = storage_chain(L1 // 2, L1 - L1 // 2, kmax)
    assert check_relaxed_chain(sc, None, None)
    assert check_relaxed_chain(st, 0, 1)
    rows = []
    qs = qt = 0
    for i in range(kmax):
        qs += sc[i][0]
        qt += st[i][0]
        rows.append({"k": i + 1, "q_size_only": qs, "q_storage": qt,
                     "beta_size_only": sc[i][0], "beta_storage": st[i][0],
                     "ell_storage": st[i][1]})
    return rows


def experiment_e5(known) -> list[dict]:
    out = []
    for n, j in known:
        rd = run_decomposition(n, j)
        lo, hi = run_percentile(j, rd.q, rd.k)
        out.append({"n": n, "j": j, "q": rd.q, "k": rd.k,
                    "E_k": str(expected_runs(j, rd.q)),
                    "P_K_lt_k": str(lo), "P_K_le_k": str(hi),
                    "P_K_lt_k_float": float(lo), "P_K_le_k_float": float(hi)})
    return out


def _write_csv(path: Path, rows: list[dict]) -> None:
    if not rows:
        return
    with path.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)


def _sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def _git_hash() -> str:
    try:
        head = subprocess.check_output(["git", "rev-parse", "HEAD"], text=True).strip()
        dirty = subprocess.check_output(["git", "status", "--porcelain"], text=True).strip()
        return head + (" (working tree dirty: uncommitted Phase 4 files)" if dirty else "")
    except Exception:  # pragma: no cover
        return "unknown"


def run(out_dir: Path, known_path: Path, e1_jmax: int, e2_nmax: int, e2_j: int,
        e3_bmax: int, e3_amax: int, e4_L1: int, e4_kmax: int) -> dict:
    out_dir.mkdir(parents=True, exist_ok=True)
    known = _known(known_path)
    timings = {}
    t = time.time()
    e1 = experiment_e1(known, e1_jmax)
    timings["E1"] = time.time() - t
    t = time.time()
    e2, _ = experiment_e2(known, e2_nmax, e2_j)
    timings["E2"] = time.time() - t
    t = time.time()
    e3 = experiment_e3(e3_bmax, e3_amax)
    timings["E3"] = time.time() - t
    e4 = experiment_e4(e4_L1, e4_kmax)
    e5 = experiment_e5(known)
    (out_dir / "e1_identities.json").write_text(json.dumps(e1, indent=2))
    (out_dir / "e2_storage_maxima.json").write_text(json.dumps(e2, indent=2))
    _write_csv(out_dir / "e3_min_floor3.csv", e3)
    _write_csv(out_dir / "e4_relaxed_chains.csv", e4)
    _write_csv(out_dir / "e5_run_percentiles.csv", e5)
    files = ["e1_identities.json", "e2_storage_maxima.json", "e3_min_floor3.csv",
             "e4_relaxed_chains.csv", "e5_run_percentiles.csv"]
    manifest = {
        "command": " ".join(sys.argv),
        "git_commit": _git_hash(),
        "python": platform.python_version(),
        "parameters": {"known": str(known_path), "e1_jmax": e1_jmax,
                       "e2_nmax": e2_nmax, "e2_j": e2_j, "e3_bmax": e3_bmax,
                       "e3_amax": e3_amax, "e4_L1": e4_L1, "e4_kmax": e4_kmax},
        "runtime_seconds": timings,
        "sha256": {f: _sha256(out_dir / f) for f in files},
    }
    (out_dir / "manifest.json").write_text(json.dumps(manifest, indent=2))
    return manifest


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("--out-dir", type=Path, default=Path("results/phase4"))
    p.add_argument("--known", type=Path,
                   default=Path("results/phase3/known_sequences_diagnostics.csv"))
    p.add_argument("--e1-jmax", type=int, default=16)
    p.add_argument("--e2-nmax", type=int, default=1_000_000)
    p.add_argument("--e2-j", type=int, default=200)
    p.add_argument("--e3-bmax", type=int, default=40)
    p.add_argument("--e3-amax", type=int, default=20)
    p.add_argument("--e4-L1", type=int, default=20)
    p.add_argument("--e4-kmax", type=int, default=24)
    a = p.parse_args()
    m = run(a.out_dir, a.known, a.e1_jmax, a.e2_nmax, a.e2_j, a.e3_bmax,
            a.e3_amax, a.e4_L1, a.e4_kmax)
    print(json.dumps(m, indent=2))


if __name__ == "__main__":
    main()
