# Provenience oponentury k 18. 12. 2026

Každý vstup beru ze zmrazeného commitu. Označení A, B, C a D sledují pořadí adresářů, nikoli čísla PR.

| Značka | Větev | SHA | Zdroj |
|---|---|---|---|
| M | main | `3a95b0bc17deb45e6588c5090c756ea249f16805` | [5.47](https://github.com/Polik9000/Collatz-conjecture/tree/3a95b0bc17deb45e6588c5090c756ea249f16805) |
| A | astra/research-audit | `8bc78db5a7c8fd97c0fdb083c0a48c6ca99e0ddc` | [#55](https://github.com/Polik9000/Collatz-conjecture/pull/55) · [9 souborů](https://github.com/Polik9000/Collatz-conjecture/tree/8bc78db5a7c8fd97c0fdb083c0a48c6ca99e0ddc/research/astra-review/01-audit) |
| B | astra/research-continuation | `14e1d9ef31a07bca58053071023b9fa5926fb99a` | [#56](https://github.com/Polik9000/Collatz-conjecture/pull/56) · [33 souborů](https://github.com/Polik9000/Collatz-conjecture/tree/14e1d9ef31a07bca58053071023b9fa5926fb99a/research/astra-review/02-continuation) |
| C | astra/research-alternatives | `a10bc884d7d59b132990e15f12fbc605c3e20e1c` | [#53](https://github.com/Polik9000/Collatz-conjecture/pull/53) · [13 souborů](https://github.com/Polik9000/Collatz-conjecture/tree/a10bc884d7d59b132990e15f12fbc605c3e20e1c/research/astra-review/03-alternatives) |
| D | astra/research-literature | `b83b6fcdb2755c768a96d250d1077d2b7e6c7b19` | [#54](https://github.com/Polik9000/Collatz-conjecture/pull/54) · [9 souborů](https://github.com/Polik9000/Collatz-conjecture/tree/b83b6fcdb2755c768a96d250d1077d2b7e6c7b19/research/astra-review/04-literature) |

Všechny čtyři PR byly při čtení otevřené a uváděly M jako základ. Přes GitHub jsem načetl seznamy změn a všech 64 souborů při konkrétních SHA. U každého staženého souboru jsem přepočítal Git blob SHA-1 z délky a obsahu. Z M jsem načetl strom a vybrané závislosti. Pracovní kopie pro testy skládá čtyři disjunktní adresáře nad M. Větev `astra/research-peer-review` vychází přímo z M. Do ní patří pouze soubory v `research/astra-review/05-peer-review/`. Samotné začlenění větve by tedy nesloučilo žádný z recenzovaných PR.

Pořadí zdrojů pro verdikt je přesná definice, důkaz, výpočet a teprve poté shrnutí. Shoda dvou odvození se společným vstupem není nezávislé ověření tohoto vstupu.
