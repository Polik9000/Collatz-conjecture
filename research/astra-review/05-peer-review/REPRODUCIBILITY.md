# Reprodukce a přesný rozsah ověření

[Kontrolované revize](SOURCES.md) · [Důkaz úplnosti hledání](CYCLES.md) · [Stavy tvrzení](CLAIMS.md)

Použil jsem Linux, Python 3.12.16, g++ 14.2, C++17, 64bitový unsigned long a GMP 6.3.0 s vývojovými hlavičkami. Python i C++ se zapnutými kontrolami. Nepoužívat `-O` u Pythonu ani `-DNDEBUG`. Výpočty nezapisují do historických dat. Uvedené doby jsou pozorování jednoho stroje při souběhu úloh.

## 1. Samostatná kontrola tohoto PR

Z kořene větve s oponenturou stačí

```bash
bash research/astra-review/05-peer-review/run.sh
```

Skript překládá do nového dočasného adresáře a porovná každý výstup přes diff. Nevyžaduje síť, Lean ani začlenění jiných PR. Pro přesné ověření po jednotlivých krocích viz [run.sh](run.sh). Pro velké tabulky je vhodný 64bitový stroj s alespoň několika GB volné paměti. Výpočet může trvat několik minut. Jediný bod lze spustit např. takto

```bash
cd research/astra-review/05-peer-review
g++ -std=c++17 -O3 -Wall -Wextra rises.cpp -lgmpxx -lgmp -o /tmp/review-rises
/tmp/review-rises 3 2141 2159
```

Poslední argument je očekávané maximum. Program selže i tehdy, když ho nic nedosáhne. Režim je určen pro uvedené rozsahy a parametry. [grids.json](grids.json) je kopie číselných **vstupů** z B. Výjimkou z vlastní implementace jsou právě převzaté vstupní hodnoty, převzaté definice a standardní knihovny. Souhlas výpočtů používajících stejnou matematickou identitu není nezávislým důkazem identity.

| Kód a výstup | Samostatná metoda a přesný výsledek |
|---|---|
| [survival.py](survival.py) · [výstup](survival.txt) | První zásahy na záporných celých číslech, kontrola řezů do délky 16 při $r=1,\ldots,4$, přesné zlomky. Vedlejší ztráta $894465/4194304$, zbytek po ocasu aspoň $377339/20971520$. |
| [controls.py](controls.py) · [výstup](controls.txt) | Oddělené dopředné trajektorie a přesná aritmetika. 446 545 nesplynulých prefixů, 76 391 s nejvýše dvěma změnami, 1 619 porušení naivní meze bez chyby. Zvlášť 4 073 případů splynutí. Shoda 6 315 slov, 63 382 rotací a 4 326 půlobratů, tří intervalů C4 i případů $d=5,\ldots,14$. Memoizace všech lichých přes 639 169 a 1 150 505 dala maxima 189 a 196. |
| [counterexample.py](counterexample.py) · [výstup](counterexample.txt) | Kongruence E4 zvednuté po bitech do $j=128$. Skutečná čísla a jejich trajektorie jen do $j=9$, kde má mezera 79 106 bitů. |
| [junctions.py](junctions.py) · [výstup](junctions.txt) | Zdroje 1 až 8 192 a čtyři dlouhá stoupání, čtyři různé dvojice horizontu a fondu. Zastavení před prvním opakováním. 94 292 započtených vln, 10 745 cílů za hranicí nebo v ní, 573 cílů 1. Žádné extrapolování konstanty z těchto dat. |
| [rises.cpp](rises.cpp) · [výstup](rises.txt) | Interval v binárních zbytcích, proměnná arita 2–4, uchování všech kolizí a přímé přehrání kandidátů. 48 úplných malých srovnání proti hrubé síle. Pro každý velký bod existuje vypsaný hexadecimální svědek. |
| [cuts.py](cuts.py) · [výstup](cuts.txt) | Vlastní řada pro logaritmy, determinanty, jiná rekurze pro součet lichých a horní mez přes nejdelší oblouk. Ověření binárních rotací a všech vlastních svědků po jednotlivých krocích. Záporné kontroly o jeden bod výše a po odebrání řádku 2141 z G. Selhání testu dokládá limit konkrétního certifikátu. |

### Přímá kontrola ochrany oken

Při $1024\le y<131072$ kód vytváří množinu všech stavů menších zdrojů, vyhodnotí právě příslušné celé okno a kontroluje též silnější podmínku pro pomocný cíl. Výsledky níže se vztahují k chráněným cílům ve vybrané progresi. Jeden počátek může vyhovovat při více $r$, klíčem je dvojice $(p,r)$.

| $r=J+1$ | V progresi | Chráněno |
|---:|---:|---:|
| 2 | 677 | 385 |
| 3 | 85 | 50 |
| 4 | 10 | 7 |
| 5 | 1 | 1 |

Konečný podíl neposkytuje asymptotickou konstantu. Tu dokazuje [SURVIVAL.md](SURVIVAL.md).

## 2. Přehrání kontrolovaných větví

Ve zdejším prostředí byla pracovní kopie sestavena pomocí GitHub API a ověřena kontrolními součty Git. Níže je ekvivalentní postup v klonu repozitáře s přístupem k daným commitům. Izolovaný strom zabrání přepsání historických souborů generátory. Předpokládá, že aktuální HEAD obsahuje tuto oponenturu na bázi M. Pokud schází objekt otevřeného PR, lze jej získat přes `git fetch origin refs/pull/55/head` s příslušným číslem.

```bash
set -euo pipefail
unset PYTHONOPTIMIZE
M=3a95b0bc17deb45e6588c5090c756ea249f16805
A=8bc78db5a7c8fd97c0fdb083c0a48c6ca99e0ddc
B=14e1d9ef31a07bca58053071023b9fa5926fb99a
C=a10bc884d7d59b132990e15f12fbc605c3e20e1c
D=b83b6fcdb2755c768a96d250d1077d2b7e6c7b19
R=research/astra-review
W=$(mktemp -d)
git archive "$M" | tar -xf - -C "$W"
git archive "$A" "$R/01-audit" | tar -xf - -C "$W"
git archive "$B" "$R/02-continuation" | tar -xf - -C "$W"
git archive "$C" "$R/03-alternatives" | tar -xf - -C "$W"
git archive "$D" "$R/04-literature" | tar -xf - -C "$W"
git archive HEAD "$R/05-peer-review" | tar -xf - -C "$W"
cd "$W"
export PYTHONPATH=src
python3 -B -m unittest discover -s tests -v
python3 -B -m collatz_research.parity_words --max-length 80 --method pruned --out-dir tmp2
cmp tmp2/parity_word_pruned_J80.csv results/phase2/parity_word_pruned_J80.csv
python3 -B "$R/01-audit/check.py" > audit.log
g++ -std=c++17 -O3 "$R/01-audit/records.cpp" -o records
./records >> audit.log
diff -u "$R/01-audit/checks.txt" audit.log
python3 -B "$R/01-audit/rises.py" > risesA.log
tail -n +2 risesA.log | diff -u "$R/01-audit/witnesses.txt" -
python3 -B "$R/02-continuation/verify.py" --full
python3 -B "$R/03-alternatives/verify.py"
python3 -B "$R/04-literature/verify_survival.py"
python3 -B "$R/04-literature/verify_restart.py"
```

Volitelná kontrola původu dat vyžaduje navíc checkout [Marshall](https://github.com/LeeMarshall1113/collatz-m-cycles/tree/4c5dfafd793e408578ef41d1608aee876587e40d) na uvedeném SHA. V proměnné `MARSHALL` musí být jeho kořen obsahující adresář Collatz. V mém běhu byly staženy potřebné soubory z tohoto commitu.

```bash
python3 -B "$R/05-peer-review/cuts.py" "$MARSHALL" "$R/02-continuation" "$R/04-literature"
```

Program čte literály B a D bez spuštění cizího Pythonu a porovnává řádky Lean včetně pořadí. Odpovídá 105 dvojic a 13 trojic. Pro stejné řezy všech 118 řádků stačí k 117, samotný tento test nestačí k 118.

## 3. Co skutečně proběhlo

- **M.** 141 ze 141 testů prošlo, 33,351 s. Při skládání pracovního výběru nejprve chyběly datové soubory. Po doplnění a regeneraci 31 zdrojů v exp_range v pořadí gen_valid_exp.py, gen_range_exp.py ALL, gen_sort_exp.py odpovídají všechny soubory včetně expected.json původním hashům. Samostatný úplný výpočet fáze 2 pro $J=80$ navštívil 316 394 405 uzlů za 512,878 s a CSV se shoduje po bajtech.
- **A.** check.py a records.cpp dohromady shodné s checks.txt, sedm velkých maxim v rises.py shodných s witnesses.txt. Přímý průchod do 1 z 999 999 zdrojů od 2 do milionu, 593 oken z 550 zdrojů, skupiny $(8,5),(27,17),(46,29),(54,34),(65,41),(73,46),(92,58)$ s počty 5, 50, 231, 2, 244, 56, 5. Posledních pět má délku 92, přesně tím se liší tento soupis od 588. V něm 38 s nejvýše sedmi běhy. 842 řezů, 36 kratších CRT, z toho 16 s přímou inverzí, 900 018 dotazů na zpoždění. Do $10^8$ všech 15 rekordů včetně $p=85387433$ se zpožděním 69, první společný stav 39772919.
- **B.** Všech deset protokolů včetně plného přepočtu GMP se shodovalo. 21 bodů G a dvě širší meze H, 32 malých srovnání. Dále 8 232 realizací s 130 zásahy pevného bodu, $B_4(20)=32$, 35 076 rozdělení různých prefixů, 20 237 zásahů menšího zdroje, 1 327 zpětných kontrol a devět prahů. Experiment s dvojicemi viz vlastní controls.py.
- **C.** verify.py vrátil přesnou shodu, včetně racionálních cyklů a 806 784 cest s mezerami do délky 6, z nich 379 260 lichých cen. Rotace se počítají zvlášť. 49 152 afinních transportů, 512 nulových skoků a 32 zásahů. Výškové testy na 98 304 řezech a 21 000 kontrolách rekurence jsou kontroly identit. Pro C4 vyšly dvojice počtů bez prvního poklesu 14/15, 129/175 a 1 444/1 741 pro základní a upravenou funkci. Případ $m=5294$ vydrží minimálně 8 408 kroků.
- **D.** Oba programy prošly. 112 případů hranic okna včetně sudého konce, přesné záporné ztráty, šest intervalů, sedm řetězců, záporné kontroly a svědek $1240+707+212=2159$. D ověřuje důsledky importovaných tabulek, jejich pokrytí testuje zejména úplná kontrola B.

## 4. Kontrola algoritmů a chyb

**Fáze 2.** Při prefixu délky $t$ a váhy $q$ má prodloužení o $s$ bitů váhy $p$ zbytek nejvýše $3^pR+2^{t+s-p}(3^p-2^p)$. Přesun jedničky doprava přes nulu zvýší její příspěvek, proto stačí jedničky na konci. Při kladném $2^{t+s}-3^{q+p}$ musí být počátek nejvýše tento zbytek dělený rozdílem. Oba koeficienty rostou s $p$ a samostatná maxima přes $s$ dávají bezpečnou horní mez. Uzel se vyhodnotí před řezem, nejmenší zástupce je nejméně 3 a pro odříznutí je nutná **ostrá** nerovnost. Rovnost krajů okna se zachová. Program používá celočíselné součiny a zlomky.

**Zpoždění.** A značí všechny nové stavy až po nalezení prvního průniku s dřívějšími drahami. Značení předem by mohlo vložit samotný zkoušený start. Po průniku stačí indukčně dříve označený celý ocas. Počet již dokončených návratů plus indikátor rozpracovaného stoupání je neklesající štítek. Poslední sloupec označuje hodnotu, nikoli příchozí hloubku. C++ kontroluje $3v+1$ před násobením a limit kroků způsobí chybu. Pozitivní liché vstupy vylučují nulový argument počítání koncových nul.

**Dva a tři běhy v B.** Pro $n=2^ka-1$, $D=N-k$, délku mezery $l$ a druhou délku $h$ platí $a\equiv c(1-2^l)\bmod 2^{l+h}$, $c=3^{-k}$. Při $l<D$ je nutná shoda bitových oken na pozicích $D-l,D$ až na výpůjčku 0 či 1. Šířka nejvýše $\min(18,B+1-N)$ je bezpečná. Při $l\ge D$ je dolní část $a$ určena, horní $H$ se čte v 63 bitech. Nenulový zbytek určuje valuaci $z$, další test pracuje modulo $2^{63-z}$. Nulu nebo nevyřešený případ je nutné simulovat. Přetečení neznaménkové aritmetiky v tomto mezivýpočtu zachová požadované nízké bity. U trojic se obdobně kontrolují obě možné přihrádky a všechna opakování klíče, nejdelší mezera stačí po vynulování posouvaného členu. Na hraničních stavech se simuluje rovnou. Přísnost vyloučení je zásadní, maximum z vyfiltrovaných kandidátů pod nedosaženým prahem není maximum celé domény. Vlastní výpočet vyhledává i dosažení nižšího přesného maxima. Detaily v [CYCLES.md](CYCLES.md).

**Číselná přesnost.** Kde závěr závisí na znaménku, má přednost celočíselný certifikát, racionální interval nebo explicitní chyba řady. Desetinné ilustrace nejsou rozhodovacími testy. Čítače a šířky polí byly kontrolovány pro spuštěné rozsahy. Úplnost velkých prohledání plyne z příslušného pokrytí a správnosti programu. Hrubá síla v malých případech odhalí některé chyby, sama tuto úplnost nedokazuje.

## 5. Omezení

Nevykonal jsem znovu všechny historické verifikátory 5.6–47 ani původní 2 442 294 660 kroků skenu fáze 3. U druhého potvrzuji řádky, princip důkazu konečnosti a shodu malého soupisu. Záznam A o úplnosti mimo soupis zůstává samostatným vstupem. U 5.47 je zopakován model z měřených časů, nikoliv nový benchmark. Ověřil jsem [historický výpis Lean](https://github.com/Polik9000/Collatz-conjecture/actions/runs/49485262190/job/152379231097) a shodu relevantních částí stromu, nikoli nové sestavení. V prostředí nebyl Lean ani Lake. Nepřepočítal jsem distribuovanou verifikaci $2^{71}$, všechny body 135 ani vnější formální důkazy. Žádný z předaných souborů nemění starší výsledky.

## 6. Dodatečný běh pro mez 122

Po základním běhu všech šesti kontrol jsem samostatně spustil další tři úlohy níže a znovu ověřil rozšířený výpočet v [cuts.py](cuts.py) v obou režimech. Původní běh trval na dodatečných třech úlohách přibližně 12, 37 a 272 sekund. [extended.txt](extended.txt) uchovává znění výsledků včetně svědků. Výchozí režim přehrává i tyto svědky, úplný výpočet všech tří mezí se přidá argumentem `--extended`.

```bash
bash research/astra-review/05-peer-review/run.sh --extended
```

Tři doplňující výpočty samostatně po kompilaci dle §1

```bash
{
    /tmp/review-rises 3 2228 2246
    /tmp/review-rises 4 201 221
    /tmp/review-rises 4 326 349
} | diff -u extended.txt -
```

Závěrečný seznam má 63 přímo ověřených svědků. Úplná pokrytí G pro dvojice včetně nejvyššího $N=647476$ vyžadují navíc běh B s `--full` podle §2 nebo přijetí příslušných už existujících vět. Samotný skript v tomto adresáři znovu nehledá dvojice do 647 476 bitů.
