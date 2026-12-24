import Cycles.NoHX30
import Cycles.NoHX33
import Cycles.BlockChristoffelLong
import Cycles.Complexity
import Cycles.MCycle29
import Cycles.Terras
import Cycles.Korec
import Cycles.TerrasDist
import Cycles.KappaSigma
import Cycles.CycleLength
import Cycles.CycleLengthC
import Cycles.Crandall
import Cycles.CoeffStop
import Cycles.CoeffStopCycles
import Cycles.TwoRunsConst
import Cycles.CoeffExc

/-! # Audit of the results without Bařina's bound (T0034) -/

open Cycles.Shift Cycles.RunsOne

#check @Cycles.MinBound30.hX30
#check @Cycles.MinBound33.hX33
#check @Cycles.MinBound.hX_of_drops
#check @Cycles.MinBound.drops_below
#check @Cycles.NoHX30.no_syr_cycle_le_24_runs
#check @Cycles.NoHX33.no_syr_cycle_le_29_runs
#check @Cycles.NoHX33.frame33
#check @Cycles.NoHX33.no_long_repeat_syr_cycle_33
#check @Cycles.NoHX33.no_repeat_syr_cycle_33
#check @Cycles.NoHX33.no_11_powers_syr_cycle_33
#check @Cycles.NoHX33.no_near_square_syr_cycle_33

#print axioms Cycles.MinBound.hX_of_drops
#print axioms Cycles.MinBound.drops_below
#print axioms Cycles.MinBound.leaf_sound
#print axioms Cycles.MinBound.tree_sound
#print axioms Cycles.MinBound.run_sound
#print axioms Cycles.MinBound30.drops
#print axioms Cycles.MinBound30.hX30
#print axioms Cycles.MinBound33.drops
#print axioms Cycles.MinBound33.hX33
#print axioms Cycles.RunsOne.chainG_sound
#print axioms Cycles.RunsOne.exclusionG
#print axioms Cycles.RunsOne.no_cycle_le_runs_gen
#print axioms Cycles.RunsOne.no_syr_cycle_le_runs_gen
#print axioms Cycles.NoHX30.cert24
#print axioms Cycles.NoHX30.no_cycle_le_24_runs
#print axioms Cycles.NoHX30.no_syr_cycle_le_24_runs
#print axioms Cycles.NoHX33.cert29
#print axioms Cycles.NoHX33.no_cycle_le_29_runs
#print axioms Cycles.NoHX33.no_syr_cycle_le_29_runs
#print axioms cycle_frame_gen
#print axioms cycle_frame
#print axioms frame71
#print axioms frame_gen
#print axioms farey_gen
#print axioms frame_of
#print axioms Cycles.NoHX33.frame33
#print axioms block_numeric_g
#print axioms unif_numeric_g
#print axioms no_block_cycle_F
#print axioms no_power_blocks_syr_cycle_F
#print axioms no_unif_cycle_F
#print axioms no_repeat_syr_cycle_F
#print axioms no_long_repeat_syr_cycle_F
#print axioms no_long_repeat_ones_syr_cycle_F
#print axioms no_near_square_cycle_F
#print axioms Cycles.NoHX33.no_long_repeat_syr_cycle_33
#print axioms Cycles.NoHX33.no_long_repeat_ones_syr_cycle_33
#print axioms Cycles.NoHX33.no_repeat_syr_cycle_33
#print axioms Cycles.NoHX33.no_11_powers_syr_cycle_33
#print axioms Cycles.NoHX33.no_near_square_syr_cycle_33
-- T0036: block-Christoffel words with long blocks
#check @Cycles.BlockChristoffel.thm_long
#check @Cycles.BlockChristoffel.no_long_block_christoffel_cycle_33
#check @Cycles.BlockChristoffel.no_long_block_christoffel_cycle
#print axioms Cycles.BlockChristoffel.blocks_long
#print axioms Cycles.BlockChristoffel.le_min_two_pow
#print axioms Cycles.BlockChristoffel.thm_long
#print axioms Cycles.BlockChristoffel.log_lam_lower
#print axioms Cycles.BlockChristoffel.no_long_block_christoffel_cycle_33
#print axioms Cycles.BlockChristoffel.no_long_block_christoffel_cycle
#check @Cycles.BlockChristoffel.no_short_block_christoffel_cycle
#print axioms Cycles.BlockChristoffel.no_short_block_christoffel_cycle
#check @Cycles.BlockChristoffel.unique_long_parity_factor
#print axioms Cycles.BlockChristoffel.repeat_parity_long
#print axioms Cycles.BlockChristoffel.unique_long_parity_factor
-- T0039
#check @Cycles.BlockChristoffel.cplx_eq_of_long
#check @Cycles.BlockChristoffel.no_linear_complexity_cycle_33
#check @Cycles.BlockChristoffel.no_cycle_cplx_le_2
#print axioms Cycles.BlockChristoffel.cplx_eq_of_long
#print axioms Cycles.BlockChristoffel.no_linear_complexity_cycle_33
#print axioms Cycles.BlockChristoffel.no_cycle_cplx_le_1
#print axioms Cycles.BlockChristoffel.no_cycle_cplx_le_2
#print axioms Cycles.BlockChristoffel.no_cycle_cplx_le_5_2
#print axioms Cycles.BlockChristoffel.no_cycle_cplx_le_27_10
-- T0040
#check @Cycles.MCyc.no_29_cycle
#print axioms Cycles.MCyc.no_29_cycle
example : (∀ x p, 0 < x → 0 < p → Collatz.T^[p] x = x → x ≠ 1 → x ≠ 2 →
    30 ≤ Collatz.numLocalMin x p) := Cycles.MCyc.no_29_cycle
#print axioms Cycles.MCyc.steiner
example : Collatz.SteinerTheorem := Cycles.MCyc.steiner
-- non-vacuity: the hypothesis `Cyc` of T0036/T0039 holds for the trivial cycle `1 → 2 → 1`
example : Cycles.Repeats.Cyc 1 2 := ⟨by norm_num, by decide, by
  intro i j hi hj h
  interval_cases i <;> interval_cases j
  · rfl
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · rfl⟩
example : Cycles.BlockChristoffel.cplx 1 2 1 = 2 := by decide

-- T0042: Terras's density theorem, exactly the library's statement
#check (Cycles.TerrasDensity.terras : Collatz.TerrasTheorem)
#print Collatz.TerrasTheorem
#print Collatz.HasNatDensityOne
#print axioms Cycles.TerrasDensity.terras
#print axioms Cycles.TerrasDensity.bad_card
#print axioms Cycles.TerrasDensity.sum_two_pow_oddCount
example : Collatz.TerrasTheorem := Cycles.TerrasDensity.terras

-- T0043: Korec's theorem, exactly the library's statement
#check (Cycles.Korec.korec : Collatz.KorecTheorem)
#print Collatz.KorecTheorem
#print axioms Cycles.Korec.korec
#print axioms Cycles.Korec.variance
#print axioms Cycles.Korec.many_card
#print axioms Cycles.Korec.good_lt
example : Collatz.KorecTheorem := Cycles.Korec.korec

-- T0044: Terras's distribution theorem: the density of {σ ≤ k} is the library's F k, and F k → 1
#check @Cycles.TerrasDist.terras_distribution
#check @Cycles.TerrasDist.F_tendsto_one
#check @Cycles.TerrasDist.drop_within_7
#print axioms Cycles.TerrasDist.terras_distribution
#print axioms Cycles.TerrasDist.F_tendsto_one
#print axioms Cycles.TerrasDist.drop_within_7

-- T0045: kappa = sigma for almost every n (almost-everywhere form of the library's open
-- CoefficientStoppingTimeConjecture)
#check (Cycles.KappaSigma.kappa_eq_sigma_ae :
  Collatz.HasNatDensityOne {n | ∃ k, Collatz.IsFirst Collatz.T (· < n) n k ∧ Collatz.IsFirstCoeff n k})
#print Collatz.IsFirst
#print Collatz.IsFirstCoeff
#print axioms Cycles.KappaSigma.kappa_eq_sigma_ae
#print axioms Cycles.KappaSigma.sigma_eq_kappa

-- T0046: cycle length without hypotheses
#check @Cycles.CycleLength.cycle_length
#print axioms Cycles.CycleLength.cycle_length
#print axioms Cycles.CycleLength.big_cmp
example : ∀ x p, 0 < x → 0 < p → Collatz.T^[p] x = x → x ≠ 1 → x ≠ 2 → 301994 ≤ p :=
  fun x p hx hp hc h1 h2 => (Cycles.CycleLength.cycle_length x p hx hp hc h1 h2).1

-- T0047: C-cycles shorter than 492531 are trivial (bounded NoNontrivialCycles)
#check @Cycles.CycleLengthC.no_short_C_cycle
#print axioms Cycles.CycleLengthC.no_short_C_cycle
#print axioms Cycles.CycleLengthC.C_cycle_length

-- T0048: weak Krasikov-Lagarias bound (exponent 1/5, Crandall type; formalisation of a known result)
#check @Cycles.Crandall.crandall
#print axioms Cycles.Crandall.crandall
#print axioms Cycles.Crandall.count_ge

-- T0049: Terras's coefficient stopping time conjecture for kappa(n) <= 3646 (formalisation of a
-- known result: Terras 1976 kappa <= 2593, Garner 1981 kappa < 105000)
#check @Cycles.CoeffStop.coeff_stop_3646
#check @Cycles.CoeffStop.coeff_stop_kappa_3646
#print axioms Cycles.CoeffStop.coeff_stop_3646
#print axioms Cycles.CoeffStop.coeff_stop_kappa_3646
#print axioms Cycles.CoeffStop.stopping_of_large

-- T0050: Terras's form of the conjecture excludes cycles; cycle minima have kappa > 3646
#check @Cycles.CoeffStopCycles.no_cycle_of_terrasForm_all
#check @Cycles.CoeffStopCycles.cycle_min_kappa_gt_3646
#print axioms Cycles.CoeffStopCycles.no_cycle_of_terrasForm_all
#print axioms Cycles.CoeffStopCycles.cycle_min_kappa_gt_3646

-- T0051 follow-up: Syracuse cycles with at most two runs of exponents (a^p b^q, including a = b)
#check @Cycles.TwoRuns.no_le_two_run_syr_cycle
#print axioms Cycles.TwoRuns.no_const_run_cycle
#print axioms Cycles.TwoRuns.no_le_two_run_syr_cycle

-- T0052: Marshall's form vs Terras's form; exceptions; the cycle minimum is the only exception
#check @Cycles.CoeffExc.terras_iff
#check @Cycles.CoeffExc.marshall_iff
#check @Cycles.CoeffExc.marshall_cycle_unique_exc
#print axioms Cycles.CoeffExc.terras_iff
#print axioms Cycles.CoeffExc.marshall_iff
#print axioms Cycles.CoeffExc.exc_bound
#print axioms Cycles.CoeffExc.cycle_min_exc
#print axioms Cycles.CoeffExc.marshall_cycle_unique_exc
