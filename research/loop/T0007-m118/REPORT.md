# T0007 — formální m ≤ 118 (jen za hX)

**Stav: HOTOVO (2026-12-23). Věta přijata jádrem v GitHub Actions, run 51276276504, job `final`, axiomy [propext, Classical.choice, Quot.sound].**

## Věta

`lean/MCycles/NoRhin118.lean`:

```lean
theorem Collatz.no_118_cycle_barina_only (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 119 ≤ numLocalMin x p
```

Česky: předpokládejme jen Bařinovo ověření, že každé n ≤ 2⁷¹ dojde k 1. Pak má každý netriviální
kladný cyklus zkrácené Collatzovy funkce T aspoň 119 lokálních minim. Jinými slovy, žádný m-cyklus
s m ≤ 118 neexistuje. Dosavadní formální mez byla m ≤ 117 (`Collatz.no_117_cycle_barina_only`, kolo 2 · K).

## Z čeho se skládá

`MCycles.R2.no_118_cycle_of_rises_H` (kolo 2 · K, `lean/MCycles/R2/Main118.lean`; řezy jako u m ≤ 117,
Marshallův strop s exponentem až 2048) má předpoklady `hX`, 21 řádků mřížky G a H₁ =
`ThreeRiseBound 3499 3539`. Všechny kromě `hX` jsou dosazené:

| předpoklad | odkud | typ důkazu |
|---|---|---|
| 13 dvojvzestupových řádků G (`G2_117`) | Marshallův `grid111_ok` (pinned `collatz`), `G2_117 ⊆ grid111` přes `decide +kernel` | jádro |
| 8 trojvzestupových řádků G (`G3_117`) | PESF certifikáty `MCycles/PESF/N{79B88,122B135,203B216,325B340,522B539,845B866,1371B1390,2141B2159}` | jádro (`pesf_final`, T0006) |
| H₁ = `ThreeRiseBound 3499 3539` | PESF `N3499B3519` (B₃(3499) = 3519, T0001) + monotonie 3519 ≤ 3539 | jádro |

Cesta k H₁ je **jediná**: PESF. Olean z běhu T0001 (Join3 J3499) se nepoužije. Trojvzestupové řádky
G jdou také přes PESF, takže Join3 mřížka J731–J2141 (~13 runner-h) není potřeba. Pět z osmi řádků G3
(79, 122, 203, 325, 522) je navíc nezávisle dokázáno Marshallovým `grid3_111_ok`. V hlavní větě se
ale nepoužije, slouží jen jako křížová kontrola PESF.

## Záporné kontroly (`lean/MCycles/R2/Neg118.lean`, jádro)

- `neg_119_H`: se stejnými řádky (G + H₁) řezy pro m = 119 **neprojdou**: `cuts117.all (cutOK 119 grid118H) = false`.
- `neg_119_H3519`: neprojdou ani s přesným B = 3519 místo 3539.
- `neg_118_without_H`: bez řádku H₁ (`grid118H.erase (3, 3499, 3539)`) neprojdou ani pro m = 118.

Věta tedy opravdu potřebuje H₁ a s těmito daty nedá víc než 118.

## Kontrola vygenerovaných souborů

Certifikáty PESF (377 souborů `.lean`) se v repozitáři neukládají. Generuje je
`research/loop/T0006-pes-formal/pesf.py` na runneru. Závěrečná úloha workflow je všechny projde
skriptem `research/loop/T0007-m118/check_generated.py`:

- tokenový whitelist: povolené jsou jen `import`, `namespace`, `def … : … :=`, `theorem … := by decide +kernel`, `#print axioms`, čísla a seznamy čísel a předem dané identifikátory;
- grep zakázaných konstrukcí: `sorry`, `native_decide`, `ofReduceBool`, `implemented_by`, `axiom`, `unsafe`, `extern`, `skipKernelTC`, `run_cmd`, `addDecl`, `attribute`, `set_option` a komentáře.

Výpis jde do logu. Test: podstrčené `run_cmd`, `attribute [implemented_by …]`,
`set_option debug.skipKernelTC true`, `sorry` i obyčejný komentář skript odmítne.

## Jak reprodukovat

Workflow `.github/workflows/t0007-m118.yml` se spouští pushem souboru `research/loop/T0007-m118/run.txt` na `research/loop`. Řádek `run_final=true|false` určuje, zda poběží závěrečná úloha. `workflow_dispatch` by vyžadoval výchozí větev.

| běh | commit | co | čas (runner, 4 jádra) |
|---|---|---|---|
| 51129787876 (`t0007-base.yml`) | 1d43c6a | báze `MCycles118Base`: Marshallova mřížka, R2, knihovna PESF; etapy 1–4 s cache | 2 h 12 min |
| 51142997310 | 07b4465 | certifikáty PESF: `pesfrows` (8 řádků G3) 18 min, `pesf3499` (H₁) 47 min; final vypnut | 47 min |
| **51276276504** | **ee28b94** | totéž s `run_final=true`; certifikáty z cache, **final** ✓ | 6 min |

Úlohy certifikátů v běhu 51276276504 našly cache se stejným klíčem: hash `pesf.py`, `build.sh`, `rows.sh`, `lean/MCycles/PESF/*.lean`, toolchainu a `lake-manifest.json`. Oleany proto převzaly z běhu 51142997310, kde je jádro zkontrolovalo. Stejně tak bázi z běhu 51129787876. To je běžný model důvěry v Lean (importovaný olean se znovu nekontroluje). Kontrola importovaných deklarací nezávislým checkerem (např. lean4checker) nebo čerstvé sestavení bez cache zatím **neproběhly**.

Lokálně, při dostatku paměti (Q-moduly 3499 až ~14,6 GB, na runneru max RSS 14,6 GB; v kontejneru s 13,7 GB neprojdou):
```bash
cd lean
lake build MCycles118Base          # Marshallova mřížka (~5 CPU-h), R2, knihovna PESF
for cfg in "79 88 12 10 5 6" … "3499 3519 23 10 5 12 32"; do …; done   # viz rows.sh
lake env lean -o .lake/build/lib/lean/MCycles/NoRhin118.olean MCycles/NoRhin118.lean
lake env lean scripts/Audit118.lean
```

## Axiomy

Výpis `scripts/Audit118.lean` v běhu 51276276504 (job `final`):

```
'Collatz.no_118_cycle_barina_only' depends on axioms: [propext, Classical.choice, Quot.sound]
'MCycles.R2.no_118_cycle_of_rises_H' depends on axioms: [propext, Classical.choice, Quot.sound]
'MCycles.R2.cuts118H_ok' depends on axioms: [propext, Classical.choice, Quot.sound]
'MCycles.R2.ceil118' depends on axioms: [propext, Classical.choice, Quot.sound]
'Collatz.M118.G2_117_sub_grid111' depends on axioms: [propext, Quot.sound]
'Collatz.M118.g2' / 'g3' / 'h1' depends on axioms: [propext, Classical.choice, Quot.sound]
'Collatz.grid111_ok' depends on axioms: [propext, Classical.choice, Quot.sound]
'MCycles.PESF.pesf_final' depends on axioms: [propext, Classical.choice, Quot.sound]
'PESF.N3499B3519.threeRiseBound_3499_3519' depends on axioms: [propext, Classical.choice, Quot.sound]
'MCycles.R2.neg_118_G_only' / 'neg_119_H' / 'neg_119_H3519' / 'neg_118_without_H' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Kontroly v téže úloze:
- whitelist všech 377 vygenerovaných souborů (`checked 377 generated files: OK`);
- grep zakázaných konstrukcí v `lean/` i v pinned závislosti `collatz` (`clean`);
- `sorryAx` v auditu nenalezen.
- `NoRhin118.lean` se zkompiloval za 9,7 s a 7,6 GB.

## Cena

- Báze ~2,2 runner-h (wall, 4 jádra, ~4,8 CPU-h historicky měřeno). Jde hlavně o Marshallovu mřížku `MCycleTwoRise103` a spol., kterou potřebuje i m ≤ 117.
- Certifikáty PESF: 1 384 CPU s (8 řádků G3) + 2 800 CPU s (H₁ = 3499) ≈ 1,2 CPU-h.
- Závěr: 4 min.
- Srovnání: H₁ přes Join3 (T0001) stál 45,6 runner-h a mřížka J731–J2141 pro m ≤ 117 ~13 runner-h. PESF obojí nahrazuje za ~1,2 CPU-h.
