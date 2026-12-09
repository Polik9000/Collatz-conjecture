# Phase 5.43 — Effective near-smooth weighted wave-time estimate

**Verdict.** **Outcome B (partial): the estimate is proved, modulo one cited external theorem (Yu's 2-adic linear-forms bound, stated in §3). It does not prove, or reduce to, Collatz.** The target comes from the research strategy of 4 December 2026, §2 ("Concrete next theorem"). Labels follow CONTRIBUTING.md: **exact identity**, **finite computation**, **heuristic**, and **cited theorem** for what is quoted and not re-derived here.

Not done: (i) Yu's theorem was not re-read this session (the fetch of the source PDF returned an HTML error page), so its use below is from memory of its standard form and must be checked before anyone relies on it; (ii) the prior-art search the strategy asked for was not run (no web access to the cited manuscripts). Per the strategy's stopping rule, if an identical bound is found in the literature, archive this as a consequence.

## 1. Statement

Notation. T is the shortcut map. Fix a finite set S of odd primes, s = |S| ≥ 1, and n ≥ 1. Let x_0, …, x_{N−1} be **distinct** inputs of one orbit, x_t = T^t(n) (any prefix of a non-repeating orbit). A *wave* is a maximal block of k ≥ 2 odd inputs; its first input μ (odd) has k = v₂(μ+1) (**exact identity**: x_j+1 = 3^j(μ+1)/2^j, so exactly the first k inputs are odd). Write [μ]_S = ∏_{p∈S} p^{v_p(μ)} and b = μ/[μ]_S. A wave start is *near-smooth* if μ > 1 and log b ≤ √(log μ).

**Theorem (conditional on Yu).** There is a constant A_S, depending only on S, and an absolute N₀ such that for N ≥ max(N₀, log n) the total number W_N of input times t < N lying in waves with near-smooth start (clipped at N) satisfies

W_N ≤ A_S · N · log log(3N) / √(log(3N)).

The constant is uniform in n once N ≥ log n; the strategy had allowed dependence on n. The bound allows an unbounded cofactor b outside S.

## 2. Proof

**Step A (colours; exact).** For near-smooth μ with log μ ≥ 4, √(log μ) ≤ ½ log μ, so [μ]_S ≥ μ^{1/2}. A product of s prime powers is ≥ μ^{1/2}, hence some p ∈ S has p^{v_p(μ)} ≥ μ^{1/(2s)}. Give μ that colour p (ties broken arbitrarily).

**Step B (return gaps; exact).** Let x, y = T^d(x), d ≥ 1, be near-smooth starts of one colour p, x odd. Write 2^d y = 3^q x + R. The first step from x is odd, so R = 1 after it; each later even step keeps R and each later odd step at index i maps R to 3R + 2^i. Hence 0 < R ≤ 3^d − 2^d. Also p^{v_p(x)} | x and p^{v_p(y)} | y, so g = p^{min(v_p(x), v_p(y))} divides R, giving g < 3^d. Since y ≤ 2^d x we get y/2^d ≤ min(x, y), and g ≥ min(x,y)^{1/(2s)}, so

(y/2^d)^{1/(2s)} < 3^d, i.e. log y < d(log 2 + 2s log 3).

Within one colour the gaps d add up to at most N. The first start of a colour has log μ ≤ log n + N log 2, because T(z) ≤ 2z. Summed over the s colours:

Σ_{near-smooth μ} log μ ≤ s(log 2 + 2s log 3)·N + s(log n + N log 2) ≤ C_S N for N ≥ log n, with C_S = s(2 log 2 + 2s log 3 + 1).

Distinctness of the inputs is used only in Step D (counting small starts).

**Step C (valuation; cited theorem).** For odd μ, v₂(μ+1) ≤ v₂(μ²−1), and μ² − 1 = b² ∏_{p∈S} p^{2v_p(μ)} − 1 ≠ 0 for μ > 1. All bases are odd integers, there are at most s+1 of them (a base equal to 1 is dropped), and the exponents are at most 2 log μ / log 3. **Cited theorem (Yu 2007; Bugeaud, "Estimates for linear forms in logarithms", Thm G, form to be re-checked):** for fixed number of bases and a fixed prime (here 2), v₂(∏ a_i^{b_i} − 1) ≪ (∏ log A_i)·log B with B ≥ max |b_i|, where A_i bounds the height of a_i. Only b has variable height, so

k ≤ v₂(μ²−1) ≤ A (1 + log b) log log(3μ)  with A depending only on S.

With log b ≤ √u, u = log μ: k ≤ 2A √u · log(u + log 3) = 2A · u · g(u), g(u) = log(u + log 3)/√u. The function g is decreasing for u ≥ u₀ (finite computation, u₀ small).

**Step D (sum).** Let M = √N. Starts μ ≤ M are distinct (distinct inputs) and k ≤ log₂(M+1), so they contribute at most √N · log₂(√N + 1) = O(√N log N). For μ > M, u > ½ log N, so k ≤ 2A · log μ · g(½ log N) (for N large enough that ½ log N ≥ u₀). Summing with Step B:

W_N ≤ O(√N log N) + 2A · g(½ log N) · C_S N ≪_S N · log log(3N)/√(log(3N)).

Clipping only lowers W_N. ∎

## 3. What was checked by computation

`results/phase5.43/verify.py` (about 0.1 s; **finite computation**, not a proof of the asymptotic):

* L1 odd-run count 2q − N − 1 holds on 7 full orbits (random starts of 200–2500 bits, 2^257−1, 2^500−1, 27).
* L2 wave height k = v₂(μ+1) with an even input after it: 3,614 waves.
* L3 return lemma 0 < R ≤ 3^d − 2^d and p^{min v} | R, g < 3^d: 12,519 random pairs (p ∈ {3, 5, 7, 11}). The *near-smooth* class is too rare on random orbits to test directly: 8 near-smooth starts in total, none forming a same-colour pair. The lemma is therefore tested on the general pair statement, not on the class.
* L4 Σ log μ over near-smooth starts is at most 0.63% of C_S N on these orbits.
* L5 the 3,5-pool wave: 3·5^6493 + 1 ≡ 0 mod 2^15, so its height is at least 15; waves of 27 are (27, 2), (31, 5), (91, 2); the initial wave of 2^257 − 1 has height 257.

None of this tests Step C, which rests on the cited theorem. The orbits tested reach 1, so they contain no information about divergent behaviour.

## 4. Scope and limits

* The conclusion is about orbits that never repeat. It says nothing about nontrivial cycles, which repeat states.
* Near-smooth wave time is o(N) on *any* non-repeating orbit, so it bounds one class of divergent behaviour. The strategy found no mechanism forcing a positive share of time into this class, and neither did this phase. This is a necessary condition on divergent orbits, not a route to Collatz.
* The threshold √(log μ) cannot be replaced by θ log μ with fixed θ in this argument: Step C then gives k ≪ θ u log log, which is not o(u).
* The explicit value of A_S (hence an effective N₀) was not computed. It requires Yu's explicit constants.

## 5. Next step

Verify the exact statement of Yu's theorem (including its dependence on a 2-adic base with variable height) and run the prior-art search. If both pass, compute A_S for S = {3} and S = {3, 5} as a finite check against the constructed examples in §3 L5.
