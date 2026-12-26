import resource, subprocess, sys, time
t = time.time()
p = subprocess.run(sys.argv[1:], capture_output=True, text=True)
r = resource.getrusage(resource.RUSAGE_CHILDREN)
out = (p.stdout + p.stderr).strip().splitlines()
print('\n'.join(out[-6:]))
print(f"rc={p.returncode} wall={time.time()-t:.1f}s user={r.ru_utime:.1f}s sys={r.ru_stime:.1f}s maxrss={r.ru_maxrss/1024:.0f}MB")
