"""Exact audits, depth <= 4, truncated forward sources < 2**14.

From the repo root: PYTHONPATH=src python results/phase5.29/verify.py.
Suggested limits: 60 seconds, 256 MiB. No asymptotic classifications.
"""
from collections import defaultdict
from fractions import Fraction as F
from pathlib import Path
from runpy import run_path

previous = run_path(str(Path(__file__).resolve().parents[1] / "phase5.28/verify.py"))
atom_layers = previous["atom_layers"]
inverse = previous["inverse"]
forward_sources = previous["forward_sources"]
return_free = previous["return_free"]


def fan(y, modulus):
    """One representative per exponent class giving a child modulo modulus."""
    period = 2 * modulus
    for exponent in range(1, period + 1):
        numerator = (y << exponent) - 1
        if numerator % 3 == 0:
            yield exponent, numerator // 3 % modulus


def transport_square(row):
    """Push a squared, height-normalized observable over one common edge.

    Store y^2 times the observable on the residue ring. This cancels heights.
    """
    modulus = len(row)
    repeat = F(1, 4 ** (2 * modulus))
    return [
        sum((F(9, 4**e) * row[v] for e, v in fan(y, modulus)), F(0)) / (1 - repeat)
        for y in range(3 * modulus)
    ]


def split_row(atoms):
    """Compute ordered distinct-branch flux directly, including repeat classes."""
    modulus = len(atoms)
    repeat = F(1, 4**modulus)
    row = []
    for y in range(3 * modulus):
        entries = [F(3, 2**e) * atoms[v] for e, v in fan(y, modulus)]
        totals = [entry / (1 - repeat) for entry in entries]
        distinct = sum((left * right for i, left in enumerate(totals)
                        for j, right in enumerate(totals) if i != j), F(0))
        squares = sum((a*a for a in entries), F(0)) / (1 - repeat**2)
        same_class = 2 * repeat / (1 - repeat) * squares
        row.append(distinct + same_class)
    return row


def verify():
    layers = atom_layers(4)
    # Finite instances of positive transfer of the marginal floor.
    for n in range(1, 5):
        floor = min(a for r, a in enumerate(layers[n]) if r % 3)
        for j in range(5-n):
            later = layers[n+j]
            earlier = layers[1+j]
            assert all(a >= floor * earlier[r % len(earlier)] / 2
                       for r, a in enumerate(later))
    parts = [[F(1)]]
    count = 0
    for k in range(1, 5):
        mod = 3**k
        mask = {y for y in range(1, mod, 2) if return_free(y, k)}
        parts = [transport_square(row) for row in parts] + [split_row(layers[k-1])]
        for residue in range(mod):
            assert sum(row[residue] for row in parts) == layers[k][residue]**2
        energy = sum((layers[k][y] / y)**2 for y in mask)
        assert energy == sum(row[y] / y**2 for row in parts for y in mask)

        budget = 3*k + 2
        groups = forward_sources(k, budget, mask)
        literal = defaultdict(F)
        grouped = defaultdict(F)
        for y in mask:
            for path, w in groups[y].items():
                for other, v in groups[y].items():
                    time = next(i for i in range(k+1) if path[i] == other[i])
                    literal[time, path[time]] += w*v
                    count += 1
            by_branch = defaultdict(lambda: defaultdict(F))
            retained = F(0)
            for path, exponent in inverse(y, k, budget):
                weight = F(mod, y << exponent)
                retained += weight
                grouped[0, path[0]] += weight**2
                for t in range(1, k+1):
                    by_branch[t, path[t]][path[t-1]] += weight
            # The geometric moment bounds all omitted source mass for this root.
            assert 0 <= layers[k][y] / y - retained <= F(9**k, y) * F(2, 3)**budget
            for key, branch in by_branch.items():
                total = sum(branch.values())
                value = sum(a * (total-a) for a in branch.values())
                if value:
                    grouped[key] += value
        assert grouped == literal
        for t, row in enumerate(parts):
            assert sum(w for (s, _), w in literal.items() if s == t) <= sum(
                row[y] / y**2 for y in mask)
    assert count == 4983
    print(f"{count} ordered pairs by time and integer state; four full rational flux layers passed.")


if __name__ == "__main__":
    verify()
