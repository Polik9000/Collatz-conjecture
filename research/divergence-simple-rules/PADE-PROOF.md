# 2-adic irrationality of Θ = Σ ν^m μ^{m(m+1)/2} for expanding v, using Padé approximants

## Summary

**The method closes the expanding case in full.** For μ = 2^n/3^q and ν = 2^a/3^b, where n, q ≥ 1, a ≥ b ≥ 0 and 2^n < 3^q, write ρ = n log 2/(q log 3). Then Θ ∉ ℚ whenever ρ > ρ* = (√5−1)/2 ≈ 0.6180.

Because a word has at most as many ones as letters, q ≤ n, so **every expanding v has ρ ≥ log 2/log 3 ≈ 0.6309 > ρ***. The worst case is v = 1^n. The margin is small (0.013) but it is strict. Together with the trivial contracting case, this gives:

> **Theorem (proved below).** Let u, v be binary words with v nonempty and uv ≠ vu. No rational number, and in particular no integer, has a Collatz parity sequence that is eventually (a tail of) u v u v² u v³ u v⁴ …

The threshold ρ* = 1/φ is exactly what this family of approximants can reach. It is the 2-adic counterpart of Bundschuh's irrationality exponent (3+√5)/2 = φ² for the Tschakaloff function. This document has not been refereed. Every step was checked by exact computation (files listed in §6).

## 1. Explicit Padé approximants

Let f(z) = Σ_{m≥0} t^{m(m+1)/2} z^m. It satisfies f(z) = 1 + tz f(tz), and f = ₁φ₁(t;0;t,−tz).

For L ≥ 0 and 0 ≤ M ≤ L+1, define

 Q_{L,M}(z) = Σ_{j=0}^{M} (−1)^j [M choose j]_t t^{j(L+1)} z^j,  P_{L,M} = (Q_{L,M}·f) truncated at degree ≤ L.

**Lemma 1.** For m ≥ M, the coefficient of z^m in Q·f is

 r_m = t^{m(m+1)/2} (t^{L+1−m}; t)_M.

It vanishes for L+1 ≤ m ≤ L+M, so Q f − P = R = Σ_{m ≥ L+M+1} r_m z^m. For m ≥ L+M+1:

 r_m = ±t^{e_m} ∏_{s=m−L−M}^{m−L−1} (1 − t^s),  e_m = m(m+1)/2 − M(m−L−1) + M(M−1)/2.

At the first index, e_{L+M+1} = (L+M+1)(L+M+2)/2 − M(M+1)/2 and r_{L+M+1} = ±t^{e}(t;t)_M.

*Proof.* Use (m−j)(m−j+1)/2 = m(m+1)/2 − jm + j(j−1)/2. Then r_m = t^{m(m+1)/2} Σ_j (−1)^j [M choose j]_t t^{j(j−1)/2} (t^{L+1−m})^j, and the q-binomial theorem turns this sum into (t^{L+1−m};t)_M. The condition m ≥ M is needed so that the sum over j is not truncated. ∎

The diagonal case M = L reproduces the Padé table computed symbolically (`pade_sym.py`). The condition M ≤ L+1 is necessary: the vanishing fails for M ≥ L+2.

**Lemma 2 (denominators).** Put z = t^k ν. The largest t-degree among the terms of Q(z) and P(z) is exactly

 D(L,M,k) = max( M(L+1+k), L(L+1)/2 + M(M+1)/2 + kL ).

The first entry comes from j = M in Q; the second from m = L in P. This was checked symbolically for L ≤ 8, M ≤ L+1, k ≤ 7 (`check_den.py`, 0 mismatches). The upper bound for general L, M, k follows from the convolution P_m = Σ_j q_j t^{(m−j)(m−j+1)/2}: the expression is concave in j and convex in i = m−j, so the maximum lies on the boundary.

## 2. Linear forms

Assume Θ = A/B ∈ ℚ (equality in ℚ₂). Set:

- S_k = Σ_{m<k} ν^m μ^{m(m+1)/2}
- c_k = ν^k μ^{k(k+1)/2}
- z_k = νμ^k

Then Θ = S_k + c_k f(z_k) by the functional equation. Apply Lemma 1 with t = μ:

 Q(z_k)·Θ − [Q(z_k)S_k + c_k P(z_k)] = c_k R(z_k).

Multiply by 3^E, where E = q·D(L,M,k) + q·k(k+1)/2 + b(k + max(L,M)). This gives integers q_k = 3^E Q(z_k) and p_k = 3^E (Q S_k + c_k P). Set N_k = B p_k − A q_k ∈ ℤ.

- **Archimedean bound.** Since 0 < μ < 1 (expanding case), the real series converges and S_k, |Q(z_k)|, |P(z_k)| ≤ C(μ,ν) uniformly. Each q-binomial is at most 1/(μ;μ)_∞, and the factors 0 < 1−μ^e < 1. Hence |N_k|_∞ ≤ C'·3^E.
- **2-adic bound.** We have N_k = −B·3^E c_k R(z_k). Each factor 1−μ^s is a 2-adic unit, and the exponent of μ in the terms of R(z_k) strictly increases in m. So the m = L+M+1 term strictly dominates. This gives **R(z_k) ≠ 0, hence N_k ≠ 0, with no extra work**, and

 log₂|N_k|_2 ≤ −n[k(k+1)/2 + e_{L+M+1} + k(L+M+1)] − a(k+L+M+1).

A nonzero integer satisfies |N|_∞|N|_2 ≥ 1. So Θ ∉ ℚ as soon as log|N_k|_∞ + log|N_k|_2 → −∞ along some sequence of k.

The 3-adic place gives nothing more: the term of maximal degree makes N_k a 3-adic unit generically. Multiplying N_k by powers of 2 leaves the product |N|_∞|N|_2 unchanged.

## 3. Optimisation

Let L = λk and M = θk with θ ≤ λ+1. Write β = q log 3 and α = n log 2, so ρ = α/β. Then

 (log|N_k|_∞ + log|N_k|_2)/(β k²) → g(λ,θ) = max(θ(λ+1), λ²/2+θ²/2+λ) + (1−ρ)/2 − ρ(λ²/2 + λθ + λ + θ).

The terms involving a and b are O(k), so **the threshold does not depend on u**.

- **Liouville case (λ = θ = 0).** g = (1−ρ)/2, which needs ρ > 1. This is the trivial case described in the brief.
- **Sufficiency.** Put X = λ+1 and θ = ρX with X ≥ 1/(1−ρ). The second entry of the max is then the larger one, because that comparison reduces to X(1−ρ) ≥ 1. The expression becomes

  g = ½[(1−ρ)X² − 2ρXθ + θ²] = ½X²(1 − ρ − ρ²) < 0 ⟺ ρ > (√5−1)/2.

  Example: X = 1/(1−ρ), i.e. L = M ≈ ρk/(1−ρ). For ρ > 13/21 the simple choice L = M = 2k also works, with g = 6.5 − 10.5ρ.
- **Optimality within the method.** g is at least the quadratic ½[(1−ρ)X² − 2ρXθ + θ²]. This form is positive semidefinite iff ρ² ≤ 1−ρ, so for ρ ≤ 1/φ these approximants cannot succeed. A numerical bisection of min g gives 0.6180340 (`opt_final.py`).
- **Where the loss is.** The denominator 3^{q·deg} of the coefficient p_L, of degree L²/2 + M²/2, against the 2-adic order L²/2 + LM.

## 4. Theorem and its extent

**Theorem.** Let n, q ≥ 1 with 2^n < 3^q, and let a ≥ 0, b ≥ 0. Then Θ ∉ ℚ. The proof requires ρ > 1/φ, which always holds because ρ ≥ log 2/log 3.

**Corollary.** Let x = z_v + cΘ be the 2-adic point with parity word u v u v² u v³ …, and suppose c ≠ 0. Then x ∉ ℚ.

- **When c = 0.** Then F_u(z_v) = z_v, so u v^∞ = v^∞. By Fine–Wilf, u and v are powers of one word, so uv = vu and the word is just v^∞. In that case x = z_v = −c_v/(3^q − 2^n) < 0, a negative cycle point.
- **Contracting v.** The case 3^q < 2^n is the trivial Liouville case.
- **Tails.**
  - Starting at u v^j u v^{j+1} … is the same theorem with u replaced by u v^{j−1}.
  - Starting inside a block means applying a forward Collatz affine map T^r.
  - A finite prefix w means applying the inverse branch F_w.

  All of these are rational affine maps, so rationality is preserved. Hence **no rational number has a parity sequence that eventually agrees with a tail of u v u v² u v³ … (uv ≠ vu)**.
- **An irrationality measure.** From the same forms, Θ has 2-adic irrationality exponent at most 1 + O(1/(ρ − 1/φ)). This was not optimised and is not proved here in explicit form.

## 5. Numerical confirmation (exact integer arithmetic)

The script `check_forms.py` builds the actual integers p_k, q_k (after dividing out their gcd). It computes H_k = max(|p_k|, |q_k|) and v₂(q_kΘ − p_k), with Θ known modulo 2^P. It then reports log₂ ε_k = log₂ H_k − v₂. Irrationality holds iff ε_k → 0. In every case the measured v₂ equals the predicted leading-term order exactly.

| v (n,q), u="0" | ρ | L = M | log₂ε_k / k² (largest k) | predicted limit (log₂3)·q·g |
|---|---|---|---|---|
| "1" (1,1) | 0.6309 | 1.7k | −0.66, −0.43, −0.35 at k = 17, 32, 47 (fitted limit ≈ −0.19) | −0.17 |
| "111"-type (3,3) | 0.6309 | 1.5k | −0.82 at k = 30, still decreasing in size | < 0 |
| near-critical (19,12) | 0.99897 | 2k | −83.1 at k = 12, decreasing in size | −75.9 |
| control (1,2) | 0.315 < ρ* | k | +3.78 at k = 20 (grows) | +3.9 |

The control row is only a test of the method; it is not a Collatz word. These numbers confirm both the exponent bookkeeping and the sign change at the threshold.

## 6. Files (in /tmp/pade)

- `pade_sym.py`: symbolic Padé [L/L] for L ≤ 5, used to guess Q_{L,M}.
- `verify_pade.py`: checks Lemma 1 symbolically for L ≤ 5, M ≤ L+1 (the general proof is the q-binomial argument in §1).
- `check_den.py`: checks the exact denominator degree D(L,M,k) of Lemma 2.
- `opt_final.py`: the asymptotic exponent g, the threshold bisection, and the closed form.
- `check_forms.py`: exact linear forms and 2-adic valuations. Usage: `python3 check_forms.py n q a b θ kmax step`.

## 7. Caveats

- The representation x = z_v + cΘ is taken from the brief; it was not re-verified here.
- The proof is complete at the level of the estimates in §2–3. The constants C, C' are explicit (1/(μ;μ)_∞, 1/(1−μ)), but I did not write them out. They are independent of k, so they do not affect the asymptotics.
- The literature analogue is Bundschuh (Invent. Math. 9, 1969/70), who proved irrationality exponent ≤ (3+√5)/2 for archimedean Tschakaloff values with integer base. I did not find a published 2-adic version with rational base 2^n/3^q, so I cannot say whether this result is new or already known.
