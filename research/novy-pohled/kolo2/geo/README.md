# Kolo 2, směr 2: vlastní geometrické modely Collatze (geo)

Úkol: vymyslet aspoň pět geometrických nebo stereometrických modelů, které nejsou mezi čtyřmi pohledy z `../../geometrie/README.md` (komplexní fraktál, šestková soustava, 2-adika, mřížka u přímky). U každého hledat veličinu, která by cyklus vyloučila, spočítat ji a poslat přes filtr 3n−1. Webové zdroje jsem nepoužil. Všechno je vlastní úvaha a vlastní výpočet. Původnost jsem neověřoval, to má udělat někdo jiný.

Vyzkoušel jsem sedm modelů (G1 až G7). **Žádný nedostal skóre 2 nebo 3.** Výsledek je ale dost jasný a dá se říct jednou větou: každý model buď vidí stranu přímky jen přes známou rovnost (fakt 5), nebo nevidí vůbec nic, co by odlišilo 3n+1 od 3n−1. Podrobnosti jsou v oddílu „Co z toho plyne“ na konci.

## Značení

* T_d(n) = n/2 pro sudé n, T_d(n) = (3n+d)/2 pro liché n. Hlavní případ je d = +1, dvojče je d = −1.
* Cyklus má délku k a u lichých členů. Jeho paritní slovo w má k písmen, u z nich jsou jedničky.
* S(w) = Σᵢ 3^(u−1−i)·2^(aᵢ), kde aᵢ jsou pozice jedniček. D = 2^k − 3^u. Pro cyklus platí n₀·D = d·S(w).
* δ_s = k·ln 2 − u·ln 3 (se znaménkem). δ_s > 0 znamená „pod přímkou“, δ_s < 0 „nad přímkou“. Dále δ₂ = |k − u·log₂ 3| = |δ_s|/ln 2.
* **Virtuální cyklus.** Pro každé slovo w pod přímkou jsou čísla x_j = S(w otočené o j)/D kladné zlomky s lichým jmenovatelem. Platí x_{j+1} = T₊₁(x_j), když paritu čteme z čitatele. Je to tedy opravdový cyklus 3x+1, jen ne v celých číslech. Nad přímkou totéž platí pro d = −1. (Známé: racionální cykly, Lagarias 1990. V projektu jsou to „virtuální cykly“ z T0027.)

## Dvojitý filtr

Kromě povinného filtru 3n−1 používám u každého modelu ještě dva testy:

1. **3n+5.** Jeho kladné cykly 19, 23, 187, 347 (a 1, 5) leží **pod** přímkou, stejně jako by ležel cyklus 3n+1. Model, který vidí jen stranu přímky, by je „vyloučil“ taky. To nejde, protože existují.
2. **Virtuální cykly.** Model, který používá jen reálné polohy bodů a vzorec pro T, platí i pro ně. Pak nemůže vyloučit žádné slovo.

Platí: 3n−1 má **stejnou dělitelnost** (|D| dělí S) jako 3n+1, ale **opačnou stranu** přímky. 3n+5 má **stejnou stranu**, ale **slabší dělitelnost** (stačí, aby D dělilo 5·S). Důkaz pro 3n+1 proto musí použít obojí najednou: stranu přímky i přesnou podmínku D | S. Tomu říkám triangulace (viz G5).

---

## G1. Cyklus jako prostorová lomená čára a „Collatzova rovina“

**Definice.** Krok j dráhy je bod P_j = (j, o_j, ln n_j) v prostoru, kde o_j je počet lichých kroků mezi prvními j kroky. Rovina Π prochází bodem P₀ a má rovnici z = ln n₀ + y·ln 3 − x·ln 2. Výška nad rovinou je H_j = ln n_j − ln n₀ − o_j·ln 3 + j·ln 2.

**Věta 1.1 (dokázáno).** Sudý krok H nemění. Lichý krok ji změní o ln(1 + d/(3n_j)). Důkaz: ln(n/2) − ln n + ln 2 = 0 a ln((3n+d)/2) − ln n − ln 3 + ln 2 = ln((3n+d)/(3n)). ∎

Pro d = +1 tedy lomená čára leží vždy nad rovinou svého startu a H roste. Pro d = −1 leží pod ní a H klesá. Po celém cyklu je H_k = δ_s. Proto má δ_s znaménko d. To je přesně fakt 5, jen nakreslený ve 3D. Cyklus 3n+1 je v tomto obrázku „stoupající šroubovice“, cyklus 3n−1 „klesající šroubovice“.

**Průmět.** Konec cyklu se od začátku liší o vektor (k, u, 0). Když prostor promítneme podél tohoto vektoru, dostaneme uzavřený rovinný mnohoúhelník se souřadnicemi X_j = (o_j ln 3 − j ln 2) − (j/k)(u ln 3 − k ln 2) a Y_j = ln n_j. Zkoumal jsem jeho orientovanou plochu A.

**Věta 1.2 (dokázáno).** Plocha A je přesně δ_s · (⟨X̄⟩_ε − ⟨X̄⟩). Zde X̄_j = (X_j + X_{j+1})/2, ⟨X̄⟩ je obyčejný průměr přes všech k kroků a ⟨X̄⟩_ε je vážený průměr přes liché kroky s vahami |ln(1 + d/(3n_j))|. Důkaz: Y_j = ln n₀ + X_j + G_j, kde G_j je „oprava“ z věty 1.1 po odečtení lineárního členu. Shoelace vzorec pak dá A = Σ X̄_j (G_{j+1} − G_j) a stačí dosadit. ∎

**Spočítáno** (`g1_prostor.py`, `g1_results.txt`). Ověřil jsem 640 celočíselných cyklů 3x+d pro |d| ≤ 199 a 2 537 virtuálních cyklů (všechna primitivní slova do délky 14). Monotonie H platí všude, porovnání jsem dělal přesně v celých číslech. Veličina ⟨X̄⟩_ε − ⟨X̄⟩ vyšla vždy ≤ 0 (až na zaokrouhlení 3·10⁻¹⁶). Proto má A **vždy znaménko −d**, nebo je A = 0. Nula vychází u degenerovaných cyklů s u = 1 nebo k ≤ 2.

**Hypotéza.** Nerovnost ⟨X̄⟩_ε ≤ ⟨X̄⟩ platí pro každý cyklus každého 3x+d. Nedokázal jsem ji. U cyklů, kde mají všechny členy skoro stejnou velikost, je rezerva malá: hrubý odhad dává 0,197 proti potřebným 0,203. Pro filtr na tom ale nezáleží. Nerovnost na d nezávisí a znaménko A přichází jen z činitele δ_s.

**Bonus, divergence.** Když dráha exponenciálně roste, součet Σ 1/n_j konverguje a H se ustálí. V prostoru se pak lomená čára vzdaluje podél roviny v omezené výšce. Když dráha spadne do cyklu, H roste lineárně. Spočítáno pro 5n+1 ze startu 7: H = 0,071104 od kroku 100 do kroku 4000, přitom n má na konci 622 bitů. Pro 3n+1 ze startu 27 roste H lineárně, protože dráha skončí v cyklu 1–2. Je to ale jen jiný zápis n_j ≈ C·3^(o_j)/2^j a pro d = ±1 se to liší jen směrem.

![G1](G1_prostor.png)

Vlevo je výška H_j. Vpravo jsou promítnuté cykly: cyklus 3n−1 přes 17 se obíhá proti směru hodin (A > 0), cyklus 3n+5 přes 187 po směru hodin (A < 0).

**Filtr.** U 3n−1 se znaménko obrátí, model tedy stranu přímky vidí. Je to ale jen fakt 5 (bod (c) filtru: známá cesta). Cykly 3n+5 a virtuální cykly vypadají přesně jako hypotetický cyklus 3n+1: H roste a A < 0. **Kde vstupuje +1:** jen ve znaménku ln(1 + d/(3n)), tedy ve straně přímky. Na velikosti |d| model nezávisí. **Skóre 1.**

---

## G2. Liché členy na kružnici log₂ n mod 1 (pravidelný mnohoúhelník a vyváženost)

**Definice.** Liché členy cyklu m₀, …, m_{u−1} v pořadí, jak jdou po sobě. Bod θ_j = log₂ m_j mod 1 leží na kružnici obvodu 1. Mezi lichými členy je v_j kroků T. Platí m_{j+1} = (3m_j + d)/2^(v_j) a Σ v_j = k.

**Věta 2.1 (dokázáno).** Pro každé j je vzdálenost čísla θ_j − θ₀ − j·k/u od nejbližšího celého čísla nejvýš δ₂.

Důkaz: log₂ m_{j+1} = log₂ m_j + log₂ 3 − v_j + η_j, kde η_j = log₂(1 + d/(3m_j)). Uzavření cyklu dává Σ η_j = k − u·log₂ 3. Dosadíme log₂ 3 = k/u − (1/u)·Σ η a dostaneme θ_j − θ₀ − jk/u ≡ Σ_{i<j} η_i − (j/u)·Σ_všechna η (mod 1). Všechna η_i mají stejné znaménko (znaménko d). Oba členy proto leží mezi 0 a Σ η a jejich rozdíl má absolutní hodnotu nejvýš |Σ η| = δ₂. ∎

**Důsledky.** (i) Když gcd(k, u) = 1 a δ₂ < 1/(2u), leží liché členy na kružnici přesně v pořadí rotace o k/u. Jsou to pootočené vrcholy pravidelného u-úhelníku. (ii) Když g = gcd(k, u) > 1, tvoří liché členy u/g shluků po g bodech. (iii) Pro cyklus 3n+1 je δ₂ < u/(3·ln 2·m_min). Podmínka z (i) proto platí, kdykoli u ≤ √m_min.

**Věta 2.3 (dokázáno, vyváženost).** Označme W = log₂(max m / min m), tedy logaritmickou šířku lichých členů. Pro každou délku okna L leží všechny cyklické součty v_i + … + v_{i+L−1} v uzavřeném intervalu délky 2W + δ₂. Rozdíl největšího a nejmenšího součtu je tedy nejvýš ⌊2W + δ₂⌋. Speciálně: když 2W + δ₂ < 2, je slovo exponentů vyvážené, tedy Christoffelovo. Důkaz: součet okna je L·log₂ 3 + Σ_okno η + (log₂ m_i − log₂ m_{i+L}). Prostřední člen leží mezi 0 a Σ η, poslední v [−W, W]. ∎

**Spočítáno** (`g2_kruh.py`, `g2_results.txt`). Ověřil jsem 761 cyklů 3x+d pro |d| ≤ 299 s u ≥ 2. Mez věty 2.1 se neporušila ani jednou, mez věty 2.3 taky ne. Mezi 148 cykly s gcd = 1 a δ₂ < 1/(2u) je pořadí vždy přesně rotační. U větších δ₂ se pořadí může rozbít (104 případů, všechny mají δ₂ > 1/(2u)). Shluky jsou dobře vidět na obrázku vpravo (3x+13, k = 24, u = 15, g = 3: pět trojic).

![G2](G2_kruh.png)

**Filtr.** Model je pro d = +1 a d = −1 úplně stejný. Znaménko d mění jen směr malých posunů η. **Neprojde.** Zajímavé je, kde se +1 *musí* objevit. Vyvážené (Christoffelovy) cykly totiž existují: spočítal jsem 10 „primitivních“ pro |d| ≤ 150, mimo jiné {5, 7, 10} pro 3n−1, {23, 37, 58, 29, 46} pro 3n+5 a cyklus přes 319 pro 3x+13 (`g2_results.txt`). Známé vyloučení Christoffelových cyklů pro 3n+1 (Knight, ze souhrnu v `SUMMARY.md`, článek jsem nečetl) tedy musí d = +1 použít podstatně. Z věty 2.3 a Knightova výsledku plyne slabý důsledek: každý netriviální cyklus 3n+1 má 2W + δ₂ ≥ 2, takže největší lichý člen je aspoň zhruba dvojnásobek nejmenšího. To je mnohem slabší než známé meze. **Skóre 1** (přesná struktura, ale symetrická; jediné použití je známé).

---

## G3. Hyperbolická rovina: slova jako izometrie a vějíř přímek

**Definice.** Zobrazení x ↦ λx + c s λ > 0 jsou izometrie horní poloroviny H² (grupa ax+b). Slovo w dává A_w(x) = (3^u·x + d·S)/2^k, tedy bod z_w = A_w(i) = dS/2^k + i·3^u/2^k. Translační délka je |δ_s|. Pevný bod na hranici je x*_w = dS/D. Cyklus T_d existuje, právě když je x*_w kladné celé číslo. Geometricky: body slov se stejným (k, u) leží na horocyklu Im z = λ. Cyklus je bod, jehož reálná část padne do „hřebenu“ (1 − λ)·ℤ.

**Dokázáno (triviálně).** Zrcadlení z ↦ −z̄ převádí obrázek pro d na obrázek pro −d, protože S závisí jen na slově. Liší se jen to, které pevné body jsou kladné. Pro d = +1 jsou to ty s λ < 1 (na hranici přitahují), pro d = −1 ty s λ > 1.

**Spočítáno** (`g3_hyperbolicka.py`, `g3_results.txt`). Pro k = 6 až 18 jsem porovnal rozdělení zlomkové části x*_w na obou stranách přímky.

* Pro všechna slova vyšla rozdělení různá (dvouvýběrový KS test, p ≈ 10⁻⁶⁵). **To je falešné rozlišení.** Pod přímkou je mnoho slov daleko od přímky, která mají 0 < x* < 1, a jejich zlomková část není rovnoměrná.
* Když vezmu jen slova u přímky (|k − u·log₂ 3| < 1) a x* ≥ 1, jsou obě rozdělení rovnoměrná: KS vzdálenost 0,0036 pro d = +1 a 0,0037 pro d = −1, dvouvýběrový test p = 0,91.
* „Skoro-cykly“ (S ≡ ±1, ±2 mod D) se vyskytují zhruba v očekávaném počtu na obou stranách.

![G3](G3_vejir.png)

Vlevo je k = 11, u = 6 pro d = +1: všechny průsečíky s diagonálou jsou menší než 17 a žádný není celý. Vpravo je k = 11, u = 7 pro d = −1: červeně jedenáct otočení cyklu přes 17.

**Filtr.** Přesné zrcadlo, **neprojde.** **Kde vstupuje +1:** jen ve výběru, které přímky protínají diagonálu v kladném čísle (strana přímky). **Skóre 0.**

---

## G4. Geometrie čísel: dvě mřížky

**(a) Mřížka určená slovem.** Λ_w = {x ∈ ℤ^k : Σ_j x_j·c_j ≡ 0 (mod D)}, kde c_j = 2^j·3^(počet jedniček w za pozicí j). Má index |D| v ℤ^k.

* **Dokázáno.** Cyklus se slovem w existuje (pro d = +1 nebo pro d = −1, podle strany přímky), právě když indikátor jedniček p_w leží v Λ_w.
* **Dokázáno.** Vektor e_w = 2p_w − 1 (samé ±1) leží v Λ_w **vždy**. Teleskopicky Σ_j 2^j·(Π_{i>j} q_i)·(q_j − 2) = 3^u − 2^k = −D, kde q_j = 3 pro jedničku a 1 pro nulu. Proto platí: cyklus ⇔ p_w ∈ Λ_w ⇔ vektor samých jedniček leží v Λ_w.
* Vrcholy krychle {0,1}^k v Λ_w odpovídají celočíselným periodickým drahám „smíšeného“ systému x ↦ (q_j·x + v_j)/2 s v_j ∈ {0, 1}. Collatzův cyklus je volba v = p_w.
* **Spočítáno** (`g4_mrizky.py`, `g4_results.txt`, všechna primitivní slova do délky 14): e_w ∈ Λ_w u všech 2 536 slov. Počet vrcholů krychle v Λ_w je srovnatelný s 1 + 2^k/|D| a mezi stranami přímky není žádný systematický rozdíl.

**(b) Mřížka určená dvojicí (k, u).** L_D = {(x, y) ∈ ℤ² : 2^x ≡ 3^y (mod |D|)}. Obsahuje (k, u). Podmínka cyklu říká, že uzavřená cesta na konečném torusu ℤ²/L_D má nulový součet charakteru 2^x·3^(−y) přes kroky nahoru.

* **Spočítáno.** Pro 99 dvojic (k, u) u přímky na každé straně (k ≤ 160) je od k = 12 vektor (k, u) nejkratší nenulový vektor L_D a žádný jiný (nerovnoběžný) vektor délky nejvýš |(k, u)| neexistuje. Výjimky jsou jen pro k ≤ 11: 4 pod přímkou, 5 nad přímkou. Mezi nimi je i (11, 7), kde leží cyklus 3n−1: tam platí 3^10·2^(−4) ≡ 1 (mod 139). Mřížka je extrémně protáhlá a vypadá stejně na obou stranách.

**Filtr.** Obě mřížky závisí jen na slově a na |D|. Pro d = ±1 jsou **totožné**. **Neprojde.** **Kde vstupuje +1:** nikde, strana přímky rozhoduje jen o znaménku n. **Skóre 0.**

---

## G5. Invariantní míra, těžiště a „slepota“ reálné geometrie

**Definice.** Body (n_j, n_{j+1}) cyklu leží na dvou paprscích z bodu P_d = (−d/2, −d/4): na y = x/2 (sudé n) a na y = (3x+d)/2 (liché n). Rovnoměrná míra na cyklu je invariantní: Σ F(n_{j+1}) = Σ F(n_j) pro každou funkci F.

**Dokázáno** (dosazením různých F):

* F(x) = x: Σ_sudé n − Σ_liché n = u·d. Těžiště sudých bodů je „posunuté“ o u·d. Znaménko d je vidět!
* F(x) = x²: 3·Σ_sudé n² − 5·Σ_liché n² = 6d·Σ_liché n + u·d².
* F(x) = ln x: Π_liché (1 + d/(3n)) = 2^k/3^u (fakt 5).
* F(x) = ln(x + d): Π_sudé (1 + d/(n + d)) = 2^k/3^u. Je to duální tvar faktu 5. Posun x ↦ x + d přesune „+d“ z lichého kroku do sudého: v nové souřadnici m = n + d je lichý krok čisté m ↦ 3m/2 a sudý krok m ↦ (m + d)/2. Platí, pokud −d není členem cyklu.

**Spočítáno** (`g5_teziste.py`, `g5_results.txt`, přesně ve zlomcích). Všechny čtyři rovnosti platí pro 995 celočíselných cyklů 3x+d s |d| ≤ 299. Duální rovnost nedává smysl jen u 100 cyklů, které obsahují −d. Rovnosti platí také pro všech 2 537 virtuálních cyklů, stejně jako meze z G1 a G2.

**Tvrzení 5.1 (slepota; dokázáno, v projektu známé jako virtuální cykly).** Vezměme libovolnou rovnost nebo nerovnost pro kladné cykly 3x+1, jejíž důkaz používá jen vztahy x_{j+1} = x_j/2 nebo (3x_j + 1)/2 a kladnost. Ta platí i pro virtuální cyklus každého slova pod přímkou. Žádné slovo pod přímkou proto nevyloučí. Do této skupiny patří G1, G2, G5, G7 a také pohledy A a D z minulého kola.

**Triangulace** (spočítáno dynamickým programováním přes zbytky, k ≤ 24, jen pro |D|/gcd(D, d) ≤ 3·10⁶). Dvojice (k, u), pro které existuje kladný celočíselný cyklus:

* d = +1: jen (2, 1) a jeho násobky;
* d = −1: (1, 1), (3, 2), (11, 7) a násobky;
* d = +5: navíc (3, 1) a (5, 3), mimo rozsah ještě (27, 17). Je to proto, že D = 5 pro (3, 1) i (5, 3) a D = 5·1 015 513 pro (27, 17). Činitel 5 = d podmínku zeslabí.

Cykly 3n+5 tedy vznikají přesně tam, kde 5 dělí D. U d = +1 takové zeslabení nikdy nenastane. Proto musí každý důkaz pro 3n+1 použít |d| = 1.

**Filtr.** Těžiště znaménko d vidí, ale jen tak, jak ho vidí fakt 5. Model je slepý vůči celočíselnosti. **Částečně.** **Skóre 0.**

---

## G6. S-adický prostor ℝ × ℤ₂ × ℚ₃: objem se zachovává

**Definice.** Obě větve T jsou afinní s multiplikátorem 1/2 a 3/2. Na prostoru ℝ × ℚ₂ × ℚ₃ s Haarovou mírou je jakobián |λ|_∞·|λ|₂·|λ|₃. To je 1/2·2·1 = 1 pro sudou větev a 3/2·2·(1/3) = 1 pro lichou. **Obě větve zachovávají objem.** Je to vzorec součinu, a proto je zachování přesné.

**Pevný bod cyklu** A_w(x) = λx + c, λ = 3^u/2^k, je v každém směru přitahující nebo odpuzující. **Spočítáno** (`g6_sadicky.py`, `g6_results.txt`):

* všech 631 cyklů s d > 0 má signaturu (ℝ: stahuje, ℚ₂: roztahuje, ℚ₃: stahuje);
* všech 364 cyklů s d < 0 má signaturu (ℝ: roztahuje, ℚ₂: roztahuje, ℚ₃: stahuje).

Znaménko d je vidět **jen ve směru ℝ**. To je fakt 5.

**Pro p ≥ 5, p | D** je A_w izometrie ℤ_p, která je skoro posunutím (λ ≡ 1 mod p^e, kde e = v_p(D)). Její pevný bod leží v ℤ_p, právě když v_p(S) ≥ e. Cyklus znamená, že tato místní podmínka platí pro všechna p | D. Tak vypadá „globální celočíselnost“ z `SUMMARY.md` v geometrické řeči. Spočítal jsem četnost místních podmínek pro dvojice (k, u) u přímky s aspoň dvěma prvočíselnými děliteli D (k ≤ 20). Četnosti jsou zhruba p^(−e). Všechny podmínky naráz splňují jen opakování cyklu 3n−1 {5, 7, 10}, tedy (9, 6), (12, 8) a (15, 10). Data jsou malá a obě strany se chovají stejně.

**Filtr.** Reálný směr vidí stranu přímky (fakt 5), p-adické směry jsou pro ±1 stejné. **Částečně.** **Kde vstupuje +1:** jen ve složce ℝ. **Skóre 1** (stejný rozdíl jako G1, jen v jiném jazyce).

---

## G7. Mřížková cesta a Youngův diagram: S(w) jako vážená plocha

**Definice.** Slovo w je cesta z (0, 0) do (k − u, u): nula je krok vpravo, jednička krok nahoru. Označme λ_y počet nul před y-tou jedničkou. Buňky (z, y) se z < λ_y tvoří Youngův diagram.

**Věta 7.1 (dokázáno).** S(w) = (3^u − 2^u) + Σ_{buňky (z,y)} 2^(z+y)·3^(u−1−y). Důkaz: y-tá jednička je na pozici λ_y + y, takže přispívá 3^(u−1−y)·2^(λ_y + y). Dosadíme 2^(λ_y) = 1 + Σ_{z<λ_y} 2^z a sečteme geometrickou řadu. ∎ Váhy buněk jsou konstantní podél přímek rovnoběžných s „kritickou“ přímkou y/(z+y) = log₃ 2. Plný obdélník dává S_max = 2^(k−u)·(3^u − 2^u).

**Věta 7.2 (dokázáno).** Pro každý cyklus i virtuální cyklus platí n₀ = d·Z(w)/(3·(e^(δ_s) − 1)), kde Z(w) = Σ_{kroky nahoru} e^(−h) a h = y·ln 3 − (z+y)·ln 2 je výška začátku kroku. Je to „partiční funkce“ cesty. Kladnost n₀ znamená sign d = sign δ_s.

**Spočítáno** (`g7_plocha.py`, `g7_results.txt`). Věta 7.1 platí pro všech 131 070 slov do délky 16, věta 7.2 pro všechna slova do délky 14. Linearizace Z ≈ u − Σ h (plocha mezi cestou a kritickou přímkou) **nefunguje**: výšky nejsou malé a chyba roste s k až nad 100 % u.

**Filtr.** Podmínka cyklu říká, že vážená plocha ≡ 2^u − 3^u (mod |D|). Je stejná pro ±1. **Neprojde.** **Skóre 0.**

---

## Co z toho plyne

1. **Dvě skupiny modelů.** Reálné modely (G1, G2, G5, G7 a reálná část G6) vidí stranu přímky, ale jen přes jednu rovnost Π(1 + d/(3n)) = 2^k/3^u. Navíc jsou slepé vůči celočíselnosti (tvrzení 5.1). Aritmetické a mřížkové modely (G3, G4, p-adická část G6) vidí dělitelnost, ale závisí jen na |D|, a proto jsou pro d = ±1 totožné.
2. **Kde by musel být nový nápad.** Potřebovali bychom veličinu, která současně (i) vidí znaménko δ_s, (ii) používá přesně D | S, a ne jen D | 5S, a (iii) neplatí pro virtuální cykly. Žádný ze sedmi modelů takovou veličinu nemá. Dvojitý filtr 3n−1 / 3n+5 je dobrý rychlý test, protože každou z vlastností (i) a (ii) testuje zvlášť.
3. **Možný směr (jen hypotéza, bez výpočtu).** G2 přesně popisuje reálnou stránku cyklu: rotace o k/u plus „výšky“ celých částí logaritmů. G4(a) přesně popisuje celočíselnost: indikátor slova leží v mřížce Λ_w. Spojení by mohlo vypadat jako počítání bodů Λ_w, které jsou slučitelné s daným výškovým profilem. Nevím, jestli to nepovede zase jen k heuristice C(k,u)/D. Nevyzkoušel jsem to.
4. Závěr minulého kola platí i tady. Celá informace, proč by 3n+1 nemělo mít další cykly, je v tom, jak blízko je 2^k k 3^u, a v přesné dělitelnosti. Geometrie ji umí hezky ukázat, ale sama ji nepřidá.

## Tabulka nápadů

| model | kde vstupuje +1 | filtr 3n−1 | test 3n+5 / virtuální cykly | stav | skóre |
|---|---|---|---|---|---|
| G1 prostorová lomená čára, výška H, plocha průmětu | znaménko ln(1+d/3n), strana přímky | částečně (vidí stranu = fakt 5) | neprojde (cykly 3n+5 i virtuální vypadají stejně) | dokázáno (1.1, 1.2), spočítáno; nerovnost znaménka plochy je hypotéza | 1 |
| G2 kružnice log₂ n mod 1, pravidelný u-úhelník, vyváženost | nikde v modelu; jen v Knightově vyloučení Christoffelových cyklů | neprojde (symetrické) | Christoffelovy cykly existují pro d = −1, 5, 13, … | dokázáno (2.1, 2.3), spočítáno | 1 |
| G3 hyperbolická rovina, vějíř přímek, hřeben na horocyklu | výběr kladných pevných bodů (strana přímky) | neprojde (zrcadlo) | rozdělení stejná (p = 0,91); zdánlivý rozdíl byl artefakt | spočítáno | 0 |
| G4 geometrie čísel: Λ_w ⊂ ℤ^k a L_D ⊂ ℤ² | nikde (jen \|D\|) | neprojde | stejné na obou stranách | dokázáno (e_w ∈ Λ_w), spočítáno | 0 |
| G5 invariantní míra, těžiště, duální identita, slepota, triangulace | znaménko Σ_sudé − Σ_liché = ud | částečně (fakt 5) | neprojde (platí pro virtuální cykly) | dokázáno, spočítáno; slepota je přeformulování známého | 0 |
| G6 S-adický prostor, zachování objemu, signatura, místní podmínky | jen směr ℝ | částečně (fakt 5) | p-adické části symetrické | dokázáno, spočítáno | 1 |
| G7 Youngův diagram, S jako vážená plocha, partiční funkce | znaménko e^(δ_s) − 1 | neprojde | stejné | dokázáno, spočítáno | 0 |

## Soubory a jak je spustit

Všechny skripty jsou v této složce a spouštějí se příkazem `python3 g?_….py`. Každý běží pod 20 sekund na jednom jádru a výstup zapíše do `g?_results.txt`. Potřebují `numpy`, `scipy`, `sympy` a `matplotlib`.

* `common.py`: T_d, hledání cyklů, S(w), virtuální cykly (přesně ve zlomcích).
* `g1_prostor.py` → `g1_results.txt`, `G1_prostor.png`
* `g2_kruh.py` → `g2_results.txt`, `G2_kruh.png`
* `g3_hyperbolicka.py` → `g3_results.txt`, `G3_vejir.png`
* `g4_mrizky.py` → `g4_results.txt`
* `g5_teziste.py` → `g5_results.txt`
* `g6_sadicky.py` → `g6_results.txt`
* `g7_plocha.py` → `g7_results.txt`
