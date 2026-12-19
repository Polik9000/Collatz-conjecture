# lean/ — machine-checked "no Collatz m-cycle" for m ≤ 114 (Phases 5.42, 5.43, 5.44)

Lean 4 project `mcycles`. It depends on Lee Marshall's repository `collatz-m-cycles`
(Apache-2.0, pinned commit in `lakefile.toml`) and on Mathlib. See `NOTICE` for what is taken over
and what is new, and `docs/phase5.43-report.md` for the theorems and the cost of the build.

## Building

Do not run a plain `lake build` on a laptop. The targets are `MCycles` (m ≤ 113) and `MCycles114` (m ≤ 114,
includes the first); see the cost table and the recipe below. Both are run in GitHub Actions by
`.github/workflows/lean-m-cycles.yml` (chained stages of 170 minutes, build cache in between). (Round 2: in a cloud agent session of December 2026 elan and the Mathlib cache could be installed;
the cheap targets were built there.)

### Recipe (measured in Phase 5.44, clean build of `MCycles114`)

1. Fork or clone the repository; the pinned Marshall commit and Mathlib versions are in `lean/lakefile.toml` and `lean/lake-manifest.json`.
2. In GitHub Actions run the workflow `lean-m-cycles.yml` with `target=MCycles114` and a **new** `cache_prefix` (this is a clean build: no
   `.lake/build` of earlier runs is restored; only the Mathlib cache is downloaded):

       gh api -X POST repos/OWNER/REPO/actions/workflows/lean-m-cycles.yml/dispatches \
          -f ref=BRANCH -f 'inputs[target]=MCycles114' -f 'inputs[cache_prefix]=my-clean-build'

   If a stage dies (for example the runner is lost), start the workflow again with the **same** prefix: it resumes from the cache of the
   last finished stage.
3. Locally (a machine with 4 cores, at least 16 GB RAM plus 16 GB swap, about 30 hours):

       cd lean && export LEAN_NAT_MAX_SIZE=2147483648 && lake exe cache get && lake build MCycles114
       lake build MCycles && lake env lean scripts/Audit.lean && lake env lean scripts/Audit114.lean

4. Read the result: `Audit.lean` and `Audit114.lean` print `'Collatz.no_114_cycle_barina_only' depends on axioms: [propext, Classical.choice, Quot.sound]`
   (and the same for `no_113_cycle_barina_only`); any line with `sorryAx`, `ofReduceBool` or `ofReduceNat` is a failure (the workflow checks this).

Measured cost (run 49217939882 and the earlier attempt 49142886190, see `docs/phase5.44-report.md`, section 3): 10 working stages of 170 minutes,
27.3 hours of Lean wall time, 75.6 CPU hours (user time, 4 cores, about 69 % utilised), peak 12.0 GB resident, 32.5 runner hours for the three
runs of the build (one stage was lost with the runner; one run only repeated the audit).

## Round 2 · K: m ≤ 117 (`MCyclesR2`, `MCycles117`)

`MCycles/R2/` proves `MCycles.R2.no_117_cycle_of_rises` (hypotheses: `hX` and the 21 rise bounds of
G, as `TwoRiseBound`/`ThreeRiseBound`), and `MCycles/NoRhin117.lean` discharges the 21 bounds with
`grid111_ok` and `grid3_114_ok`, giving `Collatz.no_117_cycle_barina_only` with `hX` only. The route
does not use the historical chain `no_111 … no_114` nor its data `M112`–`M114`. The kernel accepted
`Collatz.no_117_cycle_barina_only` in a clean CI build (runs 50284511895, 50378986642; audit in run
50422323266: axioms `[propext, Classical.choice, Quot.sound]`; about 40 CPU hours).

    lake build MCyclesR2 && lake env lean scripts/AuditR2.lean     # cheap: about 2.5 min on the Mathlib cache
    lake build MCycles117 && lake env lean scripts/Audit117.lean   # expensive: the grid certificates (J2141 …)

`MCyclesAll` imports `MCycles`, `MCycles114` and `MCycles117` (one clean build of everything). The
mathematical text, checks and costs are in `research/round2/K-lean/REPORT.md`.

## Regenerating the generated modules (Phase 5.44)

`lean/MCycles/M112/`, `M113/`, `M114/` are produced by `lean/scripts/gen_m.py` (a wrapper around Marshall's
generators `gen105/gen109/gen111`) followed by `lean/scripts/par_imports.py` (parallel-friendly imports).
`lean/scripts/regen.sh M [marshall_checkout]` runs both into a temporary directory and compares with the tree:

    git clone https://github.com/LeeMarshall1113/collatz-m-cycles /tmp/marshall
    git -C /tmp/marshall checkout 4c5dfafd793e408578ef41d1608aee876587e40d
    lean/scripts/regen.sh 114 /tmp/marshall      # prints "identical (2910 files)"; Python 3.12+, standard library only

Phase 5.44 result (see `docs/phase5.44-report.md`): for m = 112, 113 and 114 the regenerated files are
byte-identical to the files in the tree, with no hand edits. The J2141 certificates (genmods.py, see below) were
regenerated as well; the result is in the report.

### The `maxHeartbeats` rule (BLOCKED point 11, closed in Phase 5.44)

`set_option maxHeartbeats 2000000` is a resource limit of the elaborator (it adds no axiom). The generator writes
the line itself, on its own line directly after the first `set_option maxRecDepth 400000` line of the module, for
m ≥ 114 and for exactly these modules:

* every `Shapes`, `Certs*` and `Data` module of M114;
* `Walk157` (isDefEq timeout in Phase 5.43) and every `Walk n` with n ≥ 460 (the runs failed from there on).

`Walk 1..459` except 157 build with the default limit. The sets are those that were patched by hand in Phase 5.43
(2,451 files); the rule is in `gen_m.py` (`needs_heartbeats`) and is checked against the tree by
`results/phase5.44/verify.py`. The `Def` modules set `maxHeartbeats 0` as in Marshall's generator. For m = 112, 113 nothing is
added.

### The J2141 certificates

    python3 lean/scripts/genmods.py 2141 2159 50000000 0 380 OUTDIR     # MARSHALL=<checkout> as above; about 40 min, 1 core

(`N B BUDGET YPARTS CMODS OUTROOT`; YPARTS is ignored; BUDGET 50,000,000 reproduces the chunk step of 21 at the first
block, CMODS 380 gives the 380 `C*` modules of the tree.) Writes `OUTDIR/MCycles/J2141/`.

### `LEAN_NAT_MAX_SIZE` is needed

The packed certificates of the modules `MCycles/J1185`, `J1244` and `J1371` are numbers with
tens of millions of bits. The Lean kernel refuses to evaluate `Nat.pow` and some other `Nat`
operations on numerals above a size limit (default much smaller) with the error

    the kernel refused to evaluate `Nat.pow` ... increase the LEAN_NAT_MAX_SIZE environment variable

So every build must set

    export LEAN_NAT_MAX_SIZE=2147483648     # 2^31; needed by MCycles/J2141/C*, see below

(`lean/ci/stage.sh` and the workflows do this.) The value 268435456 was enough for m <= 113 (modules `J1371`); the point (2141, 2159) of m = 114 needs more: with 268435456 the modules `MCycles/J2141/C*` fail with the same error (run 48560362182), so the value was raised to 2147483648 for m = 114. This is a resource limit of the kernel
(a guard against runaway computation); it adds no axiom and does not change what is accepted as a
proof: the kernel still reduces the same terms, it is only allowed to handle larger numerals.
A reader who builds with the default value gets the error above in the J1371 modules. The
alternative, cutting the certificates into smaller numbers, would work without the variable but
makes the build slower (open decision in `BLOCKED.md`, point 6, kept for the owner). Summary of the values: m ≤ 113 needs at least 268435456 (2^28), the modules `J2141.C*` (m = 114) need 2147483648 (2^31).

## Audit

`lake env lean scripts/Audit.lean` prints `#print axioms` for the main theorems; the workflow
fails if `sorryAx`, `ofReduceBool` or `ofReduceNat` appear. The workflow also greps for `sorry`,
`axiom`, `native_decide`, `implemented_by`, `unsafe`, `skipKernelTC`, `run_cmd` and `addDecl`.
