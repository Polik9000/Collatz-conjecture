# Ověření zprávy „stav“ (oponentura, kolo 2)

Datum: 26. 12. 2026. Kontroloval jsem `kolo2/stav/README.md`, skripty a výstupy v této složce. Původní README jsem neměnil. Moje soubory mají v názvu `_overeni`.

Štítky: **[spočítáno]** přesná aritmetika, skript je tady; **[dokázáno]** důkaz je v textu; **[hypotéza]**; **[z paměti, neověřeno]** tvrzení o literatuře, které jsem nemohl zkontrolovat (web jsem nepoužil, viz oddíl 6).

## 0. Výsledek ve zkratce

* **Čísla sedí.** Všechny klíčové skripty jsem pustil znovu. Výstupy se shodují se zprávou do posledního čísla (liší se jen časy).
* **Certifikáty jsou správné.** Napsal jsem čtvrtou, na ostatních nezávislou kontrolu. Pravidla systémů odvozuje znovu z definice písmen a přirozená kola kontroluje symbolicky (sympy). Všech 22 certifikátů prošlo. Navíc jsem našel 23. certifikát, který zpráva neměla (3n−1, zkrácená verze, třída 3 mod 4).
* **Hlavní závěr o přepisování je přehnaný.** Zpráva tvrdí, že se znaménko v metodě projeví jen přes skutečné malé cykly 3n−1 (typ c). To neplatí. Systém T bez pravidla `f.→.` terminuje pro 3n+1 i pro 3n−1, a to ze stejného důvodu (dokázal jsem to ručně, oddíl 3.1). Pro 3n+1 má certifikát 3×3 za 17 s. Pro 3n−1 se certifikát nenašel (celkem přes 30 minut pokusů). Přirozené matice 3×3 s prvky do 3 i arktické 3×3 s prvky do 2 jsou pro 3n−1 dokonce UNSAT, pro 3n+1 SAT. Metoda tedy vidí znaménko i bez cyklu, ale jen jako umělou obtížnost kódování. Skóre 1 platí, zdůvodnění se musí opravit.
* **Dvě „opravy“ ve zprávě jsou samy chybné nebo neúplné.** (1) Že cykly 3n−1 přes 5 a 17 „odpuzují“, platí jen pro jeden konkrétní vzorec f(z). Jiné celé rozšíření Collatzova zobrazení má ve všech celých číslech derivaci 0, a pak všechny celočíselné cykly přitahují. (2) Zpráva píše, že v šestkové soustavě je T lokální. Není: číslice T(n) závisí na paritě n, tedy na poslední číslici.
* **Skóre:** nic nedostává 2 ani víc. F₂[t] snižuji z 1 na 0 (znaménko tam vůbec není). Ostatní skóre zůstávají.

---

## 1. Co jsem spustil znovu

Všechno přes `nice`, jedno jádro. Kopie skriptů běžely v pomocné složce, aby se nepřepsaly uložené soubory.

| skript | výsledek opakování | shoda se zprávou |
|---|---|---|
| `kontrola_literatury.py` (78 s) | výstup totožný s `kontrola_literatury_out.txt` | ano |
| `kontrola2.py` (30 s) | výstup totožný s `kontrola2_out.txt` | ano |
| `geometrie/a_complex.py` | totožný s `a_results.txt` | ano |
| `geometrie/b_base6.py`, `b_lp4.py` | totožné s `b_lp_results.txt` až na časy | ano: okna 1 až 3 porušují 90/2983 až 2237/2997 nerovnic, okna 4 selhávají na 9 až 17,6 % nových čísel |
| `geometrie/c_2adic.py` | `symmetry checks OK` | ano |
| `geometrie/d_lattice.py` | totožný s `d_results.txt` | ano |
| `prepis_scripts/check_sim.py`, `check_sim2.py`, `loops_minus.py`, `test_prover.py` | totožné výstupy | ano |
| `table1_vyber.py +1` pro `t.→2.`, `f1→0t`, `/0→/t` | dokázáno, 1×1 / 2×2 / 3×3, 0,1 / 0,2 / 9,2 s | ano |
| `table1_vyber.py −1` pro `t.→1.`, `f1→0t`, `/0→/t`, `t1→2f` | dokázáno, 1×1 / 1×1 / 3×3 / 3×3 | ano |
| `modk_vyber.py` full, 3n−1, třída 1 mod 4 | dokázáno za 3 s, stejná kola | ano |

Nezávisle (vlastním kódem, `kontrola_overeni.py`, O6 a O7):

* Cykly s minimem ≤ 2·10⁵ (Brentův algoritmus, jiný kód): 3n+1 jen {1}, 3n−1 minima 1, 5, 17, 3n+5 minima 1, 5, 19, 23, 187, 347. **[spočítáno]**
* F₂[t], m = t² + t + 1, polynomy stupně ≤ 12, limit 2·10⁴ kroků: **354 cyklů**, rozdělení podle délek přesně jako ve zprávě. Cyklus přes 1 má délku 4. **[spočítáno]**
* Meze nejmenšího členu cyklu pro k < 200 (desetinná čísla na 50 cifer, jiný kód): 3342,3 při (149, 94) a 12 690,8. Drobnost: u 3n−1 je to remíza mezi (84, 53) a (168, 106), protože u/(2δ) se při zdvojnásobení nemění. Přirozené je uvést primitivní dvojici (84, 53), sblížený zlomek log₂3. **[spočítáno]**

---

## 2. Certifikáty ukončení: čtvrtá kontrola

`certifikaty_overeni.py` neimportuje nic z `prepis_scripts/`. Liší se od předchozích tří kontrol takto:

1. **Pravidla odvozuje znovu z definice.** Pomocné pravidlo bc → c′b′ řeší rovnici 3b + c = 2c′ + b′. Pravidlo /c → /… je dvojkový zápis čísla 3 + c bez úvodní jedničky. Každé pravidlo ještě kontroluje na náhodných slovech (hodnota se zachová, nebo se spočítá T). Systém v každém certifikátu se pak porovná s takto odvozeným systémem.
2. **Přirozená kola symbolicky.** Pro x = (x₀, …, x_{D−1}) se spočítá [l](x) − [r](x) v sympy. Všechny koeficienty musí být ≥ 0. U odstraněných pravidel musí být absolutní člen první složky ≥ 1. Monotonie: všechny prvky ≥ 0 a M₀₀ ≥ 1.
3. **Arktická kola bez násobení matic.** Matice slova se skládá sloupec po sloupci: max-plus zobrazení písmen se aplikují na jednotkové vektory. Kritérium Koprowski-Waldmann: [a]₁₁ konečné, slabě ≥ po prvcích, ostře > po prvcích (nebo oba −∞).

Výsledek: **23/23 platných, systém vždy přesně ten, který udává název** (22 ze zprávy a 1 můj). Čtyři cíleně pokažené certifikáty kontrola odmítne (oslabené ostré pravidlo, vynechané kolo, otočené pravidlo, M₀₀ = 0). **[spočítáno]**

Ruční kontrolu certifikátu „3n+1 bez `t.→2.`“ ze zprávy (oddíl 3.6) jsem přepočítal. Všechna čtyři kola sedí. **[dokázáno]**

Proč je kritérium správné: argument ve zprávě (oddíl 3.5) je správný. U arktických matic je potřeba ještě poznámka, že pravidla nemají prázdnou stranu. Pak je [r]₁₁ konečné a míra [w]₁₁ je přirozené číslo. To tady platí.

---

## 3. Kde se zpráva mýlí nebo přehání

### 3.1 Přepisování: „znaménko jen přes malé cykly“ neplatí

Zpráva (oddíly 0 a 7 a souhrn) říká: znaménko se v metodě projeví jen u podsystémů, kde má 3n−1 skutečnou smyčku. To platí jen pro případy, které jsou rozhodnuté. V původních datech (`prepis/logs/table1_nat.log`, `targeted.log`) je ale protipříklad, který zpráva uvádí v tabulce, a přesto z něj nevyvozuje nic.

**Systém T bez `f.→.` (bez půlení).** Pro 3n+1 je certifikát 3×3 (17 s). Pro 3n−1 se certifikát nenašel. Původně ne za 222 s (přirozené matice) a 372 s (arktické). Já jsem to zkusil znovu (`asymetrie_overeni.py`), 12 konfigurací po 90 s, celkem 623 s, a opět nic. Konfigurace „přirozené 3×3, prvky 0 až 2“ dala UNSAT. To znamená, že v této třídě žádná interpretace neexistuje. U 3n+1 přitom právě tato třída v prvním kole odstraní tři pravidla `/c`. **[spočítáno; UNSAT je odpověď SAT řešiče bez nezávislého certifikátu]**

Delší pokusy a přímé srovnání jsou v oddílu 3.1b. Větší matice (4×4, 5×5) mohou certifikát pro 3n−1 ještě dát. Na hlavním bodu to ale nic nemění.

**Přitom 3n−1 bez `f.→.` terminuje. [dokázáno]** Důkaz pro obě znaménka najednou:

1. Žádné pravidlo nevytvoří, nesmaže ani nepřesune znaky `/` a `.`. Žádné pravidlo nemá znak vlevo od `/` ani vpravo od `.`. Slovo se tedy rozpadne na úseky (od `/` nebo od začátku po `.` nebo do konce) a každý přepis změní jen jeden úsek. Úseků je pořád stejně, takže stačí ukázat, že každý úsek se přepíše jen konečněkrát.
2. Úsek má hodnotu v: začneme s 1 (když začíná `/`), jinak s 0, a čteme zleva f: x ↦ 2x, t: x ↦ 2x+1, c: x ↦ 3x+c. Pomocná pravidla hodnotu nemění. Pravidlo `t.` → `(3+d)/2 .` změní v = 2x+1 na 3x + (3+d)/2 = (3v+d)/2. Konec `t.` znamená, že v je liché.
3. Dynamický krok může v úseku proběhnout jen konečněkrát. Pro úsek s `/` napíšeme v + d = 2^j·q, q liché. Pak (3v+d)/2 + d = 3(v+d)/2, takže exponent j klesne o 1. Dynamický krok potřebuje liché v, tedy j ≥ 1. Po nejvýš j krocích je hodnota sudá a sudá zůstane navždy (mění ji jen dynamický krok). Výjimka v + d = 0 nastane jen pro d = −1 a v = 1. Úsek s `/` a hodnotou 1 je ale jen `/.` (každá číslice za `/` dá hodnotu ≥ 2) a na ten nejde použít nic. Pro úsek bez `/` stačí počítat dvojkové číslice: pomocná pravidla bc → c′b′ jejich počet nemění, dynamický krok ho zmenší o 1 a pravidla `/c` se tam použít nedají.
4. Mezi dvěma dynamickými kroky působí jen pomocná pravidla. Ta sama terminují: jsou podmnožinou systému z ověřeného certifikátu „3n+1 bez `t.→2.`“.

Počítačová kontrola (`bez_f_tecka_overeni.py`): pro všechna slova délky ≤ 7 nad celou abecedou (2,2 milionu dosažitelných slov) jsem prošel celý graf přepisů. Cyklus nemá žádné z obou znamének. Nejdelší odvození má 104, resp. 103 kroků. **[spočítáno]**

**Co z toho plyne.** Oba systémy terminují ze stejného důvodu (exponent dvojky ve v + d klesá). Metoda přesto jeden dokáže hned a druhý zatím vůbec ne. Znaménko se v ní tedy projevuje i jinak než přes cykly, ale jen jako vlastnost kódování a třídy matic, ne jako matematický rozdíl. Je to další druh falešného rozlišení. Skóre 1 to nezvyšuje. Věta „rozdíl jen přes malé cykly (typ c)“ by ale měla znít: „rozdíl dokázaný/vyvrácený je jen přes malé cykly; navíc se metoda pro obě znaménka chová různě těžce i tam, kde cyklus není“.

### 3.1b Delší pokusy a přímé srovnání v jednom kole

Delší pokusy pro 3n−1 bez `f.→.` (`asymetrie2_overeni.py`): přirozené 3×3 s prvky 0 až 3 dalo po 841 s **UNSAT**, arktické 3×3 s prvky 0 až 2 po 224 s **UNSAT**. Certifikát se nenašel.

Přímé srovnání obou znamének v prvním kole (`jeden_krok_overeni.py`). Otázka pro SAT řešič: existuje interpretace dané třídy, která všechna pravidla systému T bez `f.→.` orientuje slabě a aspoň jedno ostře?

| třída | 3n+1 | 3n−1 |
|---|---|---|
| přirozené 2×2, prvky 0 až 2 | UNSAT | UNSAT |
| přirozené 3×3, prvky 0 až 2 | **SAT** (odstraní `/0→/t`, 6 s) | **UNSAT** (66 s) |
| přirozené 3×3, prvky 0 až 3 | (SAT, plyne z řádku výše) | **UNSAT** (841 s) |
| arktické 2×2, prvky 0 až 2 | UNSAT | UNSAT |
| arktické 3×3, prvky 0 až 2 | **SAT** (odstraní `t.→2.`, 3 s) | **UNSAT** (282 s) |

**[spočítáno; UNSAT jsou odpovědi SAT řešiče CaDiCaL bez nezávislého důkazového certifikátu, SAT odpovědi jsou ověřitelné]**

Je to přesná asymetrie v pevných třídách interpretací. Matematicky ale nic neříká: oba systémy terminují ze stejného triviálního důvodu (oddíl 3.1). Vzniká v kódování. Obraz 3n+1 při zobrazení n ↦ −n není systém pro 3n−1 na kladných číslech, protože záporná čísla nemají konečný dvojkový zápis. Je to tedy ukázka, že „co metoda dokáže“ není spolehlivý ukazatel toho, „kde znaménko matematicky rozhoduje“.

### 3.2 Zbytkové třídy: nepřesně opsaný stav a nové dokázání

* Tabulka 3.4 ve zprávě má u „zkrácená, 3 mod 4, 3n−1“ slovo „nezkoušeno“. Původně se to zkoušelo a za 202 s se to nedokázalo (`prepis/logs/mod4_full_minus.log`, uvádí to i `prepis/README.md`). Zpráva tedy zamlčela jednu asymetrii.
* Zkusil jsem to znovu s limitem 90 s na konfiguraci. **Dokázáno za 233 s**, největší matice 4×4, 8 kol (`modk_overeni_out.txt`, certifikát `certifikat_modk_overeni.json`). Certifikát prošel původní kontrolou `verify_*_log` i mou čtvrtou kontrolou. **[spočítáno]** Tahle asymetrie tedy byla jen nedostatek času, což zprávu v tomto bodě podporuje.
* **Párování tříd.** Zpráva srovnává tvrzení „3n+1 se nevyhne třídě r“ s „3n−1 se nevyhne třídě r“. Přirozenější je párovat r s −r, protože T₋₁(n) = −T₊₁(−n): dráhy 3n−1 na kladných číslech, které se vyhýbají třídě r, jsou dráhy 3n+1 na záporných číslech, které se vyhýbají třídě −r (`kontrola_overeni.py`, O5). Mod 4 to dá: 3n+1 třída 1 (dokázáno) ↔ 3n−1 třída 3 (teď dokázáno); 3 ↔ 1 (obě dokázány); 2 ↔ 2 (obě dokázány); 0 ↔ 0 (3n+1 nedokázáno, 3n−1 smyčka z 5). Mod 4 tedy rozdíl opravdu dává jen skutečný cyklus. U „verze z článku, 6 mod 8“ zůstává asymetrie otevřená (3n−1 za 19 minut nedokázáno; pár −6 ≡ 2 mod 8 nikdo nezkoušel).
* Vysvětlení v `kontrola2.py`, K4 je neúplné. Cyklus 5 → 7 → 10 se ve zkrácené verzi třídě 6 mod 8 také vyhýbá (zbytky 5, 7, 2). Smyčka začíná v 17 proto, že slovo `/ft.` pro 5 má jen dvě dvojkové číslice a pravidla mod 8 potřebují tři. Slovo 5 je tedy v systému mod 8 normální tvar (O4).

### 3.3 Komplexní rozšíření: „odpuzuje“ je vlastnost vzorce, ne Collatze

Zpráva označuje větu z `literatura.md` §1 („stejná konstrukce s −1 dá funkci, ve které cykly přes 5 a 17 mají přitahující pánve“) za **věcnou chybu**. Pro vzorec f(z) = z + 1/4 − (2z+1)/4 · cos(πz), který `literatura.md` uvádí, to platí: f′(n) je 1/2 nebo 3/2 a multiplikátor je 3^u/2^k.

Celé rozšíření ale není jednoznačné. Funkce g(z) = f(z) + (1/2 − cos πz) · sin(πz)/π splňuje g(n) = T(n) pro každé celé n a g′(n) = 0 pro každé celé n, a to pro d = +1 i d = −1 (`kontrola_overeni.py`, O1, ověřeno v sympy pro |n| ≤ 20; obecně proto, že sin(πn) = 0 a derivace přidaného členu v celém n je (1/2 − (−1)^n)(−1)^n). **[dokázáno + spočítáno]** Pro g jsou všechny celočíselné cykly (3n+1 i 3n−1, kladné i záporné) superpřitahující. Každé celé číslo, jehož dráha skončí v cyklu, proto leží ve Fatouově množině (i záporná čísla −1, −5, −17).

Z toho plyne:

* „Přitahuje / odpuzuje“ není vlastnost Collatzova zobrazení, ale zvoleného vzorce. Invariantem je jen reálné číslo 3^u/2^k, tedy znaménko 2^k − 3^u (fakt 5 ze zadání). Nápad A tak neříká nic navíc oproti nápadu D.
* Věta z `literatura.md` je chybná jen vzhledem k uvedenému vzorci. Pro rozšíření s kritickými body v celých číslech je pravdivá. Stejně tak tvrzení „celá čísla leží ve Fatouově množině“, které zpráva odmítá kvůli −1, −5, −17: pro g platí aspoň pro všechna celá čísla s nakonec periodickou drahou. Mám vzpomínku, že Letherman, Schleicher a Wood používají právě rozšíření s takovým členem navíc. Pak by `literatura.md` i `geometrie/README.md` chybovaly hlavně v tom, že jim připisují jednodušší vzorec. **[z paměti, neověřeno]**
* Filtr se tím nemění: komplexní dynamika ±1 nerozliší (pro g se obě znaménka chovají stejně).

### 3.4 Buněčný automat: oprava zprávy je sama chybná

* Příklad ve zprávě (K2) srovnává n = (4^L − 1)/3 a n − 1. Ale n − 1 je sudé, Collatzův krok ho jen vydělí dvěma. Příklad tak ukazuje nelokalitu zobrazení x ↦ 3x+1, ne zobrazení T. Závěr přesto platí, jen je potřeba lepší příklad: n a n − 4 jsou obě lichá a liší se v jednom bitu, ale T(n) a T(n − 4) se liší v 38 bitech pro L = 20 (O2). **[spočítáno]**
* Zpráva píše, že „lokální je zápis v šestkové soustavě (ověřeno: změna číslice o 3 řády dál nezmění danou číslici T(n))“. **To neplatí.** Půlení i násobení 3/2 jsou v šestkové soustavě lokální, ale T musí vědět, jestli je n liché, a to je poslední číslice. Příklad: n = 15553 má šestkové číslice 2 0 0 0 0 1 a T(n) = 3 0 0 0 0 2. Pro n + 1 (liší se jen poslední číslice) je T = 1 0 0 0 0 1. Číslice o 5 řádů výš se změnila. Na náhodných 41bitových číslech se po změně poslední číslice změnila vysoká číslice v 13 117 z 16 680 případů (O3). **[spočítáno]** Test v K2 to nemohl odhalit, protože schválně měnil číslice o 2, tedy paritu zachoval.
* Správná formulace: „v šestkové soustavě je T lokální až na jeden globální bit, paritu (pro dané liché nebo sudé n je číslice i výsledku funkcí číslic i−1, i, i+1); ve dvojkové soustavě nestačí ani znalost parity, protože přenos doběhne libovolně daleko (O2)“. Kariho automat počítá násobení 3/2, ne přímo T.

### 3.5 F₂[t]: potvrzeno, ale skóre 0

* Počet 354 cyklů a rozdělení délek jsem potvrdil vlastním kódem. Ověření cyklů délky 4 až 64 přes sympy (K7b) sedí.
* Skóre snižuji z 1 na 0. Znaménko v charakteristice 2 neexistuje (−1 = +1), takže tu není žádný „skutečný rozdíl“. Podle stupnice je to 0.
* Zpráva neřekla důležitý důsledek vlastního výpočtu. `literatura.md` §9 tvrdí, že cykly nad Z „se schovávají v přenosech“ a v F₂[t] „žádná taková mezera není“. Pro m = t² + t + 1 ale existují stovky cyklů **úplně bez přenosu**. V F₂[t] platí deg T^N(f) = deg f − N + u·deg m přesně, takže cyklus potřebuje N = u·deg m. Pro deg m = 2 to jde (N = 2u) a cyklů je hodně. Obdobou rovnice 2^k ≈ 3^u nad Z je tady rovnost N = u·deg m, ne přenos. Otázka „kolik přenosu stačí na cykly“ je proto špatně položená. **[dokázáno pro vzorec stupně; počty spočítány]**
* Původnost: obecná zobrazení f ↦ f/t, (m f + 1)/t studovali Matthews a Leigh (J. Number Theory, 1987) a Nichols. **[z paměti, neověřeno]** Počty cyklů pro m = t² + t + 1 tam pravděpodobně jsou.

### 3.6 Drobnosti

* `audit/run.txt` nemá „jediný řádek run=2“, ale dva řádky (druhý je komentář k jinému běhu). Na závěr to vliv nemá.
* Ve zprávě: „3n+1: max meze … při (149, 94); 3n−1 … při (168, 106)“. Viz oddíl 1, remíza s (84, 53).
* Hypotéza o pádech v `mod4.log` a `mod8_plus.log` (starší `verify_nat_log` nevyřazoval pravidla z arktických kol) je konzistentní s tracebacky: `AssertionError ('/0','/t')` po arktickém kole, které `/0→/t` odstranilo, a `KeyError '/'` v kole, které už `/` nemá. Pořád je to jen **[hypotéza]**.

---

## 4. Co sedí

* Geometrie A až D: všechna čísla, vzorce f′(n) = 1/2 nebo 3/2, 2^k/3^u = ∏(1 ± 1/(3n)), meze m ≤ u/(3δ) a m ≤ u/(2δ) (přepočítal jsem odvození: druhá mez plyne z −ln(1−x) ≤ x/(1−x) a x ≤ 1/3), řetězový zlomek log₂3, 11/7 jako mezilehlý zlomek.
* Přepisování: opravené cesty fungují, simulace sedí, všech 10 + 4 + 8 certifikátů je platných a odpovídá deklarovaným systémům. Smyčky pro 3n−1 se reprodukují.
* `literatura.md`: cykly 3n−1 a 3n+5, multiplikátory pro uvedený vzorec, F₂[t] pro m = t + 1, bijekce parit, vzorec pro stupeň, drift (deg m − 2)/2, „Tao … skončí v jednom ze tří cyklů“ je hypotéza, nezmíněné pády v logu, chybějící certifikáty, „Totéž platí pro 3n-1“ je přehnané, délka cyklu 11 a ne 17, „soused vlevo“ místo „vpravo“.

---

## 5. Filtr 3n−1: kde přesně vstupuje +1

* **A (komplexní rozšíření):** jen přes znaménko 2^k − 3^u, a i to jen u konkrétního vzorce (oddíl 3.3). Bez nového obsahu oproti D.
* **B, C:** nikde. Potvrzeno.
* **D (mřížka):** znaménko 2^k − 3^u. Rozdíl je skutečný, ale vede jen na meze typu (c): k nim je potřeba počítačové ověření malých čísel.
* **Přepisování:** v pravidle `t.→2.` místo `t.→1.`. Dokázaný nebo vyvrácený rozdíl je jen přes skutečné cykly (typ c). Navíc je tu rozdíl v obtížnosti bez cyklu (bez `f.→.`), který je artefaktem kódování (oddíl 3.1).
* **F₂[t]:** nikde, −1 = +1.

Tvrzení „projde filtrem“ zpráva u žádného nápadu nedává. Souhlasím.

---

## 6. Kontrola původnosti na webu

Zadání ji požaduje jen u nápadů se skóre ≥ 2. Žádný takový není (ani ve zprávě, ani po mé opravě), proto jsem web nepoužil. Dvě tvrzení o literatuře v oddílech 3.3 a 3.5 jsou proto označená **[z paměti, neověřeno]**. Doporučuji je ověřit: který vzorec přesně používají Letherman-Schleicher-Wood (1999) a jestli Matthews-Leigh (1987) nebo Nichols uvádějí cykly pro m = t² + t + 1.

---

## 7. Soubory oponentury

* `OVERENI.md`: tato zpráva.
* `certifikaty_overeni.py` → `certifikaty_overeni_out.txt`: čtvrtá kontrola všech certifikátů (pravidla z definice, sympy, arktika přes jednotkové vektory). Asi 2 s.
* `kontrola_overeni.py` → `kontrola_overeni_out.txt`: O1 rozšíření s g′(n) = 0, O2 dvojková nelokalita na lichých číslech, O3 šestková soustava a parita, O4 proč smyčka mod 8 začíná v 17, O5 párování r ↔ −r, O6 cykly F₂[t], O7 cykly 3n+d jiným algoritmem. Asi 20 s.
* `bez_f_tecka_overeni.py` → `bez_f_tecka_overeni_out.txt`: graf přepisů pro všechna slova délky ≤ 7, systém T bez `f.→.`, obě znaménka. Asi 15 s (`python3 bez_f_tecka_overeni.py 7`).
* `asymetrie_overeni.py` → `asymetrie_overeni_out.txt`: hledání certifikátu pro 3n−1 bez `f.→.` (12 konfigurací po 90 s). Asi 10 min.
* `asymetrie2_overeni.py` → `asymetrie2_nat_overeni_out.txt`, `asymetrie2_arc_overeni_out.txt`: jedna velká konfigurace s dlouhým limitem (přirozené 3×3 s prvky do 3: 14 min; arktické 3×3: 4 min).
* `jeden_krok_overeni.py` → `jeden_krok_overeni_out.txt`: přímé srovnání 3n+1 a 3n−1 v jednom kole pro 4 třídy interpretací. Asi 6 min.
* `modk_overeni_out.txt`, `certifikat_modk_overeni.json`: nový certifikát „zkrácená verze, 3n−1, nevyhne se třídě 3 mod 4“ (spuštěno jako `STYLE=full PORTFOLIO=1 python3 prepis_scripts/modk_vyber.py 2 -1 3 90000` v kopii složky).
* Skripty zprávy jsem neopravoval. Chyby v nich nejsou výpočetní, jen v interpretaci (K2: test zachovával paritu; K4: neúplné vysvětlení). Proto žádný opravený skript `_overeni.py` jedna ku jedné nevznikl; odpovídající kontroly jsou v `kontrola_overeni.py` (O2 až O4).

---

## 8. Verdikty a opravené skóre (tabulka nápadů)

| nápad (ze souhrnu zprávy) | kde vstupuje +1 | filtr | verdikt | skóre zpráva → oponent |
|---|---|---|---|---|
| A. Komplexní rozšíření f(z) | znaménko 2^k − 3^u, ale přitahuje/odpuzuje závisí na vzorci (g má ve všech celých číslech derivaci 0) | částečně, nic navíc oproti D | oslabeno | 1 → 1 |
| B. Šestková soustava a lokální LP | nikde | neprojde | potvrzeno (čísla sedí) | 0 → 0 |
| C. 2-adická konjugace | nikde | neprojde | potvrzeno | 0 → 0 |
| D. Mřížka (k, u) u přímky log₂3 | znaménko 2^k − 3^u | částečně, typ (c) | potvrzeno (meze přepočteny jiným kódem) | 1 → 1 |
| Přepisování a SAT (YAH) | `t.→2.` vs `t.→1.` | dokázaný rozdíl jen přes cykly (typ c); navíc rozdíl obtížnosti bez cyklu (artefakt) | oslabeno: certifikáty potvrzeny (23/23), ale „jen přes cykly“ neplatí | 1 → 1 |
| F₂[t], m = t² + t + 1 | nikde (−1 = +1) | neprojde | oslabeno: počty potvrzeny, skóre podle stupnice 0 | 1 → 0 |
| Kontrola tvrzení `literatura.md` | — | — | oslabeno: dvě „opravy“ zprávy jsou chybné nebo neúplné (oddíly 3.3, 3.4) | 0 → 0 |
| Kontrola stavu repa celkově | — | — | potvrzeno, drobnosti (oddíly 3.2, 3.6) | 0 → 0 |
