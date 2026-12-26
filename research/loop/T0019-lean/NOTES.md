# T0019 — Lean: žádný cyklus 3x+1 se slovem exponentů a^p b^q (a ≠ b)

## Výsledek (JÁDRO LEANU)
`lean/Cycles/TwoRuns.lean`:

- `Cycles.TwoRuns.no_two_run_cycle`: žádná posloupnost kladných celých y₀, …, y_{p+q} = y₀ nesplňuje 3y_i + 1 = 2^a y_{i+1} pro i < p a 3y_i + 1 = 2^b y_{i+1} pro p ≤ i < p+q, pokud a ≠ b a a, b, p, q ≥ 1. Lichost y_i se nepředpokládá.
- `no_two_run_syr_cycle`: totéž pro Marshallovu Syracusovu mapu `Collatz.syr`. Závěr a = b.
- `no_two_run_syr_cycle_odd`: totéž pro liché x, bez předpokladu a, b ≥ 1. Ten se odvodí z lichosti `syr n` (lemma `syr_odd`).

`#print axioms` u všech tří vět dává jen `[propext, Classical.choice, Quot.sound]`. **Žádná Rhinova ani jiná pojmenovaná hypotéza, žádné sorry, native_decide ani nové axiomy.** Grep na sorry, native_decide, skipKernelTC, run_cmd, addDecl, axiom, extern, implemented_by a unsafe v `lean/Cycles` je čistý.

## Důkaz (nový, jednodušší než Věta A z T0015)
1. **Běh písmene a** (`run_identity`, `run_dvd`). E_i = A·y_i − 1, kde A = 2^a − 3, splňuje 2^a E_{i+1} = 3E_i. Proto 2^{ap}E_p = 3^p E₀, a z nesoudělnosti E₀ = 2^{ap}s a E_p = 3^p s pro celé s. Pro písmeno b (B = 2^b − 3) analogicky vyjde B·y_p − 1 = 2^{bq}t a B·y₀ − 1 = 3^q t.
2. **Eliminace** (`elim`, `linear_combination`). Pro N = 2^{ap+bq} − 3^{p+q} platí:

   A·N·t = (A − B)(3^p − 2^{ap}),  B·N·s = (A − B)(2^{bq} − 3^q).
3. **Znaménka** (`core`). Ze symetrie (a, p, y₀, s) ↔ (b, q, y_p, t) lze předpokládat a > b, tedy a ≥ 2. Pak s ≥ 1 (plyne z y₀ ≥ 1 a z 2^{bq} ≠ 3^q), N > 0, t ≤ −1. Odtud
   - (T) A·N ≤ (2^a − 2^b)(2^{ap} − 3^p),
   - (S) |B|·N ≤ (2^a − 2^b)|2^{bq} − 3^q|.
4. **b ≥ 2** (`big_b`). Platí 2N ≥ 2^{ap+bq}. Pro p = 1 dává (T) N < 2^a, a to je spor. Pro p ≥ 2 vynásobením (T)·(S) dostaneme a(p−1) + b(q+1) < 6, ale levá strana je ≥ 7.
5. **b = 1** (`b_one`). Z (T) a (S) plyne N < 3^{p+q} a dále **N²·2^{p+q} < 32·9^{p+q}**. Důkaz je čistě celočíselný:
   - (S) umocníme na p,
   - použijeme 8M < N·2^p a N·2^q < 4M,
   - dojdeme ke 8^p 3^{p(p−1)} < 2^{p²+p}, což je nepravda.
6. **Λ** = (ap+q) ln 2 − (p+q) ln 3 = ln(1 + N/3^u) ∈ (0, N/3^u]. Z kroku 5 tedy **Λ²·2^u < 32**.
7. **`lam_big`: Λ²·2^u ≥ 32 pro u ≥ 12 a Λ > 0.**
   - 12 ≤ u < 10^36: pět Fareyho dvojic na Sternově–Brocotově cestě log₂3. Generuje je `gen_segs.py`, výsledek je v `segs.txt`. Používá se Eliahouovo Fareyho lemma (`farey_den_bound_div`) a Marshallova 80místná uzávěra log₂3. Pro u ∈ [L, b+d) a n/u > log₂3 plyne n/u ≥ c/d, takže Λ ≥ 0,6931471803·L·(c/d − δ⁺). Kontrolu (…)²·2^{min(L,1024)} ≥ 32 provede jádro (`decide +kernel`).
   - u ≥ 10^36: Marshallova bezpodmínečná `EffMeasure`, tj. `effMeasure_of_100 Gelfond.effMeasure100`, dává Λ > e^{−u/2^80}. Pak Λ²·2^u ≥ e^{u ln 2 − 2u/2^80} ≥ 32.
8. **u < 12** (`small_check`, `decide +kernel`). Pro 2 ≤ a < 15 (z N < 3·3^u plyne a ≤ q+3) jádro ověří, že A·N ∤ (A+1)(2^{ap} − 3^p). Samotná dělitelnost (S) by nestačila: přežijí (a,p,q) = (3,1,2) a (4,1,4), viz `explore.py`.

**Kvalitativní poznámka.** Pro slova a^p b^q stačí míra iracionality tvaru Λ ≫ 2^{−u/2}, tedy *exponenciálně slabá* mez. Pod 10^36 ji dá pět řetězových zlomků, nad 10^36 Marshallův formalizovaný Gelfond (e^{−u/2^80}). Polynomiální Rhinova/Bakerova mez z T0015 (u ≤ 389) není potřeba.

## Test 3x+d (povinný)
Pro 3x+d s d > 1 kladné cykly se dvěma běhy existují. V `cyc1001.txt` (T0018) jich je 420 s d > 0 a x > 0, např.:
- U_5: 19 → 31 → 49 → 19, slovo 1,1,3;
- U_7: 5 → 11 → 5, slovo 1,3.

Viz `threexd_tworuns.txt`. Pro obecné d dostanou identity z kroku 2 faktor d: A·N·t = d(A−B)(R−P). Mez z kroku 5 je pak N²2^u < 32d²M², tedy Λ²2^u < 32d². Hodnota d = 1 se proto používá právě:
- v konstantě 32 (krok 7 ji porovnává s 32, ne s 32d²);
- v konečné kontrole u < 12.

Pro d = 5 by Fareyho řetěz musel začínat výš a výčet by našel cyklus 19, 31, 49. Test prošel: důkaz nedokazuje nic pro 3x+d s d > 1.

## Co je převzato (důvěryhodnost)
- Marshallova knihovna (LeeMarshall1113/collatz-m-cycles, commit 4c5dfaf, Apache-2.0):
  - `Collatz.syr`, `stripTwos`;
  - `FSeg`, `farey_den_bound_div`, `lambda_eq`, `log_two_gt_q`, `logb_two_three_bounds80`;
  - `effMeasure_of_100`, `midRange`;
  - Gelfondův důkaz `effMeasure100` (kopie v `lean/MCycles/Gelfond100.lean`, vysvětlení v NoRhinEff.lean).
- Vše je kontrolované jádrem, axiomy standardní (vypsáno výše).
- Nové soubory: `lean/Cycles/TwoRunsCore.lean`, `TwoRunsSize.lean`, `TwoRunsLam.lean`, `TwoRuns.lean`, `TwoRunsAudit.lean` (731 řádků) a nová `lean_lib Cycles` v `lean/lakefile.toml`.

## Reprodukce
```
cd lean
lake exe cache get
lake build Cycles                      # nad hotovým Mathlibem a Marshallem: TwoRunsCore 7 s, Lam 10 s, Size 52 s, TwoRuns 15 s
lake env lean Cycles/TwoRunsAudit.lean # #check a #print axioms
python3 ../research/loop/T0019-lean/gen_segs.py .lake/packages/collatz/Collatz/LogTwoThreeBounds80.lean segs.txt   # segmenty, L0 = 12
python3 ../research/loop/T0019-lean/explore.py                                                                        # hrubá síla, max N²2^u/9^u = 0,274
```
GitHub Actions: `.github/workflows/t0019-tworuns.yml` se spouští pushem `research/loop/T0019-lean/run.txt`.

Lokálně (kontejner, 4 jádra, Lean 4.35.0-rc3, Mathlib v4.35.0-rc3): `lake build Cycles` doběhl úspěšně (9000 jobů).
