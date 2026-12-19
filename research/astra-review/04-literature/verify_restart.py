"""Exact finite checks for APPLICATION.md. Python 3.10+, standard library.
The B2/B3 inequalities, hX and effMeasure100 are INPUTS, not checked here.
Data: Marshall 4c5dfafd, grid111, and this project 3a95b0bc, grid3_114.
Run from any directory. No files written. Optional witness check in a checkout.
"""
from fractions import Fraction as F
from pathlib import Path

if not __debug__:
    raise SystemExit("Run without -O")

B2 = (
    (70, 76), (72, 84), (73, 84), (74, 84), (75, 84),
    (76, 84), (77, 84), (85, 91), (94, 99), (103, 107),
    (113, 120), (114, 120), (115, 120), (116, 120), (117, 124),
    (118, 124), (119, 124), (120, 125), (121, 127), (122, 128),
    (123, 128), (125, 130), (137, 143), (151, 158), (166, 174),
    (182, 186), (187, 194), (188, 196), (189, 196), (190, 196),
    (191, 196), (193, 197), (194, 199), (195, 200), (196, 206),
    (200, 206), (220, 224), (242, 249), (266, 274), (293, 299),
    (301, 308), (304, 310), (306, 313), (310, 318), (314, 321),
    (315, 322), (322, 328), (354, 362), (390, 398), (429, 435),
    (471, 478), (483, 491), (487, 495), (501, 512), (519, 526),
    (570, 577), (627, 634), (690, 699), (759, 766), (775, 782),
    (799, 805), (835, 842), (918, 929), (1010, 1018), (1111, 1120),
    (1222, 1231), (1344, 1352), (1478, 1486), (1626, 1634), (1789, 1798),
    (1968, 1976), (2164, 2174), (2381, 2392), (2619, 2629), (2881, 2895),
    (3169, 3178), (3485, 3494), (3834, 3843), (4217, 4228), (4639, 4651),
    (5103, 5113), (5613, 5626), (6174, 6183), (6792, 6806), (7471, 7483),
    (8218, 8231), (9040, 9054), (9944, 9959), (10938, 10952), (12032, 12043),
    (13235, 13248), (14558, 14573), (16014, 16028), (17615, 17627), (19377, 19395),
    (21314, 21327), (23446, 23458), (37763, 37775), (60821, 60836), (97951, 97965),
    (151960, 151978), (247533, 247549), (384012, 384028), (403213, 403231), (647476, 647493),
)
B3 = (
    (79, 88), (122, 135), (203, 216), (325, 340), (498, 512), (522, 539),
    (731, 747), (767, 785), (845, 866), (1185, 1203), (1244, 1268),
    (1371, 1390), (2141, 2159),
)
M = 117
D = F(1584962501, 10**9)
Q = 2**40
A, B, C = 4640282259296926456, 27444133206411171953, 205632218873398596256
H = 7941964418702608664581


def log_interval(r):
    # log((r+1)/(r-1)) = 2 atanh(1/r), positive geometric majorant
    t = 420
    lo = sum(F(2, (2*i+1)*r**(2*i+1)) for i in range(t))
    return lo, lo + F(2, (2*t+1)*r**(2*t+1)) / (1 - F(1, r*r))


def gaps():
    l2, u2 = log_interval(3)
    l3, u3 = log_interval(2)
    # Round outwards to keep Farey comparisons cheap.
    scale = 10**230
    L2, L3 = int(l2*scale), int(l3*scale)
    U2, U3 = int(u2*scale)+1, int(u3*scale)+1
    assert L2*100 > 69*scale and F(U3, L2) < D
    a, b, c, e = 1, 1, 2, 1
    for limit, lower in [(A, 117), (B, F(636, 10)), (C, F(803, 100)),
                         (H, F(21, 100)), (10**23, F(1, 2000)),
                         (10**100, F(1, 10**79))]:
        while b+e < limit:
            p, q = a+c, b+e
            if p*U2 < q*L3:
                a, b = p, q
            else:
                assert p*L2 > q*U3
                c, e = p, q
        assert c*b-a*e == 1 and b+e >= limit
        assert a*U2 < b*L3 and c*L2 > e*U3
        assert F((c*L2-e*U3)*2**71, scale) > lower
        print("K <", limit, "scaled gap >", lower, "upper neighbor", c, e)


def up(x):
    return -(-x.numerator // x.denominator)


def chain(t, length, grid2=B2, grid3=B3):
    y = [t*Q]
    for i in range(1, length):
        choices = [up(D*y[-1])]
        for r, grid in ((2, grid2), (3, grid3)):
            if i >= r:
                for n, bound in grid:
                    if y[-r] <= n*Q:
                        choices.append(y[-r]+up((D-1)*bound*Q)-r*Q+1)
        y.append(min(choices))
    assert all(v >= u for u, v in zip(y, y[1:]))
    return F(sum(y), Q)


def check():
    # Entropy and height constants in ORBIT-RESULTS.md, part A.
    assert 3**6309 < 2**10000
    assert 10000**10000 < 2**9500 * 6309**6309 * 3691**3691
    assert (F(21, 20) + F(1, 1024)) * F(19, 20) < F(999, 1000)
    assert len(B2) == len(set(B2)) == 105 and len(B3) == 13
    gaps()
    assert 63+F(54, 2**14) < F(636, 10)
    assert 8+F(109, 2**14) < F(803, 100)
    assert F(1, 8)+F(1, 16)+F(117, 2**14) < F(21, 100)
    assert F(117, 2**(128-71)) < F(1, 2000)
    assert F(117, 2**(360-71)) < F(1, 10**79)
    observed = []
    for t, length, ceiling, target in [
        (85, 54, 111*10**6, A), (85, 109, 109*10**17, B),
        (85, 115, 172*10**18, C), (74, 117, 172*10**18, C),
        (75, 116, 172*10**18, C), (128, 117, 172*10**19, H),
        (360, 117, 268*10**20, 10**23),
    ]:
        total = chain(t, length)+(M-length)*t
        assert total < ceiling < target
        observed.append(up(total))
        print("T, length, ceiling of sum incl. cuts:", t, length, up(total))
    assert observed == [
        110403308, 10811500021502744695, 171395692515464947139,
        171404296447880205872, 171401028361546354550, 1714071506368280918907,
        26782650522553500022491,
    ]
    G = sum(D**i for i in range(M))
    assert G < 5*10**23
    assert (F(69, 100)/G - F(1, 2**80))*10**100 > 10
    assert 2*M < 2**10
    # Sensitivity of this test, not a necessity statement for other proofs.
    assert chain(74, 118) > C
    assert chain(74, 117, grid3=B3[:-1]) > C
    assert chain(74, 117, grid2=(), grid3=()) > C
    print("All rational comparisons passed. Imported hypotheses not replayed.")


def witness():
    path = Path(__file__).resolve().parent / "../../../results/phase5.43/witness_2141_2159.txt"
    if not path.is_file():
        print("Optional check skipped: phase 5.43 witness absent.")
        return
    n, = [int(s) for s in path.read_text().splitlines() if s and not s.startswith("#")]
    assert 0 < n < 2**2141 and n % 2 == 1
    runs = []
    for _ in range(3):
        k = 0
        while n % 2:
            n = (3*n+1)//2
            k += 1
        runs.append(k)
        while n % 2 == 0:
            n //= 2
    assert sum(runs) == 2159
    print("Witness for the lower bound only:", runs)


if __name__ == "__main__":
    check()
    witness()
