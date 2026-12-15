"""Phase 5.44, part D: a HEURISTIC cost estimate (nothing is built) for extending the Lean result from
m <= 114 to m = 115, ..., 121 with the present method.  Pure Python (standard library only).

Inputs (all hard-coded, with their source):
 * three-rise points that the Lean results needed:  m = 111: N = 522 (Marshall's own point, B3 = 539),
   m = 112: 845 (B3 866), m = 113: 1371 (B3 1390), m = 114: 2141 (B3 2159)  [lean/MCycles/Grid3_*Def.lean]
 * Marshall's three-rise grid (computed, NOT kernel-checked): points N = ..., 2228, ..., 38243
   (`computed/target7_threerise/grid3_p0/p1.json`, `computed/target7b_push/b3_new_g*.json` at commit 4c5dfaf;
   copied below as GRID, with B3(N)).
 * Marshall's survivor counts per m (`computed/target7b_push/final_runs.out`, commit 4c5dfaf).
 * Our measured costs: Join3 generation at N = 1371: 9,297 CPU s (Phase 5.42 report); the Lean check of
   J2141: 380 modules of about 300 s each (Phase 5.43 report); m = 114: 14,785 listed shapes.
Model (every line is an assumption, the result is an order of magnitude):
 1. N(m): the needed point grows geometrically.  g = (2141/522)^(1/3) from the observed needs for
    m = 111..114; N(m) = 2141 * g^(m-114), rounded up to the next point of Marshall's grid, and never above 38243
    (his claim that m = 121 is closed by points up to 38243).
 2. Cost of one point: generation 9297 s * (N/1371)^4 (Join3 grows like N^4), Lean check 2.06 times the generation
    (31.7 CPU h against 15.4 CPU h at N = 2141).
 3. Number of new points per m: 1 (as for m = 114) in the low case, and 1.7 times that cost in the high case (about
    three points N, N/1.2, N/1.44, as for m = 113).
 4. Walk and certificates: proportional to the number of listed shapes (m = 114: 14,785 listed for 13,309 survivors,
    ratio 1.111) at 83 CPU h per 14,785 shapes (the Phase 5.43 estimate, 52 CPU h for 9,290 shapes scaled).
This is a heuristic (category "heuristic"): none of it was run.

Note added in Phase 5.46 (documentation only; no number of this file was changed, the output is identical):
 * The baseline 9,297 s called "Join3 generation at N = 1371" above is not a generation time.  In the Phase 5.42
   report (section 2, table "Module times by part") it is the sum of the 100 `J1371` Lean module times printed by
   `lake`, i.e. the elaboration + kernel check of the J1371 certificates.  The untrusted Python generator
   (`genjoin.py`) is a separate, much smaller cost that this model does not contain.
 * Hence "Lean check = 2.06 x generation" (LEAN_OVER_GEN) is the ratio of two Lean module times: the rough J2141
   figure (380 modules x about 300 s, Phase 5.43) over the N^4 prediction from the J1371 module time.  The column
   "Join3 CPU h" (`gen` in `point_cpu_h`) is therefore already a kernel-time prediction, and the totals add kernel time
   (1 + 2.06) times the N^4 prediction.  Read as kernel time alone, the J2141-calibrated figure is the "Lean check"
   column (2.06 x N^4 prediction); the "Join3 CPU h" column then double-counts unless a real generation cost of that
   size exists.  This was found in the Phase 5.45 review (docs/phase5.45-report.md section 5.2) and is recorded in the
   Phase 5.46 report; the estimates were not recomputed, because no new measurement of either cost was made.
"""
import math

KNOWN_NEED = {111: 522, 112: 845, 113: 1371, 114: 2141}
GRID = [1371, 1439, 1510, 1585, 1664, 1747, 1834, 1925, 2021, 2122, 2228, 2339, 2455, 2577, 2705, 2840, 2982, 3131,
        3287, 3300, 3499, 3709, 3932, 4168, 4419, 4685, 4967, 5266, 5582, 5917, 6273, 6650, 7050, 7474, 7923, 8399,
        8903, 9438, 10005, 10606, 11243, 11918, 12634, 13393, 14197, 15049, 15952, 16910, 17925, 19001, 20142,
        21351, 22633, 23991, 25431, 26957, 28575, 30290, 32108, 34035, 36078, 38243]
SURVIVORS = {114: 13309, 116: 33420, 117: 52953, 118: 83904, 119: 132992, 120: 210737, 121: 334036}
SURVIVORS[115] = round(math.sqrt(SURVIVORS[114] * SURVIVORS[116]))      # not in Marshall's log: interpolated
LISTED_PER_SURVIVOR = 14785 / 13309
CPU_H_PER_SHAPE = 83 / 14785
JOIN_S_1371 = 9297.0          # Lean module time of J1371 (kernel check), not generation: see the note above
LEAN_OVER_GEN = (380 * 300 / 3600) / (JOIN_S_1371 * (2141 / 1371) ** 4 / 3600)    # about 2.06
HIGH_FACTOR = 1 + 1.2 ** -4 + 1.44 ** -4


def growth():
    return (KNOWN_NEED[114] / KNOWN_NEED[111]) ** (1 / 3)


def need_point(m):
    raw = KNOWN_NEED[114] * growth() ** (m - 114)
    for n in GRID:
        if n >= raw:
            return raw, n
    return raw, GRID[-1]


def point_cpu_h(n):
    gen = JOIN_S_1371 * (n / 1371) ** 4 / 3600
    return gen, gen * LEAN_OVER_GEN


def table():
    rows = []
    for m in range(115, 122):
        raw, n = need_point(m)
        gen, lean = point_cpu_h(n)
        shapes = round(SURVIVORS[m] * LISTED_PER_SURVIVOR)
        wc = shapes * CPU_H_PER_SHAPE
        low = gen + lean + wc
        high = (gen + lean) * HIGH_FACTOR + wc
        rows.append(dict(m=m, N_raw=raw, N=n, gen_h=gen, lean_h=lean, shapes=shapes, walk_cert_h=wc,
                         low_h=low, high_h=high))
    return rows


def sci(x):
    """three significant digits, LaTeX"""
    if x < 1000:
        return f"{x:.3g}"
    e = int(math.floor(math.log10(x)))
    return f"{x / 10 ** e:.2f}\\cdot 10^{{{e}}}"


def latex_rows():
    out = []
    for r in table():
        out.append(f"{r['m']} & {r['N']} & ${sci(r['gen_h'] + r['lean_h'])}$ & {r['shapes']:,} & ${sci(r['walk_cert_h'])}$ & "
                   f"${sci(r['low_h'])}$ & ${sci(r['high_h'])}$ \\\\".replace(",", "{,}"))
    return "\n".join(out)


if __name__ == "__main__":
    print(latex_rows())
    print(f"g = {growth():.4f}, Lean/generation = {LEAN_OVER_GEN:.2f}, high factor = {HIGH_FACTOR:.2f}")
    print("| m | N (raw) | N (grid) | Join3 CPU h | Lean check CPU h | shapes | walk+certs CPU h | total low | total high |")
    print("|---|---|---|---|---|---|---|---|---|")
    for r in table():
        print(f"| {r['m']} | {r['N_raw']:.0f} | {r['N']} | {r['gen_h']:.3g} | {r['lean_h']:.3g} | {r['shapes']} | "
              f"{r['walk_cert_h']:.3g} | {r['low_h']:.3g} | {r['high_h']:.3g} |")
