# K · Rozpočet před drahým sestavením

Zapsáno **před** spuštěním CI (18. 12. 2026, ~11:20 UTC). Čísla v části „Odhad" jsou odhady, ne měření.

## Co je už ověřeno levně (měřeno lokálně, 4 jádra, 15 GB RAM)

| Krok | Výsledek | Čas |
|---|---|---|
| Lean 4.35.0-rc3 přes elan, Mathlib cache (8943 souborů) podle beze změny ponechaného `lake-manifest.json` | funguje (dřívější poznámka „elan je blokován" už neplatí) | ~1 min |
| Lehký uzávěr: 39 Marshallových modulů + `Gelfond100` | sestaveno | 1 min 40 s |
| `MCyclesR2` (47 modulů vč. lehkých): oblouky, rekurze, řezy, `no_117_cycle_of_rises`, záporné kontroly | sestaveno, axiomy `[propext, Classical.choice, Quot.sound]` | 52 s nad cache |
| Jaderné kontroly: 5 řezů, `ceilOK m 10^26` pro m = 1…117, pokrytí | `decide +kernel` | ~5 s |
| Záporné kontroly (`Neg117.lean`) | jádrem dokázáno `= false` | ~45 s |

Napojení: typ `no_117_cycle_of_rises` obsahuje jen `hX`, `TwoRiseBound` pro 13 dvojic a `ThreeRiseBound` pro 8 dvojic. Typy `grid111_ok : ∀ e ∈ grid111, TwoRiseBound e.1 e.2` a `grid3_114_ok : ∀ e ∈ grid3_114, ThreeRiseBound e.1 e.2` jsou přečteny ze zdrojů M a Marshalla. Všech 21 dvojic leží v těchto seznamech se stejnými N, B (kontrola skriptem nad zdroji). V Leanu to rozhoduje `decide +kernel` v `NoRhin117.lean`; tento poslední modul nelze sestavit bez drahých závislostí.

## Odhad drahé části

`MCycles117` má v importním uzávěru 1253 modulů (114,5 MB zdrojů). Je to podmnožina historického `MCycles114` (8576 modulů, 248,9 MB) plus 10 nových modulů. Nepotřebuje M112–M114 ani Marshallovy `MCycle103`–`MCycle111`.

| Část | Zdroj čísla | CPU h |
|---|---|---|
| `J2141` (380 modulů `C*` po ~300 s) | 5.43/5.44 zprávy | ~32 |
| `J731`, `J767`, `J845`, `J1185`, `J1244`, `J1371` | 5.42, tab. „Module times by part" | 6,6 |
| Marshallova mřížka trojic (79…522, 59 modulů) | lokální měření probíhá; moduly N522 > 12 min CPU | ~5 (odhad) |
| Marshallova mřížka dvojic (`grid111`, 324 modulů) | neměřeno | 1–5 (odhad) |
| Lehká část + R2 | měřeno | < 0,1 |
| **Celkem** | | **~45 (rozpětí 40–55)** |

Na runneru se 4 jádry a využitím ~69 % (5.44) to dává 16–20 h stěny, tedy 6–7 etap po 170 min, **asi 17–21 runner-hodin**. Špička paměti 5.44 byla 12 GB se swapem 16 GB, `stage.sh` swap přidává.

Úplné čisté sestavení včetně historické věty 114 (`MCyclesAll`), navazující na stejnou cache: zbytek 114 je ~75,6 − 45 ≈ 30 CPU h, tedy dalších ~11–13 runner-hodin. **Obojí dohromady ~28–34 runner-hodin**, pod limitem 40 z předchozích fází.

Repozitář je veřejný (`visibility: public`), takže standardní runnery GitHub Actions minuty neúčtují. Omezením je čas.

## Rozhodnutí

1. Spustit `lean-m-cycles.yml` s `target=MCycles117` a novým prefixem cache (čisté sestavení).
2. Po úspěchu spustit `target=MCyclesAll` se **stejným** prefixem. Je to test úplného čistého sestavení včetně historické věty 114.
3. Kdyby selhal jen závěrečný modul (`NoRhin117`), opravit ho a spustit znovu se stejným prefixem. Drahé moduly zůstanou v cache.
4. Souběžně lokální sestavení stejného cíle jako druhá reprodukce, pokud kontejner vydrží.

## Měření po spuštění (doplněno 14:30 UTC)

* CI etapa 1: 34 333 s CPU za 170 min stěny (využití 4 jader ~84 %), špička RSS 10,6 GB.
* Marshallova mřížka trojic je dražší, než jsem odhadl. Moduly N203, N325_*, N498_* trvají na CI 1328–2306 s, lokálně N522_* 1936–2427 s. Samotných 22 modulů N498/N522 tedy dává ~13 CPU h místo odhadovaných ~5. Mřížka dvojic obsahuje `MCycleTwoRise103` s 9068 s.
* Upravený odhad `MCycles117`: ~50–60 CPU h, tedy 6–7 etap a ~19–24 runner-hodin. Spolu s `MCyclesAll` stále pod ~40 runner-hodinami.
