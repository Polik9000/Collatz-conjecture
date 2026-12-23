# T0025: rigorous no-go for the height-budget method

Notation as in T0020, T0022, T0023:

- f_a(x) = (3x+1)/2^a;
- word a_0 … a_{u−1}, n = Σ a_j, δ = n − uα, Λ = δ ln 2, α = log₂ 3;
- w = x + 1, z = log₂(w/2).

The exact w-maps are:

- letter 1: w ↦ 3w/2;
- letter 2: w ↦ (3w+2)/4, i.e. w − 2 ↦ (3/4)(w − 2);
- letter 3: w ↦ (3w+6)/8, i.e. w − 6/5 ↦ (3/8)(w − 6/5).

## Theorem N (all c ≥ 1)

For every c ≥ 1 there is a word with exactly c runs of 1 whose rational cycle x_j (x_{j+1} = f_{a_j}(x_j), x_u = x_0) satisfies:

- 2^n > 3^u, and x_0 = S_0/(2^n − 3^u) > 0;
- (L0) x_0 = min_j x_j, a_0 = 1, a_{u−1} ≥ 2;
- (L2, strong form used in T0022) at every run start s, a run of r ones has 2^{r+1} ≤ x_s + 1;
- (L1) x_0(e^Λ − 1) ≤ 2c e^Λ;

and moreover

  **u ≥ 0.297 · B**, with B = L(α^c − 1)/((α−1)(2−α)) + Λ/((2−α) ln 2) and L = log₂(x_0 e^Λ + 1) < 7.52 (≤ 7.45 for c ≥ 9; 7.51 is the maximum over c ≤ 8). Also L ≥ 6 for c ≥ 9, since w* ≥ 64.

(L3 and the height balance follow from L0 + L2 in the T0020/T0022 proofs, which use no integrality.)

**Consequence.** Any bound proved from L0–L3, the 2-adic run structure and the height balance alone must allow u ≥ 0.297·L·α^c/((α−1)(2−α)) with L bounded. So no bound of the form u ≤ f(L)·β^c with β < α, and in particular no polynomial bound u ≤ P(c)·L, follows from that information. The base α of Theorem L is optimal for its method. This turns T0023 K3 (heuristic) into a theorem.

### Construction (parameters ℓ = 6, K = 10, δ_lo = 0.02, δ_hi = δ_lo + η41)

- η5 = 8 − 5α = 0.07519 and η41 = 65 − 41α = 0.016537, from the convergents 8/5 and 65/41 of α.
- Lower bounds for z at run starts: ζ_1 = ℓ − 1 = 5, r_j = ⌊ζ_j⌋, ζ_{j+1} = ζ_j + r_j(α−1) − (2−α). This gives r = 5, 7, 11, 17, 26, 41, …
- Front: 1^{r_1} 2 1^{r_2} 2 … 2 1^{r_c} (u_f letters, sum n_f). Write H_f = u_f α − n_f = (α−1)Σr_j − (2−α)(c−1).
- Descent: 3^t 2^{D−t}. Then δ = D(2−α) + t − H_f, so δ ≡ D(2−α) − H_f (mod 1), and t is the integer making δ ∈ [0, 1).
- Landing:
  - Start at D_0 = ⌊H_f/(2−α)⌋ − 275.
  - Add 5 to D at most 14 times until δ ∈ [δ_lo − η5, δ_lo) (mod 1). Each +5 adds η5 to δ mod 1, and an arc of length η5 cannot be jumped.
  - Then add 41 at most 5 times (⌈η5/η41⌉ = 5) until δ ∈ [δ_lo, δ_lo + η41). Each +41 adds η41.
  - Hence D ≤ ⌊H_f/(2−α)⌋, which gives t ≥ 0.
- For c ≥ c0 = 9 the window condition (D_max − 275)(3−α) − H_f − δ_hi ≥ K holds (H_f(9) = 251.1). It gives D − t ≥ K, i.e. the last K = 10 letters are 2.

### Proof for c ≥ 9

**(P1)** δ ∈ [0.02, 0.0365) > 0, so 2^n > 3^u. The rational cycle exists with x_0 = x* > 0 and all x_j > 0.

**(P2) Identity.** Sum log₂(w_{j+1}/w_j) over the cycle:

  δ ln 2 = Σ_{a_j ≥ 2} ln(1 + (2^{a_j} − 2)/(3w_j)),

since w_{j+1}/w_j = (3/2^{a_j})(1 + (2^{a_j} − 2)/(3w_j)).

**(P3) w* ≥ w_lo = 64.**

- The last K letters are 2, so w_{u−k} = 2 + (4/3)^k(w* − 2) exactly.
- Hence δ ln 2 ≥ φ(w*), where φ(w) = Σ_{k=1}^{K} ln(1 + 2/(3(2 + (4/3)^k(w−2)))) is decreasing.
- Computed: φ(64) = 0.029934 ≥ δ_hi ln 2 = 0.025326 > δ ln 2.
- So w* > 64.

**(P4) w* ≤ w_hi = 170.** Bound every term with ln(1+y) ≤ y:

- the 2-tail: Σ_{k≥1} (2/3)/(2 + (4/3)^k(w*−2));
- the 3-block, which sits above W_top ≥ 2 + (4/3)^K(w*−2): w = 6/5 + (8/3)^i(W_top − 6/5), term ≤ 2/w;
- the c − 1 gap letters: the gap after run j−1 sits at w ≥ 2^{ζ_j + 1 + (2−α)} (valid because w* ≥ 64), so it contributes ≤ (1/3)·2^{−ζ_j − (2−α)}. Summed over j ≥ 2 this is G_max = 0.0014804.

Together δ ln 2 ≤ ψ(w*), with ψ decreasing. Computed: ψ(170) = 0.013727 < δ_lo ln 2 = 0.013863, so w* < 170.

**(P5) L0.**

- x increases on letters 1 and decreases on letters ≥ 2 while x > 1. So local minima are at run starts and at x_u = x_0.
- For j ≥ 2: x_{s_j} ≥ 2^{ζ_j+1} − 1 ≥ 2^{ζ_2+1} − 1 = 363.5 > 169 > x*.
- a_0 = 1 (r_1 = 5) and a_{u−1} = 2.

**(P6) Strong L2.**

- z_0 = log₂(w*/2) ≥ 5 = ζ_1.
- After a run: z grows by exactly r(α−1).
- After a gap letter: w' ≥ 3w/4, so z' ≥ z − (2−α).
- So z_{s_j} ≥ ζ_j ≥ r_j, i.e. 2^{r_j+1} ≤ w_{s_j} = x_{s_j} + 1.

**(L1).** Λ < δ_hi ln 2 = 0.0253 and x* < 169, so x*(e^Λ − 1) < 4.4 < 2c.

**(P7) Ratio.**

- u ≥ Σ r_j + D ≥ Σ r_j/(2−α) − 276 (using D ≥ D_max − 275 and H_f/(2−α) = (α−1)Σr/(2−α) − (c−1)).
- ζ_{j+1} ≥ αζ_j − 1, hence ζ_j − 1 ≥ (1/(α−1) − 1) + α^{j−1}(5 − 1/(α−1)) and Σ r_j ≥ 3.29049(α^c − 1)/(α − 1).
- L ≤ log₂(170·e^{0.0254}) = 7.446.

Therefore u/B ≥ (p A − 276)/(q A + s) with A = α^c − 1, p = 3.29049/((α−1)(2−α)), q = 7.446/((α−1)(2−α)), s = δ_hi/(2−α). This expression is increasing in A, so the minimum is at c = 9: **0.297**. The limit is 3.29049/7.446 = 0.442.

### c ≤ 8

Exact search over the same family (first run r_1 ≤ 5, descent 3^t 2^{D−t}), with every property checked in integers:

| c | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|
| u/B | 0.458 | 0.724 | 0.445 | 0.571 | 0.544 | 0.606 | 0.601 | 0.633 |

All are ≥ 0.297, which completes the theorem.

### Cross-check

The proof construction for c = 9…19 was built exactly and checked (t25.out):

- every property holds;
- δ ∈ target and w* ∈ [64, 170];
- u/B ∈ [0.505, 0.619], better than the proved 0.297;
- u up to 104 740.

## Theorem D3 (divergence, all k): D2 of T0024 is sharp for its method

For δ ∈ (0, 1) and real x_0 with z_0 > γ/(β−1), where β = 1 + δ(α−1) and γ = δ(α−1) + 2 − α, define the real orbit adaptively:

- at a valley s, take a run of r = ⌊z_s⌋ ones (2^{r+1} ≤ w_s holds exactly);
- then letters 2 until z ≤ z_s + δ(z_peak − z_s).

The descent terminates, because w − 2 shrinks by 3/4 per letter 2 and the target is ≥ z_s > 0. Each letter 2 lowers z by at most 2 − α. Hence

  z_{s'} > β z_s − γ  and  z_{s_j} − γ/(β−1) ≥ β^{j−1}(z_0 − γ/(β−1)).

So z → ∞ (x_k → ∞). Since k ≥ r_{c(k)−1} ≥ z_{s_{c(k)−1}} − 1, we get

  c(k) ≤ log_β k + O(1).

The orbit satisfies F1–F3 (T0024) and the height balance exactly. Every finite prefix is the prefix of an integer orbit (the odd x with a given Syracuse prefix form one residue class mod 2^{A_k+1}; checked in T0024 for k ≤ 3000).

As δ → 1, β → α. So the constant in D2 (c(k) ≥ (1 − o(1)) log_α k) is sharp for the method. Numerically (T0024 d24b.py), δ = 0.9 gives β = 1.53 and c(30 939) = 14.

## Files

- t25.py: Part 1 checks all constants at 50 digits; Part 2 is the exact construction for c ≤ 19.
- t25.out: its output (21 s).

## Red team of the proof (check25.py, < 2 s)

The word is rebuilt independently from the statement above for c = 9…16. On the exact cycle (60 digits):

- the identity (P2) holds to < 10⁻⁵⁷;
- φ(w*) ≤ δ ln 2 ≤ ψ(w*) in every case. These are exactly the two bounds used in (P3) and (P4).

Output: check25.out.
