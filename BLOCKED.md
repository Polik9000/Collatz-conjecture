# Open decisions (owner)

Recorded during Phase 5.41 while the owner was away. Nothing here blocks the merge of the Phase 5.41 PR. The Phase 5.40 items on the 5.41 direction (option (a), the audit, was done) and on repository access (the repositories were cloneable) are resolved and removed.

1. **Do unrefereed preprints count as "already published"?** (carried over from 5.40) Phase 5.40 treated the public claims m ≤ 95, 101 and 111 as published. Phase 5.41 audited the Lean m ≤ 101 and found no error, but it is still unrefereed and not machine-checked by us.
   **Decided (Dec 13, owner delegated):** unrefereed public claims are cited as prior work, by their exact status: "machine-checked in Lean (unrefereed)" for Marshall's m ≤ 111, "computed, not kernel-checked" for his m ≤ 133, "claimed" for the rest. They are not called "published" or "established". Our own results never claim more than they would: m ≤ 114 is presented as extending the public Lean m ≤ 111, not as beating a refereed record.
2. **Lean toolchain.** Resolved: the build runs in GitHub Actions (`.github/workflows/lean-audit-m101.yml`). See the update at the top of the Phase 5.41 report.
3. **Rhin 1987, Proposition p. 160, not re-read.** `RhinBound` was compared with SW Lemma 12 (same constants) and with SW's derivation of it. The original paper (Progr. Math. 71) was not available in this session.

## Phase 5.42 (recorded while the owner was away)

4. **The 100× speed criterion was not met.** Join3 is 94× faster than Marshall's checker at N = 325, about 134× at N = 522 and about 73–85× at N = 845 (same runner). By the stop rule this is Outcome C for the speed criterion. The Lean build of the new bounds was still run, because it costs only Actions time. The owner should decide whether a result labelled Outcome C may still be presented as the main result of the phase.
   **Decided (Dec 13, owner delegated):** yes. The speed criterion and the theorem are separate. The Outcome C label stays on the speed criterion in the 5.42 report; the m ≤ 113 theorem (built and audited in Actions) may be presented as the phase's main result, with that label mentioned next to it.
5. **`RhinBound` versus Marshall's Rhin-free bound.** The m = 112 and m = 113 theorems use Marshall's `mOK3D_sound`, which takes `RhinBound` as a hypothesis (like Marshall's `no_111_cycle_2_71`). A Rhin-free version would need the same walk with Marshall's Gelfond-type bound. It was not attempted.
6. **`LEAN_NAT_MAX_SIZE`.** The build raises the Lean kernel's numeral size limit. This is a resource setting and adds no axiom, but a reader who builds with default settings will get a kernel error in the J1371 modules. Should the README state this, or should the certificates be cut into smaller numbers (slower build)?
7. **m ≤ 121 is out of reach with this method.** It needs three-rise bounds up to N = 38,243. The Join3 cost grows like N⁴ (estimate about 2·10⁵ CPU years, heuristic). A new idea is needed; see the 5.43 proposal in the Phase 5.42 report.

## Phase 5.43 (recorded while the owner was away)

8. **Name collision with another "Phase 5.43".** The unmerged branch `claude/new-session-vbi3gn` has its own
   Phase 5.43 (near-smooth weighted wave-time estimate) with the same files `docs/phase5.43-report.md`,
   `results/phase5.43/verify.py` and an edit of `docs/research-roadmap.md`. This Lean phase used the paths
   named in its task. Whichever is merged second needs one of them renamed (suggestion: this one becomes
   5.43b) and the `tests.yml` loop adjusted.
9. **Branch.** The session was told to develop on `ccr-612b5bac-085h10`, the task names
   `research/phase-5-43-barina-only`. Actions caches are branch-scoped, so the long Lean build was run on
   the second one only (explicitly named in the task). The first branch holds the first two commits.
10. **Points 4, 6 (now documented in `lean/README.md`) and 7 above are unchanged / still for the owner.**
    Point 5 (`RhinBound`) is closed by Phase 5.43 Part A for m = 112, 113.
11. **m = 114 build cost and heartbeats.** The generated m = 114 modules needed `set_option maxHeartbeats 2000000`
    (Walk157, Walk460 and later walks, Shapes, Certs, Data) and `LEAN_NAT_MAX_SIZE=2^31` for `J2141.C*`.
    `gen_m.py`/`genmods.py` do not emit these yet; the files in the tree were patched by hand (sed). Folding this
    into the generators is left for the owner.

## Other decisions (Dec 13, owner delegated)

12. **PR #8 (Phase 5.6, open since Dec 4).** Closed without merging; the branch `phase-5-6-finite-pattern-obstruction`
    is kept and the PR can be reopened. Later phases (5.7 onwards) were merged without it, and the Track A line
    was closed in 5.39, so merging it now would only add an unreviewed side result. If it is ever needed, reopen
    the PR, rebase on main and add a roadmap entry.
