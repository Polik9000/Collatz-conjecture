"""Rewrite MCycles/J<N>/Data.lean in the grouped form of genlean.data_text, from the numbers
already in the file (the certificate is not regenerated; the values of ys<N> and cs<N> do not
change). usage: regroup_data.py DIR...   (DIR = lean/MCycles/J<N>)"""
import sys, os, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import genlean as GL

def number(s, name, tag):
    m = re.search(rf"def {name} : Nat := pk{tag} \[(.*?)\]", s, re.S)
    ps = [int(h, 16) for h in re.findall(r"0x([0-9a-f]+)", m.group(1))]
    return sum(p << (GL.PIECE * i) for i, p in enumerate(ps))

for d in sys.argv[1:]:
    N = int(re.search(r"J(\d+)$", d.rstrip("/")).group(1)); tag = str(N)
    s = open(os.path.join(d, "Data.lean"), encoding="utf-8").read()
    w = int(re.search(rf"packed fields for `N = {N}`, `w = (\d+)`", s).group(1))
    W = int(re.search(r"`3\^\(-K\) mod 2\^(\d+)`", s).group(1))
    B = int(re.search(rf"AllTriples {N} (\d+)", s).group(1))
    YS, CS = number(s, "ys" + tag, tag), number(s, "cs" + tag, tag)
    head = s[:s.index("\nnamespace MCycles.Join3")]
    t = head + GL.data_text(N, B, {"w": w, "W": W, "YS": YS, "CS": CS}, tag)
    open(os.path.join(d, "Data.lean"), "w", encoding="utf-8").write(t)
    # round trip
    ys2 = 0
    gs = re.findall(rf"def ys{tag}_(\d+) : Nat := pk{tag} \[(.*?)\]", t, re.S)
    off = 0
    for j, body in gs:
        ps = [int(h, 16) for h in re.findall(r"0x([0-9a-f]+)", body)]
        ys2 += sum(p << (GL.PIECE * i) for i, p in enumerate(ps)) << (GL.PIECE * GL.GROUP * int(j))
    assert ys2 == YS
    print(N, B, "w", w, "W", W, "YS bits", YS.bit_length(), "groups", len(gs))
