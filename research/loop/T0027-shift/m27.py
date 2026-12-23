"""T0027 red team of the shift-mismatch theorem on positive cycles of U_d (d > 0), every shift 0 < h < u.
Statement checked (NOTES.md): with r = argmin of the walk H_t = t alpha - A_t, Delta_k = x_{k+h} - x_k, nu_k = v2(Delta_k):
 (F1) a_k = a_{k+h}  =>  nu_{k+1} = nu_k - a_k;
 (F2) 2^{nu_k} <= |Delta_k| < max(x_k, x_{k+h});
 (F3) max(x_k, x_{k+h}) <= x_r e^{2 Lambda} 2^{H_k + (alpha-1) h}  (H measured from r along one lap);
 (F6) x_r <= (d u / 3) e^Lambda / (e^Lambda - 1);
 (T)  u <= Q (alpha^{s+1} - 1)/(alpha - 1),  Q = log2(x_r e^{2 Lambda}) + (alpha-1) h + alpha,  s = #mismatches.
Input: cycles18 format 'd u n x0 a_0..a_{u-1}' (T0020-luca/cyc5001.txt).  Usage: python3 -I m27.py FILE"""
import sys, math
AL = math.log2(3)
def v2(t): return (t & -t).bit_length() - 1
ncyc = nsh = 0; worst = {"T": 0.0, "F2": 0.0, "F3": -1e9, "F6": 0.0}; viol = 0
for line in open(sys.argv[1]):
    f = line.split(); d, u, n, x0 = map(int, f[:4]); w = list(map(int, f[4:]))
    if d <= 0 or x0 <= 0 or u < 2: continue
    x = [x0]
    for a in w[:-1]: x.append((3 * x[-1] + d) >> a)
    assert (3 * x[-1] + d) >> w[-1] == x0 and len(set(x)) == u
    Lam = n * math.log(2) - u * math.log(3); assert Lam > 0
    H = [0.0]
    for a in w: H.append(H[-1] + AL - a)
    r = min(range(u), key=lambda t: H[t])
    xr = x[r]
    if xr * 3 * (math.exp(Lam) - 1) > d * u * math.exp(Lam) * (1 + 1e-12): viol += 1
    worst["F6"] = max(worst["F6"], xr * 3 * (math.exp(Lam) - 1) / (d * u * math.exp(Lam)))
    Hr = lambda t: (H[t] - H[r]) if t >= r else (H[t] - H[r] - Lam / math.log(2))   # one lap from r
    ell = math.log2(xr) + 2 * Lam / math.log(2)
    ncyc += 1
    for h in range(1, u):
        s = sum(1 for k in range(u) if w[k] != w[(k + h) % u]); nsh += 1
        for k in range(u):
            D = x[(k + h) % u] - x[k]; nu = v2(abs(D)); M = max(x[k], x[(k + h) % u])
            if w[k] == w[(k + h) % u]:
                D1 = x[(k + h + 1) % u] - x[(k + 1) % u]
                if v2(abs(D1)) != nu - w[k]: viol += 1
            if not (2 ** nu <= abs(D) < M): viol += 1
            worst["F2"] = max(worst["F2"], nu / math.log2(M))
            b = ell + Hr(k) + (AL - 1) * h
            worst["F3"] = max(worst["F3"], math.log2(M) - b)
            if math.log2(M) > b + 1e-9: viol += 1
        Q = ell + (AL - 1) * h + AL
        B = Q * (AL ** (s + 1) - 1) / (AL - 1)
        worst["T"] = max(worst["T"], u / B)
        if u > B: viol += 1
print("cycles %d, (cycle, shift) pairs %d, violations %d" % (ncyc, nsh, viol))
print("max u/B = %.3f, max nu/log2 max(x_k,x_k+h) = %.3f, max (log2 M - F3 bound) = %.3f, max x_r/(F6 bound) = %.3f"
      % (worst["T"], worst["F2"], worst["F3"], worst["F6"]))
