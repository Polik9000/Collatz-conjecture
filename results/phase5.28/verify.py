"""Finite exact audits. From the root use PYTHONPATH=src python results/phase5.28/verify.py.

Depth <= 4, total valuation < 3K+2, odd sources < 2**14, seed
fixtures <= 64 with a 512-step limit. Suggested limits: 60 s, 256 MiB.
"""
from collections import defaultdict
from fractions import Fraction as F
from math import comb
from pathlib import Path
from runpy import run_path

from collatz_research.core import accelerated_step

BASE = Path(__file__).resolve().parents[1]
atom_layers = run_path(str(BASE / "phase5.27/verify.py"))["atom_layers"]


def successor(x):
    return accelerated_step(x)[0]


def return_free(y, depth, step=successor):
    state = y
    for _ in range(depth):
        state = step(state)
        if state == y:
            return False
    return True


def inverse(y, depth, budget):
    """Enumerate positive inverse words with total exponent strictly below budget."""
    if depth == 0:
        yield (y,), 0
        return
    for e in range(1, budget - depth + 1):
        numerator = (y << e) - 1
        if numerator % 3 == 0:
            for path, used in inverse(numerator // 3, depth - 1, budget - e):
                yield path + (y,), used + e


def forward_sources(k, budget, mask):
    groups = defaultdict(dict)
    for q in range(1, 1 << budget, 2):
        path = [q]
        total = 0
        weight = F(1, q)
        for _ in range(k):
            state = path[-1]
            nxt, e = accelerated_step(state)
            total += e
            if total >= budget:
                break
            weight *= F(3 * state, 3 * state + 1)
            path.append(nxt)
        if len(path) == k + 1 and path[-1] in mask:
            groups[path[-1]][tuple(path)] = weight
    return groups


def fixed_seed_targets():
    sets = []
    for seed in range(1, 65):
        state = seed // (seed & -seed)
        seen = set()
        for _ in range(512):
            if state in seen:
                assert state == 1
                break
            seen.add(state)
            state = successor(state)
        else:
            raise AssertionError("bounded fixture unfinished")
        sets.append(seen)
    return sets


def verify():
    layers = atom_layers(4)
    fixtures = fixed_seed_targets()
    # Synthetic period three exercises the mask convention independent of Collatz.
    cycle = {7: 9, 9: 11, 11: 7, 5: 7}
    assert return_free(7, 2, cycle.get) and not return_free(7, 3, cycle.get)
    assert return_free(5, 6, cycle.get) and not return_free(1, 1)
    source_pairs = 0
    partial = {}
    for k in range(1, 5):
        mod = 3**k
        budget = 3*k + 2
        mask = {y for y in range(1, mod, 2) if return_free(y, k)}
        full = {y: layers[k][y] / y for y in mask}
        groups = forward_sources(k, budget, mask)
        # Exact discarded geometric probability from the negative binomial law.
        tail = 1 - sum(F(comb(a-1, k-1), 2**a) for a in range(k, budget))
        assert tail <= 3**k * F(2, 3)**budget
        energy = sum(h*h for h in full.values())
        assert sum(layers[k][y]/y for y in range(1, mod, 2)) <= 5*(k+1)
        for m in (1, 8, 32, 64):
            targets = set.union(*fixtures[:m])
            # Assign the shared tail to its first seed exactly once.
            charged = set()
            small_energy = F(0)
            for path in fixtures[:m]:
                small_energy += sum(full[y]**2 for y in (path & mask) - charged)
                charged.update(path)
            assert small_energy + sum(full[y]**2 for y in mask - targets) == energy

        first = [F(0)] * (k+1)
        prefix_totals = [F(0)] * (k+1)
        partial[k] = {}
        for y in mask:
            paths = {}
            for path, a in inverse(y, k, budget):
                assert path not in paths
                paths[path] = F(mod, y << a)
            assert paths == groups[y]
            mass = sum(paths.values(), F(0))
            partial[k][y] = mass
            assert 0 <= full[y] - mass <= mod * tail / y
            for path, w in paths.items():
                for other, v in paths.items():
                    t = next(i for i in range(k+1) if path[i] == other[i])
                    first[t] += w*v
                    source_pairs += 1
            for t in range(k+1):
                at_t = defaultdict(F)
                for path, weight in paths.items():
                    at_t[path[t]] += weight
                prefix_totals[t] += sum(a*a for a in at_t.values())
        assert all(sum(first[:t+1]) == value for t, value in enumerate(prefix_totals))
        assert sum(first) == sum(a*a for a in partial[k].values()) <= energy
        if k >= 2:
            common = mask & partial[k-1].keys()
            mixed = sum(layers[k-1][y] * full[y] / y for y in common)
            previous_tail = 1 - sum(F(comb(a-1, k-2), 2**a)
                                    for a in range(k-1, 3*(k-1)+2))
            error = sum((3**(k-1)*previous_tail*full[y]
                         + mod*tail*partial[k-1][y])/y for y in common)
            truncated = sum(partial[k-1][y]*partial[k][y] for y in common)
            assert 0 <= mixed - truncated <= error
    assert source_pairs > 0
    print(f"Four exact layers, 64 seed paths and {source_pairs} ordered pairs passed.")


if __name__ == "__main__":
    verify()
