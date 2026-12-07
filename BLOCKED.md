# Open decisions (owner)

Recorded during Phase 5.41 while the owner was away. Nothing here blocks the merge of the Phase 5.41 PR. The Phase 5.40 items on the 5.41 direction (option (a), the audit, was done) and on repository access (the repositories were cloneable) are resolved and removed.

1. **Do unrefereed preprints count as "already published"?** (carried over from 5.40) Phase 5.40 treated the public claims m ≤ 95, 101 and 111 as published. Phase 5.41 audited the Lean m ≤ 101 and found no error, but it is still unrefereed and not machine-checked by us.
2. **Lean toolchain in this environment.** Installing elan (both the official install script and the release tarball) was refused by the session's permission policy, so `lake build` and `#print axioms` could not be run (Phase 5.41 report §1). To get a machine-checked verdict, the owner can allow installing elan in the cloud environment, or run on their own machine at commit `d18959450f9acb5c0fa8c54310bc799a636d7db4`:
   `lake exe cache get && lake build && lake env lean scripts/AxiomAudit.lean && lake env lean scripts/Statement.lean`
   (about 18 minutes and about 2 GB of RAM per Lean process according to its README). The m ≤ 111 repository needs about 10 hours and at least 16 GB of RAM.
3. **Rhin 1987, Proposition p. 160, not re-read.** `RhinBound` was compared with SW Lemma 12 (same constants) and with SW's derivation of it. The original paper (Progr. Math. 71) was not available in this session.
