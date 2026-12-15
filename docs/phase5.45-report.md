# Phase 5.45: a faster checker for three-rise bounds than Join3? (research report)

**Outcome B (partial gain, unverified).** We found a design that does not scan every field for every query. It
is a sort-merge join over two sorted lists, with a completeness check by counting. Two new exact filters go with
it: an adaptive key width and a range test. Counted in reduction steps, Join3 needs Θ(N²) steps plus Θ(w N⁴) bits
of big-number work; the join needs Θ(N² log N) steps for sorting plus O(P_raw) steps for the emitted pairs, and
O(N³ + P_raw·N) bits (§5). P_raw, the number of emitted pairs before the K > k0 filter, is measured at 1.09–2.22 per
query (N = 64 … 1,371) and fits 1.1 + N²/2^{w0} per query (heuristic, §5); it is not bounded by a proof. The lemmas
of §3 are proved on paper for the join branch only; they are **not** written in Lean, and no Lean time of the join
was measured. A **conditional model** (stated kernel step cost 30–75 µs, assumed steps per operation,
`estimate.py`) puts the crossover with Join3 at roughly N ≈ 1,200–2,000: it predicts the join to be 1.5–3.7×
slower at N = 845, about equal at N = 1,371, and 1.2–6.6× faster at the existing point N = 2,141 (the range
depends on which Join3 baseline is used). None of these ratios is a measured kernel speed-up. That is why the
outcome is B and not A.

**Review of 15 Dec 2026 (§8).** A skeptical second pass corrected this report: the abstract had contradicted the
cost table at N = 2,141; the matched-pair count left out the pairs emitted before the K > k0 filter; the cost model
counted only the sort; "P = o(N³)" was claimed to be plausible although the same heuristic gives Θ(N³·2^{−w0});
and the "2·10⁵ CPU years" for Join3 at N = 38,243 (copied from the Phase 5.42 report) is too large by a factor of
about 10³. The hypotheses of the lemmas are now listed in full (§3.0) and tested at their edges (`verify.py` §6).

Scope and limits of this run: no publication, no contact with anyone, PR #48 untouched, no m = 115, no J2141
recomputation, no Lean build, no new or manually started workflow, about 7 CPU minutes of experiments (cap 60).
The review run (§8) added about 2 CPU minutes (cap 15): no Lean, no workflow, no CI change.

Files: [`results/phase5.45/smj.py`](../results/phase5.45/smj.py) (prototype),
[`results/phase5.45/verify.py`](../results/phase5.45/verify.py) (tests, ~18 s, standard library only),
[`results/phase5.45/bench.json`](../results/phase5.45/bench.json) (benchmark output),
[`results/phase5.45/estimate.py`](../results/phase5.45/estimate.py) (the heuristic cost model of §5, < 1 s).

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

1. **Number of hits.** The merge emits the full product of two equal-key runs; the K > k0 filter comes after.
   The cost is therefore P_raw, the pairs before the filter: 1.16–2.22 per query with wext = 0 and 1.09–1.12 per
   query with wext ≈ log₂N (table §4). After the filter and deduplication of the two targets 0.46–1.05 per query
   remain. The heuristic random part is ≈ N²/2^{w0} per query with wext = 0, which is N⁴/2^{w0+1} in total
   again. Adaptive width shrinks the part of the fields with l1 > wext to N²/2^{wmax} per query, but the
   l1 ≤ wext fields keep about 4N/2^{w0} per query (width w0 at l1 = 1), so P_raw ≈ Θ(N³·2^{−w0}) remains
   (heuristic). The fit "measured P_raw/Q − heuristic random part" is 1.05–1.22 at every benchmark point
   (`estimate.py`).
2. **Big numbers: c_K for each entry.** V3 needs c_K = 3^{−K} for each entry, but S is not sorted by K.
   * Storing c in the entries costs Θ((F + Q)·N) bits of certificate, about 0.1–0.25 GB at N = 845, which is
     impractical.
   * Recomputing it with `Nat.pow (i3 mod 2^L) K % 2^L` is one kernel operation, but Θ(M(N·L)) bits.
   * Hensel lifting takes ⌈log₂ L⌉ ≈ 10–16 loop steps.
   * The variant without an untrusted index: the kernel sorts the streamed lists itself (structural merge sort,
     payload computed per block). It needs Θ((F + Q) log F) list steps, Θ(N³) bits and an empty certificate.
     Mathlib has the permutation and sortedness lemmas, but well-founded recursion does not reduce in the
     kernel, so the sort must be written with fuel.
3. **The kernel's step cost.** 30–75 µs per list step (Join4 figure of 5.42, not measured for tuple lists)
   against 20–42 ns per scanned field in Join3. That factor of about 10³ eats the gain up to N ≈ 1,200–2,000
   in the model of §5.

## 3. Exact lemmas (task 3), proved here, not machine-checked

Notation as in `Join3.lean`: A = N − k0, P = A − 1, K = k0 + k1, L = N + w − 1 − K, c0 = c_{k0},
c = c_K (mod 2^W), u = (⌊c0/2^{l0}⌋ − c0) mod 2^{P+w}, Y′ = c·(2^{min(l1,L)} − 1) mod 2^L.

### 3.0 Hypotheses (review, 15 Dec)

The exact hypotheses of `key` in `Join3.lean` are: `hc0` 3^{k0}c0 ≡ 1, `hc` 3^{k0+k1}c ≡ 1 (mod 2^W); the two
rise equations `h0`, `h1`; `ha` a < 2^{N−k0}; `hl0` 1 ≤ l0; `hk1` 1 ≤ k1; `hk1A` k0 + k1 + 1 ≤ N; `hl1` 1 ≤ l1;
`hjW` l0 + (N − k0 − 1 + w) ≤ W; `hw` w + N ≤ B + 3; `hbad` B < k0 + k1 + k2. The method below adds:

* **H1 (w0 ≥ 1)**, i.e. B ≥ N − 2. `key` itself does not need it (with w = 0 both sides are 0), but the width
  rule does: w0 ≥ 1 gives wd(l1) ≥ 1, Lmax(K) = N + wmax − 1 − K ≥ wmax ≥ wext + 1 (so the saturated entry
  l1 = Lmax has width wmax), and L(l1) = N + w0 + l1 − 2 − K ≥ l1 for l1 ≤ wext. Join3's `chunkOK` checks
  1 ≤ w as well; `smj.Params` asserts it.
* **H2 (precision)**: l0 + P + wmax ≤ W for every R2 entry. V3 checks it, so a too small W makes the
  certificate fail (completeness is lost, soundness is not). It implies `hjW` for every wd ≤ wmax. Because
  hi(1) ≥ A + 1 = N, the entry (k0, l0) = (1, 1) exists, so H2 also gives W ≥ N − 1 + wmax > Lmax(2): every field
  window lies below bit W.
* **H3 (canonical residues)**: every stored c, c0 satisfies 0 ≤ c < 2^W and 3^K c ≡ 1 (mod 2^W). Since 3^K is a
  unit mod 2^W, c is then *the* residue c_K, so cls, rv (S) and rg (R2) are functions of (K, l1) and of
  (k0, l0, b). Two entries with the same pair therefore cannot carry different keys. V3 checks H3.

Natural-number subtraction. All differences are safe under these hypotheses: P = N − k0 − 1 with k0 ≤ N − 1;
L = N + w − 1 − K ≥ w because K ≤ N − 1 (`hk1A`); Lmax(N − 1) − 1 = wmax − 1 ≥ 0 in the closed form for F;
max(A − l0, 0) is written explicitly; u and R are taken modulo 2^{P+w} (in Lean this needs the
`2^m + x % 2^m − y % 2^m` form that `hq` already uses, `mod_sub_dvd`).

**What is derived and what is not.** K′, W, R, P, M and C concern only the *join branch* of the three-rise test
(1 ≤ k0 < N, 1 ≤ k1 < A, 1 ≤ l0 < hi(k0)). The full bound B3(N) ≤ B also needs Join3's other branches
(k1 ≥ A by `k1Loop`, l0 ≥ hi by `kTail`, k0 = N) and the soundness chain `chunk_sound` → `LRange3` →
`TripleCond`. Those are unchanged and are not re-proved here.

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
*Proof.* By V3 (H3), c is the unique canonical residue, because 3^K is a unit. So cls and rv are functions of (K, l1). Two entries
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
Edge case (review): if w0 = 1, K = N − 1 and l1 ≤ wext, then L = l1, and `exact_pair` accepts any forced
l1′ ≥ L. That is looser than needed but harmless: the instance it reports is recomputed in full, and the true
instance (l1′ = l1) is accepted. `verify.py` §6 meets this case 762 times.
*Soundness in the other direction* is immediate: `exact_pair` reports only real instances, by direct
computation. The contrapositive of C says: no report means the join branch of T(N, B) holds. Together with
Join3's other branches this gives `LRange3`.

**Lean prototype: not made.** Earlier cloud sessions found that installing `elan` is blocked by the
environment's permissions, and this task forbids workflow runs. Lemmas K′, W, R, P, M and C are therefore a
**mathematical proposal, not machine-checked**. K′ is a one-hypothesis change of the Lean `key`; that the change
does not break the proof was checked by reading the proof, not by Lean.

## 4. Prototype, oracles, measurements (task 4)

`python3 results/phase5.45/verify.py` (about 27 s; finite computation; prints "all checks passed"):

| § | what | result |
|---|---|---|
| 1 | exhaustive: N = 6 … 16, every B with w0 ≥ 1 near B3(N), wext ∈ {0, 1, 3}; brute force over all odd a | 165 cases, 333 violating instances of the join branch: each is emitted, passes the range test, and `exact_pair` finds its a; "a violation exists" agrees with brute force |
| 2 | SMJ against independent oracles | equals the O(Q·F) nested loop (N ≤ 40, wext 0/2/5); equals Join3's packed `zOf` scan for wext = 0 (N = 40, 64, 128); adaptive width ⊆ Join3 |
| 3 | 2,000 random violating instances, N = 40 … 400, wext 0 … 11 | K′ window and Lemma R hold; `exact_pair` returns the instance's a |
| 4 | corrupted certificates | 13 S and 8 R2 corruptions rejected; ablation of V1, V2 or V3 loses a violation; wraparound target matches in every class |
| 5 | (79, 88), (122, 135), (203, 216) | no violation at B in the join branch; the known violation at B − 1 is found |
| 6 (review) | edges of the hypotheses: N = 3 … 13; B ∈ {N − 2, N − 1, B3 − 2, B3 − 1, B3, N + 12} (w0 = 1 up to w0 = 15); wext ∈ {0, 1, N + 2}; the smallest W that passes H2 and the default W | 396 cases, 4,500 violating instances: each emitted, R = ⌊a/2^{l0}⌋ exactly, `exact_pair` returns a, `decide_join` agrees with brute force. Covered: 144 with l0 > A, 206 with l1 > Lmax (saturation), 2,338 with l1 ≤ wext, 762 with L = l1. W − 1 is rejected in all 198 combinations; a non-canonical c (c + 2^W) is rejected. K′ is sharp: with width wd + 1 (and enough W) 1,712 instances would be missed |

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
* SMJ's entries, merge steps and pairs grow like N² in this range: pairs after the filter ≈ 0.47·Q and pairs
  before the filter (`raw_pairs` in `bench.json`, the real merge cost) 1.09–1.12·Q with adaptive width; with
  wext = 0 the raw pairs are 1.16–2.22·Q and follow 1.1 + N²/2^{w0} (heuristic fit, §5).
* The range test leaves 0–184 pairs out of up to 6.6·10⁵, so the exact test costs almost nothing.
* With wext > 0 the merge steps grow by a factor (wext + 1), because there is one pass over R2 per class. A
  trie merge (one pass, a stack of the open prefixes) would remove that factor; it is not implemented.
* We have no explanation for the constant part (≈ 0.47 pairs per query after the filter, ≈ 1.1 before): they
  are not real instances, since the range test removes them.
* Review check: re-running `smj.py 64:74 128:140 256:269 325:340` reproduces every count of `bench.json` for
  those rows (F, Q, scan, pairs, raw pairs, merge steps, range survivors, triples, tOK, max_k2 tests). The rows
  845 and 1,371 were not re-run.

## 5. Complexity and cost estimate (rewritten in the review of 15 Dec)

### 5.1 One model for both checkers

Kernel time is modelled as T = α·(reduction steps) + β·(bits processed by GMP operations). α is the cost of a
`List`/`Nat.rec`/`cond` step (30–75 µs, Join4 figure of 5.42 §5); β is the per-bit cost of a big-number operation.
Join3's measured time is almost all β-work; the join's is almost all α-work. Upper bounds are written O, exact
orders Θ, and heuristics are named as such. E = F + 2Q is the number of index entries, P_raw the number of pairs
the merge emits before the K > k0 filter, and P ≤ P_raw the number after it.

| part | Join3 | sort-merge join (kernel sorts, no untrusted index) |
|---|---|---|
| field / entry payload | F values, O(N³) bits (`yOK`) | E entries, O(E·W) = O(N³) bits, Θ(E) steps |
| index | none | merge sort with fuel: Θ(E log E) comparisons and steps, O(E log E·(wmax + log N)) bits |
| join | Θ(Q) queries, each Θ(w·n(k0)) bits: Θ(w N⁴) bits in total (exact sum ≈ N⁴/8 fields) | merge without trie: (wext + 1)·2Q + F steps; plus P_raw emitted pairs, Θ(P_raw) steps |
| filter | — (the block mask does it) | K > k0 on each emitted pair: Θ(P_raw) steps |
| residual | listed triples × `tOK` (a loop over l1) | range test on ≤ P_raw pairs: O(P_raw·N) bits; `exact_pair` on the survivors: O(M(N)) bits each |

With Hensel-lifted or per-entry c_K (the variant with an untrusted index, §2) the payload becomes
O(E·log W·M(W)) = O(N² log N·M(N)) bits, and validation adds Θ(E) steps; the sort is replaced by the strict-order
check (Θ(E) steps).

**When is the join asymptotically better?** Join3 costs Θ(w N⁴) bits. The join costs
Θ(N² log N) + O((wext + 1) N² + P_raw) steps and O(N³ + P_raw·N) bits (for wmax = O(N)). So it is asymptotically
cheaper in this model if and only if, roughly, P_raw·N = o(w N⁴), i.e. **P_raw = o(w0·N³)** (the step term is then
smaller too). "P = o(N³)" in the first version was the wrong quantity (P instead of P_raw) and the wrong claim:
the heuristic below gives P_raw ≈ Q·(1.1 + 4N/2^{w0} + N²/2^{wmax}) = Θ(N³·2^{−w0}) when w0 is bounded. With a
bounded gap w0 = B3(N) − N + 3 the join therefore wins only a constant factor in the bit term (roughly w0·2^{w0}),
and an N-fold factor only in the step term. It wins asymptotically in both terms only if w0 → ∞, which is not
known (the gaps are 10–21 for N ≤ 2,141). This is **not proved**: the model, the heuristic and the measured fit
below are all that support it.

**Heuristic for P_raw** (`estimate.py`). A field of width wd matches one of the two targets of a query with
probability 2/2^{wd}, if the values behave like random bits. Before the filter a query meets about N fields of
each width w0 … wmax − 1 (one per K, l1 ≤ wext) and about N²/2 fields of width wmax. Measured P_raw/Q minus this
random part is 1.05–1.22 at all 14 benchmark rows (N = 64 … 1,371, wext = 0 and wext ≈ log₂N). That fit is
**finite computation + heuristic**, not a bound.

### 5.2 Kernel-time estimate (heuristic, conditional)

Assumptions of `estimate.py`: α = 30–75 µs; 3 steps per entry per sort level, ⌈log₂E⌉ levels; 5 steps per
entry for its payload; 5 steps per merge step, per emitted pair and per range test; 20 per `exact_pair`. The GMP
term of the join (O(N³ + P_raw·N) bits) and the branches that Join3 and the join share (`k1Loop`, `kTail`, the
import) are not in the model. The Join3 baselines are all Lean kernel times of the J certificates: 1,689 s at
N = 845 (one file, user time, 5.42), 9,297 s at N = 1,371 (sum of the 100 `J1371` module times, 5.42), and about
1.1·10⁵ s at N = 2,141 (380 `C*` modules × "roughly 300 s", 5.43/5.44; rough, `Y*` modules not counted). The
first version compared the join with "≈ 55,000 s (N⁴ scaling)" at 2,141; the rough measured figure is about 2×
higher (42 ns per scanned field against 20–25 ns at 845 and 1,371).

| N | join, model steps (sort / payload / merge + range + exact) | join, model kernel s | Join3 kernel s | Join3 / join |
|---|---|---|---|---|
| 845 | 8.4·10⁷ (6.9·10⁷ / 5.5·10⁶ / 9.6·10⁶), counts from `bench.json` | 2,500–6,300 | 1,689 (measured) | 0.27–0.67 |
| 1,371 | 2.3·10⁸ (1.9·10⁸ / 1.4·10⁷ / 2.9·10⁷), counts from `bench.json` | 6,900–17,000 | 9,297 (measured) | 0.54–1.34 |
| 2,141 | 5.7–6.0·10⁸, F and Q exact, P_raw = 1.16–2.22·Q | 17,000–45,000 | ≈ 114,000 (rough) or ≈ 55,000 (N⁴ from 1,371) | 2.5–6.6 or 1.2–3.2 |

The first version's step counts (6.4·10⁷ at 845, 1.8·10⁸ at 1,371) were the sort alone. The corrected counts add
payload, merge, emitted pairs and range tests (+25–30 %). The crossover moves accordingly; interpolating the
ratios (join ∝ N^{2.2}, Join3 ∝ N⁴) gives N ≈ 1,200–2,000.

**N = 38,243** (the largest point of Marshall's computed table for m ≤ 121). B3(38,243) is not in this
repository, so w0 is varied. Q ≈ F from the closed form; P_raw from the heuristic above with the constant 1.2;
merge with one pass per width class (no trie; the first version assumed a trie, which is not implemented).

| w0 | wext | P_raw / Q | join, model CPU h | Join3 / join |
|---|---|---|---|---|
| 10 | 16 | 172 | 1.3–3.4·10⁴ | 47–240 |
| 15 | 16 | 6.6 | 3.3–8.3·10³ | 190–970 |
| 20 | 16 | 1.4 | 3.0–7.5·10³ | 210–1,070 |
| 20 | 0 | 1,400 | 0.9–2.2·10⁵ | 7–37 |
| 25 | 16 | 1.2 | 3.0–7.5·10³ | 210–1,080 |

Join3 at 38,243 by N⁴ from the three baselines: 1.97·10⁶, 1.56·10⁶ and 3.22·10⁶ CPU h, i.e. **about 180–370 CPU
years**, not "2·10⁵ CPU years". The Phase 5.42 report (§8) wrote "2.8·10¹⁷ comparisons, about 2·10⁵ CPU years";
2.8·10¹⁷ × 24.8 ns is about 220 CPU years, so that figure is too large by about 10³, and the first version of this
report copied it. The join's 1,800–4,400 CPU h of the first version is close to the corrected model for w0 ≥ 15 and
wext ≈ 16 (3.0–8.3·10³ CPU h); the ratio is 10²–10³ in this model, and it falls to about 50–240 if w0 is as small
as 10. Every number in this subsection is a **heuristic** extrapolation; none is a measured speed-up.

**Phase 5.44 `estimate.py` (not changed here).** Its m = 121 row has "Join3 CPU h" 1.56·10⁶, which is the same
N⁴ extrapolation from the 1,371 baseline as above, so that figure agrees. But its docstring calls the 9,297 s
"generation", while the 5.42 source is the Lean module time of `J1371`; its "Lean check = 2.06 × generation" is
then the ratio of the rough measured J2141 kernel time to the N⁴ prediction, and its total adds kernel time
(1 + 2.06) times. That model is different from the one above and is not recomputed as if it were the same.
Changing 5.44 is outside this task; it is listed for a follow-up (§8).

## 6. What could not be checked

* Lean kernel times of SMJ, and the real cost of a list step for lists of tuples (only the Join4 figure from
  5.42 is known).
* A Lean proof of K′, W, R, P, M and C (no Lean here). K′ was checked only by reading the proof of `key`.
* A bound on P_raw (the pairs the merge emits) for large N, and an explanation of its constant part (≈ 1.1 per
  query before the filter, ≈ 0.47 after).
* B3(N) − N for N ≫ 2,141. The heuristic N³·2^{−w0} term and the N = 38,243 estimate depend on it.
* The J2141 kernel baseline: only "380 modules × roughly 300 s" is on record.
* The GMP (bit) part of the join's kernel time, and the shared branches (`k1Loop`, `kTail`), are not in the model.
* The benchmark rows N = 845 and 1,371 were not re-run in the review (the smaller rows were, and match).
* Whether an index structure is new: no literature search was made in this run, and no claim of novelty is
  made.

## 7. The next concrete step

A kernel micro-benchmark in the existing `lean-dev.yml` workflow, started by the user. Three things to measure:

1. a structural (fuel-based) merge sort of 10⁵ triples (Nat × Nat × Nat), as µs per element per level;
2. the pigeonhole validation of 10⁵ field entries with c_K = (i3 mod 2^L)^K mod 2^L, as µs per entry;
3. 10⁵ range tests, as µs per pair.

These three numbers replace the assumed α and steps per operation of `estimate.py`, decide between the kernel
sort and the pigeonhole variant, and settle whether the modelled crossover (N ≈ 1,200–2,000) is real. The
benchmark is proposed, not started: this review ran no workflow. Only then is it worth writing `Join5.lean`: K′ as a copy of `key` with `hw'`, Lemma R, Lemma P via
`Finset.card`, and Lemma M. Independently of SMJ, Lemma R can replace `tOK` for Join3's listed blocks. That is a
small gain for Join3, since `tOK` is about 1.4 % of the time at 845 and about 2 % at 1,371.

## 8. Review of 15 Dec 2026: verdict per point

Labels: **proved** (on paper, not machine-checked), **finite computation**, **heuristic**, **hypothesis** (an
assumption that is checked by the validator or stated, not derived).

1. **Abstract vs table at N = 2,141: corrected.** The abstract said "no gain for N ≤ 2,141" while the table
   showed 1.7–4× at 2,141. The abstract now gives only conditional model ratios (§5.2): slower at 845, about equal
   at 1,371, 1.2–6.6× fewer kernel seconds at 2,141 depending on the baseline, crossover N ≈ 1,200–2,000. No
   kernel speed-up is claimed as confirmed.
2. **Lemmas K′, W, R, P, M, C: hold for the join branch, with three hypotheses made explicit (§3.0).**
   K′: proved (one `omega` step of `key` changes; read, not compiled). W: proved, needs H2 for the hq side.
   R: proved identity; the bound R < 2^{max(A−l0,0)} uses `ha`; l0 > A gives R = 0. P: proved under H3 (canonical
   c), which V3 checks; H2 implies W > Lmax(2). M: proved. C: proved for the join branch only; B3 as a whole also
   needs Join3's unchanged branches (not re-proved). w ≥ 1 is H1 (needed by the width rule, not by `key`).
   Adversarial tests (`verify.py` §6, finite computation): w0 = 1, w0 up to 15, wext > N, the smallest valid W,
   N = 3 … 13; no counterexample; W − 1 and non-canonical c are rejected; K′ is sharp (width wd + 1 misses
   instances). One harmless looseness of `exact_pair` (L = l1) is documented. Code change: `smj.Params` takes an
   optional W and asserts N ≥ 3, wext ≥ 0.
3. **Complexity: corrected (§5.1).** One model (α·steps + β·bits) for both; payload, sort, c_K variants, width
   classes, emitted pairs before vs after the K > k0 filter, range test and `exact_pair` are separated; Θ is used
   only for exact orders. The claim "asymptotically better if P = o(N³), plausible" is replaced: the condition is
   P_raw = o(w0·N³), and the same heuristic gives Θ(N³·2^{−w0}), so with a bounded gap the gain in the bit term is
   a constant factor. "Θ(N³ + P·N) bits without index" is now O(N³ + P_raw·N) bits plus Θ(N² log N) steps.
   The sort-free variants are a **proposal**.
4. **Arithmetic: corrected (§5.2, `estimate.py`).** "≈ 2·10⁵ CPU years" (Join3 at 38,243) is wrong by about 10³
   (≈ 180–370 CPU years); it came from the 5.42 report, §8, which has the same error and is not changed here.
   The join's model at 38,243 is 3.0–8.3·10³ CPU h for w0 ≥ 15 (wext 16), ratio 10²–10³, and worse for small w0;
   "about 10³× less" is now "10²–10³× in this model". The N = 2,141 Join3 baseline is the rough measured ≈ 1.1·10⁵ s
   besides the N⁴ figure. The 5.44 `estimate.py` uses another model (and labels a kernel time as "generation");
   it is compared, not recomputed. Benchmark counts for N ≤ 325 reproduced exactly.
5. **Outcome B stays.** Not verified: any kernel time of the join, the step cost for tuple lists, a bound on
   P_raw, B3(N) − N for large N. No claim about m = 115, no novelty claim, no Lean checker exists.

**Follow-ups outside this task (not done):** correct "2·10⁵ CPU years" in `docs/phase5.42-report.md` §8 and
`BLOCKED.md` item 7 (about 180–370 CPU years; the conclusion "out of reach" stands); relabel the "generation" baseline in `results/phase5.44/estimate.py` and check its
(1 + 2.06)× total.

**Next step (proposed, not started):** the micro-benchmark of §7, as one short `lean-dev.yml` run started by the
user, with the three measured numbers fed into `estimate.py` in place of the assumed α and steps per operation.
