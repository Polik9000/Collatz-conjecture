"""
Kontrola lemmat o omezenem prenosu (presna aritmetika) pro vsechna n < 2^18:
  L1  c <= 1: bitova delka T_c(n) <= bitova delka n
  L2  c >= 2: bitova delka T_c(n) <= bitova delka n + 1  (a rovnost nastava)
  L3  T_c(n) <= T(n) a T_c(n) = T(n) (mod 2^c)
  L4  d = -1, kazde c >= 0: beh lichych kroku z licheho n != 1 ma delku presne v2(n-1)
  L5  d = +1, kazde c >= 1: beh lichych kroku z licheho n ma delku presne v2(n+1)
      (pri c = 0 je to v2(n-1), protoze T_0 je zobrazeni z F2[x])
  L6  c = 1: T_{1,+1}(n) = T_{1,-1}(n) XOR 1 pro liche n
  L7  cyklus s maximem < 2^(c-1) je pravy celociselny cyklus (prenos je pak presny)
"""
from prenos_lib import T, needed_c

def v2(m):
    return (m & -m).bit_length() - 1

LIM = 1 << 18
grow = {c: False for c in range(2, 9)}
for n in range(1, LIM):
    L = n.bit_length()
    for d in (1, -1):
        Tz = T(n, -1, d)
        for c in range(0, 9):
            t = T(n, c, d)
            if c <= 1:
                assert t.bit_length() <= L
            else:
                assert t.bit_length() <= L + 1
                if t.bit_length() == L + 1:
                    grow[c] = True
            assert t <= Tz and (Tz - t) % (1 << c) == 0
assert all(grow.values())
print("L1-L3 ok")

for c in range(0, 9):
    for n in range(3, LIM, 2):
        for d in (1, -1):
            if d == -1 or c >= 1:
                m = v2(n - 1) if d == -1 else v2(n + 1)
            else:
                m = v2(n - 1)
            x = n
            for _ in range(m):
                assert x & 1, (c, d, n)
                x = T(x, c, d)
            assert x & 1 == 0, (c, d, n)
print("L4-L5 ok (c = 0..8)")

for n in range(1, LIM, 2):
    assert T(n, 1, 1) == T(n, 1, -1) ^ 1
print("L6 ok")

for n in range(1, LIM):
    for d in (1, -1):
        c = needed_c(n, d)
        assert c <= n.bit_length() + 1
print("L7 ok: pro n s L bity staci c = L+1 kol prenosu, aby byl krok presny")
