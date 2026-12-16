#!/usr/bin/env python3
"""Phase 5.47 Part B microbenchmark: per-entry validation (V1-V3 with payload) of the real 1,078-entry field index of
Phase 5.46 (vP_1078_W845) with (T1) the payload c_K read from a packed table built once, (T2) additionally the field
bit reversal by a 5-round butterfly instead of a w-round loop.  The checksum of the payloads is the SAME number as for
vP (2186786661974419031), so every variant is checked against the Phase 5.46 expected value; negative controls use a
wrong checksum / a corrupted entry."""
import os, re
HERE = os.path.dirname(os.path.abspath(__file__))
D = os.path.join(HERE, '..', '..', 'lean', 'dev'); out = os.path.join(HERE, 'exp_range'); os.makedirs(out, exist_ok=True)
src = open(os.path.join(D, 'SMJ46s_18_vP_1078_W845.lean')).read()
i = src.index('set_option profiler true in\ntheorem vP_1078_W845')
head = src[:i]
T = 2186786661974419031
DEFS = r'''
noncomputable def tblAux (W i3 : Nat) : Nat → Nat → Nat → Nat → Nat :=
  Nat.rec (motive := fun _ => Nat → Nat → Nat → Nat) (fun _ _ acc => acc)
    (fun _ ih k c acc =>
      let acc' := Nat.add acc (Nat.shiftLeft c (Nat.mul W k))
      let c' := Nat.mod (Nat.mul c i3) (Nat.pow 2 W)
      cond (Nat.blt acc' (Nat.add acc' 1) && Nat.blt c' (Nat.add c' 1)) (ih (Nat.add k 1) c' acc') 0)

/-- Packed table `Σ_{k<N} c_k 2^{W k}`, `c_k = 3^{−k} mod 2^W` (odd W: `I3 W`). -/
noncomputable def tbl (N W i3 : Nat) : Nat := tblAux W i3 N 0 1 0

noncomputable def cOf (W CS k : Nat) : Nat := Nat.mod (Nat.shiftRight CS (Nat.mul W k)) (Nat.pow 2 W)

/-- Bit reversal of a 32-bit word by five masked swaps. -/
noncomputable def brev32 (x : Nat) : Nat :=
  let a := Nat.lor (Nat.shiftLeft (Nat.land x 0x55555555) 1) (Nat.land (Nat.shiftRight x 1) 0x55555555)
  let b := Nat.lor (Nat.shiftLeft (Nat.land a 0x33333333) 2) (Nat.land (Nat.shiftRight a 2) 0x33333333)
  let c := Nat.lor (Nat.shiftLeft (Nat.land b 0x0F0F0F0F) 4) (Nat.land (Nat.shiftRight b 4) 0x0F0F0F0F)
  let d := Nat.lor (Nat.shiftLeft (Nat.land c 0x00FF00FF) 8) (Nat.land (Nat.shiftRight c 8) 0x00FF00FF)
  Nat.lor (Nat.shiftLeft (Nat.land d 0x0000FFFF) 16) (Nat.land (Nat.shiftRight d 16) 0x0000FFFF)

/-- Bit reversal on `n ≤ 32` bits (for `x < 2^n`). -/
noncomputable def revB (x n : Nat) : Nat := Nat.shiftRight (brev32 x) (Nat.sub 32 n)

/-- T3 entry check: payload from the table; the `3^K c ≡ 1` test is replaced by the table's own construction. -/
noncomputable def entT (N w0 wmax W c : Nat) (x : E) (useB : Bool) : Bool :=
  ent0 N w0 wmax x &&
    Nat.beq x.2.1 (cond useB (revB (yf N (wdf w0 wmax x.2.2.2) c x.2.2.1 x.2.2.2) (wdf w0 wmax x.2.2.2))
                          (rev (yf N (wdf w0 wmax x.2.2.2) c x.2.2.1 x.2.2.2) (wdf w0 wmax x.2.2.2)))

noncomputable def vT (useB : Bool) (N w0 wmax W : Nat) (xs : List E) (t : Nat) : Bool :=
  Nat.beq (Nat.mod (Nat.mul 3 (I3 W)) (Nat.pow 2 W)) 1 &&
    vloop (fun x => entT N w0 wmax W (cOf W (tbl N W (I3 W)) x.2.2.1) x useB)
      (fun x => cOf W (tbl N W (I3 W)) x.2.2.1) xs (0, 0, 0, 0) (fdom N wmax) 0 t
'''
def thm(name, call, goal='true'):
    return f'\nset_option profiler true in\ntheorem {name} : {call} = {goal} := by\n  decide +kernel\n\n#print axioms {name}\n'
tail = '\nend SMJ46\n'
V = {
 'vT1_1078': thm('vT1', f'vT false 30 20 25 845 cert {T}'),
 'vT2_1078': thm('vT2', f'vT true 30 20 25 845 cert {T}'),
 'vT2neg_1078': thm('vT2neg', f'vT true 30 20 25 845 cert {T + 1}', 'false'),
 'vP_1078': thm('vP0', f'vP 30 20 25 845 cert {T}'),
}
for k, v in V.items():
    open(os.path.join(out, f'V_{k}.lean'), 'w').write(head + DEFS + v + tail)

# ---- 9,016-entry real index (vP_9016_W845): T2 with a literal certificate, and the packed (46 bits/entry) certificate
src9 = open(os.path.join(D, 'SMJ46s_25_vP_9016_W845.lean')).read()
m9 = re.search(r'theorem vP_9016_W845 : vP (\d+) (\d+) (\d+) (\d+) cert (\d+) = true', src9); N9, w09, wm9, W9, T9 = m9.groups()
i9 = src9.index('set_option profiler true in\ntheorem vP_9016_W845'); head9 = src9[:i9]
open(os.path.join(out, 'V_vT2_9016.lean'), 'w').write(head9 + DEFS + thm('vT2_9016', f'vT true {N9} {w09} {wm9} {W9} cert {T9}') + tail)
open(os.path.join(out, 'V_vT2neg_9016.lean'), 'w').write(head9 + DEFS + thm('vT2neg_9016', f'vT true {N9} {w09} {wm9} {W9} cert {int(T9) + 1}', 'false') + tail)
a9 = src9.index('def cert'); lit = src9[a9:i9]
xs9 = [tuple(map(int, t)) for t in re.findall(r'\((\d+), (\d+), (\d+), (\d+)\)', lit)]
headp = re.sub(r'(set_option profiler true in\n)?(noncomputable )?$', '', src9[:a9])
code = 0
for k, x in enumerate(xs9): code |= (x[0] | x[1] << 3 | x[2] << 28 | x[3] << 37) << (46 * k)
DEC = '''
/-- Decode one entry: 3 + 25 + 9 + 9 bits (cls, rv, K, l1). -/
noncomputable def dec1 (c : Nat) : E :=
  (Nat.mod c 8, Nat.mod (Nat.shiftRight c 3) 33554432, Nat.mod (Nat.shiftRight c 28) 512, Nat.mod (Nat.shiftRight c 37) 512)

noncomputable def decL : Nat → Nat → List E :=
  Nat.rec (motive := fun _ => Nat → List E) (fun _ => List.nil)
    (fun _ ih c => List.cons (dec1 c) (ih (Nat.shiftRight c 46)))

noncomputable def CODE : Nat := 0x%x

noncomputable def cert : List E := decL %d CODE
'''
bad9 = code ^ (1 << (46 * 4000 + 10))   # negative control: flip one bit of rv of entry 4000
open(os.path.join(out, 'V_pk2_9016.lean'), 'w').write(headp + DEFS + DEC % (code, len(xs9)) + thm('pk2_9016', f'vT true {N9} {w09} {wm9} {W9} cert {T9}') + tail)
open(os.path.join(out, 'V_pk2neg_9016.lean'), 'w').write(headp + DEFS + DEC % (bad9, len(xs9)) + thm('pk2neg_9016', f'vT true {N9} {w09} {wm9} {W9} cert {T9}', 'false') + tail)
print(list(V))
