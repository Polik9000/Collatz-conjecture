"""End-to-end Lean test on small N: the kernel accepts the certificate iff B >= B3(N) (brute force).
usage: test_lean_small.py Nmin Nmax outdir"""
import sys, os, subprocess, shutil
import psj_ref
HERE = os.path.dirname(os.path.abspath(__file__))
Nmin, Nmax, out = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
bad = 0; runs = 0
for N in range(Nmin, Nmax + 1):
    b3 = max(sum(psj_ref.rises(n)) for n in range(1, 2**N, 2))
    for B in (b3 - 1, b3, b3 + 1):
        w = B + 3 - N
        if w < 4: continue
        for b, e in ((1, 0), (2, 2), (2, 5)):
            d = f"{out}/n{N}b{B}r{b}e{e}"
            shutil.rmtree(d, ignore_errors=True)
            subprocess.run([sys.executable, f"{HERE}/gen_lean.py", str(N), str(B), str(w), str(e), str(b), "8", "8", d, "4"],
                           check=True, capture_output=True)
            r = subprocess.run([f"{HERE}/run_lean.sh", d, "4"], capture_output=True, text=True)
            fails = [l.split()[0] for l in r.stdout.splitlines() if 'rc=0' not in l]
            accepted = not fails
            runs += 1
            ok = accepted == (B >= b3)
            if not ok: bad += 1
            print(N, B, 'b3', b3, 'w', w, 'b', b, 'e', e, 'accepted' if accepted else f'rejected{fails}', 'OK' if ok else 'MISMATCH', flush=True)
print('runs', runs, 'mismatches', bad)
