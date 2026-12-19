# Kam pokračovat ve výzkumu Collatzovy domněnky

**Výzkumný report • 18. prosince 2026**

Výchozí [`main`, `3a95b0bc17deb45e6588c5090c756ea249f16805`](https://github.com/Polik9000/Collatz-conjecture/commit/3a95b0bc17deb45e6588c5090c756ea249f16805) • větev `astra/research-continuation`

**Verdikt.** Pokračování má smysl ve třech konkrétních otázkách. Nejlépe ověřitelný výstup je kratší argument pro vyloučení malých počtů lokálních minim v cyklu. Největší matematický dosah může mít omezení opakujících se paritních vzorů. Třetí směr zpřesňuje podmínky, za nichž se mohou setkat dvě různé dráhy. Ani jeden dnes nedává důkaz či protipříklad k celé domněnce.

Uvádím zde vlastní závěry a míru ověření. [Historie a klasifikace](HISTORY.md) rozlišuje, co pochází z projektu. Pět připojených kapitol obsahuje plné argumenty, zdrojový kód, výsledky i neúspěšné pokusy. Technické kapitoly jsou anglicky v souladu se zbytkem repozitáře. Historické soubory jsem neměnil. Výstupy souběžných auditů jsem nepoužil.

## 1. Rozhodnutí podle směrů

| Směr | Co se podařilo | Doporučení a nejbližší test |
|---|---|---|
| [C — více minim v jednom cyklu](cycles/README.md) | Důkaz na papíře s přesnou konečnou kontrolou pro $m\le117$, rozšířený dvěma výpočty na $m\le119$. Další podmíněná implikace pro 135. | **CONTINUE**. Převést nejprve 117 do Leanu se stávajícími tabulkami. |
| [D — složitost paritního slova](defects/README.md) | Důkaz pomocí věty o podprostorech. Pro pevné $r$ je $B_r(N)=N+o(N)$. U paradoxních úseků délky $j$ roste počet lichých běhů rychleji než $\ln j$. | **CONTINUE**. Získat efektivní chybu už pro dva běhy a určit, kde se argument rozpadá pro rostoucí $r$. |
| [M — oddělení zdrojů před setkáním](mergers/README.md) | Důkaz při omezeném počtu odlišných exponentů a subexponenciální výšce referenční dráhy. Velikost mezery v bitech musí dosahovat téměř celého součtu exponentů. | **CONTINUE** s omezeným cílem. Zjistit, zda stačí kontrolovat výšku v místech změn. |
| [V — počet návštěv nízkých hodnot](visits/README.md) | Důkaz vylepšující hranici z 5.24 na $N^{21/20}$ při zachování úspory $O(N^{999/1000})$. | **PIVOT**. Měřit dobu návratu z velkých hodnot. Další ladění samotného exponentu neřeší návštěvy nad mezí. |
| [W — menší předchůdci na počátečním růstu](windows/README.md) | Elementární důkaz většího nutného zpoždění. Pro dost velkou ternární dělitelnost lze přidat 30 kroků pomocí malého konečného výpočtu. | **PIVOT**. Studovat vstupy do pozdějších úseků, které neprocházejí původním vrcholem. |

Za **B** považuji prokázaný strukturální obsah těchto výsledků. Z hlediska návrhu konečného certifikátu splňuje C117 cíl této práce, ale označení „ověřeno v Leanu“ patří zatím původnímu výsledku 114. **STOP** platí pro opakování téhož testu s pevnou hloubkou a pevným oknem z 5.38. **PAUSE** platí pro samotnou optimalizaci řazení z 5.47, dokud nový prototyp neprokáže přínos v celém kontrolním programu. Tyto dva závěry mají omezený rozsah.

## 2. Proč je vyloučení cyklů užitečné a co přesně znamená

Používám zkrácenou mapu $T(x)=x/2$ pro sudé a $(3x+1)/2$ pro liché. U kladných celých čísel je selhání domněnky ekvivalentní existenci netriviálního cyklu nebo dráhy unikající do nekonečna. **Důkaz.** Opakování stavu odstartuje periodický ocas. Bez opakování lze každou konečnou množinu navštívit jen konečněkrát. Vypuštění povinného sudého kroku po liché operaci nemění dosažení jedničky.

V cyklu označuje $m$ počet lokálních minim, tedy počátků bloků lichých vstupů po sudém vstupu. Počet všech lichých kroků je $K$, perioda ve zkrácené mapě je $p$. Tyto tři veličiny se nesmějí zaměňovat. Tabulka $B_r(N)$ udává maximální součet délek prvních $r$ lichých běhů z lichého $n<2^N$.

**Důkazový nápad.** Každé dost malé minimum omezuje, jak rychle mohou růst následující minima. Jestliže je malých minim několik, rozřežu cyklus ve všech vybraných místech. Největší možný součet horních mezí dostanu soustředěním volných kroků do jednoho úseku. Z toho vyplývají různé dolní meze pro nejmenší, druhé nejmenší a další minima. Čím větší jsou, tím méně mohou dohromady přispět k rozdílu
$$0<p\ln 2-K\ln 3<\sum_i1/n_i.$$
Z druhé strany poskytne jediná dvojice sousedních zlomků dolní mez rozdílu pro celý rozsah $K$. Stačí sedm rozsahů do $10^{100}$ a samostatný důkaz pro nekonečný zbytek. Výpočet nemusí vyjmenovávat jednotlivé dvojice $(K,p)$.

Například pro $205632218873398596256\le K<7941964418702608664581$ vyjde při $m\le119$ dolní mez $2^{74}$ pro první minimum, $2^{75}$ pro druhé a $2^{88}$ pro všechna zbývající, jsou-li přítomna. Proto je po násobení $2^{71}$ horní mez rozdílu $1/8+1/16+117/131072<0{,}189$. Zlomky dávají dolní mez větší než $0{,}210$. Rozpor vylučuje celý interval. Úplný [důkaz a hraniční případy](cycles/README.md) obsahují ostatní intervaly i kontrolu zaokrouhlení.

### Síla jednotlivých závěrů

| Vyloučeno do $m$ včetně | Vstupy a úroveň kontroly |
|---:|---|
| 114 | Historický výsledek [5.43–5.44](../../../docs/phase5.44-report.md) ověřený v Leanu za předpokladu konvergence do $2^{71}$. Tento build jsem znovu nespouštěl. |
| 117 | Stejný vstup o konvergenci. 21 stávajících tabulkových hodnot jsem nezávisle přepočítal v C++/GMP. Pro velká $K$ stačí projektový výsledek `EffMeasure100`. |
| 118 | Navíc samostatně přepočítaná horní mez $B_3(3499)\le3539$. Stále stačí `EffMeasure100`. |
| 119 | Přidává se $B_3(5582)\le5622$ a pro nekonečný zbytek používám Simonsovo a de Wegerovo lemma 12. Všech 23 potřebných tabulkových nerovností jsem ověřil. Jde o výpočetně podpořený argument mimo Lean. |
| 135 | Samostatná podmíněná implikace s 29 tabulkovými nerovnostmi a lemmatem 12. Ověřil jsem původ hodnot a důsledek, nikoli všechny velké výpočty, zejména čtyři běhy. |

**Externí vstupy.** [Bařinův článek](https://doi.org/10.1007/s11227-025-07337-0) a [projekt ověření](https://pcbarina.fit.vut.cz/) uvádějí rozsah pod $2^{71}$. Samotná mocnina dvou konverguje dělením. Tuto masivní verifikaci zde neopakuji. Pro logaritmickou dolní mez používám [Simons–de Weger, verze 1.44, lemma 12](https://math.deweger.net/papers/%5B35a%5DSidW-3n%2B1-v1.44%5B2010%5D.pdf). [Hercherova práce](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html) je důležitý historický referenční bod.

**Srovnání s veřejnou literaturou.** [Marshallův připnutý repozitář](https://github.com/LeeMarshall1113/collatz-m-cycles/tree/4c5dfafd793e408578ef41d1608aee876587e40d) uvádí výpočet do 133. [Rukopis rStation 206/v1](https://rstation.ai/problems/collatz/papers/206/v1) hlásí 166 a také pracuje s úseky mezi minimy. Sám uvádí, že výsledek není recenzovaný ani formálně ověřený. Jeho přílohy jsem neauditoval. Hodnota této práce je v malém souboru kontrolovatelných vstupů a ve společném vyloučení celých intervalů. Světový rekord ani prvenství metody netvrdím.

## 3. Které směry mohou zasáhnout i únik do nekonečna

**Důkaz D.** Paritní slovo délky $L$ složené z omezeného počtu opakujících se úseků s celkovou délkou základních slov $o(L)$ vyžaduje start s alespoň $L-o(L)$ bity. Výjimkou jsou přesné pevné body příslušných afinních map. Například opakování 10 ze startu 1 ukazuje, proč je výjimka nutná. Kombinace s rozdělením paradoxního úseku ve vnitřním minimu zvyšuje dolní mez na počet běhů z logaritmické na nadlogaritmickou. Ani to nevylučuje slova s počtem běhů úměrným délce. Příbuzný [rukopis o skupinách růstů](https://rstation.ai/problems/collatz/papers/174/v1) uvádí kvantitativně silnější odhad pro svou statistiku. Výhodou D pro projekt je použití i na měnící se základní slova.

**Podmíněný důkaz M.** U liché mapy $U(x)=(3x+1)/2^{v_2(3x+1)}$ nechť se dvě dosud nespojené dráhy liší pouze v pevném počtu exponentů. Pokud logaritmus největší hodnoty první dráhy je $o(j)$, musí být rozdíl startů alespoň $2^{A_j-o(j)}$, kde $A_j$ je součet prvních $j$ exponentů první dráhy. Pro obecný únik nemáme výškovou hypotézu ani důvod, proč by muselo být změn málo. Obě omezení jsou v závěru zachována. D a M aplikují [větu o podprostorech](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf) na odlišné celočíselné souřadnice. Experimenty ověřují identity, nikoliv asymptotické prahy této věty.

**Důkaz V.** Na jedné neopakující se dráze označme počet stavů do $X$ jako $F(X)$. Rekurze v dyadických hladinách dává
$$F(X)\ll X^{H_2(\log_3 2)}/\sqrt{\log(2X)}.$$
Pro návštěvy $x+1=2^Dv$ s $3^D=O(N^{1/1024})$ z toho vychází mez $O(N^{999/1000})$ pro $v\le N^{21/20}$. Při vyšších hodnotách zůstává přesně stejná logická mezera jako v 5.24. Odhad nepopisuje čas strávený nad tímto prahem.

**Důkaz W.** Pro $y\equiv1\bmod3$, $D=v_3(y-1)$ a vrchol $(4y-1)/3$ platí pro menší zdroj z množiny $P$ při vstupu po $r\ge1$ krocích na $i$-té místo úvodního růstu
$$r-i\ge D+2+\mathbf1_{D\ge2}.$$
Pro $D\ge234$ vychází $r-i\ge D+31$. Příklady s $D=1,2$ dosahují první meze. V [5.38, část 4](../../../docs/phase5.38-report.md) je při $P_b(v)=(2^bv-1)/3$ chyba v konstantě. Správně $P_1(4v+1)=4P_1(v)+5/3$. Původní dolní nerovnost proto zůstává platná. W je negativní informace o dosahu krátkých zpětných cest. Delší nutná cesta k menšímu zdroji sama o sobě nezaručuje jeho existenci.

## 4. Experimenty a reprodukce

| Kde jsou data | Skutečně provedený test | Co mohlo vyvrátit tvrzení |
|---|---|---|
| [C, přepočet](cycles/rises.txt), [filtry](cycles/FILTERS.md) | 32 úplných malých maxim, 21 základních bodů, další dvě horní meze. Pro 3499 a 5582 bylo simulováno 9 740 269 a 27 726 534 kandidátů včetně případných opakování. | Skutečný start porušující mez, chybějící přenos při odečtu, neúplné pokrytí koncových případů. [Samostatné dolní příklady](cycles/witnesses.txt) dávají intervaly 3519–3539 a 5604–5622. |
| [C, první metoda](cycles/check.txt), [druhá metoda](cycles/cross.txt) | Dvě různá rozvinutí logaritmů, obálka výšek oproti dynamickému programu nad součty a všemi rozklady. | Špatné znaménko logaritmické formy, mezera v intervalech nebo příliš vysoký součet. Stejná sada 23 bodů nestačila těmito testy na 120. [Negativní kontroly](cycles/negatives.txt) selhaly podle očekávání i po odebrání nejvyššího tříběhového bodu nebo oslabení dolní meze. |
| [D](defects/results.txt) | 8 232 identit, z toho 130 s nulovým výsledkem, a enumerace maxim pro 1–4 běhy. | Nulový výsledek ukazuje nutnost kontroly pevného bodu. $B_4(20)=32$ vyvrací univerzální přídavek 10. |
| [M](mergers/results.txt) | 446 545 nespojených prefixů, 76 391 kontrol se dvěma či méně změnami, 150 případů blízko hranice. | V 1 619 případech neplatil naivní konečný odhad bez ztráty v exponentu. Dráhy z 1 a 5 ukazují nutnost vyloučit splynutí. |
| [V](visits/results.txt) | Všechny paritní kódy do délky 16 a 35 076 rozdělení konečných prefixů bez opakování. | Opakující se cyklus 1, 2 vyvrací rozšíření na obecné počty návštěv v čase. |
| [W](windows/results.txt), [delší zpoždění](windows/deeper.txt) | 20 237 zásahů menšího zdroje, 1 327 nezávislých zpětných kontrol a devět prahů pro delší zpoždění. | Vstup s menším zpožděním než dovoluje W. Nulová hloubka má vlastní protipříklad. |

Z kořene repozitáře lze spustit následující příkazy. První kontroluje uložené výstupy čistě v Pythonu. Druhý navíc sestaví a spustí kontrolu tabulek C117–C119. Používá Linux, 64bitový `unsigned long`, GCC s C++17 a GMP včetně hlaviček. Kontrola tabulek pro C135 zůstává mimo tento příkaz.

```bash
python3 research/astra-review/02-continuation/verify.py
python3 research/astra-review/02-continuation/verify.py --full
PYTHONPATH=src python3 -m unittest discover -s tests -v
for n in 15 24 32 38 39 43 44; do
  PYTHONPATH=src python3 "results/phase5.$n/verify.py" || exit 1
done
```

V tomto běhu prošlo všech 141 původních jednotkových testů, sedm uvedených původních verifikátorů ve výchozím režimu a nové kontroly. Výpočetně drahé části jsem provedl po částech, základní body dvakrát a dva doplňující výpočty po obnovení prostředí stejným algoritmem s šířkou 25. Přenosný kontrolní skript porovnává výstupy s verzovanými soubory. Nepoužívejte optimalizaci Pythonu `-O`, verifikátory využívají `assert`.

S čistou lokální kopií Marshallova repozitáře na `4c5dfafd793e408578ef41d1608aee876587e40d` lze navíc spustit `python3 research/astra-review/02-continuation/cycles/sources.py /cesta/ke/kopii`. Tato kontrola porovnává čísla se zdrojovými soubory. Nedokazuje správnost všech původních programů.

## 5. Další výzkum a rozhodovací kritéria

1. **Formalizace C117.** Dokázat v Leanu rozdělení cyklu do úseků, horní mez přes pořadí minim a determinantovou nerovnost. Použít stávající `grid111_ok`, `grid3_114_ok` a `EffMeasure100`. Cílem je výrok s jedinou hypotézou o konvergenci do $2^{71}$ a audit axiomů. Teprve potom má smysl platit za další velký formální výpočet.
2. **Efektivní D.** Pro dva běhy cílit na efektivní odhad $B_2(N)\le N+E(N)$ s $E(N)/N\to0$. První přínos by byl explicitní práh pro jednu pevnou relativní chybu. Při neúspěchu určit, které výjimečné podprostory nelze účinně odstranit. Prosté zvětšování výpočetních tabulek tuto část neřeší.
3. **M při velkých výškách.** Oddělit cenu skutečných změn od výšky celého úseku. První test má hledat případy s vysokou špičkou mezi změnami a nízkými stavy při změnách. Pokračovat, pouze pokud odhad pracuje se stejnou množinou cest jako potřebná dolní mez hmotnosti.
4. **V a W ponechat jako omezení dalších návrhů.** Od nového postupu vyžadovat buď kontrolu času ve vysokých stavech jedné dráhy, nebo argument pro skutečný vstup do pozdějšího úseku na stejném zdroji. Další rodina libovolně dlouhých konečných ukázek s měnícím se startem zde nestačí.

**Co by změnilo celkové hodnocení.** Vyloučení všech netriviálních cyklů by stále ponechalo únik. K úplnému řešení by stačilo například ukázat, že každý kladný start nad 1 někdy klesne pod sebe, a použít silnou indukci. Žádný zde získaný odhad takový pokles nevynucuje. Nejbližší obhajitelný cíl je ověřitelná matematická práce o omezeních možného protipříkladu.
