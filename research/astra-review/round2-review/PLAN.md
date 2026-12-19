# Q | Protokol vstupů a pokusů o vyvrácení

Výchozí větev pro změny je main = M při zahájení. Četl jsem označené objekty odděleně přes GitHub, ověřil vrácená SHA commitů a obsah stažených souborů proti SHA blobů. Větev výstupu je research/round2-review. K výsledkům paralelního druhého kola nepřihlížím.

| Klíč | Revize v Polik9000/Collatz-conjecture | Role |
|---|---|---|
| M | 3a95b0bc17deb45e6588c5090c756ea249f16805 | roadmap, 5.28, 5.29, NoRhin114 a závislosti |
| B | 14e1d9ef31a07bca58053071023b9fa5926fb99a | 02-continuation/cycles/FILTERS |
| C | a10bc884d7d59b132990e15f12fbc605c3e20e1c | 03-alternatives, výšky a díly |
| D | b83b6fcdb2755c768a96d250d1077d2b7e6c7b19 | 04-literature/ORBIT-RESULTS |
| E | 95ce15c3412a0d4ea2d479e3e66aba1f0beb6784 | 05-peer-review, zejména E1–E5 |
| X | f4b26d01663b07e8b0d1300859fa0c939275557b | 06-synthesis, posuzované důkazy |
| Q | fb81e2a99ba154734cca9e01ee817cf6e86436e2 | [zadání](https://github.com/Polik9000/Collatz-conjecture/blob/fb81e2a99ba154734cca9e01ee817cf6e86436e2/research/astra-review/06-synthesis/prompts/00-review.md) |

## Závazky ze znění vět před rozborem důkazů

První výběr tvoří formulace, definice a u K také specifikace numerických vstupů. Tam, kde je odvození a výrok v jednom odstavci (R3, R4, K1), je nelze čistě oddělit. Vlastní aritmetiku navrhnu před čtením původních implementací.

- **R1.** Zkusit dlouhou volnou nulu, nepravidelné řídké jedničky a fragment kratší než perioda. Při vypuštění zákazu pevného bodu selže na opakování 10 od 1. Ohlídat fázový posun a nulové mezisoučty.
- **R2.** Umístit jediný obří exponent do každého okna, koncentrovat chyby u řezů a nechat poměr délek růst velmi pomalu. V cyklu h rovné periodě dává nulovou vzdálenost, je tedy nutná výluka. Rozlišit počet lichých kroků a počet všech bitů.
- **M2.** Hledat přenos, který zamění rovnoměrnost na jednotkách za rovnoměrnost na celé grupě. Vyzkoušet cíl dělitelný třemi, dvě návštěvy téhož cíle, poslední neúplný blok a jednu špatnou složku páru. Rozlišit váhu ve vrstvě a součet přes vrstvy.
- **M3–M4.** Při nulové limitní hmotnosti normalizace selže. Zkusit opožděné příchody kompenzované předčasnými, velký jednotlivý čas a cestu s typickým začátkem i koncem, avšak atypickým vnitřkem. Ověřit směr implikace (C) a (T).
- **M1, R3–R4.** Jediné setkání po různě dlouhém posledním dělení, chybějící poslední mezera v rekurzi, posuny opačným směrem a diagonála. Nestačí dolní mez na velikost jednoho zdroje, je třeba odhadnout součet.
- **H1–H3.** Dlouhá plató mezi výstřely, přechod přes kritickou paritu, chybné znaménko pohybujícího se parametru. V H2 testovat současně moduly 2, 3 a 5, v H3 oba konce počítaného slova. Z rovnic pro limitní míry nelze číst existenci trajektorie.
- **P1.** Stejný pár konců ve skupině, ztráta mnoha malých podílů, prázdný seznam a poslední přesahující vlna. Zkontrolovat konstantu při maximální dimenzi i otočení času.
- **S1–S2.** Pokusit se zasáhnout první a poslední stav okna, měnit počty lichých kroků při stejné ternární přesnosti, řetězit krátké mezery a využít zdroj těsně mimo počítaný interval. Vyloučit použití delšího prefixu, než kolik cesta skutečně má.
- **K1.** Nezávisle sestavit přesný test přes všechny kompozice délek oblouků dynamickým programováním, otestovat rovnosti a otevřené konce. Zkusit prohodit sousedy, posunout hranici a odstranit údaj. Odlišit implikaci z tabulky od důkazu každého jejího řádku, hX i nekonečného konce.

Každé testování na malých vstupech slouží k hledání chyb. Limity a neomezené kvantifikátory vyžadují zvláštní argument.
