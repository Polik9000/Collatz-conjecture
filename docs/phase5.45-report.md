# Phase 5.45: a faster checker for three-rise bounds than Join3? (research report)

**Outcome B (partial gain).** We found a design that does not scan every field for every query. It is a
sort-merge join over two sorted lists, with a completeness check by counting. Two new exact filters go with it:
an adaptive key width and a range test. In the model of section 1, the number of kernel operations drops from
Join3's Θ(N⁴) field comparisons to Θ(N² log N) list steps plus the number of matched pairs. That number is
measured at about 0.47 per query (N = 64 … 1,371), but it is not proved. The design is mathematically sound
(proofs in section 3). It is **not** written in Lean, and no Lean time was measured. A cost estimate from the
kernel step costs of Phase 5.42 puts the crossover with Join3 near N ≈ 1,000–2,000. So it brings no gain for
the existing points (N ≤ 2,141); a gain shows only for larger N. That is why the outcome is B and not A.

Scope and limits of this run: no publication, no contact with anyone, PR #48 untouched, no m = 115, no J2141
recomputation, no Lean build, no new or manually started workflow, about 7 CPU minutes of experiments (cap 60).

Files: [`results/phase5.45/smj.py`](../results/phase5.45/smj.py) (prototype),
[`results/phase5.45/verify.py`](../results/phase5.45/verify.py) (tests, ~18 s, standard library only),
[`results/phase5.45/bench.json`](../results/phase5.45/bench.json) (benchmark output).

Labels used below: **proved** = proof written out here (not machine-checked); **Lean** = machine-checked in
this repository; **finite computation** = exact integer computation by the scripts; **heuristic** = model or
extrapolation.

## 1. Where Join3's N⁴ comes from (task 1)

Model. The kernel evaluates `decide +kernel`. Big-number operations (`+ − * / % ^ &&& ^^^ >>>`) run in GMP.
Their cost is linear in the bit length, except `*` and `^`. Every other reduction step (a `Nat.rec` or `List`
step, a `cond`) costs a roughly constant amount; Phase 5.42 §5 measured 30–75 µs per list step in the Join4
experiment. Below, *operation count* (how many big-number operations) and *bit complexity* (their total size)
are kept apart.

| quantity | Join3 (exact definition) | size (finite computation, our counter) |
|---|---|---|
| fields F | Σ_{K=2}^{N−1} (N + w − 1 − K) ≈ N²/2 | 375,135 at (845, 866): equals 5.42 §4 |
| queries Q | Σ_{k0=1}^{N−1} (hi(k0) − 1), hi = A + lowScan(c0 ≫ A) + 1 ≈ N²/2 | 357,454 at (845, 866) |
| bits per query | (w + 1) · n(k0), n(k0) = fields of the blocks K > k0 ≈ (N − k0)²/2 | up to ≈ 9.4 Mbit at 845 |
| big-number ops per query | ≈ 14 linear passes (2 × `zOf`: `h·O`, `^^^`, `(2^w−1)·O`, `+`, `&&&`; then `^^^`, `&&&`, `msk`, `==`) | operation count Θ(1), size Θ(w N²) |
| scan total Σ_q n(k0) | ≈ N⁴/8 | 6.82·10¹⁰ at 845 (5.42 §4: "cost 6.8·10¹⁰"); 4.59·10¹¹ at 1,371 |
| field validation `yOK` | F evaluations of `yf`, each Θ(W) bits | Θ(N³) bits, negligible |
| residual `tOK` | listed triples with k1 ≤ cap | 19,276 at 845; 170,230 at 1,371 |
| generator (`genjoin.py`) | Python hash join, O(F + Q + hits) | untrusted; not part of the kernel cost |

**Bit complexity.** The scan costs Θ(w N⁴) bits. Measured against the 5.42 times (Join3 CPU 65 s, 217 s,
1,689 s at N = 325, 522, 845), that is 41, 21 and 25 ns per scanned field. The figure at 325 contains about
8 s of import time.

**Residual.** At 1.2 ms per `tOK` (5.42 §3), the 19,276 `tOK` at N = 845 take about 23 s, which is 1.4 % of
1,689 s. The N⁴ therefore comes almost entirely from the scan, which compares each query with every field.

**Second N⁴ term (heuristic).** With a fixed w, the number of listed triples also behaves like N⁴/2^w: a
triple (k0, l0, K) survives with probability ≈ 2·L(K)/2^w. Removing the scan alone therefore leaves an N⁴ term
with constant 2^{−w}, because w ≤ B + 3 − N is bounded by the gap B3(N) − N. The data show gaps of 10–21 for
N = 64 … 2,141.

## 2. Candidates (task 2)

### 2a. Inverted index → sort-merge join (SMJ)

We write w0 = B + 3 − N for Join3's window and wmax = w0 + wext. An inverted index by field value only helps
if the kernel can find the entries with value h or h − 1 without a scan. The kernel has no O(1) random access:
`List.get` takes i steps, and a field of a packed number costs a shift of the whole number. So the index must
be consumed **in order**. Both sides are therefore sorted by key, and one linear merge joins them.

* **S** (fields): entries (cls, rv, K, l1). Here cls = wd(l1) − w0 is the width class, and rv is the bit
  reversal of the field value on wd bits. S is sorted strictly by (cls, rv, K, l1).
* **R2** (queries): two entries per query (k0, l0), one for each target g_b ∈ {h, h − 1 mod 2^wmax}. Each entry
  stores rg = rev(g_b) and is sorted strictly by (rg, k0, l0, b). The bit reversal turns "equal modulo 2^wd"
  into a prefix relation. One order of R2 therefore serves every width class.
* **Validation (pigeonhole), no trust in the index.** The checks are:
  * (V1) the count equals the closed-form domain size;
  * (V2) the list is strictly increasing;
  * (V3) every entry lies in the domain and is correct. That covers 2 ≤ K < N, 1 ≤ l1 ≤ Lmax(K), the
    saturated entry l1 = Lmax standing for all l1 ≥ Lmax, the right width class, 3^K·c ≡ 1 (mod 2^W), and the
    value recomputed.

  For R2, the count is 2·Σ(hi − 1), computed in one O(N) pass. Each entry also checks 1 ≤ l0 < hi(k0) and
  l0 + A − 1 + wmax ≤ W. Lemma P (§3) shows that V1–V3 imply completeness. The tests in `verify.py` §4 cover
  dropped, duplicated and swapped entries, a wrong value, K, l1, c_K or width class, K = N, l1 = 0,
  l1 = Lmax + 1 (saturation), l0 = hi, b = 2, "drop + duplicate" and "drop + fabricated in-domain entry". All
  are rejected. In the ablation, removing any one of V1, V2 or V3 lets a suitable corruption through, and a real
  violation is lost.
* **Join.** For each width class there is a two-pointer merge (Lemma M), and only pairs with K > k0 are kept.
  Join3's existing branches are unchanged: k1 ≥ A (`k1Loop`), l0 ≥ hi (kTail) and k0 = N.
* **Join3's existing hash join** (`genjoin.py`) only speeds up the untrusted generator. It does not replace the
  kernel scan. In SMJ, the join itself runs in the kernel, on validated lists.

### 2b. Alternative 1: adaptive key width (implemented)

`key` needs w + N ≤ B + 3 only to get l0 + P + w ≤ l0 + k1 + l1 + k2 (`hj2`). With the real l1, w + N ≤
B + 2 + l1 is enough (Lemma K'). The field (K, l1) can therefore use the width wd(l1) = min(w0 + l1 − 1, wmax).
The windows are nested: yf at width wd is yf at width wmax mod 2^wd, and the same holds for `hq`. A match at the
wider width implies Join3's match. So the listed triples are a **subset** of Join3's (checked in `verify.py`
§2).

### 2c. Alternative 2: range test (new exact identity, implemented)

The proof of `key` actually gives more than a window. R := (u − 2^{k1}·Y′) mod 2^{P+w} *equals*
⌊a/2^{l0}⌋ (Lemma R). A pair (k0, l0, K, l1) is therefore possible only if R < 2^{max(A − l0, 0)}, and then
a = (c0 mod 2^{l0}) + 2^{l0}·R is the only candidate. The exact test (`exact_pair`) computes the rises of this
one a with a few big-number operations; no `tOK` (a loop over l1) is needed. Of the ~10⁵–10⁶ matched pairs,
0–184 pass the range test (wext = 0) and 0–2 pass it with adaptive width (§4).

### 2d. Alternative 3: compact block bitsets / a tree with maxK (analysis only)

* **Bitsets.** A bitset over the blocks K for each value is 2^w · N bits (1.4·10¹⁰ at 845). Restricted to the
  values that occur it is ≤ F·N bits, which is Θ(N³) and about 0.3 Gbit at 845. Looking up a value still needs
  the index (2a) and the same completeness argument. Only the "K > k0" filter gets cheaper (a mask instead of a
  walk over the bucket). It is not better than SMJ, because buckets are tiny: 0.5–1 matching fields per query.
* **Balanced tree with maxK and interval proofs.** Each query costs O(log F) reduction steps for its 2 lookups,
  Θ(Q log F) in total. The tree must be validated (O(F)) and its content proved complete (the same pigeonhole
  as V1–V3). That is asymptotically the same as SMJ, with a larger certificate. Not implemented.

### Where the advantage disappears

1. **Number of hits.** With a fixed w the matched pairs grow: 0.49–1.05 per query (table §4), plus a random
   part ≈ N²/2^{w0} per query (heuristic). That is N⁴/2^{w0} again. Adaptive width removes the l1 > 1 part. The
   l1 = 1 part (width w0) remains, giving Θ(N³·2^{−w0}) pairs (heuristic), with a measured constant part of
   0.47 per query.
2. **Big numbers: c_K for each entry.** V3 needs c_K = 3^{−K} for each entry, but S is not sorted by K.
   * Storing c in the entries costs Θ((F + Q)·N) bits of certificate, about 0.1–0.25 GB at N = 845, which is
     impractical.
   * Recomputing it with `Nat.pow (i3 mod 2^L) K % 2^L` is one kernel operation, but Θ(M(N·L)) bits.
   * Hensel lifting takes ⌈log₂ L⌉ ≈ 10–16 loop steps.
   * The variant without an untrusted index: the kernel sorts the streamed lists itself (structural merge sort,
     payload computed per block). It needs Θ((F + Q) log F) list steps, Θ(N³) bits and an empty certificate.
     Mathlib has the permutation and sortedness lemmas, but well-founded recursion does not reduce in the
     kernel, so the sort must be written with fuel.
3. **The kernel's step cost.** 30–75 µs per list step against ~25 ns per scanned field in Join3. That factor of
   about 10³ eats the asymptotic gain up to N ≈ 10³ (§5).

## 3. Exact lemmas (task 3), proved here, not machine-checked

Notation as in `Join3.lean`: A = N − k0, P = A − 1, K = k0 + k1, L = N + w − 1 − K, c0 = c_{k0},
c = c_K (mod 2^W), u = (⌊c0/2^{l0}⌋ − c0) mod 2^{P+w}, Y′ = c·(2^{min(l1,L)} − 1) mod 2^L.

**Lemma K′ (adaptive width).** The hypotheses of `key` are kept, with `hw : w + N ≤ B + 3` replaced by
`hw' : w + N ≤ B + 2 + l1`. Then the conclusion of `key` holds.
*Proof.* In the Lean proof of `key`, `hw` enters only the `omega` that proves `hj2 : l0 + (P + w) ≤ l0 + k1 +
l1 + k2`. The other `omega` steps (`hPk`, `hML`, `hj1`, `hNP`, the rewrites in `e1`, `e2`) do not need it. From
`hbad` (B + 1 ≤ k0 + k1 + k2) and `hw'`: P + w = N − k0 − 1 + w ≤ B + 1 − k0 + l1 ≤ k1 + k2 + l1. ∎
For wd(l1) = min(w0 + l1 − 1, wmax): if l1 ≤ wext, then wd + N = B + 2 + l1. Otherwise wmax + N = B + 3 + wext
≤ B + 2 + l1. In the first case L ≥ l1, so min(l1, L) = l1. In the second case the entry is
e(l1) = min(l1, Lmax).

**Lemma W (nesting).** yf(N, w, c, K, l1) consists of bits [N − K − 1, N − K − 1 + w) of c·(2^{l1} − 1), when
l1 ≤ L. hq(w, A, c0, l0) consists of bits [P, P + w) of ⌊c0/2^{l0}⌋ − c0, taken 2-adically. Hence
hq(wd) = hq(wmax) mod 2^wd and (h − 1) mod 2^wd = (h mod 2^wd − 1) mod 2^wd. In particular, h = 0 gives the
target 2^wd − 1 in every class (tested in `verify.py` §4). ∎

**Lemma R (range).** Under the hypotheses of K′ (with `ha : a < 2^A`), R := (u − 2^{k1}·Y′) mod 2^{P+w} equals
⌊a/2^{l0}⌋ and a ≡ c0 (mod 2^{l0}). Hence R < 2^{max(A−l0,0)} and a = (c0 mod 2^{l0}) + 2^{l0}·R.
*Proof.* The proof of `key` gives `hlo` (a mod 2^{l0} = c0 mod 2^{l0}) and `hX`:
âhi − ⌊c0/2^{l0}⌋ + c0 − c·2^{k1}(1 − 2^{l1}) = 2^{P+w}·e. `hud` gives u ≡ ⌊c0/2^{l0}⌋ − c0, and `hYd` gives
Y′ ≡ c(2^{l1} − 1) (mod 2^L), with 2^{k1+L} = 2^{P+w} (`hML`). So âhi ≡ u − 2^{k1}Y′ (mod 2^{P+w}). Also
0 ≤ âhi < 2^{A−l0} ≤ 2^{P+w} (if l0 > A then âhi = 0), so R = âhi. ∎

**Lemma P (completeness by counting).** Let D be the field domain, |D| = F, and let S satisfy V1–V3. Then
e ↦ (K, l1) is a bijection from S onto D, and every entry carries the correct (cls, rv).
*Proof.* By V3, c is unique mod 2^W, because 3^K is a unit. So cls and rv are functions of (K, l1). Two entries
with the same (K, l1) would then be equal as tuples (cls, rv, K, l1), which contradicts V2. So the map is
injective into D, and |S| = |D| (V1) makes it bijective. ∎ The same argument works for R2 on the domain
{(k0, l0, b)}. hi(k0) is well defined, since each c0 with 3^{k0}c0 ≡ 1 (mod 2^W) equals c_{k0}. In Lean this
is `Finset.eq_of_subset_of_card_le` applied to the image.

**Lemma M (merge).** Let R be sorted by the key ρ and S_j by the key σ, both non-decreasing. The two-pointer
procedure of `merge_join` emits every pair (r, s) with ρ(r) = σ(s).
*Proof.* Invariant at the pointers (i, j): every equal-key pair with an index below i in R or below j in S has
already been emitted.
* If ρ(R_i) < σ(S_j), then R_i has no partner at an index ≥ j by sortedness, so advancing i keeps the invariant.
  The case ρ(R_i) > σ(S_j) is symmetric.
* If the keys are equal, the procedure takes the maximal runs with that key in both lists and emits their full
  product. By sortedness, every partner of a run element lies in the other run, or below the pointer, where the
  invariant covers it.
* When one list is used up, the rest of the other has no partners that were not emitted. ∎

**Theorem C (coverage).** Let S and R2 pass V1–V3. Let an instance violate T(N, B) in the join branch
(1 ≤ k0 < N, 1 ≤ k1 < A, 1 ≤ l0 < hi(k0), l1, k2 ≥ 1). Then the pair (k0, l0, K, e(l1)) is emitted, it passes
the range test, and `exact_pair` returns the instance's a.
*Proof.* K′ and W give y ≡ g_b (mod 2^wd) for some b. P puts the field entry into S_cls and the target entry
into R2. Their keys are equal by W and the bit reversal, so M emits the pair, and K > k0. R gives the range test
and the unique a. For this a, `exact_pair` recomputes l0 = v2(3^{k0}a − 1), checks k1 ≤ k1max(a) and the forced
l1 = v2(3^{k1}a1 − 1) (≥ Lmax for the saturated entry), and finds k0 + k1 + k2max ≥ k0 + k1 + k2 > B. ∎
*Soundness in the other direction* is immediate: `exact_pair` reports only real instances, by direct
computation. The contrapositive of C says: no report means the join branch of T(N, B) holds. Together with
Join3's other branches this gives `LRange3`.

**Lean prototype: not made.** Earlier cloud sessions found that installing `elan` is blocked by the
environment's permissions, and this task forbids workflow runs. Lemmas K′, W, R, P, M and C are therefore a
**mathematical proposal, not machine-checked**. K′ is a one-hypothesis change of the Lean `key`; that the change
does not break the proof was checked by reading the proof, not by Lean.

## 4. Prototype, oracles, measurements (task 4)

`python3 results/phase5.45/verify.py` (18 s; finite computation; prints "all checks passed"):

| § | what | result |
|---|---|---|
| 1 | exhaustive: N = 6 … 16, every B with w0 ≥ 1 near B3(N), wext ∈ {0, 1, 3}; brute force over all odd a | 165 cases, 333 violating instances of the join branch: each is emitted, passes the range test, and `exact_pair` finds its a; "a violation exists" agrees with brute force |
| 2 | SMJ against independent oracles | equals the O(Q·F) nested loop (N ≤ 40, wext 0/2/5); equals Join3's packed `zOf` scan for wext = 0 (N = 40, 64, 128); adaptive width ⊆ Join3 |
| 3 | 2,000 random violating instances, N = 40 … 400, wext 0 … 11 | K′ window and Lemma R hold; `exact_pair` returns the instance's a |
| 4 | corrupted certificates | 13 S and 8 R2 corruptions rejected; ablation of V1, V2 or V3 loses a violation; wraparound target matches in every class |
| 5 | (79, 88), (122, 135), (203, 216) | no violation at B in the join branch; the known violation at B − 1 is found |

**Benchmarks** (`python3 results/phase5.45/smj.py 64:74 128:140 256:269 325:340 522:539`, plus
`845:866 1371:1390 --no-oracle --no-exact`; output in `bench.json`). B3(64) = 74, B3(128) = 140 and
B3(256) = 269 were computed here with `phase5.42/verify.py`'s `check_point` (finite computation: holds at B,
with an instance attaining B). Counts are exact. **Times are Python CPU seconds, not Lean.**

| N | w0 | wext | F | Q | Join3 scan | Join3 tOK | SMJ pairs / Q | merge steps | range pass | build | validate S+R2 | merge | range | Join3 scan in Python |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 64 | 13 | 0 | 2,697 | 2,092 | 3.1·10⁶ | 749 | 0.77 | 6,881 | 8 | 0.01 | 0.01 | 0.00 | 0.00 | 0.02 |
| 64 | 13 | 6 | 3,069 | 2,092 | | (416) | 0.48 | 32,357 | 0 | 0.01 | 0.01 | 0.01 | 0.00 | |
| 128 | 15 | 0 | 9,765 | 8,212 | 4.3·10⁷ | 2,471 | 0.74 | 26,189 | 25 | 0.03 | 0.06 | 0.01 | 0.01 | 0.19 |
| 128 | 15 | 7 | 10,647 | 8,212 | | (1,079) | 0.46 | 142,039 | 2 | 0.04 | 0.06 | 0.04 | 0.01 | |
| 256 | 16 | 0 | 36,195 | 32,836 | 6.2·10⁸ | 14,985 | 1.05 | 101,867 | 87 | 0.15 | 0.29 | 0.05 | 0.07 | 3.2 |
| 256 | 16 | 8 | 38,227 | 32,836 | | (2,809) | 0.47 | 629,275 | 1 | 0.17 | 0.27 | 0.12 | 0.03 | |
| 325 | 18 | 0 | 57,817 | 52,980 | 1.6·10⁹ | 11,496 | 0.68 | 163,777 | 20 | 0.26 | 0.54 | 0.09 | 0.08 | 7.1 |
| 325 | 18 | 9 | 60,724 | 52,980 | | (3,991) | 0.47 | 1,120,324 | 0 | 0.29 | 0.53 | 0.35 | 0.06 | |
| 522 | 20 | 0 | 145,340 | 136,432 | 1.0·10¹⁰ | 20,166 | 0.60 | 418,204 | 54 | 0.89 | 1.78 | 0.22 | 0.31 | 53.7 |
| 522 | 20 | 10 | 150,540 | 136,432 | | (7,859) | 0.47 | 3,152,044 | 0 | 0.98 | 1.94 | 1.32 | 0.26 | |
| 845 | 24 | 0 | 375,135 | 357,454 | 6.8·10¹⁰ | 19,276 | 0.49 | 1,090,043 | 11 | 3.4 | 8.0 | 0.69 | 1.05 | – |
| 845 | 24 | 10 | 383,565 | 357,454 | | (13,925) | 0.47 | 8,247,553 | 0 | 4.0 | 8.1 | 4.0 | 1.1 | |
| 1371 | 22 | 0 | 966,514 | 940,441 | 4.6·10¹¹ | 170,230 | 0.70 | 2,847,396 | 184 | 15.2 | 37.8 | 2.1 | 8.1 | – |
| 1371 | 22 | 11 | 981,573 | 940,441 | | (26,776) | 0.47 | 23,552,157 | 0 | 17.6 | 40.4 | 13.3 | 5.8 | |

Notes on the table:
* "Join3 tOK" in brackets means what Join3's `tOK` count would be with adaptive-width fields.
* For N ≤ 522 every matched pair was also decided by the independent 2-adic `max_k2` test: no violation, in
  line with T(N, B). In total that is 1,419 … 90,473 tests (`maxk2_tests` in `bench.json`).
* "Join3 scan in Python" is our Python mirror of `zOf`. It is not a Lean time.

**Observations (measured, N ≤ 1,371):**
* Join3's scan grows like N⁴; the ratio at 1,371/845 is 6.73 = (1371/845)^{3.94}.
* SMJ's entries, merge steps and pairs grow like N²: pairs ≈ 0.47·Q with adaptive width, at every N.
* The range test leaves 0–184 pairs out of up to 6.6·10⁵, so the exact test costs almost nothing.
* With wext > 0 the merge steps grow by a factor (wext + 1), because there is one pass over R2 per class. A
  trie merge (one pass, a stack of the open prefixes) would remove that factor; it is not implemented.
* We have no explanation for the constant 0.47 matched pairs per query: they are not real instances, since the
  range test removes them.

## 5. Complexity and cost estimate

**Worst case (proved, operation count).** SMJ needs F + 2Q entry validations, Σ_j(|R2| + |S_j|) + P merge
steps, and P range tests, each with O(1) big-number operations on numbers of O(N) bits. P is the number of
matched pairs, and P ≤ 2Q·F in the worst case. Join3 always needs Θ(Q) operations on Θ(wN²)-bit numbers. In
bit complexity:
* Join3 costs Θ(w N⁴) bits.
* SMJ costs Θ(N² log N · M(N) + P·N) bits with Hensel c_K, or Θ(N³ + P·N) bits without an untrusted index
  (kernel sort).

SMJ is therefore output-sensitive. It is asymptotically better than Join3 **if P = o(N³)**. That bound is
measured (P ≈ 0.47·Q up to N = 1,371), heuristically plausible (Θ(N²) + Θ(N³·2^{−w0})), and **not proved**.

**Kernel-time estimate (heuristic).** Assumptions: 30–75 µs per list step (5.42 §5), about 3 steps per
element per merge-sort level, about 5 steps per merge step or range test, and Join3 as measured.

| N | Join3 (measured or 5.43 estimate) | SMJ with kernel sort, wext = 0 (estimate) |
|---|---|---|
| 845 | 1,689 s (measured, 5.42) | ≈ 6.4·10⁷ steps → 1,900–4,800 s (worse) |
| 1,371 | 9,297 s (measured, cited in 5.43) | ≈ 1.8·10⁸ steps → 5,300–13,000 s (about equal) |
| 2,141 | ≈ 55,000 s (N⁴ scaling) | ≈ 13,000–33,000 s (1.7–4× better) |
| 38,243 (needed for m ≤ 121, 5.42 §8) | ≈ 2·10⁵ CPU years | ≈ 1,800–4,400 CPU h with wext ≈ log₂N and a trie merge (about 10³× less, still large) |

The pigeonhole variant with one-shot c_K would need about 5–10 steps per entry instead of about 60. That is
roughly 4–8× less than the kernel sort, but the GMP cost per entry is unknown. All of these numbers are
extrapolations: no kernel time of SMJ has been measured.

## 6. What could not be checked

* Lean kernel times of SMJ, and the real cost of a list step for lists of tuples (only the Join4 figure from
  5.42 is known).
* A Lean proof of K′, W, R, P, M and C (no Lean here). K′ was checked only by reading the proof of `key`.
* A bound on P (the number of matched pairs) for large N, and an explanation of the 0.47 pairs per query.
* B3(N) − N for N ≫ 2,141. The heuristic N³·2^{−w0} term depends on it.
* Whether an index structure is new: no literature search was made in this run, and no claim of novelty is
  made.

## 7. The next concrete step

A kernel micro-benchmark in the existing `lean-dev.yml` workflow, started by the user. Three things to measure:

1. a structural (fuel-based) merge sort of 10⁵ triples (Nat × Nat × Nat), as µs per element per level;
2. the pigeonhole validation of 10⁵ field entries with c_K = (i3 mod 2^L)^K mod 2^L, as µs per entry;
3. 10⁵ range tests, as µs per pair.

These three numbers decide between the kernel sort and the pigeonhole variant, and they settle the crossover
with Join3. Only then is it worth writing `Join5.lean`: K′ as a copy of `key` with `hw'`, Lemma R, Lemma P via
`Finset.card`, and Lemma M. Independently of SMJ, Lemma R can replace `tOK` for Join3's listed blocks. That is a
small gain for Join3, since `tOK` is about 1.4 % of the time at 845 and about 2 % at 1,371.
