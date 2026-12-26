import sys; sys.path.insert(0, __import__('os').path.dirname(__import__('os').path.abspath(__file__)))
from matrix_prover import prove
cfg = [("nat",1,2),("nat",1,3),("nat",2,2),("nat",2,3),("nat",3,3),("arc",2,3),("arc",3,4)]
tests = {
 "ab->ba (terminating)": [("ab","ba")],
 "aa->aba? (nonterm?) a->aa nonterminating": [("a","aa")],
 "Zantema z001: aabb->bbbaaa? skip; ab->bba (terminating? no: a b -> b b a terminates)": [("ab","bba")],
 "z086-like: aa->bc, bb->ac, cc->ab": [("aa","bc"),("bb","ac"),("cc","ab")],
 "baa->aab? : abb->bba ?": [("abb","bba")],
}
for name, R in tests.items():
    ok, log, rest = prove(R, cfg, timeout_ms=20000)
    print(name, "->", "PROVED" if ok else f"no proof, left {rest}", [ (l['kind'],l['D'],l['V']) for l in log])
