# T0023: Theorem L without the loss α^c?

Notation as in T0020 and T0022 (d = 1 unless stated):

- the cycle starts at its minimum x_0;
- H_j are the heights;
- c is the number of runs of 1;
- R is the total number of letters 1;
- Λ = n ln 2 − u ln 3;
- L = log₂(x_0 e^Λ + 1);
- α = log₂ 3.

Theorem L says u ≤ B := L(α^c − 1)/((α−1)(2−α)) + Λ/((2−α) ln 2).

## 1. Where α^c comes from

The only source is the recursion over run starts. Write v_j for the height at the start of run j and r_j for its length.

- **(L2)** r_j + 1 = ν₂(x_{s_j} + 1) ≤ log₂(x_{s_j} + 1) ≤ v_j⁺ + L.
- **(height)** v_{j+1} ≤ v_j + (α − 1) r_j − (2 − α).

Together they give v_{j+1}⁺ + L ≤ α(v_j⁺ + L). Everything else in the proof is linear:

- L1 bounds x_0, hence L;
- the height balance turns R into u.

The growth is real only when runs are *near-maximal*, i.e. r_j ≈ v_j⁺ + L. That means x_{s_j} + 1 = 2^{r_j+1}·m with a small odd cofactor m.

## 2. Equivalent reformulation (PROVED, three lines)

For cycles with x_min > d:

  **u ≤ P(c)·L for all cycles ⟺ H_max ≤ P'(c)·L for all cycles**,

where P, P' are polynomials that determine each other up to constants. The two directions:

- (⇐) Every run satisfies r_j ≤ H_max + L. So R ≤ c(H_max + L), and the balance gives u ≤ (R + Λ/ln 2)/(2 − α).
- (⇒) H_max ≤ (α − 1)R ≤ (α − 1)u.

Since H_max = log₂(x_max/x_min) + O(Λ), T0023 is exactly the question whether **x_max ≤ x_min^{poly(c)}** for cycles of 3x+1, with constants depending on c only through a polynomial.

## 3. No-go for the method (COMPUTATION virtual23.py, exact integers, 2 min)

**Rational cycles.** For every word w with 2^n > 3^u, the numbers x_j = S_j/(2^n − 3^u) form a rational cycle of x ↦ (3x+1)/2^a with exactly the word w. Here S_j = Σ 3^{u−1−i}2^{A_i}, taken from position j.

**Construction.**

- Runs grow geometrically: r_j = ⌊v_j⁺ + L_g − margin⌋.
- Each gap is a single letter 2.
- The final descent uses letters 2 and 3, with their numbers chosen so that the final height −Λ/ln 2 is the smallest possible negative value. This is the Diophantine step: n/u must be very close to α.

**What is checked exactly**, i.e. every inequality the proof of Theorem L (and the Lean proof of T0022) uses:

- L0: x_0 is the minimum, a_0 = 1, a_{u−1} ≥ 2;
- **the strong L2**: 2^{r+1} ≤ x_s + 1 at every run start. This is the only place where integrality of x_s is used; 2^{r+1} | x_s + 1 holds 2-adically for every rational cycle;
- L1: S_0 ≤ 2c·2^n.

The height balance is an identity.

| c | u | L | Λ | u/B | u/(L α^c) | max (r+1)/log₂(x_s+1) |
|---|---|---|---|---|---|---|
| 1 | 5 | 4.28 | 5.2e-2 | 0.477 | 0.74 | 0.951 |
| 5 | 253 | 9.35 | 3.1e-3 | 0.729 | 2.70 | 0.972 |
| 10 | 3631 | 11.29 | 8.0e-4 | 0.788 | 3.22 | 0.999 |
| 12 | 10281 | 12.42 | 3.7e-4 | 0.803 | 3.30 | 0.999 |
| 15 | 47468 | 17.48 | 1.1e-5 | 0.659 | 2.71 | 1.000 |

The full table for c = 1…15 is in virtual23.out. In every row, u/B ∈ [0.445, 0.803].

**Conclusion.** No argument that uses about the cycle only

- the rational recursion,
- the 2-adic structure (ν₂(x+1) lowered by one per letter 1),
- minimality of x_0,
- the size bound 2^{ν₂(x_s+1)} ≤ x_s + 1, and
- the height balance

can improve the base α of Theorem L. Shown for c ≤ 15 explicitly; for general c the same construction works, with the Diophantine landing done by Dirichlet's theorem (HEURISTIC, not written out as a proof). In particular, no polynomial bound u ≤ poly(c)·L follows from this information.

## 4. Test 3x+d (mandatory)

**The virtual cycle is a 3x+d cycle.** Each virtual cycle is an integer cycle of U_D with D = 2^n − 3^u, namely X_j = S_j. With d = D, however, Theorem L's L_D = log₂(X_min e^Λ + D) ≈ αu. So these cycles are far from the bound, and they are **not** a 3x+d family with small c and u ≫ poly(c)·L_d.

**Real cycles** (stats23.py; 1834 cycles of U_d, 0 < d ≤ 5001, x_min > d, all with u < 120):

- H_max ≤ 0.77·L and r_max ≤ 0.9·L;
- max u/L grows roughly linearly in c (≤ 7 for c ≤ 23).

The mean H_max/L grows with u, from 0.12 to 0.43 over the length bins, consistent with H_max ~ √u. So the 0.77 is a small-u effect, not a law.

**Verdict of the test.** A 3x+d family refuting a polynomial bound was not found. The method no-go (section 3) shows that a polynomial bound must use more about d = 1 and integrality than the size bound of L2. A proof must name where d = 1 enters beyond x_min > d: for instance through the cycle equation (2^n − 3^u) | S_0 with small d, i.e. d ≪ 2^n − 3^u.

## 5. What integrality can and cannot give (HEURISTIC)

For an integer cycle, x_s + 1 = 2^{r+1}m with m an odd **integer**. After a peak p = 2·3^r m − 1 and a gap letter a, the next run start satisfies

  3^{r+1}m + 2^{a−1} − 1 = 2^{a+r'}m'.

With bounded m, m' this is a Pillai/S-unit equation. For a = 2 and m = m' = 1 it reads 3^{r+1} − 2^{r'+2} = −1, which has only r = 0 (Mihăilescu/Levi ben Gerson). Baker's theory gives

  |(a+r') ln 2 − (r+1) ln 3 + ln(m'/m)| ≥ exp(−C·max(log m, log m')·log u).

So it excludes chains of runs with θ_j := (r_j + 1)/log₂(x_{s_j} + 1) ≥ 1 − O(1/log u). It does not exclude any fixed θ < 1. A fixed θ still gives the exponential base 1 + θ(α − 1) > 1. Local Diophantine constraints therefore improve α at best to α^{1 − O(1/log u)}. That is no qualitative change.

## Verdict

Outcome **C** (no-go for the method).

- The base α of Theorem L is optimal for the information the proof uses: explicit rational cycles reach 45–80 % of the bound, c ≤ 15.
- T0023 is equivalent to the bound x_max ≤ x_min^{poly(c)} (section 2). That bound is the new input that would be needed.
- The 3x+d test produced no counter-family. Real 3x+d cycles (short) are far from the worst case.

## Files

- stats23.py, stats23.out: real cycles of U_d by c and by u;
- virtual23.py, virtual23.out: the virtual cycles.

Input: ../T0020-luca/cyc5001.txt (cycles18 5001 3000).
