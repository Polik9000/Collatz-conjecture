# Open decisions (owner)

Recorded during Phase 5.40 while the owner was away. Nothing here blocks the merge of the Phase 5.40 PR.

1. **Do unrefereed preprints count as "already published"?** Phase 5.40 found public claims of m ≤ 95 (Zenodo, June 2026), m ≤ 101 (Lean, GitHub) and m ≤ 111 (Lean, Zenodo DOI, AI-generated). None of them is peer reviewed. We counted them as published and applied the stop condition: no new bound is claimed, and the outcome is C. The decision did not change the mathematics: with $X_0=2^{71}$, Hercher's method alone still stops at m = 91 (see `docs/phase5.40-report.md`, Proposition 5.40.1).
2. **Direction for 5.41.** The options are (a) an independent replay audit of one public claim, starting with m ≤ 95 or the Lean m ≤ 101, focused on how it excludes the residual pairs $K=t\,q_{43}$; or (b) our own argument for the single residual pair at m = 92. Report §9 has the details.
3. **Access.** The GitHub API cannot reach the external repositories in this session; only their web pages were read. For option 5.41(a), those repositories need to be attached, or cloned by the owner.
