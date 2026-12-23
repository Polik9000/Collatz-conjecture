# T0020: effective and complete version of Luca's theorem (2005)

## Luca's exact statement (LITERATURE, from the summary only)

Source: Lagarias, *The 3x+1 Problem: An Annotated Bibliography, II (2000–2009)*, arXiv math/0608208, entry 68. The relevant text was read from the downloaded PDF, line 1193 and following. The original paper (SUT J. Math. 41 (2005) 31–41) **I have not read**.

The summary's notation:

- x₁, …, x_k are the odd members of the cycle.
- x_{i+1} = (3x_i + 1)/2^{l_i}, so l_i is our letter a_i.
- An "ascent" is a maximal block with l_j = 1.

The summary says: "**Theorem 1**: there is an absolute constant C₁ such that there are at least C₁ log n ascents in any cycle. In particular for any fixed c, only finitely many nontrivial cycles of positive integers have at most c ascents. … The proof uses transcendence results coming from linear forms in logarithms."

Whether C₁ is given explicitly I do not know. Linear forms in logarithms are effective in principle.

In our notation:

- **c** is the number of maximal cyclic runs of the letter 1. This equals the number of local minima of the *odd* (Syracuse) orbit: x_i < x_{i±1} exactly when a_{i−1} ≥ 2 and a_i = 1.
- Simons–de Weger, Hercher and our T0007 count something else: **m**, the number of letters ≥ 2, which is the number of local minima of the T-orbit.
- **c ≤ m** always, because every run of 1s is followed by its own letter ≥ 2.
- The class "c ≤ C" therefore contains cycles with arbitrarily large m. For example, 1^p 2^q has c = 1 and m = q.

## Why Theorem A (T0015) is not enough

In Theorem A, q = max|w_j| (the window length) enters the bound linearly. For "few runs of 1" the windows are the runs of letters ≥ 2, and those can be as long as u. Theorem A is then vacuous.

So I derived another, elementary argument, **Theorem L**. Its key extra input is a height budget: a descent letter always lowers the height by at least 2 − α.

## Theorem L (PROVED here; red-teamed numerically by thmL20.py)

Setting:

- U_d(x) = (3x+d)/2^{a(x)}, with d ≥ 1 odd.
- A positive cycle of length u with minimum x_min > d.
- n = Σa_i, Λ = n ln 2 − u ln 3 (Λ > 0), α = log₂3.
- c is the number of cyclic runs of the letter 1.

Then:

- **(L0)** The letter at x_min is 1 and the letter before it is ≥ 2. Reason: (3x+d)/2^a < x for a ≥ 2 and x > d. So c ≥ 1.
- **(L1)** x_min·(e^Λ − 1) ≤ 2c·d·e^Λ. Hence x_min ≤ 2cd·e^Λ/(e^Λ−1) < 2cd·e^Λ/Λ, and 1 − e^{−Λ} ≤ 2cd/x_min.
- **(L2)** A run of 1s of length r starting at x_i satisfies r ≤ v⁺ + L. Here v = H_i is the height measured from x_min, and L = log₂(x_min·e^Λ + d).
- **(L3)** u ≤ L·(α^c − 1)/((α − 1)(2 − α)) + Λ/((2 − α) ln 2).

### Proof

Heights are H_j = jα − (a_0 + … + a_{j−1}), with x_0 = x_min.

**Step 1 (two identities).**

- x_{k+1} = x_k·(3/2^{a_k})·(1 + d/(3x_k)). Hence x_j = x_0·2^{H_j}·P_j, where P_j = Π_{k<j}(1 + d/(3x_k)). Every factor is ≥ 1, so P_j ≤ P_u = 2^n/3^u = e^Λ.
- Unrolling the cycle gives x_0(e^Λ − 1) = (d/3)·Σ_{j<u} 2^{−H_j}. The standard Böhm–Sontacchi form is x_0(2^n − 3^u) = d·Σ_j 3^{u−1−j}2^{A_j}; divide it by 3^u.

**Step 2 (L1).**

- From x_j ≥ x_0 we get 2^{−H_j} ≤ e^Λ for every j ≤ u.
- The cycle splits into c blocks, each a run of 1s followed by a descent gap of letters ≥ 2. The splitting starts at x_0, which by L0 begins a run.
- Inside a run, 2^{−H} falls by the factor 2/3 per step. The run's contribution is therefore ≤ 3·2^{−v} ≤ 3e^Λ.
- Inside a gap, 2^{−H_j} ≤ (3/4)·2^{−H_{j+1}}. The gap ends just before the next run start, or at j = u, where 2^{−H} ≤ e^Λ. The gap's contribution is therefore ≤ e^Λ·Σ_{i≥1}(3/4)^i = 3e^Λ.
- Each block thus gives ≤ 6e^Λ, and x_0(e^Λ−1) ≤ (d/3)·6c·e^Λ.

**Step 3 (L2).** For a_k = 1 we have 2(x_{k+1} + d) = 3(x_k + d). Hence 2^r(x_{i+r} + d) = 3^r(x_i + d), so 2^r | x_i + d > 0. Then r ≤ log₂(x_i + d) ≤ log₂(x_0·e^Λ·2^{H_i} + d) ≤ H_i⁺ + L.

**Step 4 (L3).**

- Let v_j be the height at the start of run j, so v_1 = 0.
- v_{j+1} ≤ v_j + (α−1)r_j − (2−α). Hence v_{j+1}⁺ + L ≤ α(v_j⁺ + L), so r_j ≤ α^{j−1}L and R = Σr_j ≤ L(α^c−1)/(α−1).
- Height balance: −Λ/ln 2 = H_u ≤ (α−1)R − (2−α)D, where D = u − R is the number of letters ≥ 2.
- So u = R + D ≤ R/(2−α) + Λ/((2−α) ln 2). ∎

### Edge cases checked

- Only x_min > d is assumed. For d = 1 every nontrivial cycle has x_min ≥ 3.
- c = 0 is impossible by L0.
- A word of only 1s gives n = u, Λ < 0, so it is excluded.
- The last gap ends at j = u, where x_u = x_0.
- Single-letter gaps are covered.

## Corollary: complete exclusion (COMPUTATION table20.py, < 1 s)

For 3x+1 with x_min ≥ X:

- By L1, Λ < Λ_max = −ln(1 − 2c/X).
- By L3, u ≤ B(c, Λ) = K_c·log₂(1 + 2c·e^{2Λ}/(e^Λ − 1)) + Λ_max/((2−α) ln 2), where K_c = (α^c−1)/((α−1)(2−α)).
- B is decreasing in Λ on (0, ln 2).

The check walks the upper Stern–Brocot records n_k/u_k > α (exact integers). On the segment u ∈ [u_k, u_{k+1}), every n/u > α has Λ ≥ Λ_k; this is the Farey lemma, the same as in T0019. A segment is either empty (Λ_k ≥ Λ_max) or excluded (u_k > B(c, Λ_k)·(1+10⁻²⁰)).

For u ≥ 10³⁶ the tail uses Marshall's unconditional EffMeasure, Λ > e^{−u/2⁸⁰}. Then B < K_c(log₂(3c) + u/(2⁸⁰ ln 2)) + 1 < u.

Results:

| X (minimum bound) | source of X | excluded |
|---|---|---|
| 2³⁴ | own computation, T0015 `minbound.c` (accepted) | **every cycle with c ≤ 30** |
| 2⁷¹ | Barina 2025 (external, as hX in T0007) | **every cycle with c ≤ 80** |

The first failure with X = 2³⁴ is c = 31, at segment u_k = 171 928 773 (B = 2.29·10⁸). With X = 2⁷¹ it is c = 81, at u_k ≈ 4.64·10¹⁸.

## Explicit Luca (luca20.py)

Under the Rhin-type bound 1/Λ ≤ 1092.3·n^{13.3} (Lagarias, math/0512006, Lemma 2.2(1), as used in T0015; not re-verified):

  **α^c ≥ 1 + 0.2427·(u − 1)/(13.3·log₂u + log₂c + 24.4)**.

So c ≥ (ln u − ln ln u − O(1))/ln α. This is Luca's Theorem 1 with explicit C₁ → 1/ln α ≈ 2.17 for the natural log. The table in `luca20.out` gives, for example:

- u = 10²⁰ → c ≥ 83;
- u = 10¹⁰⁰ → c ≥ 479.

The unconditional column (only own data and Farey, u < 10³⁶) is slightly stronger. For instance u = 10⁹ → c ≥ 34, and no cycle at all has u = 10⁶.

## 3x+d test (mandatory)

Theorem L holds for every d ≥ 1 with x_min > d. It was tested on every positive cycle with x_min > d among U_d, |d| ≤ 1001 (805 cycles) and |d| ≤ 5001 (1 834 cycles), with no violation:

- the tightest case of L3 has log₂(bound/u) = 1.72;
- L1 has slack 0.37 bits;
- L2 has slack 1.52.

For d > 1 there are cycles with c = 1, for example U₅: 19 → 31 → 49 with word 1,1,3, and U₇: 5 → 11 with word 1,3. The exclusion uses d = 1 in exactly two places:

1. the minimum bound X (2³⁴ and 2⁷¹ are statements about 3x+1);
2. the constants 2cd and log₂(… + d).

The step "Λ is small ⇒ u is large" (Farey) does not depend on d. Without the bound X the argument excludes nothing (see the 3x+d cycles above). The test passes.

## Novelty (honestly)

- The principle "a run of 1s forces 2^r | x + d" is classical: Steiner 1977, Simons–de Weger 2005.
- I did not find a bound of type L1 in terms of c, with descents for free. "Not found" ≠ "new".
- Luca's paper I have not read, so I do not claim the explicit C₁ as new.
- I found no complete exclusion of a class "≤ c Syracuse minima" in the sources I could read: Lagarias bibliographies I and II, Simons–de Weger, Hercher, Marshall.

## Reproduction

```
cd research/loop/T0020-luca
python3 table20.py 34 200 > table20_34.out   # < 1 s (mpmath)
python3 table20.py 71 200 > table20_71.out
python3 luca20.py > luca20.out
gcc -O2 -o cycles18 ../T0018-redteam/cycles18.c && ./cycles18 5001 3000 > cyc5001.txt   # 22 s
python3 -I thmL20.py ../T0018-redteam/cyc1001.txt; python3 -I thmL20.py cyc5001.txt     # = thmL20.out
```
