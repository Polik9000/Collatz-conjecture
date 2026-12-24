"""T0027: exact strong 2-adic size conditions for a rational cycle x_i = N_i / D (D odd, coprime to 3):
  pairs:    2^{v2(z)} 3^{v3(z)} D <= |z|,  z = N_i - N_j and z = N_i + N_j, for all i < j   (an integer z != 0 has |z| >= 2^{v2(z)} 3^{v3(z)})
  partners: the same for z = N_i q - p D, every rho = p/q in PART with z != 0.
(The quotient x_i - x_j = z / D: for a true integer cycle D = 1 and these are exactly the 2- and 3-adic size conditions.)
Returns (pair violations, partner violations); with early=True stops at the first violation."""
import sys
sys.set_int_max_str_digits(0)
def v2(z): return (z & -z).bit_length() - 1
def odd3(z):                  # z with all factors 2 and 3 removed (z > 0)
    z >>= v2(z)
    while z % 3 == 0: z //= 3
    return z
def strong(N, D, rhos, early=False, sums=False):
    u = len(N); bad = 0; badp = 0
    for i in range(u):
        Ni = N[i]
        for j in range(i + 1, u):
            z = abs(Ni - N[j])
            if odd3(z) < D:
                bad += 1
                if early: return bad, badp
            if sums and odd3(Ni + N[j]) < D:     # sums: x_i + x_j = x_i - (-x_j)
                bad += 1
                if early: return bad, badp
    for rho in rhos:
        p, q = rho.numerator, rho.denominator
        for i in range(u):
            z = abs(N[i] * q - p * D)
            if z and odd3(z) < D:
                badp += 1
                if early: return bad, badp
    return bad, badp
