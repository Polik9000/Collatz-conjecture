# K · Stav sestavení

Průběžně aktualizováno. Poslední zápis je nahoře.

## 2026-12-18 11:36 UTC

| Co | Stav |
|---|---|
| `MCyclesR2` (podmíněná věta `no_117_cycle_of_rises`, záporné kontroly) | **sestaveno lokálně**, axiomy `[propext, Classical.choice, Quot.sound]` |
| CI [50284511895](https://github.com/Polik9000/Collatz-conjecture/actions/runs/50284511895), `target=MCycles117`, čistá cache `r2k-clean-117` | `forbidden` prošlo, `build stage 1` běží od 11:20 UTC |
| CI `target=MCyclesAll` (úplné čisté sestavení včetně 114) | čeká na úspěch předchozího běhu (stejný prefix cache) |
| lokální sestavení drahé části (druhá reprodukce) | běží: Marshallova mřížka trojic, moduly `N522_*` > 25 min CPU každý |
| `Collatz.no_117_cycle_barina_only` | **zatím nepřijato jádrem** (čeká na sestavení certifikátů mřížky) |
