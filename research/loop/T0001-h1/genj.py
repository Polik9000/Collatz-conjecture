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
    pk, budget, cmods, root = sys.argv[4], int(sys.argv[5]), int(sys.argv[6]), sys.argv[7]
    r = pickle.load(open(pk, 'rb'))
    N, B = r['N'], r['B']
    genmods.gen = lambda N_, B_, **kw: r
    sys.argv = ['genmods.py', str(N), str(B), str(budget), '0', str(cmods), root]
    genmods.main()
