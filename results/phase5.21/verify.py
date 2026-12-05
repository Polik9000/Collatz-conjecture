"""Finite checks for the block, clipping and ordered-pair arguments in Phase 5.21."""

from fractions import Fraction
from itertools import groupby, product
from math import prod
from pathlib import Path
from runpy import run_path


# Use the predecessor's exact trace and depth functions.
previous = run_path(str(Path(__file__).resolve().parents[1] / "phase5.20" / "verify.py"))
trace, depth = previous["trace"], previous["depth"]


def check_trace(n, horizon, pool):
    states, raw = trace(n, 4 * (horizon + n.bit_length() + 2))
    adjusted = [level / prod(p ** depth(x, p) for p in pool)
                for x, level in zip(states, raw)]
    runs = [list(group) for odd, group in groupby(range(len(states)), lambda t: states[t] % 2)
            if odd]
    edges = [(run[0], len(run), successor[0]) for run, successor in zip(runs, runs[1:])
             if run[0] < horizon]
    for width in (0, 1, 3):
        # Exponentiated model thresholds make short finite traces informative.
        endpoint_cap, window_cap, high = 4, 2, 64
        good = set()
        low = set()
        for start, length, end in edges:
            if length < 2:
                continue
            for t in range(start, min(start + length, horizon)):
                if min(adjusted[start], adjusted[end]) <= endpoint_cap:
                    low.add(t)
                elif t < horizon - width and min(adjusted[t:t + width + 1]) > window_cap:
                    good.add(t)

        entry = None
        wave_count = 0
        for start, length, end in edges:
            if raw[start] <= high:
                entry = None
            elif entry is None:
                entry, wave_count = start, 0
            if entry is not None:
                assert raw[start] <= raw[entry] * Fraction(3, 2) ** wave_count
                if length >= 2 and raw[end] > high:
                    for t in range(start, min(start + length, horizon)):
                        if t in low:
                            assert max(raw[v] / adjusted[v] for v in (start, end)) > Fraction(high, endpoint_cap)
                        elif t not in good and t < horizon - width:
                            assert min(adjusted[t:t + width + 1]) <= window_cap
                            assert max(raw[v] / adjusted[v] for v in range(t, t + width + 1)) >= (
                                raw[t] / (2 ** width * window_cap))
                if length >= 2:
                    wave_count += length

    for d in range(1, 10):
        marked = sum((x + 1) % (2 ** d) == 0 for x in states[:horizon])
        long_inputs = sum(min(length, horizon - start) for start, length, _ in edges
                          if length >= 2 * d)
        assert long_inputs <= 2 * marked


def check_pair_accounting():
    rho = Fraction(3, 5)
    for masses in product(range(4), repeat=5):
        total = sum(masses)
        error = max([0] + [w - rho * sum(masses[:i]) for i, w in enumerate(masses)])
        for counts in (masses, masses[::2], tuple(w // 2 for w in masses)):
            weight = sum(counts)
            energy = sum(w * w for w in counts)
            assert (2 + rho) * energy <= rho * (2 * total * weight - weight**2) + 2 * error * weight
            number = sum(w > 0 for w in counts)
            factor = (1 + rho) ** number
            assert total <= factor * (total - weight) + error * (factor - 1) / rho


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    sources = [*range(1, 65), 2**40 - 1, 27, 703, 6171]
    for source, horizon, pool in product(sources, (5, 23, 55), ((), (2, 3, 5, 7))):
        check_trace(source, horizon, pool)
    check_pair_accounting()
    print("408 finite trace cases and 1024 ordered mass vectors passed.")
