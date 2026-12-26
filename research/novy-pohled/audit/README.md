# Čistá kontrola důkazu „cyklus má aspoň 119 lokálních minim“

Výsledek: **kontrola prošla celá.** Všech 744 modulů, ze kterých se skládá důkaz
`Collatz.no_118_cycle_barina_only`, prošlo nezávislou kontrolou jádra (`leanchecker`).

Co věta říká: netriviální cyklus Collatzova zobrazení má aspoň 119 přechodů z klesání do růstu
(lokálních minim). Předpoklad: Barinovo počítačové ověření, že všechna čísla do 2^71 dojdou do 1
(hypotéza `hX`). Nic jiného věta nepředpokládá.

## Tři běhy

| Běh | Větev | Co dělal | Výsledek |
|---|---|---|---|
| [51751795601](https://github.com/Polik9000/Collatz-conjecture/actions/runs/51751795601) (T0053, běh 1) | `claude/project-thread-9jkp73` | čistý build `MCycles118Base` (9 325 modulů, 8 009 s), certifikáty PESF vygenerované znovu, `NoRhin118` 15,6 s, `#print axioms` | zelený; axiomy jen `propext`, `Classical.choice`, `Quot.sound`. Jenže `leanchecker` tu zkontroloval jen fasádu (10 s), ne závislosti. |
| [51770848421](https://github.com/Polik9000/Collatz-conjecture/actions/runs/51770848421) (T0053, běh 2) | `claude/project-thread-9jkp73` | `leanchecker` zvlášť pro každý z 744 modulů, limit 120 minut na modul | 743 modulů prošlo. `Collatz.MCycleTwoRise103` (z Marshallova balíčku) nestihl limit: log končí jen „FAILED“, časy souborů ukazují 120 minut. Jde o vypršení času, ne o zamítnutí jádrem. |
| [51917516764](https://github.com/Polik9000/Collatz-conjecture/actions/runs/51917516764) (T0054) | `claude/wonderful-edison-ub1bi3` | jen modul `Collatz.MCycleTwoRise103`: build (limit 330 min) a `leanchecker` v samostatné úloze (limit 340 min) | zelený: build 8 780 s, `leanchecker` exit kód 0 za 6 737 s. |

První pokus T0054 ([51840710996](https://github.com/Polik9000/Collatz-conjecture/actions/runs/51840710996))
spadl po 2 minutách na chybě v našem vlastním filtru zakázaných příkazů: slovo `native_decide`
stálo v komentáři souboru `Collatz/Checker.lean` (věta „`native_decide` is used anywhere.“).
Filtr jsem nahradil vzorem z T0053, který povoluje zmínky v obrácených apostrofech. Druhý pokus prošel.

## Co přesně je zkontrolováno

* Workflow: [`.github/workflows/t0054-tworise103-leanchecker.yml`](../../../.github/workflows/t0054-tworise103-leanchecker.yml),
  spouštěč `research/novy-pohled/audit/run.txt` (`run=2`).
* Připnuté revize jsou stejné jako v T0053 (soubor `lean/lake-manifest.json` je na obou větvích
  stejný): Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, balíček `collatz`
  (L. Marshall) `4c5dfafd793e408578ef41d1608aee876587e40d`. Workflow revizi balíčku ověřuje.
* SHA-256 souboru `Collatz/MCycleTwoRise103.lean` v běhu T0054:
  `bbd40e075cd1c4efd7c66ee3fe7f05ed92227d19ed80acd45b33f014c2356726`.
* Před buildem workflow prohledá balíček `collatz` na `sorry`, `native_decide`, `ofReduceBool`,
  `implemented_by`, `axiom`, `unsafe`, `skipKernelTC`, `run_cmd`, `addDecl`. Nic nenašel.
* `leanchecker` znovu přehraje v jádře deklarace jmenovaného modulu. Proto byl potřeba běh 2
  (každý modul zvlášť) a T0054 doplnil jediný chybějící modul.

## Výhrady

* Kontrola je rozdělená do dvou běhů na dvou větvích. Oba používají stejné připnuté revize, ale
  nejde o jeden souvislý běh.
* `leanchecker` kontroluje, že jádro přijme deklarace. Neříká nic o tom, zda formulace věty
  odpovídá tomu, co chceme. To je otázka čtení zdrojového kódu (viz audit T0053 na větvi
  `claude/project-thread-9jkp73`, `research/loop/T0053-audit118/README.md`).
* Věta stále závisí na hypotéze `hX` (Barina do 2^71), kterou Lean neověřuje.
