# Open decisions (owner)

Recorded during Phase 5.41 while the owner was away. Nothing here blocks the merge of the Phase 5.41 PR. The Phase 5.40 items on the 5.41 direction (option (a), the audit, was done) and on repository access (the repositories were cloneable) are resolved and removed.

1. **Do unrefereed preprints count as "already published"?** (carried over from 5.40) Phase 5.40 treated the public claims m ≤ 95, 101 and 111 as published. Phase 5.41 audited the Lean m ≤ 101 and found no error, but it is still unrefereed and not machine-checked by us.
2. **Lean toolchain.** Resolved: the build runs in GitHub Actions (`.github/workflows/lean-audit-m101.yml`). See the update at the top of the Phase 5.41 report.
3. **Rhin 1987, Proposition p. 160, not re-read.** `RhinBound` was compared with SW Lemma 12 (same constants) and with SW's derivation of it. The original paper (Progr. Math. 71) was not available in this session.

## Phase 5.42 (recorded while the owner was away)

4. **The 100× speed criterion was not met.** Join3 is 94× faster than Marshall's checker at N = 325, about 134× at N = 522 and about 73–85× at N = 845 (same runner). By the stop rule this is Outcome C for the speed criterion. The Lean build of the new bounds was still run, because it costs only Actions time. The owner should decide whether a result labelled Outcome C may still be presented as the main result of the phase.
5. **`RhinBound` versus Marshall's Rhin-free bound.** The m = 112 and m = 113 theorems use Marshall's `mOK3D_sound`, which takes `RhinBound` as a hypothesis (like Marshall's `no_111_cycle_2_71`). A Rhin-free version would need the same walk with Marshall's Gelfond-type bound. It was not attempted.
6. **`LEAN_NAT_MAX_SIZE`.** The build raises the Lean kernel's numeral size limit. This is a resource setting and adds no axiom, but a reader who builds with default settings will get a kernel error in the J1371 modules. Should the README state this, or should the certificates be cut into smaller numbers (slower build)?
7. **m ≤ 121 is out of reach with this method.** It needs three-rise bounds up to N = 38,243. The Join3 cost grows like N⁴ (estimate about 180–370 CPU years for one point at N = 38,243, heuristic; corrected in Phase 5.46 after the Phase 5.45 review, `docs/phase5.45-report.md` §5.2 — the first figure, "about 2·10⁵ CPU years", was too large by about 10³; out of reach either way). A new idea is needed; see the 5.43 proposal in the Phase 5.42 report.

## Phase 5.43 (recorded while the owner was away)

8. **[RESOLVED in Phase 5.44 by a naming rule]** **Name collision with another "Phase 5.43".** The unmerged branch `claude/new-session-vbi3gn` has its own
   Phase 5.43 (near-smooth weighted wave-time estimate) with the same files `docs/phase5.43-report.md`,
   `results/phase5.43/verify.py` and an edit of `docs/research-roadmap.md`. This Lean phase used the paths
   named in its task. Whichever is merged second needs one of them renamed (suggestion: this one becomes
   5.43b) and the `tests.yml` loop adjusted.
9. **Branch.** The session was told to develop on `ccr-612b5bac-085h10`, the task names
   `research/phase-5-43-barina-only`. Actions caches are branch-scoped, so the long Lean build was run on
   the second one only (explicitly named in the task). The first branch holds the first two commits.
10. **Points 4, 6 (now documented in `lean/README.md`) and 7 above are unchanged / still for the owner.**
    Point 5 (`RhinBound`) is closed by Phase 5.43 Part A for m = 112, 113.
11. **[RESOLVED in Phase 5.44]** **m = 114 build cost and heartbeats.** The generated m = 114 modules needed `set_option maxHeartbeats 2000000`
    (Walk157, Walk460 and later walks, Shapes, Certs, Data) and `LEAN_NAT_MAX_SIZE=2^31` for `J2141.C*`.
    `gen_m.py`/`genmods.py` do not emit these yet; the files in the tree were patched by hand (sed). Folding this
    into the generators is left for the owner.

## Phase 5.44 (recorded while the owner was away)

8a. **Resolution of point 8.** The canonical "Phase 5.43" is the Lean phase on `main`. The unmerged branch
    `claude/new-session-vbi3gn` (checked on 13 Dec 2026: 1 commit ahead, 17 behind `main`; it was only read) is outside the task of that phase.
    If it is ever merged it is renamed 5.43b first (report, `results/phase5.43/verify.py`, roadmap entry, phase loop in `tests.yml`).
    Written down in `docs/research-roadmap.md`. The branch itself is neither changed nor deleted. The owner may delete it.
11a. **Resolution of point 11.** `lean/scripts/gen_m.py` now writes the `maxHeartbeats` lines itself (rule in the code, in
    `lean/README.md`, checked by `results/phase5.44/verify.py`). Regenerating m = 112, 113 and 114 with `lean/scripts/regen.sh`
    gives files that are byte-identical to the tree (also see the report). One more generator defect was found and fixed:
    Marshall's modules reset Python's recursion limit to 100000 when they are first imported, which stops the m = 114 walk
    with `RecursionError`; `gen_m.py` now only lets the limit rise.
12. **Preprint: for the owner (nothing was uploaded or sent).** `docs/preprint/main.tex` has `TODO(owner)` for: author name(s),
    affiliation, contact e-mail, who takes responsibility for the claims, funding / conflicts, the repository commit or release to
    cite, and two bibliography entries copied from Marshall's NOTICE (`rhin1987` pages, `barina2025` title and article number).
    arXiv needs an account and, for a first submission in math, usually an endorsement: that is a personal step, and the decision
    to submit at all is the owner's. Marshall's and Alick's work is cited, not copied; it may be polite to tell Marshall about the
    import cycle (Section 5 of the preprint) before or when the paper is public. No issue or pull request was opened in his repository.
13. **Clean build cost: see the report (Part B).** The limit of this phase is 40 runner hours in Actions. Result and numbers: `docs/phase5.44-report.md`.

### Phase 5.44 – clean build, attempt 1 (run 49142886190)
Stage 1 finished (2 h 50 min, 36,846 CPU s user time, max RSS 6.2 GB, 3842/5219 modules), the cache was saved. Stage 2 died after 2 h 28 min with "The hosted runner lost communication with the server" (no log kept by GitHub; most likely memory starvation, as in run 48149730001). Runner time used by attempt 1: about 5.4 h. Attempt 2 (run 49217939882) resumes from the stage-1 cache (same cache prefix `mcyc-clean544`) and is the last allowed attempt; its cost adds to attempt 1.
Outcome of attempt 2 (run 49217939882): all 20 stages passed (10 working stages, 27.3 h Lean wall time, 75.6 CPU h, peak 12.0 GB); the audit job failed only on the missing facade `MCycles` (workflow bug), fixed and repeated in run 49485262190: audit passed (only propext, Classical.choice, Quot.sound). Phase total 33.1 runner hours of 40. Details: `docs/phase5.44-report.md`, section 3 and 4.
