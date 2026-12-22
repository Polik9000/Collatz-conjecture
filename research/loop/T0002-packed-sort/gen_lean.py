"""Generate Lean pass-1 certificate + theorems for PES (prototype). Usage: gen_lean.py N B [w] [b] [d] outdir"""
import sys, os
sys.set_int_max_str_digits(0)
import pes

def chunks_of(P, ent, d):
    cap = 1 << d
    chunks, cur, cnt = [], [], 0
    for k in range(1, P.N):
        n = len(ent[k])
        if cnt + n > cap:
            chunks.append(cur); cur, cnt = [], 0
        cur.append(k); cnt += n
    chunks.append(cur)
    return chunks

def main():
    N, B = int(sys.argv[1]), int(sys.argv[2])
    w = int(sys.argv[3]); b = int(sys.argv[4]); d = int(sys.argv[5]); out = sys.argv[6]
    os.makedirs(out, exist_ok=True)
    P = pes.Params(N, B, w, b, d)
    ent = pes.build(P)
    chunks = chunks_of(P, ent, d)
    R = 1 << b
    sh = P.TB + (w - b)
    S = P.S
    mods = []
    for ci, ch in enumerate(chunks):
        allv = sorted(s for k in ch for s in ent[k])
        pieces = [[] for _ in range(R)]
        for s in allv:
            pieces[s >> sh].append(s)
        lines = [f"namespace PES.N{N}", f"def c{ci} : Nat := {int(P.c[ch[0]])}"]
        cnts = []
        for r in range(R):
            x = 0
            for i, s in enumerate(pieces[r]):
                x |= s << (i * S)
            lines.append(f"def p{ci}_{r} : Nat := {x}")
            cnts.append(len(pieces[r]))
        lines.append(f"end PES.N{N}")
        open(f"{out}/Cert{ci}.lean", "w").write("\n".join(lines) + "\n")
        ps = "[" + ", ".join(f"p{ci}_{r}" for r in range(R)) + "]"
        ns = "[" + ", ".join(map(str, cnts)) + "]"
        thm = f"""import PES
import Cert{ci}
namespace PES.N{N}
set_option maxRecDepth 100000
theorem pass1_{ci} : PES.pass1 {N} {w} {P.W} {P.JB} {P.TB} {S} {int(P.i3)} {d} {sh} {ch[0]} {len(ch)} c{ci}
    {ps}
    {ns} = true := by decide +kernel
end PES.N{N}
"""
        open(f"{out}/P1_{ci}.lean", "w").write(thm)
        mods.append(ci)
    print(N, B, w, 'S', S, 'chunks', len(chunks), 'entries', sum(len(v) for v in ent.values()))

main()
