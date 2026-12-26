# T0022: Lean formalization of Theorem L (d = 1) and the exclusion "≤ 80 runs of 1"

## Main theorems (lean/Cycles/RunsOne.lean)

```
Cycles.RunsOne.no_cycle_le_80_runs
  (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
  (x a : ℕ → ℕ) (u : ℕ) (hu : 0 < u)
  (hrec : ∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1))
  (hper : ∀ k, x (k + u) = x k) (hodd : ∀ k, x k % 2 = 1) (hnt : x 0 ≠ 1) :
  81 ≤ runsOfOne a u

runsOfOne a u = #{j < u : a j = 1 ∧ 2 ≤ a (j + u - 1)}

Cycles.RunsOne.no_syr_cycle_le_80_runs (hX) {x u} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u)
  (hcyc : Collatz.syr^[u] x = x) :
  81 ≤ runsOfOne (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) u
```

Axioms: [propext, Classical.choice, Quot.sound], plus the hypothesis hX. `leanchecker Cycles.RunsOne` passes (exit 0).

`runsOfOne` counts the cyclic run starts of the letter 1: a position j with a_j = 1 whose cyclic predecessor is ≥ 2. Six small words are checked by `decide` in RunsOneAudit.lean:

- 113 → 1;
- 121 → 1, where the run wraps around;
- 1212 → 2;
- 22 → 0;
- 131124 → 2;
- 1111 → 0.

The trivial cycle x ≡ 1, a ≡ 2 satisfies every hypothesis except hnt and has 0 runs, so hnt cannot be dropped.

## Files

| file | content | lines |
|---|---|---|
| RunsOneCore.lean | Böhm–Sontacchi, τ_k ≤ E, L0, **L1** `x₀(E−1) ≤ 2NE`, ν = v₂(x+1) facts, heights, **L3** `uγ ≤ ℓ·Σ_{j<N}α^j + log E`, height balance | 454 |
| RunsOneLam.lean | Farey chain (7 segments, `decide +kernel`), EffMeasure tail (u ≥ 10³⁶), `exclusion` | 281 |
| RunsOne.lean | rotation to the minimum, hX bridge (T-cycle, `cycle_not_reaches_one`), `runs ≤ runsOfOne`, main theorems, Syracuse form | 291 |
| RunsOneAudit.lean | #print axioms, sanity `decide` examples | 33 |

## Differences from the paper proof (T0020 NOTES)

**L1.** The block decomposition (run sum ≤ 3e^Λ, gap sum ≤ 3e^Λ) is replaced by a summation by parts over positions. With τ_k = 2^{A_k}/3^k:

- a letter 1 gives τ_k = 3(τ_k − τ_{k+1});
- a letter ≥ 2 gives τ_k ≤ 3(τ_{k+1} − τ_k).

The invariant is

  Σ_{j≤k} τ_j + 3σ_k τ_{k+1} ≤ 3 + 6(runs_k − 1)E,  where σ = +1 after a 1 and −1 after a letter ≥ 2.

It uses τ_j ≤ E only at run starts. At k = u−1 (a_{u−1} ≥ 2, from L0) this gives S_u ≤ 3 + 3E + 6(N−1)E ≤ 6NE. The bound 2NE is the same as in the paper.

**L3.** The run lengths are replaced by the 2-adic valuation ν_k = v₂(x_k + 1). Its properties:

- a letter 1 lowers ν by one;
- a letter ≥ 2 has ν = 1;
- 2^ν ≤ x + 1.

The induction carries two quantities, both bounded via α^{runs_k}:

- the "peak height" h_k + (ν_k − 1)(α−1) ln 2;
- the "committed ones" #1(a_0…a_{k−1}) + ν_k − 1.

With ℓ = ln(x₀E + 1), the bound log(x_k + 1) ≤ max(h_k, 0) + ℓ follows from x_k τ_k ≤ x₀E. The result is uγ ≤ ℓ·(α^N − 1)/(α − 1) + Λ, where γ = 2 ln 2 − ln 3. This is exactly the paper's L3 multiplied by (2−α) ln 2.

**Exclusion.** The Lean check is coarser than table20.py: it uses Farey pairs instead of all Stern–Brocot records, and α < 1.58497 in G. It still reaches c ≤ 80 (7 segments). For c = 81 the same generator fails at L = 4 640 282 259 296 926 456, which matches T0020 (u_k ≈ 4.64·10¹⁸). So the formal limit equals the computational one.

The formalization found no gap in the paper proof. Both halves of L0 (a_0 = 1, a_{u−1} ≥ 2) are used as the paper says: the first block starts at the minimum, and the last gap ends at u.

## Where d = 1 enters (3x+d test)

- `hrec` (3x + 1);
- hX: the minimum is > 2^71, through `cycle_not_reaches_one` for T;
- the constants 160 = 2·80·d and 161 in `exclusion`;
- ℓ = ln(x₀E + d) and ν = v₂(x + d).

For 3x+5 and 3x+7 there are cycles with one run (U₅: 19 → 31 → 49; U₇: 5 → 11; T0020). The step "Λ small ⇒ u large" (Farey + EffMeasure) is independent of d.

## Reproduction

```
cd lean
lake build Cycles                         # ~5 min on top of the Mathlib cache (CI)
lake env lean Cycles/RunsOneAudit.lean    # axioms + sanity checks
lake env leanchecker Cycles.RunsOne       # independent replay, exit 0
python3 ../research/loop/T0022-lean-L/gen_segs22.py .lake/packages/collatz/Collatz/LogTwoThreeBounds80.lean 80 71  # = segs22.txt
python3 ../research/loop/T0022-lean-L/gen_segs22.py .lake/packages/collatz/Collatz/LogTwoThreeBounds80.lean 81 71  # fails at L = 4640282259296926456
```
