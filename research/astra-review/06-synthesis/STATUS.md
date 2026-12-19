# Stav syntézy k 18. 12. 2026

**Dokončeno pro samostatnou oponenturu.** Větev `astra/research-synthesis`, základ `3a95b0bc17deb45e6588c5090c756ea249f16805`. Před závěrečným uložením znovu ověřena stejná main i všech pět původních otevřených PR na SHA z [pramenů](SOURCES.md). Žádný nebyl změněn ani sloučen. Historie tohoto souboru zachycuje postup v době jednotlivých kontrol.

[Zpráva](REPORT.md) · [Rozhodnutí](DECISION.md) · [Mapa tvrzení](CLAIM-MAP.md) · [Směry](DIRECTIONS.md) · [Důkazy a testy](NEW-RESULTS.md) · [Další práce](ROADMAP.md)

## Uložené mezikroky

| Commit | Obsah |
|---|---|
| [59fafcd53](https://github.com/Polik9000/Collatz-conjecture/commit/59fafcd53892f09b3b3e70f5bc7e7120476ed928) | Základ a 91 vstupních souborů |
| [a6c248171](https://github.com/Polik9000/Collatz-conjecture/commit/a6c2481719a1deb170a31e70c2dc9db24ebf79aa) | Výšky a rotace |
| [4436cd13b](https://github.com/Polik9000/Collatz-conjecture/commit/4436cd13b33abba412152203b035e2a7442c3bfb) | Setkání, prvočísla a přežívání |
| [4e1db3dc6](https://github.com/Polik9000/Collatz-conjecture/commit/4e1db3dc691652d5a0830155300c21da8613e77a) | Nezávislá kontrola E a přehrání 22 řádků |
| [66fc1be44](https://github.com/Polik9000/Collatz-conjecture/commit/66fc1be44a9a7c9946139a7a5b95837b9ab54178) | R4, M4, exaktní testy |
| [f4b26d016](https://github.com/Polik9000/Collatz-conjecture/commit/f4b26d01663b07e8b0d1300859fa0c939275557b) | H3, S2, konečné kontroly a verze příloh X pro zadání |
| [0e203ddd7](https://github.com/Polik9000/Collatz-conjecture/commit/0e203ddd7d5ba12df31d611393a17b8ab493ab45) | Mapa tvrzení, prameny a reprodukce |
| [06827d88c](https://github.com/Polik9000/Collatz-conjecture/commit/06827d88c23e599e358ef156d1f25da36d83db5f) | Třicet rozhodnutí a sedm plánů |
| [6d14f06ca](https://github.com/Polik9000/Collatz-conjecture/commit/6d14f06caeb88dc9bccf17a287fbb1d4edccfd74) | Osm samostatných zadání |

## Rozsah kontrol

- V manifestu 91 různých vstupů a kontrola jejich SHA-256. Mapa má 68 původních ID. Směry 01–30 jsou zahrnuty právě jednou s 11 CONTINUE, 5 PIVOT, 10 PAUSE a 4 STOP.
- Obě krátké kontroly Pythonu prošly s bajtově shodnými textovými výstupy. Dlouhé přehrání použilo původní zdroje B a E. Výsledek, vlastní aritmetika a přesné hranice nezávislosti jsou v [E-CHECK.md](E-CHECK.md). Obal pro klon prošel kontrolou syntaxe.
- Zkontrolovány cíle místních odkazů a odkazy na soubory v konkrétních verzích tohoto projektu. U odborných odkazů jsou důležité konkrétní formulace uvedené v [SOURCES.md](SOURCES.md).
- Nebyl proveden nový build Lean ani ověření všech externích rukopisů. Není prokázána světová priorita. Přílohy H, R, M, P, S a K čekají na další nezávislou matematickou oponenturu.

## Kde navázat

Začít [zadáním Q](prompts/00-review.md) nad přiloženými důkazy. Současně lze rozpracovat H, V a levný první krok K podle [plánu](ROADMAP.md). Není třeba znovu sbírat vstupy ani spouštět všechny historické výpočty. Další kontrola má být cílená na přesně pojmenovanou možnou chybu nebo novou větu. O případném sloučení rozhodnout až po oponentuře.
