# Atlas III · vstupy, měřítka a plán kontroly

Výchozí [main](https://github.com/Polik9000/Collatz-conjecture/tree/bad84f5caab3d97b332e8c95f43756ce23264dfa) zahrnuje všechny čtyři PR. Toto je záznam výběru problému, nikoli tvrzení o prioritě.

| PR | Poslední revize PR | Co přebírám a co zůstává otevřené |
|---|---|---|
| [63](https://github.com/Polik9000/Collatz-conjecture/pull/63) | ccdced6ed0ce3b10535f0c3240c27e519a4b2d58 | [Souhrn](../loop/SUMMARY.md), [T0023](../loop/T0023-poly/NOTES.md), [T0024](../loop/T0024-div/NOTES.md), [T0025](../loop/T0025-nogo/NOTES.md), [T0027](../loop/T0027-span/NOTES.md). Ztráta exponenciální v počtu běhů je ostrá pro relaxaci. Celočíselnost musí vstoupit novým krokem. |
| [64](https://github.com/Polik9000/Collatz-conjecture/pull/64) | 6ad2cd6ac9fa7ad5474e94380f1f0dc8a3ea86e0 | [Audit](../loop/T0053-audit118/README.md). Výsledek pro 118 lokálních minim využívá hX. Počet m minim dráhy T se může lišit od počtu c minim liché dráhy. |
| [65](https://github.com/Polik9000/Collatz-conjecture/pull/65) | c1eec7092dc7fb6b3ed701e522b0b28c305da3dc | [Padé](../divergence-simple-rules/PADE-PROOF.md) pro rostoucí lineární mocniny. Jedna řídká rodina slov, bez obecného odhadu počtu běhů. |
| [66](https://github.com/Polik9000/Collatz-conjecture/pull/66) | 3836683946b56b56c8f3ac894ffc0cf0919714f7 | [100 pokusů a vyhodnocení](../novy-pohled/kolo2/SHRNUTI.md). Malý komutátor pro Christoffelova slova nepokrývá obecné velké společné dělitele. |

## Zvolený problém

Na lichých stavech X počítám písmena a = v₂(3X+1). Běh písmen 1 je růst. Všechny po sobě jdoucí úseky s a ≥ 2 se smí libovolně měnit. Cílem je odvodit horní mez na délku v závislosti na c, která roste pomaleji než každá pevná exponenciála, a souběžně dolní mez na c pro každý pevný zdroj bez návratu. [R1–R4](../astra-review/06-synthesis/ROTATIONS.md) o počtu změn exponentů toto přímo nedávají. Mezi dvěma růsty může být mnoho změn 2,3,2,3,…

Důležitý předchůdce mimo tento repozitář je [L13627](https://github.com/plasma-ai/collatz/blob/e501190a82635e166e47e06e713026508bd8f32d/wiki/theory/g0_cycles/L13627_two_profile_conservation_crossing_ceiling/_proof.md) a tam citované L13501 a L13550. Pracují s m, odhady přes přechody mezi výškovými hladinami, kvantitativní větou o podprostorech a oddělením valuací částečných součtů. Počítání všech lichých běhů T včetně jednopísmenných by duplikovalo tento směr. Tyto online texty používám k vymezení překryvu. Jejich důkazy nejsou předpoklady výsledku.

## Kontrolní podmínky

* Zachovat pevný start před limitou. Oddělit T-kroky, liché kroky a počty růstů. Nepřenášet konečné výsledky na nekonečnou dráhu.
* U cyklů používat nejmenší periodu. Evidovat přesně, zda je použit vstup hX. Nepočítat k = 61 ve starém výpočetním programu.
* Porovnat s cyklem 3x−1 přes 17, s cykly 3x+5 přes 23, 187 a 347 a s racionálními příklady z T0027. Rozlišit znaménko od velikosti jmenovatele.
* Uvést i hranice důkazu, kontraindikace a postup reprodukce. Nepřisuzovat externím výsledkům formální ověření vlastního důkazu.
