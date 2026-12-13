# lean/ — machine-checked "no Collatz m-cycle" for m ≤ 113 (Phases 5.42, 5.43)

Lean 4 project `mcycles`. It depends on Lee Marshall's repository `collatz-m-cycles`
(Apache-2.0, pinned commit in `lakefile.toml`) and on Mathlib. See `NOTICE` for what is taken over
and what is new, and `docs/phase5.43-report.md` for the theorems and the cost of the build.

## Building

Do not run a plain `lake build` on a laptop: the full build takes about 17 hours of wall time and
52 CPU hours (4 cores, up to about 16 GB of RAM). It is run in GitHub Actions by
`.github/workflows/lean-m-cycles.yml` (chained stages of 170 minutes, build cache in between).

### `LEAN_NAT_MAX_SIZE` is needed

The packed certificates of the modules `MCycles/J1185`, `J1244` and `J1371` are numbers with
tens of millions of bits. The Lean kernel refuses to evaluate `Nat.pow` and some other `Nat`
operations on numerals above a size limit (default much smaller) with the error

    the kernel refused to evaluate `Nat.pow` ... increase the LEAN_NAT_MAX_SIZE environment variable

So every build must set

    export LEAN_NAT_MAX_SIZE=2147483648

(`lean/ci/stage.sh` and the workflows do this). The value 268435456 was enough for m <= 113 (modules `J1371`); the point (2141, 2159) of m = 114 needs more: with 268435456 the modules `MCycles/J2141/C*` fail with the same error (run 48560362182), so the value was raised to 2147483648 for m = 114. This is a resource limit of the kernel
(a guard against runaway computation); it adds no axiom and does not change what is accepted as a
proof: the kernel still reduces the same terms, it is only allowed to handle larger numerals.
A reader who builds with the default value gets the error above in the J1371 modules. The
alternative, cutting the certificates into smaller numbers, would work without the variable but
makes the build slower (open decision in `BLOCKED.md`, point 6, kept for the owner).

## Audit

`lake env lean scripts/Audit.lean` prints `#print axioms` for the main theorems; the workflow
fails if `sorryAx`, `ofReduceBool` or `ofReduceNat` appear. The workflow also greps for `sorry`,
`axiom`, `native_decide`, `implemented_by`, `unsafe`, `skipKernelTC`, `run_cmd` and `addDecl`.
