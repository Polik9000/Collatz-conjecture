"""
OVERENI (oponent): nezavisla kontrola Vety 1 a Vety 2 (oddily 1 a 3a README).

Nepouziva zkratku f XOR (f >> 1); pocita primo s polynomy nad F2 (bezprenosove nasobeni
a deleni x), presne v Python int. Kontroluje:
  (A) Veta 1 pro vsechna f != 0 stupne <= 16: dojde do 1, sudych kroku presne deg f,
      kroku nejvys d(d+3)/2, na kazde hladine e nejvys e lichych kroku za sebou.
  (B) Veta 2 (T(f) = ((x+1) f + r)/x pro liche f): pro vsechna r s r(0) = 1, deg r <= 5,
      a vsechna f stupne <= 12: draha skonci ve stupni <= deg r a ten uz neopusti;
      vypis cyklu pro r z tabulky README.
  (C) Identity zaokrouhleni pro VSECHNA cela n (i zaporna), nejen n >= 1.
  (D) Bez prenosu jsou obe varianty stejne: (n XOR (2n+1))/2 = ((n-1) XOR 2n)/2 = n XOR (n>>1)
      pro liche n >= 1, tj. "F2[x] = 3n-1 bez prenosu" plati stejne pro 3n+1 = n + (2n+1).
"""


def clmul(a, b):
    r = 0
    while b:
        if b & 1:
            r ^= a
        a <<= 1
        b >>= 1
    return r


def deg(f):
    return f.bit_length() - 1


def step(f, r=1):
    if f & 1 == 0:
        return f >> 1                       # f / x
    g = clmul(0b11, f) ^ r                  # (x+1) f + r
    assert g & 1 == 0
    return g >> 1


def check_A(D=16):
    for f0 in range(1, 1 << (D + 1)):
        d = deg(f0)
        f, steps, evens, run, maxrun = f0, 0, 0, 0, {}
        while f != 1:
            e = deg(f)
            if f & 1:
                run += 1
                maxrun[e] = max(maxrun.get(e, 0), run)
            else:
                run = 0
                evens += 1
            g = step(f)
            assert deg(g) <= e
            f = g
            steps += 1
        assert evens == d and steps <= d * (d + 3) // 2
        assert all(m <= e for e, m in maxrun.items())
    print(f"(A) ok: Veta 1 pro vsech {(1 << (D + 1)) - 1} polynomu stupne <= {D} (prima polynomialni aritmetika)")


def poly(m):
    if m == 0:
        return "0"
    t = []
    for i in range(m.bit_length() - 1, -1, -1):
        if (m >> i) & 1:
            t.append("1" if i == 0 else ("x" if i == 1 else f"x^{i}"))
    return "+".join(t)


def check_B(RD=5, FD=12):
    for r in range(1, 1 << (RD + 1), 2):
        dr = deg(r)
        cycles = set()
        for f0 in range(0, 1 << (FD + 1)):
            f, seen, entered = f0, {}, False
            while f not in seen:
                seen[f] = len(seen)
                if deg(f) <= dr:
                    entered = True
                elif entered:
                    raise AssertionError(("opustila", r, f0))
                f = step(f, r)
            cyc, g = [f], step(f, r)
            while g != f:
                cyc.append(g); g = step(g, r)
            assert all(deg(h) <= dr for h in cyc), (r, f0)
            cycles.add(tuple(sorted(cyc)))
        if r in (0b11, 0b101, 0b111, 0b1011, 0b1101, 0b10011, 0b100101):
            print(f"   r = {poly(r)}: cykly " + "; ".join("{" + ", ".join(poly(h) for h in c) + "}" for c in sorted(cycles)))
    print(f"(B) ok: Veta 2 pro vsechna r s r(0)=1, deg r <= {RD}, a vsechna f stupne <= {FD}")


def check_C(LIM=100000):
    for n in range(-LIM, LIM):
        e = n % 2
        t_minus = n // 2 if e == 0 else (3 * n - 1) // 2
        t_plus = n // 2 if e == 0 else (3 * n + 1) // 2
        assert t_minus == (3 ** e * n) // 2
        assert t_plus == -((-(3 ** e) * n) // 2)
    print(f"(C) ok: T_-1(n) = floor(3^e n/2), T_+1(n) = ceil(3^e n/2) pro vsechna |n| < {LIM} (i zaporna)")


def check_D(LIM=1 << 20):
    for n in range(1, LIM, 2):
        g = n ^ (n >> 1)
        assert (n ^ (2 * n + 1)) >> 1 == g
        assert ((n - 1) ^ (2 * n)) >> 1 == g
    print("(D) ok: bez prenosu dava 3n+1 = n + (2n+1) i 3n-1 = (n-1) + 2n stejne zobrazeni n XOR (n>>1)")


if __name__ == "__main__":
    check_C()
    check_D()
    check_B()
    check_A()
