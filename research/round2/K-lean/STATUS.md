# K · Stav sestavení

Průběžně aktualizováno. Poslední zápis je nahoře.

## 2026-12-19 18:15 UTC

| Co | Stav |
|---|---|
| CI [50431590127](https://github.com/Polik9000/Collatz-conjecture/actions/runs/50431590127) (`MCyclesAll`, commit `83344ba`) | **prošel celý**: etapy 6–20 `already up to date`, audit (18:00–18:05) **prošel** |
| audit | `Audit.lean` (m ≤ 113, `lake build MCycles`: 14122 úloh), `Audit114.lean`, `Audit117.lean`: všechny hlavní věty `[propext, Classical.choice, Quot.sound]`, mj. `no_111_cycle_2_71`, `no_112_cycle_2_71`, `no_113_cycle_barina_only`, `Gelfond.effMeasure100`, `no_114_cycle_barina_only`, `no_117_cycle_barina_only`. `G2_117_sub_grid111`, `G3_117_sub_grid3_114`: `[propext, Quot.sound]`. Žádný `sorryAx`, kontroly zakázaných konstrukcí prošly |
| úplné čisté sestavení | **hotovo**: historická věta 114 i nová věta 117 přijaty jádrem v jednom řetězci sestavení od prázdné cache |
| náklady | `MCyclesAll` (zbytek 114): 133 554 s ≈ 37,1 CPU h, 15,6 runner-hodin (odhad ~30 CPU h, 11–13 h). Celkem s `MCycles117`: ~276 500 s ≈ 76,8 CPU h, 28,8 runner-hodin |
| opakování stažení | v tomto běhu jednou (etapa 1) |

## 2026-12-19 17:25 UTC

| Co | Stav |
|---|---|
| CI 50431590127 (`MCyclesAll`), etapa 5 (14:08–16:53) | **sestavení úplné**: `lake exit code 0`, `Build completed successfully (17557 jobs)`. 21 679 s CPU, špička RSS 8,5 GB, nejméně 9,2 GB dostupné paměti. Postaveno posledních 1087 modulů `M114` (nejdelší `MCycle114Shapes` 50 s), `MCycle114Data`, `NoRhin114` (17 s), `MCycles114` (4,2 s), `MCyclesAll` (4,3 s). Jádro tedy v čistém sestavení znovu přijalo i historickou `no_114_cycle_barina_only`. Cache `…-s5` uložena |
| etapy 6–20 | prázdné (`already up to date`), ~4,5 min každá |
| audit | čeká po etapě 20 (~18:15 UTC): `Audit.lean`, `Audit114.lean`, `Audit117.lean` |
| náklady `MCyclesAll` | 133 554 s ≈ 37,1 CPU h na sestavení zbytku 114 (odhad BUDGET.md ~30 CPU h). S `MCycles117` celkem ~276 500 s ≈ 76,8 CPU h. Runner-hodiny po auditu |

## 2026-12-19 14:30 UTC

| Co | Stav |
|---|---|
| CI 50431590127 (`MCyclesAll`), etapa 4 (11:14–14:08) | **prošla** (`lake exit code 124`, žádná chyba). 17 808 s CPU (využití ~1,7 ze 4 jader, řetězce závislostí `Walk*`), špička RSS 7,7 GB, nejméně 10,0 GB dostupné paměti. Postaveno 630 modulů `M114` a 522 `M113` (mj. `MCycle113Shapes`, `Certs*`). `M112` už hotovo. Stav úloh 16466/17557. Cache `…-s4` uložena |
| CI etapa 5 | běží od 14:08 |
| náklady `MCyclesAll` zatím | 111 875 s ≈ 31,1 CPU h, ~11,7 runner-hodin. Zbývá 1091 úloh, odhad 1–2 etapy. Odhad BUDGET.md (~30 CPU h, 11–13 runner-hodin) je tím dosažen. Doba stěny teď závisí na řetězcích závislostí, ne na CPU |

## 2026-12-19 11:35 UTC

| Co | Stav |
|---|---|
| CI 50431590127 (`MCyclesAll`), etapa 3 (08:19–11:14) | **prošla** (`lake exit code 124`, žádná chyba). 23 144 s CPU (využití ~2,3 ze 4 jader: moduly `Walk*` jsou krátké, nejdelší `M114.MCycle114Walk1109` 85 s), špička RSS 5,3 GB, nejméně 11,0 GB dostupné paměti. Postaveno 475 + 473 + 314 modulů `M114`/`M113`/`M112`. Stav úloh 15311/17557. Cache `…-s3` uložena |
| CI etapa 4 | běží od 11:14 |
| náklady `MCyclesAll` zatím | 94 067 s ≈ 26,1 CPU h, ~8,8 runner-hodin. Zbývá 2246 úloh, odhad 2 etapy |

## 2026-12-19 08:40 UTC

| Co | Stav |
|---|---|
| CI 50431590127 (`MCyclesAll`), etapa 2 (05:25–08:18) | **prošla** (`lake exit code 124`, žádná chyba). 34 573 s CPU, špička RSS 12,8 GB, nejméně 4,4 GB dostupné paměti. Postaveno 437 + 436 + 373 modulů `M112`/`M113`/`M114` a 394 Marshallových modulů, nejdelší `Collatz.MCycle111Shapes` 1067 s. Stav úloh 14048/17557. Cache `…-s2` uložena |
| CI etapa 3 | běží od 08:19 |
| náklady `MCyclesAll` zatím | 70 923 s ≈ 19,7 CPU h, ~5,9 runner-hodin. Zbývá 3509 úloh, odhad 2–3 etapy. Odhad zbytku 114 v BUDGET.md (~30 CPU h, 11–13 runner-hodin) bude nejspíš překročen, celkový strop ~40 runner-hodin (117 + All) zatím drží (13,2 + ~6) |

## 2026-12-19 05:40 UTC

| Co | Stav |
|---|---|
| CI [50431590127](https://github.com/Polik9000/Collatz-conjecture/actions/runs/50431590127), `target=MCyclesAll`, commit `83344ba`, stejný prefix `r2k-clean-117` | etapa 1 (02:26–05:24) **prošla** (`lake exit code 124` = konec etapy, žádná chyba). Navázala na cache `…50378986642-1-s2`. 36 350 s CPU (user), špička RSS 12,3 GB, nejméně 12,4 GB dostupné paměti. Stažení závislostí potřebovalo jedno opakování (timeout u `Qq`) |
| postaveno v etapě 1 | historický řetězec, který cesta ke 117 nepotřebuje: 1154 Marshallových modulů `Collatz.*` (nejdelší `MCycle102Data` 273 s, `MCycle101Data` 122 s) a po ~345 modulech `MCycles.M112`, `M113`, `M114`. Stav úloh 12406/17557. Cache `…50431590127-1-s1` uložena |
| CI etapa 2 | běží od 05:25 |

## 2026-12-19 02:35 UTC

| Co | Stav |
|---|---|
| CI [50422323266](https://github.com/Polik9000/Collatz-conjecture/actions/runs/50422323266), `target=MCycles117`, commit `eb6a091` | **prošel celý**. Etapa 1 obnovila cache `…50378986642-1-s2` a hlásila `already up to date`. Etapy 2–20 prázdné. Opakované stahování závislostí bylo potřeba ve 4 úlohách: etapy 4, 5, 7 jednou, etapa 20 třikrát. Šlo o timeouty `git` u `LeanSearchClient`, `aesop`, `quote4`. Bez opravy by běh znovu selhal |
| audit (02:21–02:23) | **prošel**: `'Collatz.no_117_cycle_barina_only' depends on axioms: [propext, Classical.choice, Quot.sound]`, stejně `no_117_cycle_of_rises`, `cuts117_ok`, `ceil117`, `grid111_ok`, `grid3_114_ok`, `neg_each_row`. `G2_117_sub_grid111`, `G3_117_sub_grid3_114`: `[propext, Quot.sound]`. Kontrola řetězce axiomů a zákaz `sorry`/`native_decide`/… (projekt i Marshall `4c5dfaf`) prošly |
| `Collatz.no_117_cycle_barina_only` | **PŘIJATO JÁDREM** (CI, čisté sestavení), jediná věcná hypotéza `hX` |
| náklady `MCycles117` celkem | ~142 990 s ≈ 39,7 CPU h, 13,2 runner-hodin (8,60 + 3,27 + 1,32) |
| další krok | `target=MCyclesAll`, stejný prefix `r2k-clean-117`: úplné čisté sestavení včetně historické věty 114. Odhad zbytku ~30 CPU h, ~11–13 runner-hodin (BUDGET.md) |

## 2026-12-19 01:05 UTC

| Co | Stav |
|---|---|
| CI 50378986642, etapa 2 (23:04–23:22) | **prošla, sestavení je úplné**: `lake exit code 0`, `Build completed successfully (10221 jobs)`, 2 661 s CPU, špička RSS 7,5 GB. Postaveny poslední `J2141.C*`, `J2141.All` (58 s), `Grid3_114` (6,0 s), `NoRhin117` (10 s), `MCycles117` (3,1 s). Modul `NoRhin117` s větou `Collatz.no_117_cycle_barina_only` tedy jádro **přijalo** (bez chyby). Cache `r2k-clean-117-50378986642-1-s2` uložena |
| CI 50378986642, etapa 3 | **selhala mimo Lean** (už podruhé síť): `git` při stahování závislosti `plausible` z github.com, `Connection timed out after 300010 milliseconds`. Zbylé etapy a **audit byly přeskočeny**, výpis `#print axioms` z CI tedy zatím chybí |
| oprava | krok „Mathlib cache“ ve všech 21 úlohách workflow nyní při selhání až 4× opakuje (s čekáním 1, 2, 3, 4 min) a předtím smaže jen částečně stažené balíčky, ne ty z cache sestavení. Logika ověřena lokální simulací (falešný `lake`, 1. pokus selže, 2. projde) |
| další krok | nové spuštění `target=MCycles117` se stejným prefixem `r2k-clean-117`: obnoví cache `…-s2`, etapa 1 jen ověří úplnost (`lake build --no-build`), pak audit (`#print axioms`, kontrola řetězce axiomů) |
| `Collatz.no_117_cycle_barina_only` | **přijato jádrem** v CI (etapa 2 výše); výpis axiomů z CI čeká na audit |

## 2026-12-18 23:15 UTC

| Co | Stav |
|---|---|
| CI 50378986642, etapa 1 (20:12–23:04) | **prošla** (`lake exit code 124`). Navázala na cache `…-s3` běhu 50284511895, 33 980 s CPU, špička RSS 7,4 GB. Na CI postaveny všechny nové moduly R2 (`Ceil`, `Ceil200`, `Compare117`, `Cuts`, `Data117`, `Data122`, `Gelfond200`, `GelfondParams200`, `Main117`, `Main118`, `Main122`, `Neg117`) a 227 modulů `J2141.C*`. Stav úloh 10202/10208 |
| CI etapa 2 | běží od 23:04: zbylých 13 × `J2141.C*`, `J2141.All`, `Grid3_114`, `NoRhin117`, fasády; pak prázdné etapy a audit |

## 2026-12-18 20:20 UTC

| Co | Stav |
|---|---|
| CI 50284511895, etapa 3 (17:04–19:56) | **prošla** (`lake exit code 124`). 34 823 s CPU, špička RSS 5,1 GB. Postaveny všechny certifikáty J731, J767, J845, J1185, J1244, J1371 (`C*`: 24, 24, 32, 48, 56, 50) a 140 z 380 modulů `J2141.C*`. Cache `r2k-clean-117-50284511895-1-s3` uložena |
| CI 50284511895, etapa 4 | **selhala mimo Lean**: runner se nepřipojil ke github.com (`Failed to connect to github.com port 443` při stahování Mathlibu). Ve stejnou dobu vracel GitHub 503 i mně. Zbylé etapy a audit byly přeskočeny |
| CI [50378986642](https://github.com/Polik9000/Collatz-conjecture/actions/runs/50378986642) | nové spuštění se **stejným** prefixem `r2k-clean-117` z posledního commitu `f6c3069` (navazuje na cache etapy 3, staví i nové moduly R2 pro 118–122). Etapa 1 od 20:11, obnova cache a Mathlib v pořádku |
| zbývá | 240 × `J2141.C*`, `All`, `Grid3_114`, `NoRhin117`, ~2–3 etapy |

## 2026-12-18 17:20 UTC

| Co | Stav |
|---|---|
| CI 50284511895, etapa 2 (14:12–17:04) | **prošla** (`lake exit code 124` = konec etapy). 37 192 s CPU, špička RSS 4,0 GB, nejméně 7,2 GB volné paměti. Postaven zbytek mřížky trojic (16 modulů), `Join3`, data a moduly `Y*` všech J (J731 … J2141) a 14 modulů `J1371.C*`. Stav úloh 9582/10213 |
| CI etapa 3 | běží od 17:04. Zbývá ~630 úloh, hlavně 380 × `J2141.C*` (~300 s) |
| odhad konce `MCycles117` | 3–4 další etapy, tedy ~02:00–05:00 UTC 19. 12. |

## 2026-12-18 14:30 UTC

| Co | Stav |
|---|---|
| CI 50284511895, etapa 1 (11:20–14:12) | **prošla** (konec časovým limitem etapy, `lake exit code 124`, žádná chyba). 170 min stěny, 34 333 s CPU (user), špička RSS 10,6 GB, nejméně 9,0 GB volné paměti. Postaveny Marshallovy lehké moduly, R2, 284 modulů mřížky dvojic (`MCycleTwoRise103` sám 9068 s) a část mřížky trojic (N203, N325_1–3, N498_1–5, po 1328–2306 s) |
| CI etapa 2 | běží od 14:12 |
| lokální drahá část | **přerušena**: kontejner relace se během nečinnosti restartoval (procesy ukončeny, disk zachován). Do restartu bylo hotovo 10 modulů mřížky trojic (`N522_*` 1936–2427 s CPU). Dlouhé lokální sestavení tak přes nečinné období nevydrží. Ověření nese CI |
| `Collatz.no_117_cycle_barina_only` | zatím nepřijato jádrem |

## 2026-12-18 12:35 UTC

| Co | Stav |
|---|---|
| `MCyclesR2` (117, 118/119/122 podmíněně, formální konec, záporné kontroly) | **sestaveno lokálně** na HEAD, všechny nové věty `[propext, Classical.choice, Quot.sound]` |
| CI [50284511895](https://github.com/Polik9000/Collatz-conjecture/actions/runs/50284511895), `target=MCycles117`, commit `71f7058` | `build stage 1` běží od 11:20 UTC |
| CI `target=MCyclesAll` (úplné čisté sestavení vč. 114, na posledním commitu) | čeká |
| lokální drahá část | Marshallova mřížka trojic: 10 modulů hotovo, `N522_*` 1936–2427 s CPU každý (měřeno) |
| `Collatz.no_117_cycle_barina_only` | **zatím nepřijato jádrem** |

## 2026-12-18 11:36 UTC

| Co | Stav |
|---|---|
| `MCyclesR2` (podmíněná věta `no_117_cycle_of_rises`, záporné kontroly) | **sestaveno lokálně**, axiomy `[propext, Classical.choice, Quot.sound]` |
| CI [50284511895](https://github.com/Polik9000/Collatz-conjecture/actions/runs/50284511895), `target=MCycles117`, čistá cache `r2k-clean-117` | `forbidden` prošlo, `build stage 1` běží od 11:20 UTC |
| CI `target=MCyclesAll` (úplné čisté sestavení včetně 114) | čeká na úspěch předchozího běhu (stejný prefix cache) |
| lokální sestavení drahé části (druhá reprodukce) | běží: Marshallova mřížka trojic, moduly `N522_*` > 25 min CPU každý |
| `Collatz.no_117_cycle_barina_only` | **zatím nepřijato jádrem** (čeká na sestavení certifikátů mřížky) |
