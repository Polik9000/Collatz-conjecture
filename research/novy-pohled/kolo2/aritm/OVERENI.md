# Ověření zprávy „aritm“ (oponentský posudek)

Kontroloval jsem `README.md` a skripty v této složce. Původní README jsem neměnil. Moje kontrolní skripty mají příponu `_overeni.py`.

## Verdikt ve zkratce

* **Výpočty sedí.** Všechny skripty jsem spustil znovu (v kopii složky). Výstupy jsou bajt po bajtu stejné jako uložené, liší se jen řádek s časem běhu. Chybu ve skriptech jsem nenašel.
* **Důkazy sedí.** Věta A, Gersonidova věta (Věta B), identita S_w = d(2 − x)B i součty řad F a B jsou správně.
* **Interpretace jsou místy přehnané nebo chybné.** Tři vážnější věci:
  1. Tvrzení „vynucené cykly jsou přesně symetrické, dva na každé straně“ (oddíl 4.1) **neplatí**. Bod (1, 0) má u = 0 a dává cyklus {0}. Ten je pevným bodem obou map a není kladný. Pro u ≥ 1 má 3n+1 jeden vynucený kladný cyklus a 3n−1 dva. Asymetrie malých cyklů tedy není „jen jeden cyklus (11, 7)“.
  2. Kalibrace na „zhruba 1 000 mapách 3x+d“ je u přímky ve skutečnosti postavená na **6 bodech (k, u)**, převážně s malým modulem |D|/d (7, 13, 23, …). Pro d = 1 je modul |D| obrovský. Závěr „dělitelnost neví, na které straně přímky je“ je proto podložený slabě.
  3. Součet heuristiky H1 roste **lineárně** (příspěvek jednoho k je asi 1/2), ne harmonicky. Harmonicky roste H2.
* **Žádný nápad nemá skóre 2 nebo 3** (ani u autora, ani po kontrole). Webová kontrola původnosti proto podle zadání nebyla potřeba a nedělal jsem ji.

---

## 1. Reprodukce výpočtů

Spustil jsem v kopii složky (přes `nice`, 1 jádro):

| skript | čas | výsledek |
|---|---|---|
| `spolecne.py` (testy proti hrubé síle) | < 1 s | „selftest OK“ |
| `a1_pocty.py 36` | 7 s | shodné, 0 nesouhlasů s předpovědí ze známých cyklů |
| `a1b_ocasy.py` | < 2 min | shodné (E_+ ocas 0,1338, E_− ocas 0,1011) |
| `a2_rozdeleni.py` | 12 s | shodné |
| `a3_multiplikativni.py` | 34 s | shodné |
| `a4_male_cykly.py`, `a7_teleso.py` | < 5 s | shodné |
| `a5_ansambl.py 32 3000` | ~ 25 s | shodné (1260/1397,9; 370/370,5; z = −3,27) |

Řešení součinové relaxace {19, 25, 29, 55, 83} jsem přepočítal ručně: 58 = 2·29, 76 = 4·19, 88 = 8·11, 166 = 2·83, 250 = 2·125. Součin lichých částí je 29·19·11·83·125 = 19·25·29·55·83, E = 1+2+3+1+1 = 8. Sedí.

---

## 2. Nápad po nápadu

### Nápad 1: přesné počty |D| | S(w), heuristika s opravou na velikost, Věta A

**Co sedí.**
* Přesné počty pro k ≤ 36 (reprodukováno, 0 nesouhlasů).
* Věta A (a): z identity Π(1 + 1/(3n_j)) = 2^k/3^u a n_j ≥ 1 plyne 2^k ≤ 4^u. Důkaz je správný. Rovnost jen pro {1, 2}: správně (n = 1 lichý krok vede na 2 a zpět).
* Věta A (b): nejmenší S je 3^u − 2^u ≥ 3^u − 2^k = |D|. Správně.
* Součty H3: 1,671 + 0,134 ≈ 1,80 a 1,109 + 0,101 ≈ 1,21. Sedí.

**Co nesedí nebo je nepřesné.**
* „H1 diverguje jako harmonická řada (příspěvek jednoho k je zhruba 1/k)“: **chyba**. Spočítal jsem (`ov1_h1_rust_overeni.py`): příspěvek H1 za jedno k je ≈ 0,50 (k = 36, 100, 400), tedy součet roste jako k/2. Příspěvek H2 = P/|D| je ≈ 1/k (k·H2 → 1,00), takže harmonicky diverguje H2. Na závěru („heuristika bez opravy na velikost je špatná“) to nic nemění.
* Sloupec „skutečně“ v tabulce 1.3 pro stranu D < 0 (hodnota 1 včetně ocasu k > 36) je pro k > 36 jen **hypotéza**. Pro 3n+1 je „0 cyklů“ v ocasu podložené známými mezemi délky cyklu. Pro 3n−1 (tj. záporná čísla u 3n+1) takto silné meze v README uvedené nejsou.
* Hlavička „k ≤ 36 (přesně)“: část A(k, u) je odhadnutá Monte Carlem (asi 0,065 z 1,671). Drobnost.
* Věta A je přesně klasická mez k/u ≤ log_2(3 + 1/m) pro m = 1 (nejmenší prvek). Je to známé (z paměti: Crandall 1978, Eliahou 1993; necitováno z textu).

**Filtr.** +1 vstupuje jen přes kladnost prvků (reálná velikost). Pro 3n−1 argument nic nevylučuje, takže filtr formálně projde. Ale jen triviálně: dává známou mez a u přímky (kde leží (11, 7)) nic neomezuje.

**Verdikt: potvrzeno (s opravami textu). Skóre 1** (beze změny).

### Nápad 2: kalibrace na souboru map 3x+d (d ≤ 3000, k ≤ 32)

**Co sedí.** Všechna čísla se reprodukují. Metodu (setkání uprostřed + Möbiova inverze + odečtení neprimitivních slov) jsem prošel. Je správná: slovo se započte právě pro d = |D|/gcd(S, |D|). Kontrola hrubou silou pro 15 hodnot d souhlasí.

**Co je slabé.**
* **„U přímky“ jde jen o 6 bodů (k, u).** Rozklad (`ov2_a5_slozeni_overeni.py`):
  * strana D > 0: 100 ze 101 cyklů pochází z (13, 8), (16, 10), (27, 17), (32, 20). Například (16, 10) dává 41 cyklů, všechny s modulem M = |D|/d = 13. (13, 8) dává 15 cyklů s M = 7.
  * strana D < 0: 236 ze 243 cyklů pochází z (19, 12) a (22, 14). Z toho 117 má modul M = 23.
  
  Test u přímky tedy hlavně ověřuje, že S(w) je rovnoměrně rozdělené modulo malá čísla jako 7, 13, 23. Pro Collatzovu otázku (d = 1) je modul |D| obrovský. Mluvit o „zhruba 1 000 mapách“ je u přímky zavádějící.
* **Síla testu je malá.** Při 101 a 243 pozorováních je poissonovská chyba asi ±10 % a ±6 %. „Stejně dobře na obou stranách“ znamená jen: rozdíl větší než asi 20 % by byl vidět.
* Z-skóre −3,3 a „3,7 směrodatné odchylky“ předpokládají nezávislé poissonovské počty. Počty pro různá d při stejném (k, u) nezávislé nejsou (rozdělují mezi sebe táž slova). Řádově je to asi v pořádku, ale přesné z-skóre to není.
* „Odchylka roste s k“: podle výstupu 1,008 → 0,939 → 0,805 → 0,894. Monotónní to není.
* V souhrnu stojí „ověřeno hrubou silou“ pro celý soubor. Hrubou silou je ověřeno jen 15 hodnot d ≤ 47 (README to říká správně).

**Filtr.** Neprojde: výpočet je pro d = ±1 stejný. Jediný rozdíl stran (deficit ~10 % daleko od přímky na straně D > 0) leží v oblasti, kterou u d = 1 řeší Věta A a ověření malých čísel (známá cesta (c)). Vysvětlení deficitu je hypotéza.

**Verdikt: oslabeno. Skóre 1 → 0.** Je to negativní výsledek s malou silou testu. Žádný rozdíl využitelný pro d = 1 neukazuje.

### Nápad 3: S(w) mod |D| jako součet v grupě ⟨2, 3⟩, velikost obrazu, „shluková nula“

**Co sedí.** Rotace slova násobí S(w) mod |D| jednotkou (S' = (3S + D)/2 ≡ (3/2)·S, nebo S' = S/2). Nula je proto uzavřená na rotace. Reprodukováno: 196 dvojic, průměry 1,0635/1,0638 a 0,849/0,861, (19, 12) má 50 388 slov na 7 153 zbytků a nulu nezasáhne.

**Nepřesnosti.**
* Věta „každá veličina, která závisí jen na (k, u), na zbytcích modulo |D| … je pro d = ±1 stejná“ je formulovaná špatně. Znaménko D je funkcí (k, u). Správně má být: „veličina, která závisí jen na zbytcích modulo |D| (a 2-adických datech)“.
* Srovnání průměrů je mezi 42 a 10 dvojicemi s různým složením C/|D|. Shoda na 4 platná místa je náhoda. Jako důkaz „žádného rozdílu“ je to slabé, ale strukturní argument 2.1 to nepotřebuje.

**Filtr.** Neprojde (znaménko modulo |D| není vidět).

**Verdikt: potvrzeno. Skóre 0** (beze změny).

### Nápad 4: číselné těleso, S_w = d(2 − x)B v Q[x]/(x^k − 3^u)

**Co sedí.** Důkaz identity jsem prošel krok po kroku. Z 2n_{j+1} = 3^{w_j}n_j + d·w_j a y_j = n_j·3^{−t_j} plyne 2y_{j+1} = y_j + d·w_j·3^{−t_{j+1}}. Součet přes j s y_k·x^k = y_0 dá (2 − x)Y = d·x^{1−k}·S_w. Pak B = x^{k−1}Y. Správně. Skript to ověřuje pro 2026 dvojic. 2 − √3 je opravdu základní jednotka Q(√3).

**Nepřesnost.** x^k − 3^u je ireducibilní jen pro gcd(k, u) = 1 (Capelliho kritérium). Jinak Q[x]/(x^k − 3^u) není těleso a místo „Z[α]“ je třeba psát Z[x]/(x^k − 3^u). Na platnosti identity to nic nemění.

**Filtr.** Neprojde, je to přeformulování rovnice cyklu (polynomiální tvar Böhm-Sontacchiho vzorce).

**Verdikt: potvrzeno. Skóre 0.**

### Nápad 5: součinová relaxace Π f(m) = Π m

**Co sedí.** Všechna vypsaná řešení jsem ověřil (jedno ručně, ostatní skript přesnou aritmetikou). Relaxace je skutečně nutnou podmínkou cyklu.

**Doplnění.** README uvádí nejmenší velikosti (5 pro d = +1, 7 pro d = −1 bez prvků skutečných cyklů) jen z ILP s mezí prvků N ≤ 3000. Dokázal jsem, že platí **pro libovolnou mez** (`ov3_relaxace_meze_overeni.py`). Z reálné rovnosti Π(1 + d/(3m_i)) = 2^E/3^u:
* d = +1, m ≥ 5: 1 < 2^E/3^u ≤ (16/15)^u. Pro u ≤ 4 projde jen (u, E) = (3, 5) a úplný výčet trojic ukáže, že tam řešení není.
* d = −1 bez 5 a 7 (nejmenší prvek 11): (32/33)^u ≤ 2^E/3^u < 1 nemá řešení pro u ≤ 6.

Z toho je ale vidět, že „zajímavé pozorování“ (řešení leží přesně v (8, 5) a (11, 7), kde heuristika čeká cykly) je **vynucené reálnou nerovností**. Je to totéž omezení jako ve Větě A, ne další „vidění přímky“.

**Filtr.** Neprojde: pro d = +1 řešení existují. No-go je správné, ale očekávané: relaxace zahazuje pořadí kroků.

**Verdikt: potvrzeno. Skóre 0.**

### Nápad 6: řady F (budoucnost) a B (minulost)

**Co sedí.** Přepočítal jsem po blocích délky u: F = 3^{−u}S·Σ(2^k/3^u)^m = −S/D (reálně konverguje právě pro D < 0, 2-adicky vždy) a B = 2^{−k}S·Σ(3^u/2^k)^m = S/D (reálně právě pro D > 0, 3-adicky vždy). Správně.

**Filtr.** Neprojde (přeformulování).

**Verdikt: potvrzeno. Skóre 0.**

### Nápad 7: Gersonides, vynucené cykly, (11, 7) jako náhoda

**Co sedí.**
* Důkaz Věty B (|2^k − 3^u| = 1 má jen (1, 0), (2, 1), (1, 1), (3, 2)) je správný (mod 4, mod 3 a rozklad (a−1)(a+1)).
* Čísla pro (11, 7): 139 je prvočíslo, 2 a 3 mají řád 138, 30 náhrdelníků, skutečný je 6. podle n_min. Reprodukováno.
* 3n+5: cykly 1, 19, 23 leží v (3, 1) a (5, 3), kde |D| = 5 = d. Cykly 187 a 347 leží v (27, 17), heuristika 0,246, P(≥ 2) ≈ 2,6 %. Sedí. Tvrzení, že slova 187 a 347 nejsou navzájem obrácená, jsem ověřil (`ov4_vynucene_cykly_overeni.py`): nejsou.

**Chyba.** Tvrzení „je to přesně symetrické: dva na každé straně“ a „celá asymetrie malých cyklů se scvrkne na jediný cyklus (11, 7)“ **neplatí**:
* (1, 0) má u = 0. Dává cyklus {0}, a to pro d = +1 i pro d = −1 (`ov4`). Není to kladný cyklus 3n+1. README sám jinde počítá jen u ≥ 1 (tabulka v a1 má vynucené body jen (1, 1), (2, 1), (3, 2)).
* Pro u ≥ 1: 2^k − 3^u = 1 má jediné řešení (2, 1) → {1, 2}. 3^u − 2^k = 1 má dvě řešení (1, 1) → {1} a (3, 2) → {5, 7, 10}.
* Kladné cykly: 3n+1 má 1, 3n−1 má 3. Rozdíl 2 = jeden vynucený navíc (asymetrie samotné Gersonidovy rovnice) + jeden nevynucený (11, 7).

Správný závěr tedy je: Gersonidova rovnice je mírně asymetrická ve prospěch 3n−1, a k tomu přistupuje jedna „náhoda“ (11, 7). Pro 3n+1 z toho nic neplyne. „(11, 7) je náhoda s p ≈ 0,19“ je heuristická hypotéza, ne výsledek.

**Filtr.** Neprojde: vysvětluje existenci cyklů 3n−1, o kladných cyklech 3n+1 nic neříká.

**Verdikt: oslabeno. Skóre 1** (beze změny: opravená asymetrie je skutečný, ale známý a drobný rozdíl).

---

## 3. Seznam nalezených chyb a nepřesností

| # | kde | druh | oprava |
|---|---|---|---|
| 1 | 4.1, Závěr 4, souhrn | chyba v úvaze | (1, 0) dává {0}, ne kladný cyklus. Pro u ≥ 1 je to 1 vynucený cyklus (3n+1) proti 2 (3n−1). |
| 2 | 1.4, souhrn | přehnaná interpretace | u přímky jen 6 bodů (k, u), hlavně malé moduly 7, 13, 23; síla testu ±10 % |
| 3 | 1.2 | chyba | H1 roste lineárně (~k/2), harmonicky roste H2 |
| 4 | 1.3 | nepřesnost | „skutečně 1“ na straně D < 0 pro k > 36 je hypotéza |
| 5 | 1.4 | nepřesnost | z-skóre předpokládají nezávislost; „roste s k“ není monotónní |
| 6 | 2.1 | formulace | „závisí jen na (k, u)“ → „jen na zbytcích mod |D|“ |
| 7 | 2.4 | formulace | x^k − 3^u není ireducibilní pro gcd(k, u) > 1 |
| 8 | 3.2 | doplnění | minimální velikosti 5 a 7 platí pro každou mez (dokázáno v `ov3`); jejich poloha je vynucená reálnou nerovností |
| 9 | souhrn | nepřesnost | „ověřeno hrubou silou“ platí jen pro 15 hodnot d |
| 10 | 3.2 | drobnost | „šest dalších řešení“: jedno z šesti je samo uvedené řešení |

## 4. Kontrola původnosti

Žádný nápad nemá skóre ≥ 2, takže webovou kontrolu jsem podle zadání nedělal. Z paměti (texty jsem teď nečetl): Věta A je klasická mez z prací o délce cyklů (Crandall 1978, Eliahou 1993). Heuristiky počtu racionálních cyklů a cyklů 3x+d zkoumali Lagarias (1990, „The set of rational cycles…“) a Belaga-Mignotte. Kalibrace s přípustností je tedy pravděpodobně známého typu.

## 5. Tabulka

| nápad | kde vstupuje +1 | filtr | stav po kontrole | skóre autor → oponent | verdikt |
|---|---|---|---|---|---|
| Přesné počty, heuristika H3, Věta A | kladnost prvků (reálná velikost) | projde jen triviálně, u přímky nic | spočítáno + dokázáno; Věta A známá | 1 → 1 | potvrzeno |
| Kalibrace na mapách 3x+d | znaménko D = strana | neprojde | spočítáno; u přímky jen 6 bodů a malé moduly | 1 → 0 | oslabeno |
| S mod \|D\| v grupě ⟨2, 3⟩ | nikde | neprojde | spočítáno, triviální | 0 → 0 | potvrzeno |
| Číselné těleso, 2 − α | reálné vnoření | neprojde | dokázáno, přeformulování | 0 → 0 | potvrzeno |
| Součinová relaxace | zabudované (2^E > 3^u) | neprojde | spočítáno; minimum dokázáno pro každou mez | 0 → 0 | potvrzeno |
| Řady F a B | reálná konvergence | neprojde | dokázáno, přeformulování | 0 → 0 | potvrzeno |
| Gersonides a (11, 7) | \|D\| = 1 | neprojde | dokázáno; „symetrie 2 + 2“ chybná, správně 1 proti 2 | 1 → 1 | oslabeno |

## 6. Soubory oponenta

Spouštět z této složky:

* `ov1_h1_rust_overeni.py`: růst součtů H1 a H2 (chyba č. 3).
* `ov2_a5_slozeni_overeni.py`: rozklad počtů u přímky z a5 podle (k, u) a modulu (chyba č. 2), asi 10 s.
* `ov3_relaxace_meze_overeni.py`: minimální velikost řešení součinové relaxace pro každou mez (doplnění č. 8).
* `ov4_vynucene_cykly_overeni.py`: vynucené cykly obou map včetně (1, 0) a test obrácení slov u 3x+5 (chyba č. 1).
