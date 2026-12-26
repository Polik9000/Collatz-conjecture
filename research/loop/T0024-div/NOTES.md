# T0024: height budget for divergent trajectories

## Notation

- Syracuse map U(x) = (3x+1)/2^{a(x)} on odd x, with letters a_k = a(x_k) and A_k = a_0 + … + a_{k−1}.
- R_k = number of letters 1 among the first k letters.
- c(k) = number of runs of 1 that start before k (valleys).
- w = x + 1, z = log₂(w/2), α = log₂ 3.

## Facts used (exact)

- (F1) Letter 1: w' = (3/2)w. Proof: (3x+1)/2 + 1 = 3(x+1)/2.
- (F2) Letter a ≥ 2 and x ≥ 1: w' ≤ w, and more precisely w' ≤ (3w+2)/4 = 2^{α−2}w·(1 + 2/(3w)).
- (F3) A run of r letters 1 starting at x_s forces 2^{r+1} | w_s, hence r ≤ z_s. This is the 2-adic part of L2 of T0020.

## D1 (PROVED, every orbit, every odd x_0 ≥ 1)

  z_k ≤ α^{c(k)} z_0.

Proof:
- During a run, z_peak = z_s + r(α−1) ≤ z_s + z_s(α−1) = α z_s (by F1 and F3).
- Between runs, z does not increase (F2).
- Induct on the runs.

Equality holds when w_s = 2^{r+1}, i.e. x_s = 2^{r+1} − 1. Check: d24.py, every x_0 < 2·10⁶. The tightest run gives ratio 1.0000, as expected. No violation.

## D2 (PROVED). Divergent orbits have at least ~log_α k valleys

Let x_0 ≥ 3 be odd, and suppose x_0, …, x_k are distinct with x_k ≥ x_0 (for a divergent orbit this holds for all large k). Then

  (i)  R_k ≥ (2 − α)k − (1 + ln k)/(3 ln 2),
  (ii) c(k)·α^{c(k)}·z_0 ≥ R_k.

Consequently c(k) ≥ log_α k − log_α log_α k − log_α z_0 − O(1).

Proof:
- (i) Sum log₂ of the factors in F1/F2 over the k steps. The total is ≥ 0 because x_k ≥ x_0. The error terms satisfy Σ log₂(1 + 2/(3w_j)) ≤ (2/(3 ln 2))·Σ 1/w_j. Since the w_j are distinct even numbers ≥ 4, Σ 1/w_j ≤ (1 + ln k)/2.
- (ii) Every run is ≤ max_j z_j ≤ α^{c(k)}z_0 (D1 + F3). There are c(k) runs, the last possibly unfinished.

Sanity check (d24b.py A): 512 852 prefixes with x_k ≥ x_0, x_0 < 2·10⁵, no violation. Minimum slacks are 0.98 in (i) and 0.585 in (ii).

## Known (literature; quoted from the HTML copy of Lagarias 1985, formulas there are images)

- §2.7: "If a divergent trajectory … exists, it cannot be equidistributed [mod 2]". This is (2.30)–(2.31), presumably density of odd ≥ log 2/log 3 (I did not see the formula). D2(i) is that statement in Syracuse form with an explicit O(log k) error: nothing new.
- §2.7: Theorem F ⇒ (2.32): the elements of a divergent trajectory cannot go to infinity "too slowly".
- §2.8: the parity sequence of a divergent trajectory is not eventually periodic. The Periodicity Conjecture implies no divergent trajectories.
- Monks–Yazinski 2004 (Discrete Math. 275): autoconjugacy conjecture ⇔ no rational with odd denominator has a divergent orbit.
- Monks 2006 (PAMS 134): it suffices to check an arithmetic progression (also for divergence).

I am not aware of a published statement of D2(ii) (valleys ≥ log k). It is elementary. "Not found" ≠ "new".

## D3: no-go for the method (COMPUTATION d24b.py B, C; exact integers)

**(B) Real model.** x_j = N_j/2^{A_j}, exact, with x_0 = 2^40 − 1. The word is built with geometric runs r = ⌊z_s⌋ − margin; this satisfies the size bound 2^{r+1} ≤ x_s + 1 exactly. After each run come letters 2 until a fraction δ of the gain is lost. Results:

- x_k → ∞, with z_k growing linearly;
- c(k) = Θ(log k), for example c = 14 at k = 30 939 (δ = 0.9), against the D2 bound of 9.

So D2 is sharp for the method up to a constant factor.

**(C) Integer prefixes.** Every finite prefix of the model word is the prefix of a genuine integer orbit. The smallest odd x_0 with 3^k x_0 + S_k ≡ 2^{A_k} (mod 2^{A_k+1}) has A_k + 1 bits. Its real Syracuse orbit was run and matches letter by letter for k = 50, 200, 1000, 3000.

**Consequence.** Any statement about divergent orbits that uses only:

- F1–F3,
- the height balance, and
- the size of x_0 relative to the prefix

cannot give more than c(k) ≳ log k. In particular it cannot give lim inf c(k)/k > 0, or a lower bound on the factor complexity beyond aperiodicity. What would be needed is a global input: the infinite word comes from one fixed x_0 ∈ ℕ, i.e. the 2-adic integer with this parity word has a terminating expansion. That is the conjecture-level difficulty (cf. Periodicity / autoconjugacy conjectures).

## Tests 3x+d and 5x+1

**3x+d (d odd, orbit eventually above d).** D1 and D2 hold verbatim with w = x + d, because F2 needs x ≥ d. So D1/D2 cannot rule out divergence unless every 3x+d lacks divergent orbits; they do not use d = 1.

**5x+1.**

- Runs of the letter 1 still obey 2^{r+1} | 3x_s + 1 (checked, 0 failures in 20 000 steps from 7).
- But the "up" letters are {1, 2}, since 5/4 > 1, and mixed up-runs are not 2-adically rigid. In the orbit of 7, an up-run reaches 5.16·log₂(3x_s + 1).
- So D1/D2 use q = 3 < 4 (only the letter 1 increases x). Among qx+1 maps with q odd > 1, 3x+1 is the only one with this property.
- The orbit of 7 under 5x+1 (believed, not proved, divergent) has c(k)/k ≈ 0.25 and up-run count c'(k)/k ≈ 0.19. That is far above log k, so D2 is very weak compared with what heuristically divergent orbits do.

## Verdict

Outcome **C**. The height budget gives for divergent orbits only:

- D1: z_k ≤ α^{c(k)} z_0;
- D2: valleys ≥ (1 − o(1)) log_α k.

Both are elementary and weak, and D2 is optimal for the method (D3). A qualitative statement (lim inf c(k)/k > 0, complexity, etc.) would need the global integrality of x_0, which local arguments of T0011/T0020 type do not see.

## Files

- d24.py, d24.out: D1 on all x_0 < 2·10⁶ (39 s), plus 5x+1 densities.
- d24b.py, d24b.out: D2 sanity check, model, integer prefixes, 5x+1 runs (2 s).
