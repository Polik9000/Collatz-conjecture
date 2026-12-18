# Rozhodnutí o pokračování projektu

**PIVOT pro celý projekt.** Doporučuji jedno další vymezené kolo. Má dvě oddělená měřítka úspěchu. V útoku na domněnku chceme vyloučit dosud přípustnou třídu případů nebo nalézt skutečný protipříklad. U dílčí práce chceme ověřenou, přesnou větu s vysvětleným rozdílem proti literatuře. Druhý výsledek má cenu i při neúspěchu prvního.

[Syntéza](REPORT.md) · [Důkazy](NEW-RESULTS.md) · [Plány](ROADMAP.md) · [Rozhodnutí po všech směrech](DIRECTIONS.md)

## Co bych financoval nyní

| Pořadí při omezených limitech | Samostatný chat | Rozhodnutí, které potřebujeme |
|---:|---|---|
| 1 | [Q · oponentura](prompts/00-review.md) | Zda nové věty obstojí. Začít R1–R2 a M2–M4. Každou mezeru vyznačit i v následcích. |
| 2 | [H · výšky](prompts/01-heights.md) | Zda lze nahradit splnitelné bilance pevných modulů skutečným omezením počtu celých zástupců při rostoucí přesnosti. |
| 3 | [V · ověření vstupů](prompts/03-inputs.md) | Zda dva skalární řezy v M4 a jejich přesné normalizace obstojí bez samostatného individuálního zákona hodin. |
| 4 | [K · Lean 117](prompts/05-lean.md) | Zda je možné připojit 21 existujících mezí G a dokázat lemma o řezu ve více minimech. Před velkým sestavením ověřit cenu. |

Všechny čtyři mohou začít souběžně. Oponent má nejprve pracovat samostatně. Při limitu na dva chaty bych vzal Q a H. V dalším kole spustit nejvýše dvě z [R](prompts/02-rotations.md), [M](prompts/04-meetings.md), [P](prompts/06-primes.md), [S](prompts/07-survival.md). R má přednost při potvrzení superlogaritmické ceny a nevyřešeném překryvu se staršími pracemi. M závisí na výsledku V. P a S zůstávají samostatně hodnotné i při problému v M.

## Kdy změnit rozhodnutí

- **Rozšířit přímý útok** po odvození nového omezení pro jednu pevnou dráhu, po nalezení nenulové dolní a menší horní meze pro stejnou váhu nebo při mechanismu pro libovolně mnoho minim. Samotné zlepšení z 122 na jinou pevnou mez to nesplňuje.
- **Dokončit článek** po nezávislé rekonstrukci důkazu, vyjasnění vztahu k nejbližší práci a kontrole, že je tvrzení užitečné i bez vyloučení všech výjimek. Nejprve posoudit E3 s R. Záložní text E1 se S1 má odlišné riziko a je srozumitelný i bez externí hypotézy (R) ze S2.
- **Pozastavit univerzální program**, pokud se všechny pokusy vrátí ke stejné záměně kvantifikátorů, k pevným modulům H2 nebo k zanedbatelné třídě dvojic M1. Obnovit teprve s novým nástrojem v [seznamu](DIRECTIONS.md). Je přijatelné dokončit jen samostatnou dílčí větu.
- **Ukončit další spotřebu limitů** na opakovaná obecná hodnocení, kopírování neověřených velkých tabulek, přepočty bez nového testu a vybírání výsledku podle toho, kolik modelů s ním souhlasí.

## Jak bezpečně využít starší PR

Tato větev nic z pěti starších PR neslučuje. Doporučuji zachovat jejich původní verze jako dohledatelné výzkumné záznamy. Při pozdějším začleňování upřednostnit následující pořadí.

| PR | Co převzít | Předpoklad začlenění |
|---|---|---|
| [#57](https://github.com/Polik9000/Collatz-conjecture/pull/57) | Katalog, opravy 5.36–39 a index reprodukce. | Ponechat kontext jednotlivých verzí. E2 označit jako výpočetní implikaci s X, E3 s pevnou dimenzí. |
| [#55](https://github.com/Polik9000/Collatz-conjecture/pull/55) | Historický audit a protipříklady. | Opravit LAG podle B a E. Mít dohledatelné archivy a rozsah skenů. |
| [#56](https://github.com/Polik9000/Collatz-conjecture/pull/56) | Řezy ve více minimech, zdroje filtrů, samostatná lemmata o kusech a setkáních. | Oddělit 135 a T. Nekombinovat s 114 pod společným označením „formalizováno“. |
| [#53](https://github.com/Polik9000/Collatz-conjecture/pull/53) | C1–C4 včetně záporných výsledků. | Jasně uvést hypotézu limity, zákaz diagonály a rozdíl mezi cenami. Vyřešit literární překryvy před nárokem na novost. |
| [#54](https://github.com/Polik9000/Collatz-conjecture/pull/54) | Bibliografii, konstrukci oken a samostatné implikace. | Označit status rukopisů, u D–B1 až B3 ponechat úplný seznam předpokladů, aktualizovat po V. |

Případné další úpravy by měly rozlišit historickou dokumentaci od aktuálně používaných vět. V main bych ponechal přesná znění a odkazy na ověřovací podklady. Syntézu a její přílohy je třeba před začleněním podrobit stejnému standardu.

## Doporučení autorovi

Vybral bych jednu větu, kterou dokážeš celou vysvětlit na papíře. Dobrou první volbou je M1. Z několika odlišných exponentů plyne dlouhý úsek shody, z něj velká dělitelnost rozdílu, z té velký zdroj a po sečtení malá celková váha. Dal bych ten důkaz někomu k rozbití. U výsledku, který odolá námitkám a má doložený přínos, bych porovnal každý předpoklad s literaturou a připravil krátký rukopis. To je užitečné i v případě, že se Collatzovu domněnku vyřešit nepodaří.
