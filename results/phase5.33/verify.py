"""Finite exact regressions for intermediate Syracuse fibers (no analytic floors assumed)."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache


def orbit(q, n):
    states, word = [q], []
    for _ in range(n):
        v = 3 * states[-1] + 1
        power = v & -v
        states.append(v // power)
        word.append(power.bit_length() - 1)
    return states, word


@lru_cache(None)
def leaves(y, n, total):
    if n == 0:
        return (y,) if total == 0 else ()
    sources = []
    for a in range(1, total - n + 2):
        numerator = (y << a) - 1
        if numerator % 3 == 0:
            sources.extend(leaves(numerator // 3, n - 1, total - a))
    assert len(set(sources)) == len(sources)
    return tuple(sources)


def remainder(word):
    value, power = 0, 1
    for a in word:
        value = 3 * value + power
        power <<= a
    return value


def weight(states):
    product = F(1)
    for x in states[:-1]:
        product *= F(3*x, 3*x+1)
    return product


def check_bin(y, n, S, forward=True):
    X = F(y << S, 3**n)
    qs = leaves(y, n, S)
    if forward:
        brute = set()
        for q in range(1, int(X)+1, 2):
            states, word = orbit(q, n)
            if states[-1] == y and sum(word) == S:
                brute.add(q)
        assert brute == set(qs)
    paths = [orbit(q, n) for q in qs]
    for t in range(n+1):
        s = n-t
        counts, restricted = Counter(), Counter()
        for states, word in paths:
            q, z = states[0], states[t]
            B, C = sum(word[:t]), sum(word[t:])
            Z = F(y << C, 3**s)
            rin, rout = remainder(word[:t]), remainder(word[t:])
            assert (z << B) == 3**t*q + rin
            assert (y << C) == 3**s*z + rout
            assert remainder(word) == 3**s*rin + (rout << B)
            assert weight(states)/q == 1/X
            assert 0 < z == Z*weight(states[t:]) <= Z
            if len(set(states[t:-1])) == s:
                # The j-th smallest distinct positive odd departure is at least 2j+1.
                lower = F(1)
                for j in range(s):
                    lower *= F(3*(2*j+1), 3*(2*j+1)+1)
                assert Z*lower <= z
            for j in range(t+1):
                u, D = states[j], sum(word[j:t])
                rem = remainder(word[j:t])
                assert (z << D) == 3**(t-j)*u + rem
                assert ((z << D)-rem) % 3**(2+t-j) == 3**(t-j)*(u%9)
                assert ((3**(t-j)*(u % (1 << (D+2)))+rem) % (1 << (D+2))) == ((z%4) << D)
            counts[z] += 1
            if t and min(states[:t]) >= z:
                restricted[z] += 1
            assert (rin - (z << B)) % 3**t == 0
        for z, count in counts.items():
            suffix, word = orbit(z, s)
            C = sum(word)
            B = S-C
            assert F(count)/X == weight(suffix)*F(3**t, z << B)*len(leaves(z,t,B))
            assert restricted[z]/X <= 1/X + F(t,6*z)
        for L in (1,3,9,27,81):
            rows, residues = defaultdict(Counter), Counter()
            pair_types = Counter()
            for z, nz in counts.items():
                C = sum(orbit(z,s)[1])
                rows[C][z%L] += nz
                residues[z%L] += nz
                assert (z%L or L) <= z
                for w, nw in counts.items():
                    if z%L == w%L:
                        kind = 'equal' if z==w else ('same' if z.bit_length()==w.bit_length() else 'cross')
                        pair_types[kind] += nz*nw
            assert sum(v*v for v in residues.values()) == sum(pair_types.values())
            assert pair_types['equal'] == sum(v*v for v in counts.values())
            if L >= max(counts, default=0):
                assert not pair_types['same'] and not pair_types['cross']
            for C,row in rows.items():
                Z = F(y << C,3**s)
                for r, count in row.items():
                    reps = [z for z in counts if z%L==r and sum(orbit(z,s)[1])==C]
                    assert len(reps) <= 1+Z/(2*L)
                    if L>Z:
                        assert len(reps)==1
                    cap = (2*t+3)*F(3,2)**t/Z
                    assert count/X <= len(reps)*cap
    return len(qs)


def check_constructed_measure():
    # Finite bands chosen with positive counts at every visited unit.
    y, d, S = 5, 2, 45
    frontier = {y:F(1)}
    for _ in range(2):
        nxt = {}
        for v, mass in frontier.items():
            bands = [D for D in (9,12,15) if leaves(v,d,D)]
            assert bands
            for D in bands:
                fiber = leaves(v,d,D)
                for q in fiber:
                    z = q if q%3 else 4*q+1
                    states, word = orbit(z,d)
                    assert states[-1]==v and z%3 and sum(word)==D+2*(q%3==0)
                    assert z not in nxt
                    nxt[z] = mass / (len(bands)*len(fiber))
        assert sum(nxt.values()) == 1
        frontier = nxt
    law = {}
    for z, mass in frontier.items():
        C = sum(orbit(z,2*d)[1])
        fiber = leaves(z,3,S-C)
        assert fiber
        for q in fiber:
            assert q not in law
            states, word = orbit(q,2*d+3)
            assert states[-1]==y and sum(word)==S and states[3]==z
            law[q] = mass/len(fiber)
    assert sum(law.values())==1
    unit_mass = F(3**(2*d+3), y << S)
    scale = unit_mass / max(law.values())
    assert all(scale*p<=unit_mass for p in law.values())
    assert any(q%3==0 for q in law)
    # Check the two tail counts used in (5) with no asymptotic constants.
    for t in (3, 5):
        cut_mass = Counter()
        for q, prob in law.items():
            cut_mass[orbit(q,t)[0][-1]] += prob
        multiplicity = {}
        for z in cut_mass:
            C = sum(orbit(z,2*d+3-t)[1])
            multiplicity[z] = len(leaves(z,t,S-C))
        for threshold in (1, 4, 20, 100):
            small = sum(p for z,p in cut_mass.items() if multiplicity[z]<threshold)
            large = sum(p for z,p in cut_mass.items() if multiplicity[z]>threshold)
            assert small <= len(cut_mass)*threshold*max(law.values())
            assert large <= sum(multiplicity.values())*max(cut_mass.values())/threshold
    # The majority choice at a single seed total preserves at least half.
    for total in (9,12,15):
        group = leaves(y,d,total)
        units = [z for z in group if z%3]
        shifted = [4*z+1 for z in group if not z%3]
        chosen = max((units, shifted), key=len)
        assert 2*len(chosen)>=len(group)
        totals = {sum(orbit(z,d)[1]) for z in chosen}
        assert len(totals)<=1 and totals<={total,total+2}


def verify():
    for y in (1,3,5,7,13,27,53):
        for n in range(1,5):
            for S in range(n,2*n+3):
                check_bin(y,n,S)
    assert check_bin(1,10,23)==13
    states = Counter(orbit(q,5)[0][-1] for q in leaves(1,10,23))
    assert states[1]==4
    assert [sum(v for z,v in states.items() if z%3==r) for r in (1,2)]==[7,6]
    merged = Counter(orbit(q,8)[0][-1] for q in leaves(5,10,28))
    assert sum(merged.values()) == 102 and merged[17] == 60
    for s in range(1,100):
        scale = F(4,3)**s
        modulus = 1
        while modulus <= scale:
            modulus *= 3
        assert F(modulus,3) <= scale < modulus
    assert max(orbit(27,45)[0]) > 100*27
    check_constructed_measure()
    for k in (3,10,100):
        bins = [F(1,k)]*k
        assert bins[0]/sum(bins)==F(1,k) and bins[0]/bins[0]==1
        assert sum(F(1,k)**2 for _ in bins)==F(1,k)
        assert sum(bins)**2==1  # All distinct labels merge at one state.
    print("Phase 5.33 exact checks passed")


if __name__ == "__main__":
    verify()
