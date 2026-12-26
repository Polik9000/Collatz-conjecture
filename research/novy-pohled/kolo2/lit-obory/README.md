# Kolo 2, směr 1: metody z jiných oborů a otázka cyklů (lit-obory)

Datum: 25. 12. 2026. Rešerše a malé výpočty. Nic se necommitovalo ani neposílalo ven.

Značení jako v předchozích zprávách: T_d(n) = n/2 pro sudé n, (3n+d)/2 pro liché n. Slovo w (paritní slovo) má délku k a u jedniček (lichých kroků). D = 2^k − 3^u. S(w) = Σ_i 3^(u−1−i)·2^(a_i), kde a_i jsou pozice jedniček. Platí T_d^k(n) = (3^u·n + d·S(w))/2^k.

Štítky: **[dokázáno]** s důkazem zde nebo v citovaném zdroji, **[spočítáno]** přesnou aritmetikou se skriptem ve složce, **[hypotéza]**, **[přeformulování]**, **[známé z literatury]**. U každého zdroje píšu, jestli jsem četl plný text, nebo jen abstrakt či souhrn.

---

## 0. Výsledek v kostce

1. **Prošel jsem 12 oborů.** Žádná metoda z nich nedává cestu k důkazu. Nejvyšší skóre je 1.
2. **Dělí se na dvě skupiny.** Většina nástrojů (Furstenberg, Mahler, S-jednotky, abc, Catalan, Minkowski, aditivní kombinatorika, tropická geometrie, kvazikrystaly) vidí jen číslo |D| a slovo w. Nevidí, na které straně přímky u = k·log₃2 bod leží. Tyto nástroje jsou **symetrické**: co řeknou o 3n+1, řeknou i o 3n−1. Znaménko vidí jen dvě věci: diofantická aproximace čísla log₂3 (už vytěžená) a certifikáty pro konkrétní systém (přepisování, kolo 1).
3. **Upřesnění filtru (oddíl 1).** Symetrická metoda není automaticky chybná. Smí ale vylučovat jen „velké“ cykly. Musí selhat přesně v bodě (k, u) = (11, 7), kde má 3n−1 cyklus přes 17. Navrhuji tři levné kalibrační body pro každou takovou metodu: **apotome** (11, 7) pro d = −1, **limma** (8, 5) pro d = 13 a bod (27, 17) pro d = 5.
4. **Hudba (oddíl 2).** Každý bod (k, u) je pythagorejský interval (u kvint proti k oktávám). Malé cykly 3n±1 sedí přesně na kvintě, kvartě, celém tónu a apotomě. Proč má 3n+1 jeden „vynucený“ cyklus a 3n−1 dva, vysvětluje Gersonidova věta z roku 1343, kterou autor dokázal kvůli teorii hudby. **[dokázáno, klasické]**
5. **Výpočet (oddíl 2.4).** Náhodný model pro počet cyklů jsem zkalibroval na 46 mapách 3n+d (d = ±p, p prvočíslo). Model sedí. Pro cykly délky k ≤ 40 dává 3n+1 očekávání 1,6 až 2,3 „náhodných“ cyklů (skutečnost 0) a 3n−1 očekávání 1,15 (skutečnost 1). **Rozdíl mezi 3n+1 a 3n−1 je v malých číslech slučitelný s náhodou.** Tohle je heuristika, ne věta. **[spočítáno + hypotéza]**

---

## 1. Kde v otázce cyklů vůbec je znaménko

**Tvrzení 1** **[dokázáno; přeformulování známého faktu, Böhm–Sontacchi 1978, Lagarias 1990]**. Nechť d ∈ {+1, −1} a w je slovo délky k s u jedničkami. Kladné celé číslo n s paritním slovem w je cyklické (T_d^k(n) = n), právě když |D| dělí S(w) a znaménko D je rovno d. Potom n = S(w)/|D|.

*Důkaz.* T_d^k(n) = n dává n·D = d·S(w). Protože S(w) > 0 a n > 0, musí mít D stejné znaménko jako d. Pak n = S(w)/|D|. Obráceně, 2-adické číslo s periodickým paritním slovem w^∞ je jediné a rovná se d·S(w)/D. Je-li to kladné celé číslo, je to cyklus se slovem w. ∎

**Důsledek.** Množina P = {(k, u, w) : |D| dělí S(w)} nezávisí na d. Cykly 3n+1 jsou body P **pod** přímkou (D > 0). Cykly 3n−1 jsou body P **nad** přímkou (D < 0). Obě domněnky o cyklech dohromady říkají jedno tvrzení: *P obsahuje jen body (1,1), (2,1), (3,2), (11,7) se slovy cyklů {1}, {1,2}, {5,7,10}, {17,…}, jejich rotace a mocniny slov.*

**Co z toho plyne pro filtr (a).** Představme si metodu, která pracuje jen s |D| a se slovem w (ne se stranou přímky). Ta nesmí vyloučit bod (11, 7, w₁₇) cyklu 17 → 25 → 37 → 55 → 82 → 41 → 61 → 91 → 136 → 68 → 34 → 17. Kdyby ho vyloučila, je chybná. Pokud ale funguje jen „od nějakého k₀“ a k₀ > 11, chybná být nemusí. Pak by spolu s konečným výpočtem dokázala **obě** domněnky naráz. Filtr (a) takovou metodu nezamítá. Žádá jen, aby se dal ukázat přesný řádek důkazu, který v bodě (11, 7) selže.

**Kalibrační body** **[spočítáno, `b_kalibrace.py`]**:

| mapa | bod (k,u) | D | co tam je |
|---|---|---|---|
| 3n−1 | (11, 7), apotome | −139 | cyklus přes 17 (jediný „nevynucený“ cyklus 3n−1) |
| 3n+13 | (8, 5), limma | 13 | 7 cyklů (minima 211, 227, 251, 259, 283, 287, 319), protože 13 dělí 13·S vždy |
| 3n+5 | (27, 17) | 5 077 565 = 5·1 015 513 | cykly přes 187 a 347 (nevynucené) |

Symetrická metoda, která tvrdí „pro k ≥ k₀ žádný bod P“, musí mít pro d = 5 práh k₀ > 27. To je dobrý test, jak práh závisí na |d|.

**Třídění nástrojů.** U každého oboru níže píšu, do které skupiny patří:
- **S** = symetrický, vidí jen |D| (nebo je invariantní vůči n ↦ −n),
- **Z** = vidí stranu přímky (znaménko D),
- **C** = certifikát pro konkrétní systém (znaménko vidí nutně).

---

## 2. Teorie hudebního ladění: cykly jsou pythagorejské intervaly

### 2.1 Co ta teorie říká [známé z literatury]

Pythagorejské ladění skládá čisté kvinty (poměr 3/2) a oktávy (poměr 2). Dvanáct kvint je skoro sedm oktáv. Rozdíl 3^12/2^19 ≈ 1,0136 je pythagorejské koma (23,46 centu). Dobrá ladění odpovídají sblíženým zlomkům log₂3 = [1; 1, 1, 2, 2, 3, 1, 5, 2, 23, …]: 12 tónů (koma 3^12/2^19), 53 tónů (Mercatorovo koma 3^53/2^84, 3,6 centu), 665 tónů (0,076 centu). Věta o třech mezerách (Steinhausova domněnka; Sós, Surányi, Świerczkowski 1957–59) říká, že u řetězce kvint vzniknou nejvýš tři různé velikosti kroků. Odtud stupnice s „momentem symetrie“ (pentatonika, diatonika). Ve slovech jsou to sturmovská a Christoffelova slova.
Zdroje: Wikipedie „Pythagorean comma“, J. Baez, *The Mathematics of Tuning Systems* (jen přehled, necetl jsem celé); P. Dunne, poznámky o temperamentech (souhrn ze hledání).

### 2.2 Slovník [přeformulování; spočítáno `a_pillai_intervaly.py`]

Bod (k, u) je interval „u kvint proti k oktávám“. Jeho velikost v centech je 1200·|k − u·log₂3|. Je-li 3^u > 2^k (interval „nad“), bod patří 3n−1. Je-li 2^k > 3^u, patří 3n+1. Mez pro nejmenší člen cyklu je n_min ≤ u/(3Λ) pro 3n+1 a n_min ≤ (u+|Λ|)/(3|Λ|) pro 3n−1, kde Λ = k·ln2 − u·ln3 (odvození v oddílu 13). Čím čistší interval, tím větší čísla v cyklu mohou být.

| (k,u) | interval | centy | strana | co tam je |
|---|---|---|---|---|
| (1,1) | čistá kvinta 3/2 | 701,96 | 3n−1 | cyklus {1}, vynucený (D = −1) |
| (2,1) | čistá kvarta 4/3 | 498,04 | 3n+1 | cyklus {1, 2}, vynucený (D = 1) |
| (3,2) | celý tón 9/8 | 203,91 | 3n−1 | cyklus {5, 7, 10}, vynucený (D = −1) |
| (5,3) | malá tercie 32/27 | 294,13 | 3n+1 | nic (u 3n+5 cykly 19 a 23) |
| (8,5) | limma 256/243 | 90,22 | 3n+1 | nic (u 3n+13 sedm cyklů) |
| (11,7) | apotome 2187/2048 | 113,69 | 3n−1 | **cyklus přes 17** |
| (19,12) | pythagorejské koma | 23,46 | 3n−1 | nic |
| (27,17) | 2^27/3^17 | 66,76 | 3n+1 | nic (u 3n+5 cykly 187, 347) |
| (65,41) | 2^65/3^41 | 19,84 | 3n+1 | nic |
| (84,53) | Mercatorovo koma | 3,62 | 3n−1 | nic |

Pro gymnazistu: pythagorejský půltón existuje ve dvou verzích. Limma (diatonický půltón) je „pod“ a patří 3n+1. Apotome (chromatický půltón) je „nad“ a patří 3n−1. Jejich podíl je právě pythagorejské koma. Mapa 3n−1 „měla štěstí“ u apotomy, mapa 3n+1 u limmy ne.

V literatuře jsem toto spojení v hudebním jazyce nenašel. Spojení cyklů se sblíženými zlomky log₂3 je ale dávno známé (Eliahou 1993, Simons–de Weger 2005). Proto **přeformulování**.

### 2.3 Vynucené cykly: Gersonides, Catalan, Pillai [dokázáno; známé z literatury]

Řekneme, že cyklus T_d je **vynucený**, když |D| dělí d. Pak |D| dělí d·S(w) pro každé slovo, takže každý primitivní náhrdelník v bodě (k, u) je cyklem. Žádná aritmetika slova tu nerozhoduje.

**Gersonidova věta** (Levi ben Gerson, *De numeris harmonicis*, 1342/43, na žádost hudebního teoretika Philippa de Vitry). Čísla tvaru 2^a·3^b („harmonická čísla“), která se liší o 1, jsou jen 1 a 2, 2 a 3, 3 a 4, 8 a 9. Důkaz je elementární: z dvojice sousedních čísel je jedno liché, tedy mocnina 3. Zbude 3^u = 2^k ± 1 a rozbor podle parity u. (Zdroj: souhrny MacTutor a Mathematics Magazine ze hledání, originál jsem nečetl. Ověřeno i výpočtem pro k ≤ 4000.)

**Důsledek** **[dokázáno]**. |D| = 1 nastává pro u ≥ 1 jen v bodech (1,1), (2,1), (3,2). Proto má 3n+1 právě jeden vynucený kladný cyklus ({1, 2}, kvarta) a 3n−1 právě dva ({1}, kvinta; {5, 7, 10}, celý tón). **Tady +1 a −1 vstupují přesně**: rovnice 2^k − 3^u = 1 má pro u ≥ 1 jedno řešení, rovnice 3^u − 2^k = 1 dvě. Tato část asymetrie je tedy úplně vysvětlená klasickou teorií čísel. Zbylá asymetrie je jen cyklus přes 17.

**Pillaiova rovnice.** Stroeker a Tijdeman (1982) dokázali, že 3^x − 2^y = c má pro |c| > 13 nejvýš jedno řešení v kladných celých x, y. Bennett (2001) dokázal nejvýš dvě řešení pro obecné a^x − b^y = c. Mezi jeho výjimkami jsou trojice (3,2,1), (2,3,5), (2,3,13). (Zdroj: Bennett, „On some exponential equations of S. S. Pillai“, Canad. J. Math. 2001, citace v jeho PDF; četl jsem jen úvod přes souhrn.) Výpočet `a_pillai_intervaly.py` to potvrzuje: dvě řešení mají jen c = −1, 5, 13 (a c = 1, 7, pokud povolíme u = 0).

**Slovník** **[spočítáno]**: tyto tři výjimky jsou přesně mapy, které mají vynucené cykly ve dvou různých bodech s u ≥ 1:
- d = −1: (1,1) a (3,2) → cykly {1} a {5, 7, 10},
- d = 5: (3,1) a (5,3) → cykly přes 1, 19 a 23 (plus 5 z bodu (2,1)),
- d = 13: (4,1) a (8,5) → cyklus přes 1 a sedm cyklů u limmy (plus 13 z bodu (2,1)).

**Catalan a Mihăilescu.** Catalanova domněnka (x^p − y^q = 1 má jen 3² − 2³ = 1) je dokázaná (Mihăilescu 2004). Pro mocniny 2 a 3 ale stačí Gersonides. Metoda Mihăilescu (kruhová pole Q(ζ_p), cyklotomické jednotky, Stickelbergerova věta, Thaineova věta, „dvojité Wieferichovy páry“) stojí na rozkladu x^p − y^p = Π(x − ζ^j y) a na tom, že činitele jsou skoro p-té mocniny. V naší podmínce nic takového není. D = 3^u − 2^k se sice rozkládá v Kummerově poli Q(ζ_u, β), β^u = 2^k, jako Π(3 − ζ^j β). Modulo 3 − β je ale S(w) ≡ Σ β^(u−1−i)·2^(a_i), tedy zase součet s u členy, žádná mocnina. Páku Stickelbergerovy věty jsem nenašel. (Mihăilescu, Crelle 572, 2004; Bilu, Séminaire Bourbaki 909 — z paměti a souhrnů, plný text jsem nečetl.) **Skupina: S** (mimo |D| = 1). **Skóre metody: 0.**

### 2.4 Kalibrace náhodného modelu [spočítáno `b_kalibrace.py`, `d_chvost.py`; model je hypotéza]

**Model.** Pro bod (k, u) se správným znaménkem nechť g = NSD(|D|, |d|) a M = |D|/g. Pro M = 1 jsou všechny primitivní náhrdelníky cykly (vynucené, přesně). Pro M > 1 předpokládám, že S(w) je modulo M „náhodné“. Očekávaný počet cyklů je pak (počet primitivních náhrdelníků, jejichž všechny rotace mají S ≥ M)/M. (Podmínka S ≥ M je nutná: dělí-li M číslo S > 0, je S ≥ M.) Pro k ≤ 20 náhrdelníky počítám přesně, pro 20 < k ≤ 40 jen v pásu u přímky. Zbytek mimo pás hlásím jako horní odhad.

**Skutečnost.** Pro každé d najdu všechny kladné cykly s k ≤ 40 hrubou silou přes lichá n ≤ B(d, 40). B je dokázaná mez pro nejmenší člen (oddíl 13). Nejmenší člen cyklu je vždy lichý.

**Kontrola kódu.** Počty vynucených cyklů z modelu a z hrubé síly se shodují u všech 66 hodnot d (|d| ≤ 97, NSD(d, 6) = 1).

**Kalibrace na prvočíslech** (odečteny přeškálované cykly map ±1, aby se nic nepočítalo dvakrát):

| znaménko | počet d | model E | nalezeno |
|---|---|---|---|
| d = +p, 5 ≤ p ≤ 97 | 23 | 43,3 (+ nejvýš 10,4 mimo pás) | 40 |
| d = −p, 5 ≤ p ≤ 97 | 23 | 16,2 | 13 |

Model mírně přeceňuje (poměr asi 0,75 až 0,9), ale řádově sedí.

**Mapy ±1, k ≤ 40:**

| mapa | vynucené (model / skutečnost) | náhodné: E | nalezeno | největší příspěvky k E |
|---|---|---|---|---|
| 3n+1 | 1 / 1 | 1,62 (+ nejvýš 0,64) | 0 | limma (8,5): 0,54; malá tercie (5,3): 0,40; (7,4): 0,11 |
| 3n−1 | 2 / 2 | 1,15 | 1 (cyklus 17) | koma (19,12): 0,37; apotome (11,7): 0,22; diton (6,4): 0,12 |

Pro delší cykly (41 ≤ k ≤ 3000) dává model jen asi 0,07 pro každou mapu. Největší příspěvky jsou (46,29) a (65,41) pro 3n+1 a Mercatorovo koma (84,53) pro 3n−1 (`d_chvost_vystup.txt`).

**Co to znamená.** Pravděpodobnost „nula náhodných cyklů“ při E ≈ 1,6 až 2,3 je e^(−E) ≈ 0,1 až 0,2. Po korekci na kalibraci (×0,75 až 0,9) je to asi 0,12 až 0,3. Pro 3n−1 je „jeden cyklus při E ≈ 1“ úplně běžný. **V datech do k = 40 není žádná stopa skryté struktury, která by odlišovala znaménko.** Kdo v malých datech najde „vzor“ typu „3n+1 nemá cyklus u limmy“, vidí šum. Tohle je heuristika (model není věta), ale je zkalibrovaná na 46 jiných mapách.

**Filtr.** Hudební slovník a kalibrace jsou **Z** (strana přímky je vidět), ale jen jako účetnictví. Nic nevylučují. Rozdíl ±1 tu vstupuje přes Gersonida (vynucené cykly) a přes „štěstí“ (cyklus 17). Bod (c) zadání: ano, jde o známou cestu přes malá čísla a aproximace log₂3. **Skóre: 1.**

---

## 3. Mahlerův problém, Z-čísla a soustava o základu 3/2

### 3.1 Co se ví [známé z literatury]

- **Mahler (1968)**, J. Austral. Math. Soc. 8, 313–321. Z-číslo je kladné ξ, pro které {ξ·(3/2)^n} < 1/2 pro všechna n. Domněnka: Z-čísla neexistují. Otevřené. Mahler: v každém intervalu [g, g+1) je nejvýš jedno. (Wikipedie „Mahler's 3/2 problem“ — četl jsem celou stránku.)
- **Celočíselná podoba** (Mahler 1968; zmíněno v Yolcu–Aaronson–Heule 2021 a v arXiv 2611.20344, jen úryvky ze hledání). Z-číslo v [g, g+1) existuje, právě když posloupnost g₀ = g, g_(n+1) = ⌈3g_n/2⌉ nikdy nepadne do třídy 3 mod 4. Mapa ⌈3g/2⌉ je „3n+1 na lichých, 3n na sudých, děleno 2“. Je to sourozenec Collatze. Nutnost jsem si odvodil a ověřil (oddíl 3.2).
- **Flatto (1992)**, „Z-numbers and β-transformations“, Contemp. Math. 135: počet Z-čísel do x je O(x^0,59) (exponent log₂(3/2)), metodou symbolické dynamiky. (Jen citace přes MathWorld, nečteno.)
- **Flatto–Lagarias–Pollington (1995)**, Acta Arith. 70: pro p/q > 1 v základním tvaru nemohou zlomkové části ζ(p/q)^n ležet v intervalu kratším než 1/p (Ω(p/q) ≥ 1/p). Pozor: Encyclopedia of Mathematics píše 1/q, Wikipedie 1/p. Mahlerova domněnka by potřebovala 1/2 = 1/q. Podle mé paměti je správně 1/p a domněnka tím vyřešená není. (Abstrakt FLP jsem nečetl.)
- **Akiyama–Frougny–Sakarovitch (2008)**, Israel J. Math. 168: soustava o racionálním základu p/q. Každé n ≥ 0 má jediný zápis n = Σ (a_i/2)(3/2)^i s ciframi 0, 1, 2. Jazyk zápisů je uzavřený na prefixy a není bezkontextový. (PDF mi server odmítl, znám jen souhrny.) Akiyama–Marsault–Sakarovitch (DMTCS 2018, abstrakt): strom zápisů, všechny podstromy různé.
- **Eliahou–Verger-Gaugry (2025)**, arXiv 2504.13716, C. R. Math. Plný text jsem četl přes nástroj, který ho shrnul. Důsledek 3.2: pro liché n je ⟨T(n)⟩ = ⟨n⟩1. **Lichý Collatzův krok je v základu 3/2 jen připsání cifry 1.** Sudý krok (n ↦ n/2) je naopak těžký. Jejich otázka 4.4: jak z ⟨n⟩ určit ⟨n/2⟩? Je to zrcadlo dvojkové soustavy, kde je snadný sudý krok.

### 3.2 Moje kontroly [spočítáno `c_mahler_baze32.py`]

1. **Zrcadlo.** Pro M(g) = ⌈3g/2⌉ platí M(−1−g) = −1−M(g) (ověřeno pro |g| < 10^5, důkaz je rozbor parity). Zrcadlo g ↦ −1−g převádí zakázanou třídu 3 mod 4 na 0 mod 4. „Horní“ Mahlerův problém (zlomkové části v (1/2, 1)) je tedy přesné zrcadlo dolního. Je to stejný vztah jako mezi 3n+1 a 3n−1 (n ↦ −n). Počty g ≤ 200 000, která vydrží n kroků, jsou na obou stranách skoro stejné: po 20 krocích 2271 proti 2180, po 40 krocích 30 proti 46.
2. **Základ 3/2 a znaménko.** Ověřil jsem ⟨T₊₁(n)⟩ = ⟨n⟩1 a navíc ⟨T₋₁(n)⟩ = ⟨n−1⟩2 pro lichá n < 10^5. Mapa 3n−1 je tedy v základu 3/2 skoro stejně jednoduchá. S ciframi {−1, 0, 1} by byla přesně symetrická (připiš −1). Hezký tvar pro +1 je jen důsledkem volby cifer {0, 1, 2}, tj. kladnosti.
3. Mahlerova nutná podmínka (g_n ≠ 3 mod 4) platí na všech prefixech Z-čísel pro g < 400, které jsem přesně (zlomky) sestrojil.

### 3.3 Verdikt

Jak by se to použilo: Mahlerův problém je problém „růstu s omezením“, tedy obdoba divergence (bonus (d), 5n+1). Flattova metoda počítá, kolik startů vydrží, podobně jako hustotní věty (Krasikov–Lagarias). Jednu dráhu nevyloučí. Pro cykly nedává nic, mapa ⌈3g/2⌉ je rostoucí a cykly nemá. **Kde vstupuje +1:** nikde, kromě volby cifer. **Skupina: S. Skóre: 1** (pěkný jazyk, spojení s Collatzem už publikovali Eliahou a Verger-Gaugry).

---

## 4. Furstenbergova rigidita ×2, ×3 a její kvantitativní verze

**Co říká [známé z literatury, z paměti a abstraktů].** Furstenberg (1967): uzavřená podmnožina kružnice R/Z invariantní vůči x ↦ 2x i x ↦ 3x je konečná, nebo celá kružnice. Pro iracionální x je {2^a 3^b x} husté. Rudolph (1990), Johnson, Host (1995): ergodická míra invariantní vůči oběma s kladnou entropií je Lebesgueova. Bez entropie je to otevřené. Bourgain–Lindenstrauss–Michel–Venkatesh (ETDS 29, 2009, „Some effective results for ×a×b“; četl jsem jen souhrn): efektivní verze s rychlostmi typu (log log log)^(−c). Gayfulin–Moshchevitin (Moscow J. Comb. Number Theory 2023, abstrakt): pro iracionální α a reálné β je ‖qα − β‖ < C·(log log log q)^(−1/8+ε) pro nekonečně mnoho q = a^u b^v.

**Jak by se to použilo.** Podmínka cyklu |D| dělí S(w) říká: součet u bodů ×2,×3-dráhy bodu 1/|D| je celé číslo, Σ_i {3^(u−1−i)·2^(a_i)/|D|} ∈ Z. Rozložení bodů dráhy kontroluje právě BLMV.

**Proč to nejde.** (i) Všechno je invariantní vůči x ↦ −x a vidí jen |D|. Skupina S. (ii) Rychlosti (log log log)^(−c) jsou o desítky řádů slabší, než je potřeba. (iii) I dokonalé rovnoměrné rozložení by dalo jen „očekávaný počet slov ≈ C(k,u)/|D|“. K vyloučení cyklu by chyba musela být menší než 1. Součet C(k,u) náhodných jednotkových vektorů má ale velikost asi √C(k,u). Je to známá „bariéra počítání“. (iv) Hledání Collatz + Furstenberg našlo jen heuristické texty (MDPI 2022, nečetl jsem). **Kde vstupuje +1:** nikde. **Skóre: 0.**

---

## 5. S-jednotkové rovnice, věta o podprostoru, Corvaja–Zannier, Levinovy NSD

**Co říká.** Evertse–Schlickewei–Schmidt (Annals 2002): rovnice x₁ + … + x_m = 1 v grupě hodnosti r má nejvýš exp((6m)^(3m)·(r+1)) nedegenerovaných řešení. Schmidtova a Schlickeweiova p-adická věta o podprostoru (neefektivní). **Corvaja–Zannier** (Invent. Math. 149, 2002, „Finiteness of integral values for the ratio of two linear recurrences“): když F(m)/G(m) je celé pro nekonečně mnoho m (F, G lineární rekurence), pak za mírných předpokladů existuje polynom P, že P·F/G i G/P jsou rekurence. Množina takových m má nulovou hustotu (Sanna, J. Number Theory 2017: kvantitativně ≪ x·(log log x/log x)^h). (Znám jen abstrakty.) **Levin** (Invent. Math. 2019, abstrakt a souhrn): pro nesoudělné polynomy f, g je log NSD(f(u), g(u)) ≤ ε·h(u) pro všechny S-jednotkové body u mimo konečně mnoho posunutých podgrup. Zobecňuje Bugeaud–Corvaja–Zannier (NSD(a^n − 1, b^n − 1) < e^(εn), 2003).

**Jak by se to použilo.** Podmínka cyklu je *obří* NSD: NSD(D, S(w)) = |D|, kde D = x − y v bodě (2^k, 3^u) a S(w) je polynom v S-jednotkách 2^(délky bloků), 3^(délky bloků). Pro slova s pevným počtem bloků (m-cykly) je to přesně Levinova situace. Dává neefektivní konečnost mimo výjimečné podvarietě. Pro jednoparametrické rodiny w_m = x₀·y₁^m·x₁·…·y_r^m·x_r jsou S a D lineární rekurence v m a Corvaja–Zannier dává: celočíselnost jen pro řídkou množinu m, ledaže nastane výjimečný případ. Výjimečný případ zahrnuje mocniny slova cyklu, např. (110)^m u 3n−1, kde S/D = 5 pořád. To je správně, filtr nic neporušuje.

**Proč to nestačí.** (i) Skupina S: vidí NSD(|D|, S), ne znaménko. (ii) Je to neefektivní. (iii) Pro m-cykly už existuje efektivní cesta přes Bakera a LLL (Simons–de Weger 2005, Hercher 2023). (iv) Projekt větu o podprostoru už používá (T0012, Věta D) a Věta A pokrývá slova z mocnin efektivně. (v) Pro obecné slovo roste počet proměnných s délkou a odhady typu exp((6m)^(3m)) jsou k ničemu. **Kde vstupuje +1:** jen přes konečný výpočet na konci (bod (c)). **Skóre: 1.** Jediná užitečná věc pro projekt: Levinova věta je čistý formální rámec pro bod 2 ze SUMMARY („globální celočíselnost D | S“). Novou sílu ale nedodá.

---

## 6. Hypotéza abc a Pillaiova rovnice

**Co říká.** abc: pro a + b = c nesoudělná je c < K_ε·rad(abc)^(1+ε). Pro 3^u + D = 2^k je rad ≤ 6|D|, takže abc dává |D| ≥ 2^(k(1−ε)) pro velká k, a tedy Λ ≥ 2^(−εk) **[dokázáno za abc, jednoduchý výpočet]**. Pillai, Stroeker–Tijdeman, Bennett viz 2.3. Rozier („Are the Collatz and abc conjectures related?“, Exp. Math. 2025, arXiv 2306.15284; jen abstrakt): za abc zlepšuje dolní mez startů pro konečné úseky, kde jsou všechny členy kromě jednoho liché.

**Jak by se to použilo.** Z Λ ≥ 2^(−εk) plyne n_min ≤ u·2^(εk)/3. S ověřením n_min > 2^71 to dá k > 71/ε. Nic víc.

**Filtr.** abc vidí jen |D|, skupina S. Pro 3n−1 dává totéž. Pillaiovy výsledky jsou citlivé na znaménko jen pro malá c, tedy jen pro vynucené cykly (2.3). **Kde vstupuje +1:** u malých c (Gersonides) a ve výpočtu malých čísel. **Skóre: 1.**

---

## 7. Sturmova slova, věta o třech mezerách, kvazikrystaly

**Co říká.** Sturmova slova jsou jednorozměrné „cut-and-project“ množiny (kvazikrystaly). Christoffelova slova jsou jejich konečné kousky. Meyerova věta (1972, z paměti): pokud Meyerova množina Λ ⊂ R splňuje θΛ ⊂ Λ pro θ > 1, je θ Pisotovo nebo Salemovo číslo.

**Jak by se to použilo.** Cyklus s „nejrovnoměrněji“ rozloženými lichými kroky má Christoffelovo slovo. Seřazení jeho členů podle velikosti se řídí větou o třech mezerách pro α = log₂3.

**Proč to nejde.** Christoffelova slova už vyloučil Knight (2026, preprint 2023) a sturmovská slova jsou v tabulce PR 65. Pro obecná slova tvar nic neříká (fakt 3 zadání: každé slovo je cyklem nějakého 3x+d). Meyerova věta navíc říká, že 3/2 (není algebraické celé číslo) nemůže být škálovacím faktorem žádného kvazikrystalu. Multiplikativní soběpodobnost Collatze tedy model kvazikrystalu nemá. **Kde vstupuje +1:** nikde. **Skupina S. Skóre: 0** (kvazikrystaly), **1** (Sturm a tři mezery, vytěženo).

---

## 8. Důkazy ukončení programů

**Co říká [známé z literatury, z paměti a abstraktů].** Size-change termination (Lee–Jones–Ben-Amram, POPL 2001): program ukončí, když každá nekonečná cesta grafů změn velikosti obsahuje nekonečný sestup. Pro tyto grafy je to rozhodnutelné. Ben-Amram (2010) to rozšířil o celá čísla přes „monotonicity constraints“. Transition invariants (Podelski–Rybalchenko, LICS 2004): relace je dobře založená, když je její tranzitivní uzávěr obsažen v konečném sjednocení dobře založených relací (Ramseyova věta). Ukončení celočíselných smyček s větvením je obecně nerozhodnutelné (Ben-Amram–Genaim–Masud, TOPLAS 2012). **Problém kladnosti** (Ouaknine–Worrell, SODA 2014, abstrakt): rozhodnout, zda lineární rekurence zůstane kladná. Pro řád ≤ 5 rozhodnutelné (Bakerova věta). Pro řád 6 by to vyžadovalo průlom v diofantické aproximaci transcendentních čísel.

**Jak by se to použilo.** (i) SCT a lineární ranking funkce: abstrakce Collatze ztratí konstantu +1. Pak stejná abstrakce popisuje 3n−1, které má cykly. Abstrakce tedy nutně selže, skupina S. (ii) Transition invariants: konečně mnoho dobře založených relací, které pokrývají všechny dvojice (n, T^j(n)). Existují, právě když domněnka platí. Bez nového nápadu je to jen přeformulování. (iii) Certifikáty pro konkrétní systém (maticové interpretace, SAT) jsou skupina C. Ty už pokrylo kolo 1 (`prepis/`). (iv) Problém kladnosti je zajímavá **analogie**: i tam visí rozhodnutí „znaménka“ na diofantické aproximaci logaritmů. U Collatze je znaménko D znaménko k·ln2 − u·ln3. Přenos metody jsem nenašel.

**Kde vstupuje +1:** u SCT nikde (proto selže), u certifikátů nutně (kolo 1). **Skóre: 0** (SCT, transition invariants), **1** (analogie s problémem kladnosti).

---

## 9. Mřížky a geometrie čísel (Minkowski, LLL)

**Co říká.** Minkowskiho věta: konvexní symetrické těleso objemu > 2^n·det(L) obsahuje nenulový bod mřížky L. LLL najde krátké vektory v polynomiálním čase.

**Jak se to už používá.** De Wegerova redukce Bakerových mezí přes LLL je jádrem výsledků Simons–de Weger (Acta Arith. 2005) a Hercher (2023) o m-cyklech. To je známá cesta, bod (c).

**Proč víc nedá.** Podmínka |D| | S(w) je jedna kongruence. Mřížka {x ∈ Z^u : Σ x_i c_i ≡ 0 (mod |D|)} má determinant |D|. Minkowski zaručuje **existenci** krátkých vektorů. My ale potřebujeme **neexistenci** jednoho konkrétního 0-1 vzoru. To geometrie čísel neumí. Vidí jen |D|, skupina S. **Skóre: 1** (jen jako nástroj v Bakerově cestě).

---

## 10. Tropická geometrie

**Co říká.** Tropizace nahradí (+, ·) za (max, +) a sleduje valuace členů. Newtonovy mnohoúhelníky čtou p-adické valuace.

**Jak by se to použilo.** S(w) = P_w(2, 3), kde P_w(x, y) = Σ y^(u−1−i)·x^(a_i). Pro prvočíslo p | D, p ≠ 2, 3, mají všechny členy p-adickou valuaci 0. Tropizace proto nevidí, kdy se součet zkrátí modulo p. „Arktické“ (max-plus) maticové interpretace jsou tropické a pokrývá je kolo 1 včetně bariéry (Nashida 2026, nerecenzováno). **Kde vstupuje +1:** nikde. **Skóre: 0.**

---

## 11. Další neobvyklá spojení, která jsem zkusil

**Aditivní kombinatorika** (Bourgain–Glibichuk–Konyagin 2006; Bourgain 2005, citace přes Kowalského přehled). Pro prvočíslo p | D je S ≡ 0 (mod p) totéž co Σ_i 2^(a_i)·3^(−i) ≡ 0 v F_p, tedy součet prvků malé multiplikativní podgrupy. Odhady exponenciálních součtů dají rovnoměrné rozložení. Narazí ale na stejnou bariéru jako v oddílu 4 (chyba by musela být < 1). Skupina S. **Skóre 0.**

**Cobhamovy věty a logika.** Cobham (1969): množina rozpoznatelná automatem v základu 2 i 3 je od jistého místa periodická. Stejnou „nezávislost 2 a 3“ vyjadřují Furstenberg (dynamika), Adamczewski–Bell (2017) a Schäfke–Singer (2019) (Mahlerovy funkce) a Hieronymi–Schulz (SIAM J. Comput. 2024, „A strong version of Cobham's theorem“, abstrakt). Teorie FO(N, +, 2^N, 3^N) je nerozhodnutelná (Bès, citováno u Hieronymiho–Schulze, jen souhrn). Shallit–Wilson: množiny čísel s pevným počtem kroků jsou 2-automatické. Proč to nejde: Cobhamovy věty mluví o nekonečných objektech. Cyklus je konečný. Divergentní dráha není automatická v žádném základu, o kterém bychom věděli. Nezávislost 2 a 3 je pro d = ±1 stejná. Skupina S. **Skóre 0.**

**Aritmetické kódy (AN-kódy).** Pro p | D a 3 ≡ 2^t (mod p) je S ≡ 0 (mod p) totéž co „násobek p s nejvýš u dvojkovými ciframi“ (minimální aritmetická váha cyklického AN-kódu). Minimální váha násobků obecného prvočísla je ale podle prostého počítání malá (řádově log p; heuristika, nedokazoval jsem), takže překážka nevzniká. Navíc vidí jen |D|. **Skóre 0.**

**Pythagorejská koma jako „váhy“ heuristiky.** Viz 2.4: očekávaný počet cyklů je soustředěný u kom. Je to nejpřesnější „hudební“ tvrzení, které mám. Skupina Z, skóre 1.

---

## 12. Co z toho plyne pro tým

1. **Neinvestovat** do Furstenberga, Mahlera, kvazikrystalů, tropické geometrie ani aditivní kombinatoriky jako cesty k cyklům. Všechny jsou symetrické a navíc slabé (oddíly 3, 4, 7, 10, 11).
2. **Každou symetrickou metodu prověřit třemi body** z oddílu 1: (11,7) pro d = −1, (8,5) pro d = 13, (27,17) pro d = 5. Najít řádek, který v nich selže. Stojí to minuty a odhalí chybu dřív než Lean.
3. **Nehledat vzory v malých datech**, které by odlišovaly 3n+1 od 3n−1. Kalibrace (2.4) ukazuje, že rozdíl do k = 40 je slučitelný s náhodou.
4. Pokud bude projekt pokračovat v „globální celočíselnosti“ (SUMMARY, bod 5.2), je Levinova věta o NSD v S-jednotkových bodech (Invent. Math. 2019) nejčistší formální jazyk. Dá jen neefektivní výsledky.
5. Pro výklad (gymnázium, popularizace) je hudební slovník (2.2, 2.3) dobrý: limma proti apotomě, Gersonides 1343.

---

## 13. Odvození mezí použitých ve skriptech [dokázáno]

Nechť cyklus T_d má k kroků, u lichých členů n₁, …, n_u a všechny členy jsou kladné. Součin poměrů T(x)/x přes jeden oběh je 1. Sudý krok dá 1/2, lichý (3 + d/n_i)/2. Tedy Π_i (3 + d/n_i) = 2^k, neboli Σ_i ln(1 + d/(3n_i)) = Λ, kde Λ = k·ln2 − u·ln3.

- d > 0: ln(1+x) ≤ x, takže Λ ≤ u·d/(3·n_min) a **n_min ≤ u·d/(3Λ)**.
- d < 0: −ln(1−x) ≤ x/(1−x). Pro x = |d|/(3·n_min) (největší člen součtu) je |Λ| ≤ u·x/(1−x), tedy x ≥ |Λ|/(u+|Λ|) a **n_min ≤ |d|·(u+|Λ|)/(3|Λ|)**.

Nejmenší člen cyklu je lichý: kdyby byl sudý, T(m) = m/2 < m. Skript `b_kalibrace.py` bere B(d, K) jako maximum těchto mezí přes všechna (k, u) s k ≤ K a správným znaménkem Λ. Pak prochází všechna lichá n ≤ B. Λ se počítá v plovoucí čárce. Pro k ≤ 40 je |Λ| ≥ 0,0135 (minimum v bodě (19,12)), takže relativní chyba 10^(−15) nehraje roli (a k mezi se přičítá 2).

---

## 14. Tabulka nápadů

| nápad / metoda | kde vstupuje +1 | filtr (3n−1) | stav | skóre |
|---|---|---|---|---|
| Lokalizace znaménka + kalibrační body (11,7), (8,5), (27,17) | jen strana přímky (sign D) | upřesňuje filtr; symetrické metody povolené, pokud selžou v (11,7) | dokázáno (přeformulování známého) | 1 |
| Hudební slovník: (k,u) = pythagorejský interval | interval nad / pod (apotome proti limmě) | projde jen jako účetnictví, nic nevylučuje | přeformulování | 1 |
| Gersonides/Catalan/Pillai: vynucené cykly | přesně: 2^k − 3^u = 1 má 1 řešení, 3^u − 2^k = 1 dvě | projde (vysvětluje jen vynucené cykly) | dokázáno (klasické) | 1 |
| Kalibrace náhodného modelu na 46 mapách 3n±p | „štěstí“ (cyklus 17) | rozdíl ±1 do k = 40 je slučitelný s náhodou | spočítáno + hypotéza (model) | 1 |
| Mahler, Z-čísla, ⌈3g/2⌉ mod 4 | nikde (zrcadlo g ↦ −1−g) | neprojde | známé + spočítáno | 1 |
| Základ 3/2 (AFS; Eliahou–Verger-Gaugry 2025) | jen volba cifer {0,1,2} | neprojde (T₋₁(n) = ⟨n−1⟩2) | známé + spočítáno | 1 |
| Furstenberg ×2×3, Rudolph, BLMV | nikde (x ↦ −x) | neprojde; navíc bariéra počítání | známé | 0 |
| S-jednotky, podprostor, Corvaja–Zannier, Levin (NSD) | jen konečný výpočet | projde slabě (jen konečnost, neefektivní) | známé; projekt už používá | 1 |
| abc a Pillai | malá c a malá čísla | abc neprojde (vidí jen abs. hodnotu D) | známé (abc podmíněně) | 1 |
| Mihăilescu (kruhová pole, Stickelberger) | nepoužitelné (chybí struktura mocnin) | — | analýza, bez přenosu | 0 |
| Sturm, tři mezery | nikde | neprojde; Christoffel vyloučen (Knight) | známé | 1 |
| Kvazikrystaly, Meyerova věta | nikde (3/2 není Pisot) | neprojde | známé | 0 |
| SCT, ranking, transition invariants | abstrakce +1 ztratí | neprojde | známé | 0 |
| Problém kladnosti LRS (Ouaknine–Worrell) | analogie: znaménko = diofantická aproximace | — | analogie | 1 |
| Minkowski, LLL | jen v Bakerově cestě | bod (c), známá cesta | známé | 1 |
| Tropická geometrie | nikde | neprojde | známé (kolo 1) | 0 |
| Aditivní kombinatorika (BGK) | nikde | neprojde; bariéra √C | známé | 0 |
| Cobham, Mahlerovy funkce, FO(N,+,2^N,3^N) | nikde | neprojde (cykly jsou konečné) | známé | 0 |
| AN-kódy (minimální aritmetická váha) | nikde | neprojde | vlastní analýza | 0 |

---

## 15. Soubory

- `README.md` (tato zpráva)
- `a_pillai_intervaly.py`, výstup `a_pillai_intervaly_vystup.txt`: body u přímky jako intervaly, Pillaiova rovnice pro |c| ≤ 10^4 a k ≤ 4000, vynucené cykly, Gersonides
- `b_kalibrace.py`, výstup `b_kalibrace_vystup.txt`: všechny kladné cykly 3n+d s k ≤ 40 pro |d| ≤ 97 a srovnání s náhodným modelem (běží asi 2 s; spuštění `python3 b_kalibrace.py 97 40 20`)
- `c_mahler_baze32.py`, výstup `c_mahler_baze32_vystup.txt`: Mahlerovo zrcadlo, základ 3/2, prefixy Z-čísel
- `d_chvost.py`, výstup `d_chvost_vystup.txt`: model pro 41 ≤ k ≤ 3000 (mapy ±1)

## 16. Zdroje (co jsem četl)

Plný text (přes nástroj, který stránku shrnul): Eliahou, Verger-Gaugry, *The number system in rational base 3/2 and the 3x+1 problem*, arXiv 2504.13716 (HTML); Wikipedie „Mahler's 3/2 problem“.

Jen abstrakt nebo souhrn: Akiyama–Frougny–Sakarovitch, Israel J. Math. 168 (2008); Akiyama–Marsault–Sakarovitch, arXiv 1706.08266 (DMTCS 2018); Kumar, arXiv 2411.03468 (Z-čísla v Z⁺, verze 2 stažena); Encyclopedia of Mathematics „Z-number“; MathWorld „Z-Number“ (Flatto 1992); Bourgain–Lindenstrauss–Michel–Venkatesh, ETDS 29 (2009); Gayfulin–Moshchevitin, Moscow J. Comb. Number Theory 12 (2023); Corvaja–Zannier, Invent. Math. 149 (2002) (přes Sannu, arXiv 1703.10047); Levin, Invent. Math. 2019 (arXiv 1907.09324 a souhrn Wang–Yasufuku); Bennett, Canad. J. Math. 2001 a jeho PDF „B-Pillai“; Rozier, arXiv 2306.15284 (Exp. Math. 2025); Kaneda, arXiv 1010.6206; Ouaknine–Worrell, arXiv 1307.2779; Hieronymi–Schulz, arXiv 2110.11858; arXiv 2611.20344 (úryvek o Mahlerovi); Gersonides (MacTutor, Mathematics Magazine, souhrny); Ben-Amram, arXiv 1005.0253 a 0903.4382 (SCT).

Z paměti, nečteno v této práci: Mahler 1968; Flatto–Lagarias–Pollington 1995; Furstenberg 1967; Rudolph 1990; Host 1995; Evertse–Schlickewei–Schmidt 2002; Bugeaud–Corvaja–Zannier 2003; Stroeker–Tijdeman 1982; Mihăilescu 2004; Bilu (Bourbaki); Meyer 1972; Sós a Świerczkowski (tři mezery); Lee–Jones–Ben-Amram 2001; Podelski–Rybalchenko 2004; Ben-Amram–Genaim–Masud 2012; Cobham 1969; Adamczewski–Bell 2017; Schäfke–Singer 2019; Bourgain–Glibichuk–Konyagin 2006; Simons–de Weger 2005; Hercher 2023; Knight 2026.
