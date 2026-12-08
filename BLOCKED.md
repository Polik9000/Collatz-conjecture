# Open decisions (owner)

Recorded during Phase 5.41 while the owner was away. Nothing here blocks the merge of the Phase 5.41 PR. The Phase 5.40 items on the 5.41 direction (option (a), the audit, was done) and on repository access (the repositories were cloneable) are resolved and removed.

1. **Do unrefereed preprints count as "already published"?** (carried over from 5.40) Phase 5.40 treated the public claims m ≤ 95, 101 and 111 as published. Phase 5.41 audited the Lean m ≤ 101 and found no error, but it is still unrefereed and not machine-checked by us.
2. **Lean toolchain.** Resolved: the build runs in GitHub Actions (`.github/workflows/lean-audit-m101.yml`). See the update at the top of the Phase 5.41 report.
3. **Rhin 1987, Proposition p. 160, not re-read.** `RhinBound` was compared with SW Lemma 12 (same constants) and with SW's derivation of it. The original paper (Progr. Math. 71) was not available in this session.
