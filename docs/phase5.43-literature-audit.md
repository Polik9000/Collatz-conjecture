# Phase 5.43 — literature and repository check (task 1)

Date of the check: 9 December 2026. Question: since 8 December 2026, is there a machine-checked result
for m > 111, or new commits in Marshall's repository that do the same as Part A?

* **Marshall's repository** (`LeeMarshall1113/collatz-m-cycles`): fresh clone on 9 Dec 2026, `HEAD` is
  still `4c5dfaf` (7 Nov 2026), our pinned commit; no newer commits, no other branch with newer work.
  Its `computed/README.md` still says that the three-rise result (every shape closed for m ≤ 121)
  and the four-rise extension (m ≤ 127) are *not* kernel-checked.
* **Web search** (two queries): no new machine-checked result for m > 111 found. Related items seen:
  Hercher, "There are no Collatz m-cycles with m ≤ 91" (JIS 26 (2023), Article 23.3.5);
  Barina's verification up to 2^71 (J. Supercomputing 2025); an arXiv paper of 2026 on a faster
  verification algorithm for n < 2^N (arXiv 2602.10466); and a Lean 4 project by Eric Merle
  (Zulip, "Conditional no-cycle proof for Collatz — feedback welcome") that formalizes a
  *conditional* no-cycle statement under three explicit hypotheses; it is a different statement
  (not the m-cycle bound) and its hypotheses were criticised on Zulip as not matching the literature.
  None of these contradicts or duplicates our Part A.
* The search tool is general; arXiv and Zulip listings were not browsed page by page. This is a
  limited check, not a complete literature review.
* **Collision of names inside our own repository**: the branch `claude/new-session-vbi3gn` (not merged)
  contains another "Phase 5.43" (near-smooth weighted wave-time estimate) with the same file names
  `docs/phase5.43-report.md` and `results/phase5.43/verify.py`. See `BLOCKED.md`.

Conclusion: the goal of Part A stands as written; nothing needs to be dropped.
