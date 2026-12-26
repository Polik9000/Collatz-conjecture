import Cycles.TwoRuns

/-! Axiom audit for T0019 (`lake env lean Cycles/TwoRunsAudit.lean`). -/

#check @Cycles.TwoRuns.no_two_run_cycle
#check @Cycles.TwoRuns.no_two_run_syr_cycle
#print axioms Cycles.TwoRuns.no_two_run_cycle
#print axioms Cycles.TwoRuns.no_two_run_syr_cycle
#check @Cycles.TwoRuns.no_two_run_syr_cycle_odd
#print axioms Cycles.TwoRuns.no_two_run_syr_cycle_odd
#print axioms Cycles.TwoRuns.lam_big
#print axioms Cycles.TwoRuns.small_check
#print axioms Cycles.TwoRuns.lamChain_ok
