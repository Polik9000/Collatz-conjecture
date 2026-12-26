"""
Celociselny "stin" polynomialni obdoby nad F2[x] (Hicks-Mullen-Yucas-Zavislak, Snapp-Tracy).

Polynom f v F2[x] ztotoznime s cislem n = f(2) (koeficienty = bity).  Pak
  (x+1) f   <->  n XOR 2n      (nasobeni 3 bez prenosu),
  ((x+1) f + 1)/x  <->  ((n XOR 2n) XOR 1) >> 1  =  ((n XOR 2n) - 1)/2   pro liche n.

Lemma (jednoradkove): n XOR 2n = 3n - 2 (n AND 2n), tedy pro liche n
   H(n) := ((n XOR 2n) - 1)/2 = T_{-1}(n) - (n AND 2n),   T_{-1}(n) = (3n-1)/2.
Proto H(n) <= T_{-1}(n) < T_{+1}(n) a H(n) = T_{-1}(n) prave kdyz n nema dve sousedni
jednicky ve dvojkovem zapisu ("fibbinarni" cislo).  H(n) = T_{+1}(n) nenastane nikdy.

Skript lemma overi pro vsechna licha n < 2^LIM a spocita, kolik startu n < 2^B ma celou drahu
polynomialni obdoby (az do 1) totoznou s drahou 3n-1, resp. 3n+1.
"""
LIM = 22
B = 16


def H(n):
    return n >> 1 if n % 2 == 0 else ((n ^ (n << 1)) ^ 1) >> 1


def T(n, d):
    return n >> 1 if n % 2 == 0 else (3 * n + d) >> 1


bad = 0
eq_minus = eq_plus = 0
for n in range(1, 1 << LIM, 2):
    h = H(n)
    if h != (3 * n - 1) // 2 - (n & (n << 1)):
        bad += 1
    fib = (n & (n << 1)) == 0
    if (h == T(n, -1)) != fib:
        bad += 1
    eq_minus += (h == T(n, -1))
    if h == T(n, +1):
        eq_plus += 1
print(f"licha n < 2^{LIM}: poruseni lemmatu = {bad}; H = T_-1 v {eq_minus} pripadech "
      f"(= pocet lichych fibbinarnich cisel); H = T_+1 v {eq_plus} pripadech")

# cele drahy
same_minus = same_plus = 0
for n in range(1, 1 << B):
    a = b = c = n
    okm = okp = True
    steps = 0
    while a != 1:
        a2 = H(a)
        if okm and T(b, -1) != a2:
            okm = False
        if okp and T(c, +1) != a2:
            okp = False
        a = a2
        b = T(b, -1) if okm else b
        c = T(c, +1) if okp else c
        steps += 1
        if steps > 10 ** 4:
            raise RuntimeError("polynomialni draha nedosla k 1")
    same_minus += okm
    same_plus += okp
print(f"starty 1 <= n < 2^{B}: cela draha obdoby nad F2[x] (do 1) = draha 3n-1: {same_minus}, "
      f"= draha 3n+1: {same_plus}  (z {2**B - 1})")
