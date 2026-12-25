"""String rewriting systems for Collatz-type maps (after Yolcu-Aaronson-Heule 2021).
Alphabet: '/' = leading 1 (value 1), 'f','t' = binary digits 0,1 (x->2x, x->2x+1),
'0','1','2' = ternary digits (x->3x+d), '.' = end marker.
Map with sign d in {+1,-1}: T(n)=n/2 if even, (3n+d)/2 if odd."""

AUX = [("f0","0f"),("f1","0t"),("f2","1f"),("t0","1t"),("t1","2f"),("t2","2t"),
       ("/0","/t"),("/1","/ff"),("/2","/ft")]

def dyn_T(d):
    # odd n=2x+1 -> (6x+3+d)/2 = 3x + (3+d)/2
    return [("f.","."), ("t.", str((3+d)//2)+".")]

def bits(k, r):
    """binary word (f/t) of length k for residue r (most significant first)"""
    return "".join("t" if (r>>(k-1-i))&1 else "f" for i in range(k))

def tern_bin(c, k):
    """word representing x -> 2^? ... : value transform x -> 3*2^?.. helper: express
    the affine map x -> 3*2^k*x + c  (0<=c<3*2^k) as a ternary digit followed by k binary digits"""
    q, b = divmod(c, 2**k)
    assert 0 <= q < 3
    return str(q) + bits(k, b)

def dyn_mod(d, k):
    """Shortcut map T refined by residue mod 2^k: rule for each class r (lhs = k binary digits + '.')
    n = 2^k x + r.  even: n/2 = 2^(k-1) x + r/2  -> (k-1) binary digits.
    odd: (3n+d)/2 = 3*2^(k-1) x + (3r+d)/2 -> one ternary digit + (k-1) binary digits."""
    rules = {}
    for r in range(2**k):
        lhs = bits(k, r) + "."
        if r % 2 == 0:
            rhs = bits(k-1, r//2) + "."
        else:
            rhs = tern_bin((3*r+d)//2, k-1) + "."
        rules[r] = (lhs, rhs)
    return rules

def value(s):
    """value of a string '/'...'.'"""
    assert s[0] == "/" and s[-1] == "."
    v = 1
    for c in s[1:-1]:
        if c == 'f': v = 2*v
        elif c == 't': v = 2*v+1
        else: v = 3*v+int(c)
    return v

def encode(n):
    return "/" + "".join("t" if b=="1" else "f" for b in bin(n)[3:]) + "."

def step_any(s, rules):
    """all one-step successors"""
    out = []
    for l, r in rules:
        i = s.find(l)
        while i != -1:
            out.append(s[:i]+r+s[i+len(l):])
            i = s.find(l, i+1)
    return out

def paper_split(d, k, r):
    """Paper-style system (Yolcu et al. Sec. 4.5): to test 'cannot avoid class r mod 2^k':
    r even -> C^Even/2^k minus rule r: even classes split, all odd n by C(n)=3n+d (single rule 't.'->...)
    r odd  -> T^Odd/2^k  minus rule r: odd classes split (shortcut (3n+d)/2), all even n by 'f.'->'.'"""
    dm = dyn_mod(d, k)
    if r % 2 == 0:
        c_odd = ("t.", ("2f." if d == 1 else "1f."))   # 2x+1 -> 6x+3+d = 2(3x+(3+d)/2)
        dyn = [dm[c] for c in dm if c % 2 == 0 and c != r] + [c_odd]
    else:
        dyn = [dm[c] for c in dm if c % 2 == 1 and c != r] + [("f.", ".")]
    return AUX + dyn
