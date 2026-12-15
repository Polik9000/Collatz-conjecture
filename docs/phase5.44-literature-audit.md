# Phase 5.44 — literature and repository check (task 1)

Date of the check: 13 December 2026 (four days after the Phase 5.43 check). Question: has a
machine-checked result for m > 111 appeared, and did Marshall's repository change (in particular, was
the import cycle `Collatz` → `Collatz.Gelfond.Main` → `Collatz.NoRhin` → `Collatz` fixed)?

* **Marshall's repository** (`LeeMarshall1113/collatz-m-cycles`): fresh clone on 13 Dec 2026 (read
  only). `main` is still `4c5dfafd793e408578ef41d1608aee876587e40d` (merge of `lean-no-rhin`, 7 Nov 2026,
  tag `v1.1`); the only other branch, `lean-no-rhin`, ends at `ed225a8` (6 Nov 2026). No new commit since
  our pin. The import cycle is still there: `Collatz.lean` line 5 imports `Collatz.Gelfond.Main`,
  whose line 3 imports `Collatz.NoRhin`, whose line 1 is `import Collatz`. We therefore keep the pin and
  cite exactly this commit.
* His README header now states a *computed, not verified* extension to m ≤ 133, while
  `computed/README.md` (same commit) still says m ≤ 127 in its title and m ≤ 121 for the three-rise
  part. The two files of one commit disagree; we cite neither as a result, only note that none of it is
  kernel-checked (his own words: "Nothing in this directory is kernel-checked").
* **Web search** (two more queries, 13 Dec 2026): no machine-checked result for m > 111 and no other
  Lean formalisation of the m-cycle bound. Seen again: Hercher, JIS 26 (2023), Art. 23.3.5 (m ≤ 91,
  pen and paper); the conditional Lean project of Eric Merle (Zulip, 2026), which is about odd-step
  counts k and has three explicit hypotheses, a different statement.
* The search tool is general and was not used to browse arXiv or Zulip page by page; this is a limited
  check, not a complete review.
* **Consequence.** The stop condition "someone already has machine-checked m ≥ 114" is not triggered.
  The preprint may say: *as far as we found*, m ≤ 114 under hX is the largest machine-checked bound; it
  must not say "record" without that qualifier.
