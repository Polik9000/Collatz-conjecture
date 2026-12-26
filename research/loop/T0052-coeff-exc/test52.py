"""T0052 test: exceptions V_d = {n >= 2 : kappa(n) < inf, T^kappa n >= n} for T_d (3x+d).

Checks, for odd d coprime to 3 and 2 <= n <= N:
 (1) per n with kappa finite: sigma(n) == kappa(n)  <=>  n not in V_d          (terras_iff)
 (2) per n: (sigma finite => sigma == kappa)  <=>  (n in V_d => sigma = inf)  (marshall_iff)
 (3) every n in V_d: 3 n (2^k - 3^a) <= d a 3^a                              (exc_bound, rho -> d rho)
 (4) the minimum of every cycle of T_d (min >= 2) lies in V_d                  (cycle_min_exc)
 (5) cycles with a second exception (non-minimal element in V_d): such an element has finite sigma,
     so Marshall's form fails for that d (consistent with marshall_cycle_unique_exc).
"""
import sys

def T(d, x):
    return x // 2 if x % 2 == 0 else (3 * x + d) // 2

def kappa(d, n, cap):
    a, p3, p2 = 0, 1, 1
    x = n
    for j in range(cap + 1):
        if p3 < p2:
            return j, a, x
        if x % 2:
            a += 1; p3 *= 3
        p2 *= 2
        x = T(d, x)
    return None, None, None

def sigma(d, n, cap):
    """first k with T^k n < n; None if the orbit returns to a value seen (cycle) without dropping,
    or cap reached (reported separately)."""
    x, seen = n, set()
    for k in range(cap + 1):
        if x < n:
            return k, False
        if x in seen:
            return None, False      # periodic, never below n: sigma = inf
        seen.add(x)
        x = T(d, x)
    return None, True               # undecided

def cycles(d, N, cap):
    found = {}
    for n in range(1, N + 1):
        x, seen = n, {}
        for k in range(cap):
            if x in seen:
                break
            seen[x] = k
            x = T(d, x)
        else:
            continue
        cyc, y = [], x
        while True:
            cyc.append(y); y = T(d, y)
            if y == x:
                break
        m = min(cyc)
        found[m] = cyc
    return found

def main():
    N = int(sys.argv[1]) if len(sys.argv) > 1 else 20000
    D = int(sys.argv[2]) if len(sys.argv) > 2 else 200
    CAP = 5000
    tot_exc = tot_undec = viol = 0
    marshall_ok_ds, cyc_second = [], []
    for d in range(1, D, 2):
        if d % 3 == 0:
            continue
        exc, marshall_ok = [], True
        for n in range(2, N + 1):
            k, a, xk = kappa(d, n, CAP)
            s, undec = sigma(d, n, CAP)
            if undec:
                tot_undec += 1
                continue
            isexc = k is not None and xk >= n
            if isexc:
                exc.append(n)
                if 3 * n * (2 ** k - 3 ** a) > d * a * 3 ** a:
                    viol += 1; print("exc_bound violated", d, n)
            if k is not None and ((s == k) == isexc):
                viol += 1; print("terras_iff violated", d, n)
            lhs = (s is None) or (s == k)
            rhs = (not isexc) or (s is None)
            if lhs != rhs:
                viol += 1; print("marshall_iff violated", d, n)
            if not lhs:
                marshall_ok = False
        tot_exc += len(exc)
        if marshall_ok:
            marshall_ok_ds.append(d)
        excset = set(exc)
        for m, cyc in cycles(d, min(N, 3000), CAP).items():
            if m < 2:
                continue
            if m not in excset:
                viol += 1; print("cycle_min_exc violated", d, m)
            second = [y for y in cyc if y != m and y in excset]
            if second:
                cyc_second.append((d, m, len(cyc), second[:3]))
        if d == 1:
            print("d=1: exceptions in [2,%d]:" % N, exc)
    print("N =", N, "d <", D, "exceptions total:", tot_exc, "undecided sigma:", tot_undec)
    print("d with Marshall's form on [2,N]:", marshall_ok_ds)
    print("cycles with a second exception:", len(cyc_second), cyc_second[:8])
    print("violations:", viol)
    sys.exit(1 if viol else 0)

main()
