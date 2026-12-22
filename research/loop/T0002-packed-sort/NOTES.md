# T0002 · PES: packed external-sort join for three-rise bounds

Status: method, paper proof of soundness, Python mirror, Lean kernel checker (computation only).
The step "all generated Lean theorems hold ⇒ B3(N) ≤ B" is proved **on paper below**, not in Lean.

## 0. Statement checked

For odd n ≥ 1 write the first three rises as in `psj_ref.rises`:

    n + 1 = 2^k0 a0,  3^k0 a0 − 1 = 2^l0 n1,  n1 + 1 = 2^k1 a1,  3^k1 a1 − 1 = 2^l1 n2,  n2 + 1 = 2^k2 a2

(a_i, n_i odd; k_i, l_i ≥ 1; T maps n ↦ (3n+1)/2 or n/2, so k_i is the length of the i-th run of odd
steps). **Claim(N, B):** every odd n < 2^N has k0 + k1 + k2 ≤ B. B3(N) is the least such B. This
is the quantity computed by `rises.cpp` and checked by Join3 (`ThreeRise.AllTriples N B`); the
formal identification with Marshall's `AllTriples` (even n, exact definitions) is **not** done here.

A *violation* is an odd n < 2^N with k0 + k1 + k2 ≥ B + 1. Throughout A = N − k0, K = k0 + k1,
c_k = 3^(−k) mod 2^W (W = 2N + w + 80), win_j^v(x) = ⌊x · 2^(−j)⌋ mod 2^v for any integer j
(for j < 0 this is (x · 2^(−j)) mod 2^v: "zero fill"). Parameters: window w with
3 ≤ w ≤ B + 3 − N, extension e ≥ 0, w' = w + e, bucket bits b with 1 ≤ b ≤ w − 2.

## 1. Basic facts

**(F1)** n + 1 ≤ 2^N, so a0 ≤ 2^A; if k0 = N then a0 = 1 (n = 2^N − 1), else a0 < 2^A.

**(F2)** From the first two lines: 3^k0 a0 + 2^l0 − 1 = 2^(l0+k1) a1 (Eq1) and
3^k1 a1 + 2^l1 − 1 = 2^(l1+k2) a2 (Eq2). Hence, modulo 2^M with M = l0 + k1 + l1 + k2,

    a0 ≡ c_k0 (1 − 2^l0) + 2^(l0+k1) c_K (1 − 2^l1)                                    (1)

and a0 ≡ c_k0 (mod 2^l0).

**(F3) bound on l0.** Let t = position of the lowest set bit of c_k0 ≫ A and hi(k0) = A + t + 1.
If l0 ≥ A + t + 1 then a0 ≡ c_k0 mod 2^l0 has bit A + t set, so a0 ≥ 2^A, contradicting (F1).
So 1 ≤ l0 ≤ hi(k0) − 1. (The checker verifies A + hi + w < W, so all bits used are bits of the true
2-adic 3^(−k).)

## 2. Three branches

Every violation with k0 < N has either k1 ≥ A (side branch) or 1 ≤ k1 ≤ A − 1 (join branch).
k0 = N is the single number 2^N − 1 (`top`).

### 2.1 Side branch (k1 ≥ A)

Eq1 modulo 2^(l0+k1), with l0 + k1 ≥ l0 + A: a0 ≡ x := c_k0 (1 − 2^l0) (mod 2^(l0+A)). As a0 < 2^A,
a0 = x mod 2^A and bits [A, A + l0) of x are zero. With win_A^w(x) = (win_A^w(c) − win_{A−l0}^w(c) − β)
mod 2^w (β ∈ {0,1} the borrow from the low A bits), zero bits [A, A + m), m = min(l0, w), imply

    (win_A^w(c_k0) − win_{A−l0}^w(c_k0)) mod 2^m ∈ {0, 1}.                               (S)

The checker computes the set of l0 ∈ [1, hi−1] satisfying (S) (packed, `sideH`), requires it to equal
the certified list, and for each listed l0 verifies the exact rises of n = 2^k0 (x mod 2^A) − 1
(certified exponents, each checked by 2^e | y and y/2^e odd; `riseChk`) and k0 + k1 + k2 ≤ B.
Every side-branch violation is such a candidate, so none exists.

### 2.2 Join branch (1 ≤ k1 ≤ A − 1): window lemma

Let â = (a0 − (c_k0 mod 2^l0)) / 2^l0 (an integer ≥ 0 by (F2)). By (F1), â < 2^(A−l0) if l0 ≤ A and
â = 0 if l0 ≥ A. Dividing (1) by 2^l0, with H = A − 1 + w:

    â ≡ X − 2^k1 Y (mod 2^H),  X = ⌊c_k0 / 2^l0⌋ − c_k0,  Y = c_K (2^l1 − 1),               (2)

valid because M − l0 = k1 + l1 + k2 ≥ k1 + 1 + (B + 1 − K) = B + 2 − N + A ≥ H (as w ≤ B + 3 − N).

Window algebra: for integers u, v and a window at P with P + v ≤ H,
win_P^v((u − v') mod 2^H) = (win_P^v(u) − win_P^v(v') − β) mod 2^v, β ∈ {0, 1} (β = 0 if P ≤ 0), and
win_P^v(2^s u) = win_{P−s}^v(u) (zero fill).

* **Strict form (l0 ≥ e + 1).** Take P = A − 1 − e, width w' (P + w' = H). Bits [P, H) of â are zero
  (A − l0 ≤ P). Expanding (2) gives, with three borrows β, β1, β2 ∈ {0,1},

      Q := win_{A−1−e+l0}^{w'}(c_k0) − win_{A−1−e}^{w'}(c_k0),
      F := win_{N−K−1−e−l1}^{w'}(c_K) − win_{N−K−1−e}^{w'}(c_K),
      F − Q ≡ −β − β1 + β2 ∈ {−2, −1, 0, 1} (mod 2^{w'}).                                   (W)

  (Here P − k1 = N − K − 1 − e; negative positions are zero-filled, which keeps the identity.)
* **Loose form (l0 ≤ e).** The same with e = 0 (narrow windows q, f of width w at A − 1, N − K − 1)
  gives f − q ∈ {−2..1} mod 2^w. The top w bits of the wide values satisfy Q ≫ e = q − β_q,
  F ≫ e = f − β_f (β_q, β_f ∈ {0,1}: borrow out of the low e bits), hence
  (F ≫ e) − (Q ≫ e) ∈ {−3, …, 2} (mod 2^w).                                                (W')

Entries: block k holds the queries (k, l0), 1 ≤ l0 ≤ hi(k) − 1, value Q, and the fields (k, l1),
1 ≤ l1 ≤ fm(k), value F (k ≥ 2), each with tag (k, j) where j = A − 1 + l0 resp. A − 1 − l1.
**Cap:** for l1 ≥ L = N + w − 1 − K both windows of F lie entirely at positions ≤ −w', so
F(K, l1) = F(K, L); in (2) only Y mod 2^(H−k1) = Y mod 2^L matters and Y ≡ −c_K ≡ c_K(2^L − 1)
(mod 2^L) for l1 ≥ L. So l1 is replaced by min(l1, L) everywhere.

**Lemma S (size filter).** A violation with field (K, l1) satisfies
3^K 2^(N−1) + 2·3^(K−1) + 2^(K+l1) ≥ 2^(B+1+l1).
*Proof.* 2^(k2+l1) ≤ n2·2^l1 + 2^l1 = 3^k1 a1 + 2^l1 − 1 and 2^(l0+k1) a1 = 3^k0 a0 + 2^l0 − 1 ≤
3^k0 (2^A − 1) + 2^l0 − 1. Multiply the first by 2^(l0+k1), insert the second, use k2 ≥ B + 1 − K,
l0 ≥ 1 and 2^k0 3^k1 ≤ 2·3^(K−1): 2^(B+1+l1) < 3^K 2^(N−1) + 2·3^(K−1) + 2^(K+l1). ∎
The left side minus the right side is non-increasing in l1 (B + 1 ≥ K), so the certificate gives
fm(K) and the checker verifies keep(fm) (if fm ≥ 1) and (fm = L or not keep(fm + 1)); every
violating field has min(l1, L) ≤ fm(K).

**Lemma R (unique candidate).** Given (k0, l0, K, l1), â is determined by (2) as
â* = (X − 2^k1 Y) mod 2^H. If â* ≥ 2^(A−l0) (2^0 if l0 ≥ A) there is no violation with these
parameters; otherwise the only possible a0 is (c_k0 mod 2^l0) + 2^l0 â*, and the checker computes the
exact rises of n = 2^k0 a0 − 1 (if 2^k0 a0 ≤ 2^N) and requires k0 + k1 + k2 ≤ B. The c's used are
certified and checked by 3^k c ≡ 1 (mod 2^W).

## 3. The kernel checker and why it is sound

Slot (S = 1 + w' + TB bits): [guard 0 | value (w') | k (KB) | j + w (JB)]; integers compare as
(value, tag). All operations are on packed big naturals (GMP in the kernel).

**Pass 1 (chunk of consecutive k).** Checks c = 3^(−ka), i3 = 3^(−1) mod 2^W; for each k: hi(k) by
scan, A + hi + w < min(W, 2^JB), fm(k) by Lemma S, the block entries (packed windows `windowsP`:
spread each bit t to t·S, multiply by Σ_{i<w'} 2^(i(S−1)), shift; subtract the reference window;
attach tags), the side branch (§2.1). The concatenated entries are padded to 2^d slots and sorted by a
bitonic network (`sortP`); each compare-exchange swaps two slots or not, so the output is a
permutation of the input; `sortedP` checks it is sorted; it must equal the concatenation of the
certified pieces p_{c,0}, …, p_{c,R−1}, each lying in its value range r·2^(w'−b) ≤ value < (r+1)·2^(w'−b)
(`concatC`). Hence: **the multiset of entries of the chunk is the disjoint union of the pieces, piece
r holding exactly the entries whose value has top b bits r.**

**Pass 2 (value bucket r).** The overlap o_{c,r} is checked (in the theorem of bucket r+1 mod R) to be
the prefix of p_{c,r+1} of all entries with value < R_{r+1} + 4·2^e (`prefOK`; pieces are sorted).
The array Y = ⊎_c p_{c,r} ⊎ ⊎_c o_{c,r} (for r = R − 1 the top value bit is flipped in all slots, so
values of bucket R−1 and the wrapped overlap from bucket 0 become consecutive; differences mod 2^{w'}
are unchanged) is sorted and checked sorted. With V = value, V_h = V ≫ e, kinds from j + k
(query: j + w + k ≥ N + w, field: ≤ N + w − 2, small query: query with l0 ≤ e), for each offset
t = 1, …, T the packed mask Rel_t of positions i with (slot i, slot i+t) a query–field pair with
K > k0 and

    query lower: (l0 ≤ e and V_h diff ≤ 2) or (l0 > e and V diff ≤ 1)
    field lower: (l0 ≤ e and V_h diff ≤ 3) or (l0 > e and V diff ≤ 2)

must equal the certified list for t, every listed pair passes Lemma R, and at offset T + 1 no
pair has V_h difference ≤ 3.

**Completeness.** Let n be a join-branch violation, q its query entry (block k0) and f its field
entry (block K, l1 ← min(l1, L) ≤ fm(K)). By (W)/(W'), q and f are cyclically close: in one
orientation (lower u, upper v) the wide difference (v − u) mod 2^{w'} ≤ 2 (strict) resp. the top-bit
difference ≤ 3 (loose), and the orientation condition in the table above holds (for equal values
both orientations satisfy it). u lies in some piece p_{c,r}; v lies in p_{c',r} or, as
V_v < R_{r+1} + 4·2^e (bucket width 2^(w'−b) ≥ 4·2^e), in o_{c',r}. So both are in the array of bucket r,
without wrap, at positions i < i' (sorted by (value, tag)). V_h is non-decreasing along the array, and
offset T + 1 has no V_h-gap ≤ 3, so i' − i ≤ T. Hence bit i of Rel_{i'−i} is set, the pair is listed,
and Lemma R excludes n. With §2.1 and `top`, no violation exists. ∎

Trusted: the Lean kernel (with GMP Nat acceleration), this paper argument, and the claim that the
Lean functions compute what is written here (`windowsP`, `blockP`, `cx` are cross-checked against
direct formulas in Python, and end to end against brute force, see below).

## 4. Tests (all exact, VÝPOČET)

* `test_pes.py 18`, `test_pescert.py 18`: Python mirror vs brute force, N ≤ 18, all B from N − 2
  (resp. N) to B3 + 2, several w, b ∈ {1,2}, e ∈ {0,1,3}: every violating n is among the tested
  candidates and the check fails iff B < B3(N) (1 491 cases, 0 mismatches).
* `test_lean_small.py 10 22 DIR`: Lean kernel accepts the generated certificate iff B ≥ B3(N); N = 10…22,
  B ∈ {B3 − 1, B3, B3 + 1} (where w = B + 3 − N ≥ 4), (b, e) ∈ {(1,0), (2,2), (2,5)}: 117 runs
  (39 rejected, 78 accepted), 0 mismatches.
* N = 79: B = 88 accepted; B = 87 rejected in the theorem of bucket 2, exactly at
  n = 554195698888403223107583 (rises 11 + 21 + 56 = 88).
* N = 845: B = 866 accepted; B = 865 (w = 21) rejected, only in module P2_4; the mirror finds exactly
  one violating candidate, n in `witness_845_866.txt` (842 bits, rises 66 + 163 + 637 = 866, checked
  again by plain iteration of T). So B3(845) = 866 is reproduced.
* Tampering: flipping one value bit of one certified piece (N = 845, `p3_100`) makes pass 1 of that
  chunk fail.
* `#print axioms` on every generated theorem (`axioms.sh OUTDIR PES.N<N>B<B>`): N = 845 (292), 1371 (335), 2141 (395), 3499 (837):
  all `[propext]` only.

## 5. Measurements

CPU = sum of user + sys over all generated modules (PES.lean itself compiled once, not counted; generator
not counted). Join3 = `lake build MCycles.J<N>.All` after `lake build MCycles.Join3`.

| N, B | entries E | E/N² | sources | Join3 CPU s | PES CPU s (Actions, EPYC 9V45) | PES CPU s (Xeon 2.1 GHz) | max RSS |
|---|---|---|---|---|---|---|---|
| 845, 866 | 580 334 | 0.813 | 11 MB | 972 (same runner) | 45.9 | 81.4 | 2.2 GB |
| 1371, 1390 | 1 522 726 | 0.810 | 30 MB | 9 297 (5.42) | 110 | 150.6 | 2.2 GB |
| 2141, 2159 | 3 707 469 | 0.809 | 73 MB | ≈ 114 000 (5.44, 380 × 300 s) | 322 | 746 | 6.2 GB |
| 3499, 3539 | 9 908 381 | 0.809 | 257 MB | – | (run 2) | 1 764 | 3.5 GB |

(2141 on the Xeon was still built with `Elab.async` on; the other rows with it off.)

Reproduce with

    python3 gen_lean.py N B w e b d1 d2 OUTDIR 8 && ./run_lean.sh OUTDIR 3

(w = 24, 22, 21, 43; e = 10; b = 8 (9 for 3499); d1 = 16; d2 = 0 = automatic), or the workflow
`.github/workflows/t0002-bench.yml`.
