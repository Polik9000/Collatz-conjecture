# Dá se Collatz převést do geometrie?

Tobiáši, ptal ses, jestli by se Collatzův problém nedal přeložit do geometrie a zkusit něco opravdu nového. Vyzkoušel jsem čtyři geometrické pohledy. U každého jsem něco spočítal a nakreslil a pak ho poslal přes jeden přísný filtr.

## Filtr: 3n+1 proti 3n−1

Používáme zkrácené zobrazení T(n) = n/2 pro sudé n a T(n) = (3n+1)/2 pro liché n. Jeho "dvojče" je T(n) = (3n−1)/2 pro liché n. To je totéž co 3n+1 na záporných číslech, protože platí T₋₁(n) = −T₊₁(−n).

* U 3n+1 známe na kladných číslech jen cyklus {1, 2}.
* U 3n−1 existují další cykly: 5 → 7 → 10 → 5 a cyklus délky 11 přes 17, 25, 37, 55, 82, 41, 61, 91, 136, 68, 34.

Pokud nějaký pohled vypadá pro obě verze stejně, nemůže dokázat, že 3n+1 nemá další cykly. Takový důkaz by totiž fungoval i pro 3n−1, a tam je to prokazatelně nepravda. Takový pohled je pak jen hezké přeformulování. Užitečný je jen pohled, ve kterém se obě verze nějak liší.

Skóre slibnosti: 0 = nic nového, 1 = je tam skutečný rozdíl, ale známý a už vytěžený, 2 = stojí za další práci, 3 = vypadá jako nová cesta.

---

## A. Komplexní dynamika (fraktální obrázek)

**Co to je.** Collatzovo zobrazení lze rozšířit na všechna komplexní čísla jedním hladkým vzorcem (Letherman, Schleicher a Wood):

f(z) = z/2 · cos²(πz/2) + (3z+1)/2 · sin²(πz/2).

Pro sudé celé z je sin = 0, takže vyjde z/2. Pro liché z je cos = 0, takže vyjde (3z+1)/2. Mezi celými čísly vzorec plynule "přechází". Pak můžeme kreslit, kam která komplexní čísla při opakování f utečou, jako u Mandelbrotovy množiny.

![Komplexní rozšíření](A_complex_escape.png)

Šedá místa utíkají do nekonečna, tyrkysová jdou do 0, tmavě modrá do cyklu {1, 2}, žlutá do necelého 2-cyklu, fialová k jinému atraktoru. Červené tečky jsou celočíselné cykly, které odpuzují.

**Co jsme spočítali.**

1. *Multiplikátor cyklu.* U cyklu dynamika rozhoduje podle součinu derivací f′ po celém cyklu. Derivace je f′(z) = 1/2 + sin²(πz/2) + (z + 1/2)·(π/2)·sin(πz). V celém čísle je sin(πn) = 0, takže člen s π vypadne. Zbude f′(n) = 1/2 pro sudé a 3/2 pro liché n. Pro cyklus délky k s u lichými členy tedy vyjde přesně **multiplikátor = 3^u / 2^k**. Ověřil jsem to i numericky (`a_results.txt`):
   * 3n+1, cyklus {1, 2}: 3/4 < 1, tedy přitahuje.
   * 3n−1, cykly {1}, {5, 7, 10} a cyklus přes 17: 3/2, 9/8 a 2187/2048, vše > 1, tedy odpuzují.
2. *Rozdíl mezi ±1 je jen zrcadlo.* Platí f₊₁(−z) = −f₋₁(z). Dolní obrázek je proto přesně horní obrázek převrácený zleva doprava. Cykly 3n−1 jsou cykly 3n+1 na záporné straně.
3. *Proč kladné cykly přitahují.* Pro každý cyklus platí přesná rovnost 2^k / 3^u = součin (1 + 1/(3n)) přes jeho liché členy. U 3n+1 jsou všechny činitele větší než 1, takže 3^u < 2^k a **každý kladný cyklus 3n+1 musí přitahovat**. U 3n−1 je to naopak, takže každý kladný cyklus odpuzuje. To je skutečný rozdíl mezi ±1!
4. *Dá se z toho cyklus vyloučit?* Z teorie komplexní dynamiky víme, že v okolí každého přitahujícího cyklu musí ležet nějaký "kritický bod" (místo, kde f′ = 0). Kdyby funkce měla jen málo kritických bodů, cyklů by mohlo být jen málo. Jenže f jich má nekonečně mnoho, na úsečce (0, 60] jsem jich našel 60. Z nich 56 končí v cyklu {1, 2} a 4 v **necelém** přitahujícím cyklu {1,1925…; 2,1387…}, který žádné Collatzovo číslo neobsahuje (Chamberland ho znal už v roce 1996). Rozšíření tedy samo vyrábí "falešné" atraktory a kritických bodů je dost pro libovolně mnoho cyklů.

**Verdikt filtru.** Rozdíl existuje (přitahuje / odpuzuje), ale počet kritických bodů žádný cyklus nevyloučí. Navíc hypotetický velký cyklus 3n+1 by měl multiplikátor nesmírně blízko 1 (viz pohled D), takže by byl "skoro neutrální" a obrázek by ho neodhalil.

**Skóre: 1.**

---

## B. Číslice v šestkové soustavě jako buněčný automat

**Co to je.** V soustavě o základu 6 je dělení dvěma *lokální* operace: n/2 = 3n/6, takže stačí každou číslici vynásobit 3 a posunout. Nová číslice závisí jen na dvou sousedních starých číslicích (přenos je nejvýš 2 a nikdy se dál nešíří). Kari a Stérin s Woodsem z toho udělali buněčný automat, něco jako Conwayova hra života na jedné řádce. Collatzova posloupnost je pak obrázek "řádek pod řádkem".

**Co jsme spočítali.**

1. Ověřil jsem, že pravidlo "nová číslice = (3·soused vpravo mod 6) + ⌊3·číslice/6⌋" dává přesně n/2 pro všechna sudá n < 200 000.
2. Nakreslil jsem časoprostorový diagram pro stejný start (15místné číslo) u obou verzí:

![Šestkový diagram](B_base6_spacetime.png)

Oba obrázky vypadají jako stejný druh šumu, číslo se v průměru zkracuje stejně rychle.

3. **Hledání lokálního "potenciálu".** Zkusil jsem najít veličinu V(n) složenou jen z lokálních informací: pro každý vzorek 1 až 4 sousedních číslic (včetně okraje čísla) jedna váha, V = součet vah všech výskytů. Chtěl jsem, aby V po k krocích vždy kleslo: V(Tᵏ(n)) ≤ V(n) − 1 pro všechna n od 3 do 3000. To je úloha lineárního programování (LP), tedy soustava nerovnic s neznámými vahami. Pak jsem nalezené váhy otestoval na nových číslech 3000 až 12 000.

![LP potenciály](B_lp_potentials.png)

* Pro okna délky 1 až 3 (až 399 vah) je úloha **neřešitelná pro obě verze**. Nejlepší kompromis porušuje podmínku u zhruba 3 až 75 % tréninkových čísel, u 3n+1 i 3n−1 skoro stejně.
* U 3n−1 je neřešitelnost samozřejmá, pokud nevynechám body cyklů (po cyklu nemůže nic pořád klesat). Proto jsem v porovnání body cyklů vynechal, aby šlo o férové srovnání.
* Pro okna délky 4 (2401 vah) se úloha na tréninkových číslech vyřešit dá, ale **u obou verzí stejně**, a na nových číslech pak V neklesá u 9 až 18 % z nich. Jde tedy o "naučení nazpaměť", ne o skutečný zákon.

Všechna čísla jsou v `b_lp_results.txt`.

**Verdikt filtru.** Žádný rozdíl mezi ±1. Důvod je jednoduchý: lokální okno vidí jen pár posledních číslic, ale čísla tvaru 2^k·j − 1 rostou k kroků za sebou a takový "potenciál" je neuhlídá.

**Skóre: 0 až 1** (obrázek je krásný a do školní práce se hodí, jako důkazová metoda zatím nic).

---

## C. 2-adická čísla a Lagariasova konjugace

**Co to je.** Collatz se dá rozšířit na 2-adická čísla, tedy "čísla s nekonečně mnoha binárními číslicemi doleva". Tam je zobrazení krásně pravidelné. Lagarias dokázal, že zobrazení Φ, které číslu x přiřadí posloupnost parit (sudé/liché) jeho trajektorie, je bijekce a převádí T na obyčejný posun číslic. Obrázek kreslím přes "Monnovu mapu": binární číslice se zrcadlově čtou jako desetinné číslo v [0, 1].

![2-adický pohled](C_2adic.png)

Nahoře graf T, dole graf Φ. Levý sloupec je 3n+1, pravý 3n−1. Zelené body jsou malá kladná čísla, červené jejich záporné protějšky.

**Co jsme spočítali.** Přesně jsem ověřil T₋₁(x) = −T₊₁(−x) pro |x| < 5000 a Φ₋₁(x) = Φ₊₁(−x) pro všechna x < 2¹³. Pravý sloupec je tedy levý sloupec, ve kterém se jen přejmenují body přes x ↦ −x. To je posunutí, které zachovává vzdálenosti v 2-adické geometrii.

**Kde vstupuje kladnost.** Každé periodické slovo parit w (délka k, u jedniček) má v 2-adických číslech přesně jeden periodický bod x_w = N_w / (2^k − 3^u), kde N_w je kladné celé číslo. Ve 2-adickém světě má tedy 3n+1 cyklů nekonečně mnoho (každé slovo jeden). Otázka je jen, kdy je x_w kladné celé číslo. Znaménko určuje jen znaménko 2^k − 3^u. Kladnost proto vůbec není vidět v 2-adické geometrii, je to otázka o reálných číslech. To vede přímo na pohled D.

**Verdikt filtru.** Obě verze jsou totožné až na symetrii. 2-adická geometrie mezi nimi z principu nerozliší.

**Skóre: 0.**

---

## D. Moje vlastní: cykly jako body mřížky u přímky se sklonem log₂3

**Co to je.** Každý cyklus má dvě čísla: délku k a počet lichých kroků u. Nakreslíme ho jako bod (k, u) v rovině. Z rovnosti v pohledu A (2^k / 3^u = součin (1 ± 1/(3n))) plyne:

* cyklus 3n+1 musí ležet **pod** přímkou u = k / log₂3 (protože 2^k > 3^u),
* cyklus 3n−1 musí ležet **nad** ní,
* a čím větší jsou členy cyklu, tím **blíž** přímce bod musí být. Přesně: označme δ = |k·ln 2 − u·ln 3|. Pak nejmenší člen m cyklu splňuje m ≤ u/(3δ) u 3n+1 a m ≤ u/(2δ) u 3n−1.

Tady se také potkávají A a D: multiplikátor cyklu z pohledu A je přesně e^(−δ) nebo e^(+δ).

**Co jsme spočítali.**

1. Prošel jsem **všech 2²¹ slov parit délky do 20** a pro každé zkontroloval, zda 2^k − 3^u dělí N_w (`d_results.txt`). Výsledek: 3n+1 má jen cyklus {1, 2} v bodě (2, 1). 3n−1 má přesně tři primitivní cykly: (1, 1) s členem 1, (3, 2) s 5, 7, 10 a (11, 7) s cyklem přes 17. Nic dalšího do k = 20 neexistuje.
2. Pro každé k do 200 jsem spočítal, jak blízko se dá k přímce dostat zespodu a shora, a z toho horní mez pro nejmenší člen cyklu:

![Mřížka a přímka](D_lattice.png)

Vpravo jsou meze pro obě strany zhruba stejně velké (do k = 200 nejvýš asi 3 300 pro 3n+1 a 12 700 pro 3n−1), zatímco 3n+1 je počítačově ověřeno do 2^68. Proto cyklus 3n+1 musí být obrovsky dlouhý. Tohle je přesně známá cesta, kterou Eliahou a Simons s de Wegerem došli k tomu, že netriviální cyklus by musel mít délku aspoň desítky milionů kroků (Eliahou 1993), a s dnešními ověřenými mezemi ještě mnohem víc.

3. Kde se strany liší: řetězový zlomek log₂3 = [1; 1, 1, 2, 2, 3, 1, 5, 2, 23, …]. Jeho nejlepší přiblížení k/u se střídají: 1/1 nad přímkou (3n−1), 2/1 pod (3n+1), 3/2 nad, 8/5 pod, 19/12 nad, 65/41 pod, 84/53 nad, 485/306 pod… Obě strany tedy mají nekonečně mnoho stejně dobrých přiblížení. Malé cykly 3n−1 vznikly díky tomu, že na straně "nad" leží velmi brzy dobrá přiblížení s malými čísly (1/1, 3/2 a 11/7). Pro velké k ale žádná strana nemá výhodu.

**Verdikt filtru.** Tohle je jediný pohled, kde je rozdíl ±1 opravdu vidět ("pod" nebo "nad" přímkou). Jenže je to rozdíl, který obě strany dělí férově napůl, a vede jen na dolní meze délky cyklu, ne na úplné vyloučení. Navíc se tím vůbec neřeší druhá polovina problému, totiž trajektorie, které utíkají do nekonečna.

**Skóre: 1** (skutečný, ale dávno vytěžený; pěkné téma na vysvětlení, proč jsou cykly tak vzácné).

---

## Shrnutí

| Pohled | Liší se 3n+1 od 3n−1? | Skóre |
|---|---|---|
| A. Komplexní fraktál | ano: kladné cykly 3n+1 přitahují, 3n−1 odpuzují; ale nic to nevylučuje | 1 |
| B. Šestková soustava, lokální potenciál | ne, LP dopadá pro obě verze stejně | 0 až 1 |
| C. 2-adická čísla | ne, přesně zrcadlo | 0 |
| D. Mřížka a přímka log₂3 | ano: pod / nad přímkou; dává jen meze délky cyklu | 1 |

Upřímný závěr: geometrie problém hezky ukazuje, ale ve všech čtyřech pohledech jsme došli ke stejnému místu. Celá informace o tom, proč by 3n+1 nemělo mít další cykly, je schovaná v tom, jak blízko se dá mocnina dvojky přiblížit mocnině trojky (2^k ≈ 3^u). Tohle je teorie čísel (lineární formy v logaritmech, Bakerova věta), ne geometrie. Nový obrázek by musel nějak "vidět" kladnost čísel, a ani jeden ze zkoušených to nedokázal jinak než přes tuto jednu nerovnost.

## Soubory

* `a_complex.py`: pohled A (multiplikátory, kritické body, obrázek), výstup `a_results.txt`
* `b_base6.py`, `b_lp4.py`, `b_plot.py`: pohled B (lokalita dělení, diagram, LP), výstup `b_lp_results.txt`
* `c_2adic.py`: pohled C (grafy a ověření symetrie)
* `d_lattice.py`: pohled D (výčet všech slov do délky 20, meze, řetězový zlomek), výstup `d_results.txt`

Každý skript běží pod minutu (celé LP v `b_base6.py` asi půl minuty). LP potřebuje `scipy`.
