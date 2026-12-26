# Join3 certificate generation for one (N, B) with a chosen window w, in two steps:
#   genj.py gen   SCRIPTS MARSHALL w N B PICKLE [TOK]    -> runs genjoin.gen once, saves the result; TOK=1 also
#                 runs Marshall's exact triple test (Python mirror) on every listed triple (slow at large N;
#                 the kernel runs it anyway)
#   genj.py write SCRIPTS MARSHALL PICKLE BUDGET CMODS OUTROOT -> writes the modules exactly as genmods.py would
import sys, os, threading, time, pickle
mode, sd, md = sys.argv[1], sys.argv[2], sys.argv[3]
os.environ['MARSHALL'] = md
sys.path.insert(0, sd)
sys.set_int_max_str_digits(0)
import genjoin, genmods
t0 = time.time()
if mode == 'gen':
    w, N, B, pk = int(sys.argv[4]), int(sys.argv[5]), int(sys.argv[6]), sys.argv[7]
    tok = len(sys.argv) > 8 and sys.argv[8] == '1'
    st = {}
    def tick():
        while True:
            time.sleep(300)
            print(round(time.time() - t0), 's', dict(st), file=sys.stderr, flush=True)
    threading.Thread(target=tick, daemon=True).start()
    r = genjoin.gen(N, B, w=w, stats=st, run_tok=tok)
    r['N'], r['B'] = N, B
    pickle.dump(r, open(pk, 'wb'), protocol=5)
    print('gen done', N, B, 'w', w, 'tok', tok, round(time.time() - t0, 1), 's', st, 'fields', r['nfields'], flush=True)
else:
    import genlean as GL
    def pieces(x):
        # the PIECE-bit little-endian pieces of x, as genlean's loop `x % 2**PIECE; x >>= PIECE` (until x == 0)
        # computes them, without its quadratic long division (hours for the 149-Mbit YS at N = 3499)
        nb = GL.PIECE // 8
        n = max(1, -(-x.bit_length() // GL.PIECE))
        b = x.to_bytes(n * nb, 'little')
        return [int.from_bytes(b[i * nb:(i + 1) * nb], 'little') for i in range(n)]
    def tree(items, sizes_bits, lo, hi):
        # balanced `Nat.lor a (Nat.shiftLeft b s)` over items[lo:hi]; item i fills sizes_bits bits (the last may be
        # shorter), so the value is sum items[i] * 2^(sizes_bits * (i - lo)) exactly
        if hi - lo == 1:
            return items[lo]
        mid = (lo + hi) // 2
        return f"(Nat.lor {tree(items, sizes_bits, lo, mid)} (Nat.shiftLeft {tree(items, sizes_bits, mid, hi)} {sizes_bits * (mid - lo)}))"
    def grouped(name, tag, x):
        # same value as genlean.grouped, as balanced trees of raw literals: the kernel builds it in O(size log size)
        # time and memory, while genlean's right fold `pkG` keeps every partial sum (12 GB for YS at N = 3499)
        ps = pieces(x)
        gs = [ps[i:i + GL.GROUP] for i in range(0, len(ps), GL.GROUP)]
        out = []
        for j, g in enumerate(gs):
            out.append(f"noncomputable def {name}_{j} : Nat :=\n  " + tree(['(nat_lit 0x' + format(p, 'x') + ')' for p in g], GL.PIECE, 0, len(g)) + '\n')
        out.append(f"noncomputable def {name} : Nat :=\n  " + tree([f'{name}_{j}' for j in range(len(gs))], GL.PIECE * GL.GROUP, 0, len(gs)) + '\n')
        return '\n'.join(out)
    def value(items_vals, bits):
        return sum(v << (bits * i) for i, v in enumerate(items_vals))
    for x in (0, 1, 2**16384 - 1, 2**16384, 3**40000, 7**900000 + 5):   # the pieces/groups reassemble to x
        ps = pieces(x); gs = [ps[i:i + GL.GROUP] for i in range(0, len(ps), GL.GROUP)]
        assert value([value(g, GL.PIECE) for g in gs], GL.PIECE * GL.GROUP) == x
        assert all(p < 2**GL.PIECE for p in ps)
    GL.grouped = grouped
    pk, budget, cmods, root = sys.argv[4], int(sys.argv[5]), int(sys.argv[6]), sys.argv[7]
    r = pickle.load(open(pk, 'rb'))
    N, B = r['N'], r['B']
    genmods.gen = lambda N_, B_, **kw: r
    sys.argv = ['genmods.py', str(N), str(B), str(budget), '0', str(cmods), root]
    genmods.main()
