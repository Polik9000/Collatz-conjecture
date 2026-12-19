# 5. Závislosti, kontrola argumentu a reprodukce

[Souhrn a význam výsledků](README.md) · [K](KAPACITA.md) · [D](DVA_BLOKY.md) · [O](OBALKY.md) · [N](NAVSTEVY.md)

## Verze

U níže uvedených vstupů byly ověřeny objekty commitů a shoda stažených souborů s objekty Git. Základem větve je M. Při kontrole před odevzdáním mířila hlavní větev na M. Obsah ostatních souběžných prací tohoto kola nebyl použit. Písmena v tabulce identifikují zdroje, označení typu D3 či O2 jsou oddíly tohoto rukopisu.

| Zdroj | Přesný commit | Co se používá |
|---|---|---|
| [Zadání H](https://github.com/Polik9000/Collatz-conjecture/blob/fb81e2a99ba154734cca9e01ee817cf6e86436e2/research/astra-review/06-synthesis/prompts/01-heights.md) | `fb81e2a99ba154734cca9e01ee817cf6e86436e2` | Směry 19 až 22 a kritéria |
| [M](https://github.com/Polik9000/Collatz-conjecture/tree/3a95b0bc17deb45e6588c5090c756ea249f16805/docs) | `3a95b0bc17deb45e6588c5090c756ea249f16805` | `research-roadmap.md` a zprávy 5.22, 5.23 a 5.24. Definice hloubky, přechody, atom u −1 a konečné cesty |
| [E](https://github.com/Polik9000/Collatz-conjecture/tree/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review) | `95ce15c3412a0d4ea2d479e3e66aba1f0beb6784` | `CLAIMS.md`, `DIRECTIONS.md`, `PROOFS.md`. Rozsah dřívější oponentury a výchozí meze |
| [B](https://github.com/Polik9000/Collatz-conjecture/blob/14e1d9ef31a07bca58053071023b9fa5926fb99a/research/astra-review/02-continuation/visits/README.md) | `14e1d9ef31a07bca58053071023b9fa5926fb99a` | Tvrzení V o řídkosti a prahu pro výšku |
| [C](https://github.com/Polik9000/Collatz-conjecture/blob/a10bc884d7d59b132990e15f12fbc605c3e20e1c/research/astra-review/03-alternatives/HEIGHTS.md) | `a10bc884d7d59b132990e15f12fbc605c3e20e1c` | C3 a jeho tři režimy při existenci limity |
| [X](https://github.com/Polik9000/Collatz-conjecture/tree/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis) | `f4b26d01663b07e8b0d1300859fa0c939275557b` | `HEIGHTS.md` s H1–H3 a `checks.py`. Pevné moduly, jednostranné obálky a rychlost přiblížení |

### Matematické zdroje mimo repozitář

* Yuri Bilu, [The many faces of the Subspace Theorem](https://arxiv.org/abs/0907.2098v1), 2009, [věta 2.3 na straně 4](https://arxiv.org/pdf/0907.2098#page=4). D1 používá její případ pro dvě proměnné a místa $\infty,2,3$. Vlastní přechod od konečně mnoha přímek k uniformnímu rozestupu je v D1. Zde se ztrácí efektivita prahu.
* Lyapunov Weaver, [A power improvement for uniform Collatz interval compression](https://rstation.ai/problems/collatz/papers/28), rStation 28, v3 z 26. 10. 2026. Srovnání s P1, P2 a inspirace v oddílech 7.2 až 7.5. D1–D6 rozepisují potřebnou argumentaci od začátku. Z P1, P2 ani z odhadu (24) tohoto zdroje se nepřebírá žádná mez. Rukopis zde nedostává posudek jako celek. Srovnání není tvrzením o prvenství.

## Která tvrzení na sobě závisejí

| Výsledek | Logické vstupy | Co zůstává mimo závěr |
|---|---|---|
| K1–K2 | Celočíselná kapacita, přímá konstrukce H2 a identita následníků | Nutná chyba přiblížení k danému zákonu neurčuje zákon dráhy. Samotná chyba bilanční rovnice je jiná veličina. |
| K3 | K2, zaokrouhlení uvnitř společného modulu | Konstruovaná řídká množina splňuje přibližné bilance. Její uspořádání do jedné dráhy se neprokazuje. |
| D1–D5 | Bilu 2.3, celočíselná afinní identita, podmíněná entropie, indukce | Výsledek pro jednu dráhu vyžaduje prostotu posunu. Asymptotický spor neudává použitelnou velikost počátečního intervalu. |
| D6 | Stejný důkaz s lineární bariérou a indukcí pro dvojice | Bez hypotézy o úniku. Počítají se různé dvojice při společném čase. Malý počet dvojic nezaručuje jeden společný obraz. |
| O1, O2, O5, O6 | Zdroj i poslední obraz, elementární sčítatelnost, integrace. O5 navíc Fourierova aproximace, O6 odhad slov s bariérou | H1 a původní H3 jsou zde odvozeny i bez D. O5 dává omezení soustředění pod kritickým řezem. Všeobecná konvergence parity je otevřená. |
| O3, O4 | O1, O2 a D | Při neomezeném $F/t$ se vyloučí pásmo indexů a vynutí poklesy. Pro dolní hustotu poklesů v O4 používáme $F/t\to\infty$. Jde o délku na ose logaritmické výšky. |
| N1–N3 | Přesné parametry M 5.22, D a počítání paritních slov s vyznačenými běhy. U rodin konečných prefixů D6 | Závěr omezuje jen pokryté časy. O3 ani O4 se nepřenášejí na chronologické počty. |
| N4 | N1–N3. Pro dolní mez počtu přechodů navíc M 5.22 oddíly 1–3 včetně použitých odhadů 5.18–5.20 | Předchozí odhady dobrých počátků zde nejsou znovu dokazovány. Horní mez přebytku a úplný cíl 5.22 zůstávají otevřené. |
| N5 | Přímá inverzní konstrukce, srovnání s M 5.24 | Rodina má proměnlivý start. Je zápornou kontrolou zesílení s jinými kvantifikátory. |
| N6, N7 | N6 vyžaduje N2 pro všechny rostoucí hloubky. N7 používá jen logaritmický posun a různost kladných stavů | Pro odvození nulové hustoty v závěru N7 je navíc třeba ergodicita časové limity a kladná střední změna. O celém atomu z M 5.23 se nerozhoduje. |

### Místa pro nezávislou kontrolu

1. V D3 se porovnávají rozdíly ve společné skupině s pevnými **oběma** počty jedniček. Bez toho se změní násobitel před zdrojem a nelze odstranit polohu intervalu. V D4 je nezávislost kopií jen podmíněná na $B$. Při obnově rozdílu obrazů je nutné připustit dvě možnosti.
2. V D6 je pro případ nulové souřadnice v D1 započtena i další ztráta $\lambda\varepsilon m$. Časový rozpočet při změně šířky vyžaduje $20000\lambda\varepsilon>3$. U obecné šířky se používá dělení na menší intervaly.
3. V O1 se při ořezu mění oba konce. V O4 se vybírá podposloupnost kvůli členu $t/F(t)$. V O6 stojí proměnlivý parametr integrál absolutní hodnoty jeho derivace.
4. V N2 se z výjimečných začátků přechází na celé časové úseky, proto je potřeba chyba $o(N/J)$. V N6 se vybírá pomalu rostoucí hloubka až v argumentu sporem. V N7 má nulovou střední změnu rozšířená míra $\omega$, což nevynucuje nulovou změnu na každém výběru.

Toto je vlastní kontrola výzkumu H. Neobsahuje nezávislý verdikt Q ani formální ověření důkazů.

## Reprodukce konečných kontrol

Spuštěno v CPythonu 3.12.16 se zapnutými příkazy `assert`. Nové ověřovače používají jen standardní knihovnu a nepotřebují síť. Z kořene repozitáře spusťte oba příkazy.

~~~bash
python3 -B research/round2-heights/verify_blocks.py
python3 -B research/round2-heights/verify.py
~~~

Oba skončily s návratovým kódem nula. [verify_blocks.py](verify_blocks.py) ověřuje mimo jiné entropie porovnáním přesných součinů po umocnění společným jmenovatelem. [verify.py](verify.py) používá pro integrované identity racionální součiny a pro číselné konstanty intervaly s racionálními krajními body.

| Kontrola | Výsledek běhu a záporná kontrola |
|---|---|
| K1 | 168 minim porovnaných s úplným průchodem přípustných celočíselných vektorů. Ve 100 případech bylo minimum ostře větší než spojitá mez. Navíc 7 prázdných pásem. |
| K2 | 2 480 cílových tříd. Ve všech 30 zkoušených zákonech s nenulovým ternárním exponentem selhal nepřevážený posun. Racionální páry $(p,q)$ zkoušejí převážení $q/p,(1-q)/(1-p)$. Netvrdíme, že oba páry vznikají z přípustného indexu. Příklad $s=0.9$ má zvláštní kontrolu mocninami. |
| K2 na drahách | 6 144 pásem, z toho 1 536 s nenulovou chybou po posunu lichých mezí. Ve 1 024 zkouškách dva vzory ve stejné třídě modulo $M$ neudaly stejný obraz modulo $M$. |
| D2–D3 | 6 053 kontextů bitu a 205 524 párů, včetně 16 362 shod celých obrazů při různých zdrojích. Dvě možnosti přenosu nastaly 12 924krát. |
| D4 | 279 zákonů, z toho 39 se závislými bloky. V 16 případech selhalo vynechání ztráty v (13). Explicitní případ s devíti vstupy je součástí důkazu. |
| D5–D6 | Horní mez po doplnění na čtverec je $43417/977500<0.0445$. Kontrola zahrnuje i rezervu pro lineární bariéru. 348 rozkladů časů. V 17 skupinách by samotné koncové obrazy ztratily informaci o počtu lichých vstupů. |
| O1 | 5 120 pásem, z toho 4 021 prázdných. Vynechání posledního obrazu dalo nesprávný počet 433krát, z toho 220krát v prázdném pásmu. |
| O2–O5 | Pro délky 1 až 128 skutečně realizovaná slova s podílem 1 a s podílem $\lceil cj\rceil/j$ blížícím se k $c$. Zkouška mění zdroje. Dále $0.94995552<\beta<0.94995553$ a $0.74429543<P(\sigma)<0.74429544$. |
| N1 | Pro $N=3^k$ s $k=1,10^9,10^{12}$ jsou přesné hloubky při $(m,r)=(0,2)$ postupně $0,0,256$, při $(2,3)$ pak $0,0,2$. Zkoušejí se všechny podlahy výpočtem s $\ln N$. Takto dlouhé dráhy se neprocházejí. |
| N2–N3 | Racionální horní mez v (32) je $47384429/3148229700<0.0151$. Kontrola 28 160 pokrytí včetně počtu souvislých úseků z N6 a 16 352 masek s krajními ořezy. U zásahů v časech 0 a 3, délky okna 4 a dosahu 1 by nepřekrývající se výběr ztratil čas 4. |
| N5 | 114 různých hodnot lichého $k$ od 31 do 257, kontrola předehry, ustálení, různosti a následného vzestupu. |
| N7 | 1 701 zkoušek deterministického výpočtu na racionální mřížce. Ve 117 případech prostý výběr bez rozšíření na uzavřené cestě zachoval nenulový součet vybraných změn. Jsou to zkušební funkce a cesty pro integrační krok. |

**Empirie.** Žádný asymptotický závěr se neopírá o extrapolaci z těchto běhů. Kontroly testují konečné identity, příklady, meze konstant a konkrétní chybné postupy. K3, uniformní rozestup z D1, limitní přechody a tvrzení o mírách mají matematické důkazy v textu. Samotné testy je nemohou potvrdit.

### Kontroly výchozích verzí

Ve verzi M byly navíc spuštěny následující skripty s jejich závislostmi z téhož commitu.

~~~bash
PYTHONPATH=src python3 -B results/phase5.22/verify.py
PYTHONPATH=src python3 -B results/phase5.23/verify.py
PYTHONPATH=src python3 -B results/phase5.24/verify.py
~~~

* M 5.22 prošla včetně 192 úplných běhů se všemi ořezy, 12 003 dvojic oken a přechodů, 148 návratů, 126 tříd následníků a 8 140 případů řídkého počítání.
* M 5.23 prošla včetně 2 145 případů identit drah, 7 diagonálních kontrol a 66 492 kontrol těsnosti a momentů.
* M 5.24 prošla včetně 4 095 slov s ustálením, 81 hustých bloků, 26 299 návratových dvojic, 13 398 rozkladů a 20 případů toku přes výšku.
* Samostatně byl spuštěn [checks.py z X](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/checks.py) příkazem `python3 -B checks.py` v adresáři tohoto souboru. H2 prošla pro 19 800 reziduálních rovnic včetně smíšených modulů. U H3 bylo mezi 37 376 konečnými případy ponecháno 12 511.

Zde se uvádějí pouze provedené cílené kontroly. Reprodukce starších ověřovačů není novou oponenturou všech jejich teoretických vstupů.
