import Cycles.NoHXAudit
-- T0051: exact signatures of the headline theorems of SUMMARY (run: cd lean && lake env lean <this file>)
import Cycles.BlockU
import Cycles.BlockA
import Cycles.TwoRuns
set_option pp.funBinderTypes true
#check @Cycles.TwoRuns.no_two_run_cycle
#check @Cycles.TwoRuns.no_two_run_syr_cycle
#check @Cycles.RunsOne.no_cycle_le_80_runs
#check @Cycles.BlockChristoffel.no_block_christoffel_cycle
#check @Cycles.Shift.no_near_periodic_cycle
#check @Cycles.Shift.no_34_powers_syr_cycle
#check @Cycles.Shift.no_unif_cycle
#check @Cycles.MinBound33.hX33
#check @Cycles.NoHX33.no_syr_cycle_le_29_runs
#check @Cycles.NoHX33.no_long_repeat_syr_cycle_33
#check @Cycles.NoHX33.no_near_square_syr_cycle_33
#check @Cycles.NoHX33.no_11_powers_syr_cycle_33
#check @Cycles.BlockChristoffel.no_long_block_christoffel_cycle_33
#check @Cycles.BlockChristoffel.no_short_block_christoffel_cycle
#check @Cycles.BlockChristoffel.unique_long_parity_factor
#check @Cycles.BlockChristoffel.no_linear_complexity_cycle_33
#check @Cycles.MCyc.no_29_cycle
#check @Cycles.MCyc.steiner
#check @Cycles.CycleLength.cycle_length
#check @Cycles.CycleLengthC.no_short_C_cycle
#check @Cycles.Crandall.crandall
