"""Finite exact checks for the offset law and the off-path subtraction.

Limits: depth 4 (81 classes), inverse exponents at most 5 in the partial
tree, direct oracle leaves <= 255, at most 512 forward odd steps per fixture.
All arrays and loops are bounded by those constants; no timeout is a verdict.
"""
from fractions import Fraction as F
from math import prod

from collatz_research.core import accelerated_step, collatz_step


def atom_layers(depth):
    """Push the probability law forward by B -> (1+3B)/2**e."""
    mass = [F(1)]
    layers = [mass]
    for _ in range(depth):
        mod = 3 * len(mass)
        period = 2 * len(mass)
        out = [F(0)] * mod
        for e in range(1, period + 1):
            # All larger exponents in the same class form a geometric series.
            weight = F(1 << (period - e), (1 << period) - 1)
            inverse = pow(2, -e, mod)
            for residue, probability in enumerate(mass):
                out[(1 + 3 * residue) * inverse % mod] += weight * probability
        assert sum(out) == 1
        assert all(sum(out[r::len(mass)]) == m for r, m in enumerate(mass))
        layers.append([mod * value for value in out])
        mass = out
    return layers


def inverse_leaves(y, depth):
    leaves = [(y, (), F(1))]
    for _ in range(depth):
        children = []
        for parent, path, weight in leaves:
            for e in range(1, 6):
                numerator = (parent << e) - 1
                if numerator % 3 == 0:
                    child = numerator // 3
                    assert accelerated_step(child) == (parent, e)
                    children.append((child, path + (parent,), weight * F(3, 1 << e)))
        leaves = children
    return leaves


def trace(seed):
    path = [seed]
    for _ in range(512):
        if path[-1] == 1:
            return path
        path.append(accelerated_step(path[-1])[0])
    raise AssertionError("fixture exceeds the 512-step bound")


def ordinary_odd_step(x):
    y = collatz_step(x)
    while y % 2 == 0:
        y = collatz_step(y)
    return y


def verify():
    layers = atom_layers(4)

    def profile(y, k):
        row = layers[k + 1]
        return row[y % len(row)] / y

    for k, row in enumerate(layers[1:], 1):
        assert max(row) == row[-1] < F(5, 3) * F(3, 2)**k

    checks = 0
    for seed in range(3, 128, 2):
        segment = trace(seed)
        for length in range(1, min(6, len(segment) - 2) + 1):
            block = segment[:length + 1]
            y = block[-1]
            for k in range(4):
                t = max(0, length - k)
                correction = prod((F(3*x, 3*x+1) for x in block[t:-1]), start=F(1))
                residual = profile(y, k) - correction * profile(block[t], k-length+t)
                # Independently partition the full law by its first departure
                # from the prescribed reverse path. Collapse only equal
                # residues, retaining all large exponents in the same class.
                first_exit = F(0)
                prefix_weight = F(1)
                for j in range(min(k, length)):
                    parent, spine_child = block[-1-j], block[-2-j]
                    exact_e = accelerated_step(spine_child)[1]
                    row = layers[k-j]
                    period = 2*len(row)
                    for e in range(1, period+1):
                        numerator = (parent << e)-1
                        if numerator % 3:
                            continue
                        cls = F(1 << (period-e), (1 << period)-1)
                        if (exact_e-e) % period == 0:
                            cls -= F(1, 1 << exact_e)
                        first_exit += prefix_weight*3*cls*row[numerator//3 % len(row)]/y
                    prefix_weight *= F(3, 1 << exact_e)
                assert first_exit == residual
                off_mass = F(0)
                all_leaves = set()
                for z, path, weight in inverse_leaves(y, k):
                    assert z not in all_leaves
                    all_leaves.add(z)
                    actual = tuple(reversed(path))
                    position = z
                    for nxt in actual:
                        position = ordinary_odd_step(position)
                        assert position == nxt
                    prescribed = (block[0] in (z,) + actual
                                  if k >= length else z == block[t])
                    if not prescribed:
                        assert z not in block and block[0] not in actual
                        off_mass += weight * layers[1][z % 3] / y
                assert 0 <= off_mass <= residual
                # Independently enumerate small forward starts with bounded letters.
                for z in range(1, 256, 2):
                    v = z
                    eligible = True
                    for _ in range(k):
                        nxt = ordinary_odd_step(v)
                        eligible &= 3*v+1 <= 32*nxt
                        v = nxt
                    assert (z in all_leaves) == (eligible and v == y)
                checks += 1

    # One explicit growing-valuation CRT representative for each k.
    for k in range(1, 13):
        power = 3**k
        multiplier = next(m for m in range(1, 49) if m % 3 and m*power % 16 == 15)
        x = (power*multiplier-1)//2
        y, e = accelerated_step(x)
        b, second_e = accelerated_step(y)
        assert e == second_e == 1 and y < 2*x <= b
        z = (4*x+2)*2**(k-1)//3**(k-1) - 1
        assert z % 3 and z % 2
        pos = z
        for _ in range(k-1):
            pos, e = accelerated_step(pos)
            assert e == 1
        assert pos == 4*x+1 and accelerated_step(pos)[0] == y
        assert trace(b)[-1] == 1

    # Published finite convergent fixtures. No density is estimated here.
    for seed in (200087, 200231):
        path = trace(seed)
        assert len(path) - 1 == 28
        assert path[1] < 2*seed < path[2]
        assert sum(accelerated_step(x)[1] for x in path[:-1]) == 62
    starts = (23681417, 213132761, 639398285)
    for seed, first in zip(starts, (56899583, 432081215, 1458274103)):
        path = trace(seed)
        assert 16859135 in path and next(x for x in path if x >= 2*seed) == first
        assert set(starts).intersection(path) == {seed}
    assert accelerated_step(1)[0] == 1 and accelerated_step(5)[0] == 1
    assert not inverse_leaves(3, 1)
    delayed = trace(1537)
    assert max(delayed[:46]) < 2*1537 <= delayed[46] == 3077
    climb = trace(2**16-1)
    assert all(accelerated_step(x)[1] == 1 for x in climb[:15])
    print(f"{checks} block/depth cases, four exact atom layers, twelve side branches, five literature fixtures passed.")


if __name__ == "__main__":
    verify()
