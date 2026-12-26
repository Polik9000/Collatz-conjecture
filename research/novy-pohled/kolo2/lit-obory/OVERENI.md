# Ověření zprávy lit-obory (oponent, kolo 2)

Datum: 26. 12. 2026. Úkol: najít chyby ve zprávě `README.md` v této složce. Původní README jsem neměnil. Nic se necommitovalo ani neposílalo ven.

Značení jako v README: T_d(n) = n/2 pro sudé n, (3n+d)/2 pro liché n. Slovo w má délku k a u jedniček. D = 2^k − 3^u, S(w) = Σ_i 3^(u−1−i)·2^(a_i).

Štítky: **[dokázáno]**, **[spočítáno]** (skript v této složce), **[z paměti]** (zdroj jsem v této práci nečetl), **[hypotéza]**.

---

## 0. Výsledek v kostce

1. **Čísla sedí.** Všechny čtyři skripty jsem spustil znovu. Výstupy jsou stejné do posledního znaku. Nezávislá hrubá síla (jiný kód, bez numpy) dala pro všech 66 hodnot d stejné cykly. Neshod: 0.
2. **Žádný nápad nemá skóre 2 nebo víc.** S tím souhlasím. Webovou kontrolu původnosti jsem proto nedělal: zadání ji povoluje jen pro skóre ≥ 2. Citace jsem tedy na webu neověřoval.
3. **Našel jsem 12 chyb nebo nepřesností.** Žádná nemění hlavní závěr („nic z jiných oborů nevede k důkazu“). Několik ale mění dílčí tvrzení nebo skóre:
   - Tvrzení 1 doslova neplatí (protipříklad v 2.1).
   - Dva ze tří „kalibračních bodů“ nejsou body množiny P. Tvrzení „pro k ≥ k₀ žádný bod P“ je bez omezení na primitivní slova nepravdivé.
   - „Upřesnění filtru“ je jen bod (c) zadání, nic nového.
   - „Slovník“ Pillai ↔ vynucené cykly doslova neplatí (50 protipříkladů).
   - Gersonidova asymetrie 1 : 2 vzniká jen vyřazením cyklu n = 0. Se započtením u = 0 je to 2 : 2.
   - Hudební definice „u kvint proti k oktávám“ je špatně.
   - Horní odhad „zbytku“ v kalibraci je skoro celý fiktivní. Ocas pro 3n+1 v `d_chvost.py` je jen dolní odhad.
   - U Mahlera je filtr (a) použitý špatně.
   - Tvrzení o soustavě se ciframi {−1, 0, 1} je chybné.
   - U S-jednotek je „projde slabě“ příliš štědré.
   - abc je tu slabší než bezpodmínečné Bakerovy meze, takže výpočet nedává nic ani podmíněně.
   - „Znaménko vidí jen dvě věci“ je hypotéza a přehlíží podmínku velikosti (u ≥ k/2).
4. **Opravená skóre:** šest nápadů snižuji z 1 na 0 (hudba, Mahler, základ 3/2, S-jednotky, abc, ukončení programů; viz tabulka v oddílu 5). Nejvyšší skóre zůstává 1.
5. **Překryv s jinými zprávami kola 2.** Gersonides a vynucené cykly jsou i v `kolo2/lit-collatz`. Kalibrace náhodného modelu je i v `kolo2/aritm`, a to ve větším rozsahu (asi 1000 map, d ≤ 3000). Moje opravená čísla (E ≈ 1,80 pro 3n+1, E ≈ 1,21 pro 3n−1) se s `aritm` shodují.

---

## 1. Co jsem spustil

| skript | čas | výsledek |
|---|---|---|
| `a_pillai_intervaly.py` | 0,1 s | výstup shodný s `a_pillai_intervaly_vystup.txt` |
| `b_kalibrace.py 97 40 20` | 1 s | výstup shodný s `b_kalibrace_vystup.txt` |
| `c_mahler_baze32.py` | 1,4 s | výstup shodný |
| `d_chvost.py` | 0,8 s | výstup shodný |
| `b_kalibrace_overeni.py` (můj) | 15 s | hrubá síla pro 66 d: 0 neshod; součty 40 a 13 sedí; model ±1 nezávisle |
| `d_chvost_overeni.py` (můj) | 49 s | ocas pro 3n+1 včetně části mimo pás |
| `a_pillai_intervaly_overeni.py` (můj) | 6 s | úplný výčet Pillai, Gersonides s u = 0, slovník |
| `f_ostatni_overeni.py` (můj) | 3 s | Tvrzení 1, cifry {−1,0,1}, abc proti Bakerovi, prázdné body (84,53) a (65,41), u ≥ k/2 |
| `e_kontrola_overeni.py` | 25 s | skript z předchozího, nedokončeného běhu oponenta (není od původního agenta). Spustil jsem ho s parametry `60 2000`, výstup v `e_kontrola_overeni_vystup.txt`. Výsledky souhlasí s mými. |

Všechny moje skripty počítají přesně (Python int). Výjimkou je Monte Carlo (pevné semínko), které je výslovně označené.

---

## 2. Podrobně po nápadech

### 2.1 Kde je znaménko + kalibrační body (README oddíl 1)

**Co sedí.** Hlavní obsah je správný a známý (Böhm–Sontacchi 1978, Lagarias 1990). Cyklus T_d se slovem w existuje, právě když |D| dělí S(w) a sign D = d. Pak n = S(w)/|D|. Symetrická metoda tedy smí vyloučit jen cykly s velkým k a musí selhat v bodě (11, 7). **[dokázáno]**

**Chyba 1: Tvrzení 1 doslova neplatí.** README píše: „Kladné celé číslo n s paritním slovem w je cyklické, právě když |D| dělí S(w) a znaménko D je rovno d.“ Protipříklad: d = 1, w = 10. Pak D = 1, S = 1, podmínka platí. Číslo n = 5 má první dvě parity 1, 0, ale T²(5) = 4 ≠ 5. **[spočítáno, `f_ostatni_overeni.py`]** Správné znění je to, které dokazuje důkaz v README: *existuje* kladný cyklus se slovem w, právě když …; pak je to n = S(w)/|D|. Jde o chybu formulace, ne myšlenky.

**Chyba 2: „pro k ≥ k₀ žádný bod P“ nemůže platit nikdy.** Množina P obsahuje mocniny slov cyklů pro všechna k. Například (11m, 7m, w₁₇^m) a (2m, m, (10)^m) leží v P pro každé m, protože n = S/|D| se nezmění. Symetrická metoda tedy smí tvrdit jen „pro k ≥ k₀ žádné *primitivní* slovo v P“. README to v Důsledku zmiňuje („mocniny slov“), ale v pravidle pro filtr a u bodu (27, 17) to chybí. Navíc P obsahuje triviální body (k, 0, 0^k) s S = 0 (cyklus n = 0). Je třeba psát u ≥ 1.

**Chyba 3: Body (8, 5) pro d = 13 a (27, 17) pro d = 5 nejsou body P.**
- V bodě (27, 17) je |D| = 5·1 015 513. Cykly 187 a 347 mají S = n·|D|/5 = n·1 015 513. Protože 5 nedělí n, |D| nedělí S. Bod tedy není v P.
- V bodě (8, 5) je D = 13. Kdyby nějaké slovo mělo 13 | S, bylo by S/13 kladný cyklus 3n+1 délky 8. Ten neexistuje (hrubá síla). Bod tedy také není v P.

Věta README „Symetrická metoda, která tvrdí ‚pro k ≥ k₀ žádný bod P‘, musí mít pro d = 5 práh k₀ > 27“ tedy míchá dvě různé množiny. Správně: tyto dva body testují jen metody, které se vyslovují pro obecné d (podmínka |D| dělí d·S). Metoda, která pracuje jen s d = ±1, v nich selhat nemusí. Jako hrubý test „jak práh závisí na d“ jsou užitečné, ale „kalibrační bod pro P“ je jen (11, 7).

**Chyba 4: „Upřesnění filtru“ není nové.** Zadání už v bodě (c) říká: když se 3n+1 a 3n−1 liší jen výpočtem malých čísel, je to známá cesta. To je přesně „symetrická metoda + konečný výpočet“. README tedy jen přeformulovává bod (c).

**Skóre:** 1 nechávám. Nápad ukazuje skutečný rozdíl (strana přímky), ale známý. **Verdikt: oslabeno.**

### 2.2 Hudební slovník (README 2.2)

**Co sedí.** Centy v tabulce jsou správně (1200·|k − u·log₂3|). Limma 2^8/3^5 je na straně 3n+1, apotome 3^7/2^11 na straně 3n−1. Jejich podíl je 3^12/2^19, tedy pythagorejské koma. **[spočítáno]** Body (84, 53) pro 3n−1 a (65, 41) pro 3n+1, které skripty agenta neověřily, jsem ověřil hrubou silou pod dokázanou mezí: jsou prázdné. **[spočítáno, `f_ostatni_overeni.py`]**

**Chyba 5: definice intervalu.** README píše „bod (k, u) je interval u kvint proti k oktávám“. To je špatně. Platí 3^u/2^k = (3/2)^u / 2^(k−u). Je to tedy **u kvint a k − u oktáv** (nebo u duodecim 3/1 proti k oktávám). Příklad: apotome (11, 7) je 7 kvint minus 4 oktávy. Vzorec pro centy je ale správně.

**Skóre:** README sám píše „přeformulování“. Podle stupnice zadání je přeformulování skóre 0. **Opravené skóre 0. Verdikt: oslabeno.**

### 2.3 Gersonides, Catalan, Pillai: vynucené cykly (README 2.3)

**Co sedí.** |2^k − 3^u| = 1 má pro u ≥ 1 jen řešení (1,1), (2,1), (3,2). Proto má 3n+1 jeden a 3n−1 dva vynucené kladné cykly. Pillaiova rovnice s |c| ≤ 10^4 a k ≤ 4000 má dvě řešení jen pro c = −1, 5, 13 (a 1, 7 s u = 0). **[spočítáno, úplný výčet v `a_pillai_intervaly_overeni.py`]** Původní skript prohledával jen u blízko přímky a vynechal 65 dvojic (k, u). Na závěru to nic nemění.

**Chyba 6: „slovník“ doslova neplatí.** README: „tyto tři výjimky jsou přesně mapy, které mají vynucené cykly ve dvou různých bodech s u ≥ 1“. Při definici z README (vynucený = |D| dělí d) má vynucené body ve dvou nebo více bodech **50** hodnot d s |d| ≤ 97. Například d = 7: body (2,1) a (4,2); d = 23: (2,1) a (5,2); d = −5: (1,1) a (3,2). **[spočítáno]** Tvrzení platí jen pro body, kde D = d přesně.

**Chyba 7: asymetrie 1 : 2 je jen vyřazení n = 0.** Gersonidova věta je sama symetrická. Pro k ≥ 1, u ≥ 0 má 2^k − 3^u = +1 dvě řešení, (1,0) a (2,1), a 2^k − 3^u = −1 také dvě, (1,1) a (3,2). Bod (1,0) je slovo „0“, tedy cyklus n = 0. Asymetrie „1 proti 2“ u kladných cyklů tedy vzniká jen tím, že jedno řešení na straně 3n+1 padne na nulu. README píše „Tady +1 a −1 vstupují přesně“. To je přehnané. Sesterská zpráva `kolo2/aritm` popisuje totéž jako „dva vynucené cykly na každé straně, tedy symetricky“. Obě počítání jsou správná, liší se jen tím, zda počítají n = 0.

**Filtr.** Souhrn píše „projde“. Projde ale jen prázdně: nápad nic nevylučuje, jen popisuje triviální cykly. **Skóre 1** nechávám (skutečný, ale známý a triviální rozdíl). **Verdikt: oslabeno.**

### 2.4 Kalibrace náhodného modelu (README 2.4)

**Co sedí.**
- Hrubá síla: pro všech 66 hodnot d stejné cykly jako `b_kalibrace.py`, součty primitivních náhodných cyklů 40 (d = +p) a 13 (d = −p). **[spočítáno, `b_kalibrace_overeni.py`]**
- Mez pro nejmenší člen (oddíl 13) jsem prošel. Je správně. Minimum |Λ| pro k ≤ 40 je 0,01355 v bodě (19, 12), jak píše README.
- Model pro d = ±1 jsem spočítal znovu jiným kódem: přesný výčet pro k ≤ 20 dá 1,4453 (d = +1) a 1,0236 (d = −1). Spolu s pásem 20 < k ≤ 40 to dá 1,6167 a 1,1453, přesně jako v README.

**Chyba 8a: horní odhad „zbytku“ 0,64 je skoro celý fiktivní.** **[dokázáno]** *Věta.* Má-li kladný racionální cyklus 3x+1 všechny členy ≥ 1, je u ≥ k/2. *Důkaz.* Součin poměrů T(x)/x přes cyklus je 1. Sudý krok dá 1/2. Lichý krok dá (3 + 1/x)/2 ≤ 2, protože x ≥ 1. Tedy 1 ≤ 2^u·2^(−(k−u)), neboli k ≤ 2u. ∎ (Stejnou větu má `kolo2/aritm` jako Větu A.) Body s u < k/2 tedy v modelu přispívají přesně 0. Právě ony tvoří většinu odhadu 0,64 (každé k přidá zhruba 1/k). Monte Carlo pro zbylé body dá 0,072. **[spočítáno, MC, `b_kalibrace_overeni.py`]** Pro 3n+1 a k ≤ 40 je tedy E ≈ **1,69**, ne „1,6 až 2,3“. README rozsah nepíše špatně (je to horní mez), ale je zbytečně volný.

**Chyba 8b: ocas pro 3n+1 v `d_chvost.py` je jen dolní odhad.** Skript bere jen pás |D| ≤ 3^u − 2^u. Pro d = −1 to stačí (každé D < 0 v pásu leží). Pro d = +1 chybí body mimo pás, kde vyhovuje jen část slov. Monte Carlo pro 41 ≤ k ≤ 150 přidá asi 0,042. **[spočítáno, MC, `d_chvost_overeni.py`]** Ocas pro 3n+1 je tedy asi 0,12, ne 0,07. Monte Carlo může podcenit velmi vzácné případy; příspěvky ale rychle klesají (0,0009 pro k = 121 až 150).

**Opravená čísla.** Celkem E ≈ 1,69 + 0,12 ≈ **1,80** pro 3n+1 a 1,15 + 0,06 ≈ **1,21** pro 3n−1. To přesně souhlasí s `kolo2/aritm` (1,80 a 1,21). Pravděpodobnost „žádný cyklus“ při E = 1,80 je e^(−1,8) ≈ 0,17. **Závěr README platí:** rozdíl mezi 3n+1 a 3n−1 v malých číslech je slučitelný s náhodou. **[heuristika]**

**Další poznámky.** Kalibrace na 46 mapách je menší verze kalibrace z `kolo2/aritm`. Agregát pro d = −p je z velké části jedna mapa (d = −23 dá 9,6 z 16,2). Ocas „mimo pás“ je i u map d = +p většinou fiktivní (stejný důkaz platí, když p nedělí D), takže skutečný poměr pozorováno/očekáváno bude spíš blízko 0,9 než 0,75. To jsem nespočítal.

**Skóre 1** nechávám. **Verdikt: potvrzeno** (s výhradami výše).

### 2.5 Mahlerův problém (README oddíl 3)

**Co sedí.** Zrcadlo M(−1−g) = −1−M(g) pro M(g) = ⌈3g/2⌉ je správné a snadno se dokáže rozborem parity. **[dokázáno, spočítáno]** Odvození nutné podmínky „g_n ≢ 3 mod 4“ jsem prošel, je správně. Počty přeživších jsem zopakoval.

**Chyba 9: filtr (a) je tu použitý špatně.** Filtr (a) je o cyklech. Mahlerův problém je podle README „obdoba divergence“. U divergence ale symetrie n ↦ −n nevadí: i 3n−1 podle všeho nemá divergentní dráhy. Symetrický argument pro divergenci proto není podezřelý. Správný test je bod (d) zadání, tedy 5n+1 (u Mahlera například základ 5/2). Ten README neprovedl. Verdikt „neprojde, protože zrcadlo“ je tedy špatně zdůvodněný. Skutečný důvod, proč to nepomůže: Flattova věta je hustotní a jednu dráhu nevyloučí. A Mahlerův problém je sám otevřený.

**Skóre.** Nic nového (README sám: „zrcadlová symetrie je triviální“). **Opravené skóre 0. Verdikt: oslabeno.**

### 2.6 Soustava o základu 3/2 (README 3.1–3.2)

**Co sedí.** ⟨T₊₁(n)⟩ = ⟨n⟩1 a ⟨T₋₁(n)⟩ = ⟨n−1⟩2 pro lichá n. **[spočítáno]** Obojí plyne okamžitě z definice algoritmu: pro m = (3n+1)/2 je 2m ≡ 1 (mod 3), cifra 1 a zbytek n. Pro m = (3n−1)/2 je 2m ≡ 2, cifra 2 a zbytek n − 1.

**Chyba 10: „S ciframi {−1, 0, 1} by bylo vše přesně symetrické (připiš −1)“ neplatí.** S ciframi {−1, 0, 1} nemá číslo 1 konečný zápis: 1 = (3·1 + (−1))/2, takže algoritmus dává pořád cifru −1 a zbytek 1. Totéž platí pro 2, 5, 7 a další. **[spočítáno, `f_ostatni_overeni.py`]** Taková „soustava“ neexistuje. Správné zrcadlo n ↦ −n převádí cifry {0, 1, 2} na {0, −1, −2}. To jsem ověřil pro n < 10^4.

**Skóre.** Spojení s Collatzem publikovali Eliahou a Verger-Gaugry (podle README; neověřoval jsem). Nic nového. **Opravené skóre 0. Verdikt: oslabeno.**

### 2.7 Furstenberg ×2 ×3, BLMV (README oddíl 4)

Souhlasím. Přepis podmínky cyklu na součet bodů dráhy 1/|D| je správný. Bariéra počítání je správně popsaná: hlavní člen C(k,u)/|D| je u přímky menší než 1, chyba při odmocninovém krácení je řádu √C(k,u). Rychlosti BLMV a Gayfulina–Moshchevitina jsou jen z abstraktů. **Skóre 0. Verdikt: potvrzeno.**

### 2.8 S-jednotky, podprostor, Corvaja–Zannier, Levin (README oddíl 5)

**Chyba 11a: „projde slabě / částečně“ je příliš štědré.** Levinova věta i věta o podprostoru jsou neefektivní. Nedají žádnou mez, takže „konečný výpočet na konci“, kde by znaménko mohlo vstoupit, nejde udělat. Metoda vidí jen NSD(|D|, S) a dá totéž pro 3n+1 i 3n−1. Znaménko nevstupuje nikde.

**Chyba 11b: mocniny slov a Levin.** README píše, že pro pevný počet bloků „výjimečný případ zahrnuje mocniny slova cyklu“. Pro pevný počet bloků ale mocniny w^m do rodiny nepatří (počet bloků roste s m). Příklad (110)^m patří jen do jednoparametrické situace Corvaja–Zannier. Tam je to správně. (Drobnost: má být S/|D| = 5, ne S/D = 5.)

**Skóre.** README sám píše, že Levin je „jen čistší jazyk“ pro bod ze SUMMARY. To je přeformulování. Pro m-cykly už existuje efektivní cesta (Baker, Simons–de Weger). **Opravené skóre 0. Verdikt: oslabeno.**

### 2.9 abc a Pillai (README oddíl 6)

**Co sedí.** Výpočet je správný: za abc je |D| ≥ c_ε·2^(k(1−ε)), tedy n_min ≤ u·2^(εk)/3. **[dokázáno za abc]**

**Chyba 12: abc je tu slabší než bezpodmínečné výsledky.** Pro rovnici s čistými mocninami 2 a 3 dává Bakerova teorie víc než abc. Tijdeman (1973) dokázal |2^k − 3^u| ≥ 2^k·k^(−C) a Ellison (1971) |2^k − 3^u| > 2^k·e^(−k/10) pro k > 27. **[z paměti]** Mez 2^k/k^C je pro velká k silnější než abc-mez 2^(k(1−ε)). Numericky: pro 100 ≤ k ≤ 20 000 je |2^k − 3^u| ≥ 2^k/k^1,45 (nejhorší bod k = 1054). Pro ε = 0,01 je abc-mez slabší už od k ≈ 2200. **[spočítáno, `f_ostatni_overeni.py`]** README to nezmiňuje. abc tedy pro cykly nedá nic ani podmíněně. Pillaiova část je jen opakování oddílu 2.3.

**Opravené skóre 0. Verdikt: oslabeno.**

### 2.10 Catalan a Mihăilescu (README 2.3)

Souhlasím se skóre 0. Rozklad 3^u − β^u = Π(3 − ζ^j β) a výpočet S modulo 3 − β jsou správně. Analýza je ale krátká a zdroje jsou z paměti. Neumím ukázat přenos ani já. **Skóre 0. Verdikt: potvrzeno.**

### 2.11 Sturmova slova, tři mezery, kvazikrystaly (README oddíl 7)

Souhlasím. Meyerova věta (škálovací faktor Meyerovy množiny je Pisotovo nebo Salemovo číslo) vylučuje 3/2. **[z paměti]** Vyloučení Christoffelových slov (Knight) je citované jen ze SUMMARY. Sesterská zpráva `kolo2/geo` ukazuje, že Christoffelovy cykly existují pro d = −1, 5, 13, takže Knight musí d = +1 používat podstatně. To je v souladu. Drobnost: tabulka README dává „Sturm, tři mezery“ skóre 1, souhrn 0. **Skóre 0. Verdikt: potvrzeno.**

### 2.12 Důkazy ukončení programů (README oddíl 8)

Argument proti SCT je správný: abstrakce, která zahodí konstantu +1, platí i pro 3n−1 a ta má cykly. Transition invariants jsou přeformulování. Problém kladnosti (Ouaknine–Worrell) je jen volná analogie. Navíc znaménko D je pro každé (k, u) triviálně rozhodnutelné, takže analogie s „těžkým znaménkem“ moc nesedí. Žádný přenos. **Opravené skóre 0** (souhrn dával 1 za analogii). **Verdikt: oslabeno.**

### 2.13 Minkowski/LLL, tropická geometrie, BGK, Cobham, AN-kódy (README oddíly 9–11)

Souhlasím se skóre 0. Drobnosti: (i) U BGK README píše „součet prvků malé multiplikativní podgrupy“. Podgrupa generovaná 2 a 3 v F_p^* ale malá být nemusí. (ii) Nerozhodnutelnost FO(N, +, 2^N, 3^N) plyne ze silné Cobhamovy věty Hieronymiho–Schulze. Připsání Bèsovi jsem neověřil. **Skóre 0. Verdikt: potvrzeno.**

---

## 3. Obecné výhrady

1. **„Znaménko vidí jen dvě věci“ (README 0.2) je hypotéza, ne věta.** Třetí místo je podmínka velikosti: kladný racionální cyklus 3x+1 se všemi členy ≥ 1 potřebuje u ≥ k/2, u 3n−1 je to automatické (důkaz v 2.4). README tuto podmínku sám používá v modelu („všechny rotace mají S ≥ M“), ale nezmiňuje ji. Zpráva `kolo2/lit-collatz` uvádí tři místa (znaménko zbytku, strana přímky, malá čísla).
2. **Zdroje.** Většina citací je z abstraktů, souhrnů nebo z paměti. README to poctivě píše. Já jsem je na webu neověřoval (zadání to pro skóre < 2 nepovoluje).
3. **Překryv v kole 2.** Gersonides a vynucené cykly jsou i v `lit-collatz`, kalibrace modelu je ve větším rozsahu v `aritm`. Pro tým to znamená: oddíly 2.3 a 2.4 README nepřinášejí oproti těmto zprávám nic navíc.
4. **Drobnosti ve skriptech.** `a_pillai_intervaly.py` netvrdí úplný výčet správně (65 vynechaných dvojic, závěr beze změny). Docstring `b_kalibrace.py` odkazuje na „oddíl 5“, odvození je v oddílu 13.

---

## 4. Co je dobře

- Výpočty jsou přesné a jdou zopakovat. Kód hrubé síly je správný (ověřeno jiným kódem).
- Meze v oddílu 13 jsou správně dokázané.
- Zpráva poctivě odlišuje, co je známé, a nic nevydává za průlom.
- Hlavní závěr (žádný obor nedává cestu k důkazu, většina nástrojů je symetrická) je podle mě správný.

---

## 5. Tabulka verdiktů

| nápad | kde vstupuje +1 | filtr (opraveno) | stav | skóre agenta | opravené skóre | verdikt |
|---|---|---|---|---|---|---|
| Kde je znaménko + kalibrační body | strana přímky (sign D) | jen bod (c); body (8,5), (27,17) nejsou v P | přeformulování známého | 1 | 1 | oslabeno |
| Hudební slovník | interval nad / pod | nic nevylučuje | přeformulování; definice „u kvint proti k oktávám“ chybná | 1 | 0 | oslabeno |
| Gersonides / Pillai: vynucené cykly | 2^k − 3^u = ±1, ale 2 : 2 se započtením n = 0 | „projde“ jen prázdně | dokázáno (klasické); slovník doslova neplatí | 1 | 1 | oslabeno |
| Kalibrace modelu na 46 mapách | „štěstí“ u (11,7), velikost u ≥ k/2 | heuristika, nic nevylučuje | spočítáno; E ≈ 1,80 / 1,21 | 1 | 1 | potvrzeno |
| Mahler, Z-čísla | nikde | filtr (a) se nehodí (divergence); test 5n+1 chybí | známé | 1 | 0 | oslabeno |
| Základ 3/2 | volba cifer | symetrické; cifry {−1,0,1} nefungují | známé | 1 | 0 | oslabeno |
| Furstenberg, BLMV | nikde | neprojde | známé | 0 | 0 | potvrzeno |
| S-jednotky, Levin, Corvaja–Zannier | nikde (neefektivní) | neprojde | známé, přeformulování | 1 | 0 | oslabeno |
| abc a Pillai | nikde (abc); malá c (Pillai) | neprojde; abc slabší než Baker | známé | 1 | 0 | oslabeno |
| Catalan / Mihăilescu | — | nelze určit | negativní analýza | 0 | 0 | potvrzeno |
| Sturm, tři mezery, kvazikrystaly | nikde | neprojde | známé | 0 | 0 | potvrzeno |
| Důkazy ukončení, problém kladnosti | SCT nikde; certifikáty (kolo 1) | neprojde | známé, analogie | 1 | 0 | oslabeno |
| Minkowski, tropická g., BGK, Cobham, AN-kódy | nikde | neprojde | známé | 0 | 0 | potvrzeno |

---

## 6. Soubory (moje)

- `OVERENI.md` (tato zpráva)
- `b_kalibrace_overeni.py`, výstup `b_kalibrace_overeni_vystup.txt`: nezávislá hrubá síla pro 66 d, nezávislý model pro d = ±1 včetně Monte Carlo mimo pás (`nice python3 b_kalibrace_overeni.py 40 20 3000`)
- `d_chvost_overeni.py`, výstup `d_chvost_overeni_vystup.txt`: oprava `d_chvost.py`, ocas pro 3n+1 i mimo pás (`nice python3 d_chvost_overeni.py 3000 150 600`)
- `a_pillai_intervaly_overeni.py`, výstup `a_pillai_intervaly_overeni_vystup.txt`: oprava `a_pillai_intervaly.py` (úplný výčet), Gersonides s u = 0, slovník, hudební zápis
- `f_ostatni_overeni.py`, výstup `f_ostatni_overeni_vystup.txt`: Tvrzení 1, cifry {−1,0,1}, abc proti Bakerovi, prázdné body (84,53) a (65,41), věta u ≥ k/2
- `e_kontrola_overeni_vystup.txt`: výstup skriptu `e_kontrola_overeni.py` z předchozího, nedokončeného běhu oponenta
