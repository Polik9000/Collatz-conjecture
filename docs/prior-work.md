# Prior work and novelty audit

**Literature search checked: 1 December 2026.** This is a focused search, not an exhaustive systematic review.

## Main conclusion

The binary/exponent observations that motivated the project are established Collatz mathematics. A much more important direct connection has now been identified: the 2026 paper by Olivier Rozier and Claude Terracol proves that finiteness of the set of paradoxical Collatz prefixes (as they define them) would imply the full Collatz conjecture.

This gives the repository a research direction that genuinely targets Collatz, rather than only a related stopping-time question.

## Established mathematics behind the original ideas

### 1. Binary suffix and the first exponent

For odd n, the first accelerated exponent is a_1 = v2(3n + 1). Reading this valuation from the low-order binary suffix of n is an elementary equivalent description. The broader binary symbolic coding of Collatz dynamics is classical; it is not a new finding of this project.

### 2. Syracuse exponents and affine iterates

The sequence (a_1, ..., a_r), obtained by recording v2(3x + 1) along the odd-to-odd Syracuse map, is established. Tao calls it the n-Syracuse valuation (or n-path). Repeated substitution gives

    S^r(n) = (3^r n + K(a_1, ..., a_r)) / 2^A,
    A = a_1 + ... + a_r.

This is the established affine-iterate formula, not a new theorem of this repository.

### 3. Residue classes for finite patterns

A finite parity word determines a residue class modulo a power of two. This goes back to the classical parity-vector work of Terras and Everett and is treated in Lagarias's survey. The 2-adic conjugacy between the Collatz map and the binary shift was studied by Bernstein and Lagarias.

### 4. Geometric exponents and negative mean coefficient drift

In the 2-adic Haar model on odd inputs, the Syracuse valuation variables are independent Geometric(1/2) variables:

    P(a_j = k) = 2^(-k), k >= 1;    E[a_j] = 2.

Thus the expected logarithmic change of the linear coefficient is log2(3) - 2 < 0. This is a standard model calculation, not a deterministic statement about every positive integer and not a proof of Collatz.

## Direct Collatz target: paradoxical sequences

Use the shortcut map:

    T(n) = (3n + 1)/2, if n is odd;
           n/2,       if n is even.

For a starting value n>2 and a prefix of j steps, let q be the number of odd inputs among n, T(n), ..., T^(j-1)(n). The exact affine formula is

    T^j(n) = (3^q / 2^j) * n + E_j(n),    E_j(n) >= 0.

Rozier and Terracol call the prefix paradoxical when both conditions hold:

    3^q / 2^j < 1
    T^j(n) >= n.

The coefficient predicts contraction, but the positive remainder is large enough that the actual value has not fallen below its start.

### Why this is directly relevant to Collatz

Rozier and Terracol prove the implication:

    finitely many paradoxical prefixes with starting value > 2
        => the Collatz conjecture.

This is a proved implication in their paper, not a heuristic. Therefore, proving that there are only finitely many paradoxical prefixes would prove Collatz. Conversely, if Collatz is false, there must be infinitely many paradoxical prefixes.

The paper proves that there are exactly 593 paradoxical prefixes whose starting value is at most 4,614. They are initiated by 550 distinct starting values. It reports no additional paradoxical prefixes for starting values from 4,615 through 2.8 x 10^19, based on the computational verification described in the paper. Its further conjecture is that no paradoxical prefix starts above 4,614. That last statement is not proved.

Our independent Python enumeration reproduces the 593-prefix census for starting values 3 through 5,000 and finds the same seven (j,q) groups. Extending our straightforward orbit scan to 1,000,000 starting values finds no additional prefixes. This is a small independent reproducibility check, not an extension of the paper's verified range and not a proof for larger starts.

## Related but distinct target: Terras's coefficient stopping time

Let

    tau(n) = min { k >= 1 : 3^d_k(n) < 2^k }
    chi(n) = min { k >= 1 : T^k(n) < n }.

Terras's coefficient stopping time conjecture asks whether tau(n)=chi(n) for every n>=2. This is a known open problem. It is related to paradoxical behavior, but it is not identical to the finiteness problem above: a later paradoxical prefix may occur even after the first coefficient crossing has already produced a descent.

Elias De Jesús's November 2026 preprint reports that any counterexample to Terras's coefficient stopping time conjecture would need at least 82 maximal runs of odd inputs in its first-crossing word, at least 10,439,860,591 shortcut steps, and at least 6,586,818,670 odd inputs. The current version is a preprint, not a peer-reviewed journal article or a formal Lean verification. Its hosting page discloses AI-assisted mathematical exploration and checking, and reports independent review of parts of the argument. This is useful recent work to audit, but it does not prove the full Collatz conjecture or the finiteness of all paradoxical prefixes.

## Related target: nontrivial cycles with few local minima

An m-cycle is a cycle with m local minima. Simons and de Weger (Acta Arith. 117 (2005); updated version 1.44, 2010) proved that no m-cycle with m ≤ 68, and later m ≤ 75, exists. Hercher (J. Integer Seq. 26 (2023), Art. 23.3.5; corrigendum June 2026) proved m ≤ 91 from the verification bound $X_0=695\cdot2^{60}$. Barina (J. Supercomputing 81 (2025) 810) verified convergence for every n < $2^{71}$. Phase 5.40 reproduces both proofs exactly. It shows that Hercher's method with $X_0=2^{71}$ still stops at m ≤ 91, and that m ≤ 100 would need $X_0\approx2^{75.94}$. Unrefereed public claims (m ≤ 95, 101, 104, 111; 2026) add new ingredients. See [phase5.40-report.md](phase5.40-report.md) and [phase5.40-literature-audit.md](phase5.40-literature-audit.md).

Current status (Phase 5.41, December 2026): the best **peer-reviewed** bound is still m ≤ 91. The Lean proof of m ≤ 101 (J. Alick, commit `d189594`) assumes `hX` (every n ≤ 2^71 reaches 1) and Rhin's measure in the form of SW Lemma 12. Its new ingredient is a two-rise bound with a chain of minima. Phase 5.41 audited it statically and found no error, but could not run the Lean build. Our own exact computation confirms the new step for m = 92–96. The m ≤ 111 Lean proof (L. Marshall, commit `4c5dfaf`) builds on it and replaces Rhin with a Gelfond-type bound proved in Lean. It was only read. All of these claims are unrefereed. See [phase5.41-report.md](phase5.41-report.md).

Update (Phase 5.42, December 2026): our GitHub Actions workflow builds Marshall's m ≤ 111 (`no_111_cycle_2_71`, audited axioms). It also extends it to **m ≤ 113**: with `hX` and `RhinBound`, every Collatz cycle other than (1, 2) has at least 114 local minima (`no_113_cycle_2_71`). This is machine-checked modulo these two hypotheses; `#print axioms` shows only `propext`, `Classical.choice` and `Quot.sound`. The six new three-rise bounds come from a new packed checker (`MCycles.Join3`). Unlike Marshall's headline m ≤ 111, the m ≤ 113 result still assumes `RhinBound`. It is unrefereed. Computational claims up to m ≤ 133 exist but are not machine-checked. See [phase5.42-report.md](phase5.42-report.md).

## What about popcount and gcd?

The earlier ideas involving popcount(n), popcount(T(n)), or gcd(n, stopping time) remain exploratory descriptive statistics. No useful proof-level connection has been established in this project. They should be retained only if a precise statistic, null model, and reproducible range are specified.

## References

1. Olivier Rozier and Claude Terracol, [Paradoxical behavior in Collatz sequences](https://doi.org/10.1016/j.disc.2026.115167), Discrete Mathematics 349(10) (October 2026), article 115167. Also [arXiv:2502.00948](https://arxiv.org/abs/2502.00948). This is a peer-reviewed journal article.
2. Riho Terras, [A stopping time problem on the positive integers](https://doi.org/10.4064/aa-30-3-241-252), Acta Arithmetica 30 (1976), 241–252.
3. C. J. Everett, [Iteration of the number-theoretic function f(2n)=n, f(2n+1)=3n+2](https://doi.org/10.1016/0001-8708(77)90087-1), Advances in Mathematics 25 (1977), 42–45.
4. Jeffrey C. Lagarias, [The 3x+1 problem and its generalizations](https://doi.org/10.1080/00029890.1985.11971528), American Mathematical Monthly 92 (1985), 3–23.
5. Daniel J. Bernstein and Jeffrey C. Lagarias, [The 3x+1 conjugacy map](https://doi.org/10.4153/CJM-1996-060-x), Canadian Journal of Mathematics 48 (1996), 1154–1169.
6. Terence Tao, [Almost all orbits of the Collatz map attain almost bounded values](https://arxiv.org/abs/1909.03562), Forum of Mathematics, Pi 10 (2022), e12.
7. Elias De Jesús, [Realizer Bounds and Repetition Constraints at the First Coefficient Crossing in the 3x+1 Problem](https://hexagonmath.org/2611.00459v4), v4 preprint, November 2026.

Update (Phase 5.43, December 2026): `RhinBound` is removed from our m = 112, 113 theorems. `no_113_cycle_barina_only`: with `hX` alone (every n ≤ 2^71 reaches 1), every Collatz cycle other than (1, 2) has at least 114 local minima; machine-checked modulo `hX` (our Actions run 48539367399, only the three standard axioms). It uses Marshall's `mOK3D_sound_eff`, `effMeasure_of_100` and his Gelfond-type bound, plus two new `ceilOK` kernel checks. Note: at Marshall's pinned commit `Collatz.NoRhin` and `Collatz.Gelfond.Main` cannot be built because of an import cycle through the root module; we build from copies with a changed import line. Unrefereed. Part B: `no_114_cycle_barina_only` (run 49115383035), i.e. at least 115 local minima; needs one new three-rise point (2141, 2159). See [phase5.43-report.md](phase5.43-report.md).

Update (Phase 5.44, December 2026): the result `no_114_cycle_barina_only` was rebuilt from scratch in GitHub Actions (no `.lake/build` cache of earlier runs): all 20 stages passed, the audit shows only `propext`, `Classical.choice`, `Quot.sound`; cost 27.3 h of Lean wall time, 75.6 CPU hours, 32.5 runner hours including one lost runner. The generators of the Lean modules reproduce the tree byte for byte. A preprint draft is in `docs/preprint/`; see [phase5.44-report.md](phase5.44-report.md). Literature check: as far as we found, no other machine-checked bound beyond m = 111 exists; unrefereed.
