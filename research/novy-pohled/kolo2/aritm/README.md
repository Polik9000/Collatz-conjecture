# Kolo 2, směr 2: znaménko 2^k − 3^u a dělitelnost

Úkol: vymyslet vlastní nápady na pomezí aritmetiky a geometrie, které využijí **znaménko** čísla D = 2^k − 3^u spolu s dělitelností. Bez literatury, vlastní hlavou a počítáním.

**Verdikt hned na začátku.** Nový pohled, který by vedl k důkazu, jsem nenašel. Žádný nápad nemá skóre 2 nebo 3. Výsledkem je hlavně několik přesných „negativních“ zjištění. Říkají, kde znaménko do úlohy vstupuje, a že v dělitelnosti samotné žádný rozdíl mezi stranami vidět není:

1. Dělitelnost |D| | S(w) se na obou stranách přímky chová statisticky stejně. Ověřil jsem to přesně na souboru zhruba 1 000 map 3x+d. U přímky sedí heuristika na obou stranách s přesností pár procent.
2. Znaménko vstupuje jen přes **velikost**: kladný racionální cyklus 3n+1 potřebuje u ≥ k/2, kdežto u 3n−1 je každý racionální cyklus automaticky ≥ 1. Tento rozdíl ale působí jen daleko od přímky, kde cykly stejně nehrozí.
3. Součinová rovnost cyklu (právě v ní je znaménko „zakódované“) spolu s globální vyrovnaností prvočísel cykly nevyloučí. Pro 3n+1 má netriviální řešení, například {19, 25, 29, 55, 83}.
4. Malé cykly 3n−1 vysvětluje Gersonidova věta (dva „vynucené“ cykly na každé straně, tedy symetricky) a jedna náhoda: cyklus (11, 7) s heuristickou pravděpodobností asi 0,19.

---

## 0. Značení

* Slovo w délky k z nul a jedniček, u = počet jedniček (1 = lichý krok T(n) = (3n+d)/2, 0 = sudý krok n/2). Jedničky leží na pozicích a_0 < a_1 < … < a_{u−1}.
* S(w) = Σ_i 3^{u−1−i}·2^{a_i}, D = 2^k − 3^u.
* Racionální periodický bod se slovem w je n_w = d·S(w)/D. Celočíselný cyklus 3x+d existuje, právě když je n_w celé číslo.
* **Strana D > 0** („pod přímkou“, 2^k > 3^u): kladné cykly 3n+1. **Strana D < 0**: kladné cykly 3n−1 (= záporné cykly 3n+1).
* P(k, u) = počet primitivních náhrdelníků (slov až na rotaci, která nejsou mocninou kratšího slova). Je to počet možných cyklů tvaru (k, u).

Všechny výpočty jsou v přesné celočíselné aritmetice (Python int, numpy int64 tam, kde nehrozí přetečení, a `fractions`). Rychlé počítání slov s m | S(w) dělám metodou „setkání uprostřed“: w = L·R a S(w) = 3^{u_R}·S(L) + 2^{|L|}·S(R). Funkce jsou v `spolecne.py` a testují se proti hrubé síle (`python3 spolecne.py`).

---

## 1. Kolik slov splňuje dělitelnost (úkol 1)

### 1.1 Přesné počty

Pro **všechna** (k, u) s k ≤ 36 jsem spočítal přesný počet slov N_0 s |D| | S(w) (`a1_pocty.py`, výstup `a1_vystup.txt`). Výsledek přesně souhlasí s tím, co dávají známé cykly: na straně D > 0 jen slova (10)^m, na straně D < 0 jen mocniny slov 1, 110 a 11110111000. Nesouhlas: 0 případů. [spočítáno; je to známé, tady jen nezávislá kontrola]

### 1.2 Heuristika ze zadání je špatně kalibrovaná, a to nesymetricky

Heuristika H1 = C(k−1, u−1)/|D| dává pro k ≤ 36 součet **23,3** na straně D > 0 a **10,3** na straně D < 0. Na straně D > 0 navíc součet **diverguje** jako harmonická řada (příspěvek jednoho k je zhruba 1/k). Kdyby platila, mělo by 3n+1 nekonečně mnoho kladných cyklů.

Důvod je jednoduchý. Heuristika nebere v úvahu, že prvky cyklu musí být ≥ 1. Tady znaménko opravdu vstupuje:

**Věta A** [dokázáno, typem známé]:
(a) Má-li slovo w kladný racionální cyklus 3n+1 se všemi prvky ≥ 1, pak u ≥ k/2. Rovnost u = k/2 nastane jen pro cyklus {1, 2} (opakovaný).
(b) Na straně D < 0 má každé slovo racionální cyklus 3n−1, jehož všechny prvky jsou ≥ 1.

*Důkaz.* (a) Pro každý racionální cyklus platí přesně Π_{lichá n_j} (1 + d/(3n_j)) = 2^k/3^u. Je-li d = +1 a všechna n_j ≥ 1, je každý činitel nejvýš 4/3. Proto 2^k/3^u ≤ (4/3)^u, tedy 2^k ≤ 4^u a k ≤ 2u. Rovnost vyžaduje, aby všechna lichá n_j byla rovna 1. (b) Nejmenší S(w) má slovo 1^u 0^{k−u}: S = 3^u − 2^u. Protože k ≥ u, je 3^u − 2^u ≥ 3^u − 2^k = |D|. Tedy n_j = S_j/|D| ≥ 1 pro všechny rotace. ∎

Pás přípustných (k, u) je tedy na straně 3n+1 úzký: k/2 < u < k·log_3 2 (šířka 0,131·k). Na straně 3n−1 je široký: k·log_3 2 < u ≤ k (šířka 0,369·k). Na straně D < 0 to ale nehraje roli, protože tam je |D| ≈ 3^u obrovské.

### 1.3 Opravená heuristika: čekali bychom 1,8 a 1,2 cyklu, ve skutečnosti je 0 a 1

Definuji A(k, u) = podíl slov, jejichž racionální cyklus má všechny prvky ≥ 1 (přesně výčtem, nebo Monte Carlo s pevným semínkem; MC jsem zkontroloval proti přesným hodnotám). Opravená heuristika je H3 = A·P/|D|. Vynucené případy |D| = 1 (oddíl 4) počítám zvlášť.

| | k ≤ 36 (přesně) | ocas k > 36 (`a1b_ocasy.py`) | celkem | skutečně (nevynucené) |
|---|---|---|---|---|
| D > 0 (3n+1) | 1,671 | 0,134 | **≈ 1,80** | 0 |
| D < 0 (3n−1) | 1,109 | 0,101 | **≈ 1,21** | 1, a to (11, 7) |

Největší příspěvky: na straně D > 0 jsou to (8, 5) s 0,54, (5, 3) s 0,40 a (7, 4) s 0,11. Na straně D < 0 jsou to (19, 12) s 0,37, (11, 7) s 0,22, (6, 4) s 0,12 a (4, 3) s 0,09. Celkový součet je konečný. Ocas za k = 36 je malý, příspěvky klesají zhruba jako e^{−0,04k}. Výjimkou jsou jen body velmi blízko přímky, například k = 84, 485 a 1054, ale i ty přidávají nejvýš ~0,03.

Kdybychom brali počty cyklů jako Poissonova náhodná čísla, je pravděpodobnost „0 cyklů“ při střední hodnotě 1,8 rovna e^{−1,8} ≈ 0,17. Pravděpodobnost „přesně 1 cyklus“ při 1,21 je asi 0,36. Pozorovaný stav (3n+1 nemá nic, 3n−1 má jeden) je tedy **mírná náhoda, nic systematického**. Heuristika dokonce čeká víc cyklů na straně 3n+1. [spočítáno; heuristika je hypotéza]

![heuristika](obrazek_heuristika.png)

### 1.4 Kalibrace na souboru map 3x+d: u přímky žádný rozdíl mezi stranami

Abych zjistil, jestli je mezi stranami nějaký *systematický* rozdíl v dělitelnosti, spočítal jsem **přesně všechny primitivní cykly** map 3x+d pro všechna d ≤ 3000 nesoudělná s 6 a všechny tvary s k ≤ 32 (`a5_ansambl.py`, výstup `a5_vystup.txt`). Primitivní cyklus 3x+d tvaru (k, u) vyžaduje d | D a n = d·S/D celé a nesoudělné s d. Tedy |D|/d | S(w) a z toho se počet spočítá setkáním uprostřed a Möbiovou inverzí. Metodu jsem ověřil hrubou silou (iterací drah z |n| ≤ 30 000) pro 15 hodnot d na obou stranách: shoda všude. Pro d = 1 vyjdou přesně známé cykly.

Heuristika: E = A_d·P·φ(d)/|D|.

| | pozorováno | očekáváno | poměr |
|---|---|---|---|
| D > 0, vynucené (\|D\| = d) | 432 | 427,8 | 1,01 |
| D < 0, vynucené | 96 | 95,1 | 1,01 |
| D > 0, nevynucené | 1260 | 1397,9 | 0,90 |
| D < 0, nevynucené | 370 | 370,5 | 1,00 |

Rozdělení podle vzdálenosti od přímky δ = |u·ln 3 − k·ln 2| (obrázek vpravo):

| δ | D > 0: pozor./oček. | D < 0: pozor./oček. |
|---|---|---|
| < 0,1 | 23 / 22,4 | 132 / 127,7 |
| 0,1–0,3 | 78 / 76,7 | 111 / 111,0 |
| 0,3–0,7 | 109 / 117,6 | 92 / 93,2 |
| 0,7–1,5 | 146 / 168,9 | 30 / 30,7 |
| ≥ 1,5 | 904 / 1012,4 | 5 / 7,9 |

**Závěr 1** [spočítáno]: **U přímky** (δ < 0,3), tedy tam, kde jedině mohou ležet velké cykly, sedí heuristika na obou stranách stejně dobře (101/99 a 243/239). Dělitelnost |D| | S(w) tedy „neví“, na které straně přímky je. Jediná odchylka je daleko od přímky na straně D > 0: asi o 10 % méně silně přitahujících cyklů, než heuristika čeká (1260 proti 1398, tedy asi 3,7 poissonovské směrodatné odchylky; rozdíl stran přes všechna d má z-skóre −3,3). Odchylka roste s k, ne s d. Vysvětlení nemám. Hypotéza: jde o efekt malých čísel (prvky takových cyklů jsou malé, řádově d). Pro d = 1 je to bezvýznamné, protože tam podle Věty A a ověření malých čísel takové cykly nejsou (to je známá cesta (c)).

**Filtr.** (a) Výpočet je pro d = ±1 stejný, rozlišuje jen strany. (b) +1 vstupuje jen přes velikost (Věta A). (c) Rozdíl daleko od přímky je přesně ten, který se u 3n+1 řeší ověřením malých čísel, tedy známá cesta. (d) 3n+5 je součástí souboru.
**Skóre 1**: přesný a užitečný negativní výsledek („v dělitelnosti u přímky není co vytěžit“), žádná cesta k důkazu.

---

## 2. Struktura S(w) mod D (úkol 2)

### 2.1 Proč znaménko v dělitelnosti principiálně není vidět

Vynásobme S(w) jednotkou 3^{1−u}: S(w)·3^{1−u} ≡ Σ_i 2^{a_i}·3^{−i} (mod |D|). Každá jednička na pozici a, před kterou je i jedniček, přispěje prvkem 2^a·3^{−i} grupy G = ⟨2, 3⟩ ⊂ (Z/|D|)^*. Slovo je schodovitá cesta v mřížce z (0, 0) do (k, u). Protože 2^k ≡ 3^u (mod |D|), je mod |D| cesta uzavřená smyčka na válci Z²/Z·(k, u). S mod |D| je pak součet prvků grupy podél smyčky.

Pozorování [dokázáno, triviální]: relace 2^k ≡ 3^u (mod |D|) je pro D a −D tatáž. Každá veličina, která závisí jen na (k, u), na zbytcích modulo |D| (nebo modulo jeho dělitelů) a na 2-adických datech, je proto pro d = +1 a d = −1 stejná. Znaménko se objeví jen tam, kde porovnáváme **reálné velikosti**. V reálných číslech má „váha“ 2^a·3^{−i} na válci monodromii 2^k/3^u, která je > 1 pro D > 0 a < 1 pro D < 0.

### 2.2 Výpočet: obraz S(w) mod |D| je na obou stranách stejně velký

Pro všech 196 dvojic (k, u) s 1 < |D| ≤ 3·10^6 jsem spočítal **přesné** rozdělení N_r = #{w : S(w) ≡ r mod |D|} dynamickým programováním (`a2_rozdeleni.py`, `a2_vystup.txt`). Velikost obrazu I jsem porovnal s náhodným modelem I_exp = |D|·(1 − (1 − 1/|D|)^C) a spočítal normované χ².

| (pro 0,2 ≤ C/\|D\| ≤ 20) | D > 0 (42 dvojic) | D < 0 (10 dvojic) |
|---|---|---|
| průměr I/I_exp | 1,0635 | 1,0638 |
| průměr χ² | 0,849 | 0,861 |

Obraz je na obou stranách **stejně** o 6 % větší, než by byl u náhodných zbytků, a rozptyl je menší než poissonovský. Důvod je známý: rotace slova násobí zbytek jednotkou 2^{±1} nebo (2/3)^{±1}, takže slova jednoho náhrdelníku padnou na různé zbytky a méně se překrývají. Mezi stranami rozdíl není. [spočítáno]

### 2.3 Nula je „shluková“

Má-li slovo zbytek 0, mají ho všechny jeho rotace (zbytek se násobí jednotkou). Slova se zbytkem 0 tedy chodí po celých náhrdelnících (po k kusech). Správná heuristika pro nulu je proto P/|D| ≈ C/(k·|D|), ne C/|D|. Proto se běžně stává, že slova zasáhnou **všechny nenulové zbytky, ale nulu ne**. Výpočet to ukazuje na obou stranách: (5, 3) a (8, 5) na straně D > 0, (19, 12) na straně D < 0. U (19, 12) připadá na každý zbytek v průměru 7 slov (50 388 slov, |D| = 7153), přesto nula zasažená není. [spočítáno] Na nule tedy není nic tajemného a není to vlastnost jen 3n+1.

### 2.4 Číselné těleso: znaménko D je znaménko čísla 2 − α

Nechť α je kořen x^k = 3^u. **Tvrzení** [dokázáno níže, ověřeno přesně pro všech 2026 dvojic (slovo, d) s k ≤ 9, `a7_teleso.py`]: v okruhu Q[x]/(x^k − 3^u) platí

S_w(x) = d·(2 − x)·B(x), kde S_w(x) = Σ_i 3^{u−1−i} x^{a_i} a B(x) = n_0·x^{k−1} + Σ_{j=1}^{k−1} n_j·3^{u−t_j}·x^{j−1}.

Tady n_j jsou prvky racionálního cyklu a t_j = počet jedniček mezi w_0, …, w_{j−1}.

*Důkaz.* Z 2n_{j+1} = 3^{w_j}n_j + d·w_j plyne pro y_j = n_j·3^{−t_j} vztah 2y_{j+1} = y_j + d·w_j·3^{−t_{j+1}}. Vynásobíme x^j a sečteme přes j. Díky periodicitě a x^k = 3^u (platí y_k·x^k = y_0) dostaneme (2 − x)·Y = d·x^{1−k}·S_w(x), kde Y = Σ y_j x^j. Nakonec x^{k−1}·Y = B. ∎

Důsledky: celočíselný cyklus ⇔ B má celé koeficienty ⇔ (2 − α) dělí S_w(α) v Z[α]. Norma N(2 − α) = 2^k − 3^u = D. V reálném vnoření α ↦ 3^{u/k} má 2 − α znaménko D. Kladnost cyklu ⇔ kladné koeficienty B. „Vynucené“ cykly (|D| = 1) jsou přesně ty, kde 2 − α je **jednotka** (pro (2, 1) je to 2 − √3, základní jednotka v Q(√3)).

**Filtr.** Je to přeformulování: stejné pro d = ±1, znaménko je jen znaménko v reálném vnoření. **Skóre 0.** (Cesta přes kvadratické charaktery a Hilbertovu reciprocitu, kde znaménka v reálných vnořeních aritmeticky působí, by šla zkusit. Ale podmínka cyklu je *aditivní* (součet S_w), ne multiplikativní, a nenašel jsem, jak ji s charaktery spojit. Pro jedno pevné prvočíslo p | D znaménko vůbec nevstupuje, viz 2.1.)

---

## 3. Vlastní veličina: velikost a dělitelnost dohromady (úkol 3)

### 3.1 Co by taková veličina musela splňovat

Z oddílů 1 a 2 plynou tvrdé podmínky:
* musí používat reálné velikosti (jinak je slepá ke znaménku, 2.1);
* musí fungovat u přímky, kde nejsou rozdíly ani ve velikostech (Věta A tam nic neomezuje), ani v dělitelnosti (1.4);
* nesmí „vyloučit“ cykly 3n+5. Ty leží na straně D > 0, v (3, 1), (5, 3) a (27, 17). Liší se od 3n+1 jen tím, že stačí dělitelnost modulem |D|/5 místo |D|. Veličina tedy musí rozlišit modul D od D/5 jinak než počítáním pravděpodobností.

### 3.2 Pokus A: součinová relaxace (no-go)

Pro liché prvky m_1, …, m_u cyklu platí přesně Π(3m_i + d) = 2^E·Π m_i (E = počet sudých kroků). Ekvivalentně Π f(m_i) = Π m_i, kde f(m) = lichá část čísla 3m + d. Právě z této rovnosti plyne reálná rovnost Π(3 + d/m_i) = 2^E, a tedy znaménko D (pro d = +1 musí být 2^E > 3^u). Rovnost zároveň říká, že každé prvočíslo p ≥ 5 se v cyklu „vyrovná“, což je globální dělitelnost. Relaxace R_d: hledej konečnou množinu M lichých čísel ≥ 5 s Π_{m∈M} f(m) = Π_{m∈M} m, **bez** požadavku, aby f množinu M permutovalo. Kdyby R_{+1} neměla netriviální řešení, 3n+1 by nemělo netriviální cykly.

Výsledek (`a3_multiplikativni.py`, celočíselné lineární programování, `a3_vystup.txt`) [spočítáno, každé řešení přesně ověřeno]:
* d = +1: řešení existují. Nejmenší mají 5 prvků, například **M = {19, 25, 29, 55, 83}**: f = 19→29, 25→19, 29→11, 55→83, 83→125 a 29·19·11·83·125 = 19·25·29·55·83. Má E = 8, u = 5, D = 13 > 0. S prvky do 1000 jsem postupně vypsal šest dalších různých řešení (všechna v bodě (8, 5)).
* d = −1 (bez prvků skutečných cyklů): nejmenší řešení mají 7 prvků a E = 11, u = 7, D = −139, například {13, 19, 35, 65, 97, 145, 217}.
* d = +5: 3 prvky, E = 5, u = 3, například {11, 101, 133}.

Zajímavé je, že řešení relaxace leží přesně v týchž bodech u přímky, (8, 5) a (11, 7), kde heuristika čeká cykly. Součinová rovnost tedy „vidí“ přímku stejně jako skutečné cykly. Chybí jí jen **pořadí kroků** (permutace).
**Filtr:** znaménko je v relaxaci zabudované, a přesto neodliší. **No-go, skóre 0.**

### 3.3 Pokus B: přípustnost plus dělitelnost

Přípustnost (všechny prvky racionálního cyklu ≥ 1) kombinuje velikost s dělitelností v heuristice H3 (oddíl 1.3). Na straně D > 0 ubírá, na straně D < 0 ne (Věta A). Rozpor ale nedává. U přímky je A = 1 na obou stranách a 3n+5 ukazuje, že na straně D > 0 cykly klidně jsou. **Skóre 1** (skutečný rozdíl, ale je to typ Eliahouových mezí, známý a vytěžený).

### 3.4 Pokus C: které p-adické místo „sdílí řadu“ s reálným

Periodické slovo rozšíříme na obě strany (a_{j+u} = a_j + k). Pak
* „budoucí“ řada F = Σ_{j≥0} 3^{−1−j}·2^{a_j} konverguje vždy ve 2-adických číslech a v reálných, právě když D < 0;
* „minulá“ řada B = Σ_{j<0} 3^{|j|−1}·2^{a_j} konverguje vždy ve 3-adických číslech a v reálných, právě když D > 0;
* jako racionální čísla F = −S/D a B = S/D.

Takže kladný cyklus 3n+1 je číslo n = B (stejná řada reálně i 3-adicky, sčítá **minulost** dráhy), kdežto kladný cyklus 3n−1 je n = F (stejná řada reálně i 2-adicky, sčítá **budoucnost**). [dokázáno, součet geometrické řady] Je to hezký obraz toho, kde znaménko „bydlí“: reálné místo se páruje se 3-adickým, nebo s 2-adickým místem. Z rovnosti řad jsem ale žádnou podmínku navíc nedostal, všechno se rozpadne na obvyklé iterační identity. **Přeformulování, skóre 0.**

**Závěr úkolu 3:** veličinu, která by vyloučila kladné cykly 3n+1 a ne cykly 3n−1, jsem nenašel. Pokusy A až C ukazují proč. Znaménko je buď zabudované spolu s globální dělitelností (A), a stejně to nestačí, nebo působí jen daleko od přímky (B), nebo je to jen jiný zápis (C). Chybějící přísada je pořadí kroků v cyklu (permutace), ne další informace o velikosti nebo dělitelnosti.

---

## 4. Proč má 3n−1 malé cykly právě v (1, 1), (3, 2), (11, 7)? (úkol 4)

### 4.1 Dva „vynucené“ cykly na každé straně (Gersonides)

Je-li |D| = 1, dělí D každé S(w). **Každé** slovo tvaru (k, u) je pak cyklus.

**Věta B** (Levi ben Gerson, 14. stol.; zde s krátkým důkazem) [dokázáno, známé]: |2^k − 3^u| = 1 s k ≥ 1, u ≥ 0 má přesně řešení (1, 0), (2, 1) (kde 2^k − 3^u = +1) a (1, 1), (3, 2) (kde 2^k − 3^u = −1).

*Důkaz.* 3^u − 2^k = 1: pro k = 1 je u = 1. Pro k ≥ 2 je 3^u ≡ 1 (mod 4), tedy u = 2v je sudé a (3^v − 1)(3^v + 1) = 2^k. Dvě mocniny dvojky lišící se o 2 jsou jen 2 a 4, takže v = 1, u = 2, k = 3. 2^k − 3^u = 1: pro u = 0 je k = 1. Pro u ≥ 1 je 2^k ≡ 1 (mod 3), tedy k = 2j je sudé a (2^j − 1)(2^j + 1) = 3^u. Dvě mocniny trojky lišící se o 2 jsou jen 1 a 3, takže j = 1, k = 2, u = 1. ∎ (Výčet pro k ≤ 400 v `a4_vystup.txt` to potvrzuje.)

Vynucené cykly jsou tedy:
* strana D > 0 (3n+1): (1, 0) → cyklus {0} a (2, 1) → cyklus {1, 2};
* strana D < 0 (3n−1): (1, 1) → cyklus {1} a (3, 2) → cyklus {5, 7, 10}.

**Je to přesně symetrické: dva na každé straně.** (V řeči oddílu 2.4: 2 − α je jednotka.) Celá asymetrie malých cyklů mezi 3n+1 a 3n−1 se tak scvrkne na jediný cyklus (11, 7).

### 4.2 Cyklus (11, 7) je náhoda, ne zákon

* |D| = 139 je prvočíslo a 2 i 3 jsou modulo 139 primitivní kořeny (řád 138). Grupa ⟨2, 3⟩ je tedy celá (Z/139)^*, nic zvláštního.
* Náhrdelníků tvaru (11, 7) je 30, heuristicky tedy padne na nulu průměrně 30/139 ≈ 0,22. Pravděpodobnost aspoň jednoho cyklu je ≈ 0,19.
* Lepší přiblížení log_2 3 na téže straně, sblížený zlomek 19/12 (|D| = 7153, 2652 náhrdelníků), má vyšší heuristickou pravděpodobnost ≈ 0,31, a cyklus tam **není**. 11/7 je jen polosblížený zlomek (medián 3/2 a 8/5). Cyklus tedy nevznikl „tam, kde je přiblížení nejlepší“.
* Mezi 30 náhrdelníky je ten skutečný (11110111000) šestý podle nejmenšího prvku racionálního cyklu (n_min = 17, rozsah 14,8 až 27,1). Není to ani vyvážené (Christoffelovo) slovo, ani slovo s extrémním S.
* Na straně D > 0 jsou srovnatelné body (8, 5) a (5, 3) s pravděpodobností 0,42 a 0,33, a cyklus tam není.

**Srovnání s 3n+5** (`a4_male_cykly.py`) [spočítáno]: jeho cykly 1, 19 a 23 leží v (3, 1) a (5, 3), kde |D| = 5 = d. Jsou to tedy opět **vynucené** cykly (modul |D|/d = 1). Cykly 187 a 347 leží oba v (27, 17), kde D = 5·71·14303. Heuristika tam čeká 0,25 cyklu, takže dva cykly jsou „štěstí“ s pravděpodobností asi 2,6 % (symetrii, která by je párovala, například obrácení slova, jsem ověřil a není).

**Závěr 4:** za malými cykly 3n−1 není nic víc než (i) Gersonidova věta, která dává symetricky dva vynucené cykly na každou stranu, a (ii) jedna náhoda v (11, 7). „Dobrá přiblížení zhora“ jsou nutná, ale nevysvětlují, proč zrovna (11, 7) a ne (19, 12). **Skóre 1** (čistý obraz, téměř jistě folklor; literaturu jsem podle zadání nehledal).

---

## 5. Tabulka nápadů

| nápad | kde vstupuje +1 / znaménko | filtr | stav | skóre |
|---|---|---|---|---|
| Přesné počty slov s \|D\| \| S, k ≤ 36, srovnání s heuristikou; Věta A (u ≥ k/2 jen pro D > 0) | jen přes velikost: n_j ≥ 1 omezuje stranu D > 0 | projde jen daleko od přímky; u přímky symetrické | spočítáno + dokázáno (Věta A typem známá) | 1 |
| Kalibrace na ~1000 mapách 3x+d (k ≤ 32, d ≤ 3000) | znaménko D = strana; d = 1 není ničím výjimečné | neprojde: u přímky obs/exp ≈ 1 na obou stranách | spočítáno (ověřeno hrubou silou) | 1 |
| S mod \|D\| jako součet v ⟨2, 3⟩ podél smyčky; velikost obrazu, χ², „shluková nula“ | nikde (mod \|D\| je znaménko neviditelné) | neprojde | spočítáno + dokázáno | 0 |
| Číselné těleso: S_w = d(2 − x)B v Z[x]/(x^k − 3^u); znaménko = znaménko 2 − α; \|D\| = 1 ⇔ jednotka | reálné vnoření čísla 2 − α | neprojde (přeformulování) | dokázáno, ověřeno pro k ≤ 9 | 0 |
| Součinová relaxace Π f(m) = Π m | zabudované (2^E > 3^u pro d = +1) | neprojde: řešení pro d = +1, např. {19, 25, 29, 55, 83} | spočítáno (ILP), no-go | 0 |
| Přípustnost + dělitelnost (heuristika H3) | velikost (Věta A) | částečně: rozdíl jen daleko od přímky | spočítáno, heuristika | 1 |
| Řady F a B: reálné místo se páruje se 3-adickým (3n+1) nebo s 2-adickým (3n−1) | konvergence v R podle znaménka D | neprojde (přeformulování) | dokázáno | 0 |
| Gersonides: dva vynucené cykly na každé straně; (11, 7) je náhoda s p ≈ 0,19 | \|D\| = 1 (symetrické) | neprojde: vysvětluje 3n−1, nic o 3n+1 neříká | dokázáno + spočítáno | 1 |
| Deficit silně přitahujících cyklů 3x+d (~10 %, z ≈ −3,3) | strana D > 0, daleko od přímky | pro d = 1 irelevantní (známá cesta (c)) | spočítáno, vysvětlení je hypotéza | 1 |

---

## 6. Soubory a spuštění

Všechny skripty se spouštějí z této složky (`cd` sem), třeba `nice python3 a1_pocty.py 36`. Každý běží na jednom jádře nejvýš asi minutu (a3 a a5 kolem jedné až dvou minut).

* `spolecne.py`: S(w), náhrdelníky, počítání m | S setkáním uprostřed, přesné rozdělení S mod m, rotace. `python3 spolecne.py` spustí testy proti hrubé síle.
* `a1_pocty.py` → `a1_vystup.txt`: úkol 1, přesné N_0 pro k ≤ 36, heuristiky H1, H2, H3 a součty po stranách.
* `a1b_ocasy.py` → `a1b_vystup.txt`: ocasy heuristických součtů pro k > 36 (MC s pevným semínkem, kontrola proti výčtu).
* `a2_rozdeleni.py` → `a2_vystup.txt`: úkol 2, přesná rozdělení S mod |D|, velikost obrazu, χ², grupa ⟨2, 3⟩.
* `a3_multiplikativni.py` → `a3_vystup.txt`: úkol 3, součinová relaxace (scipy `milp`).
* `a4_male_cykly.py` → `a4_vystup.txt`: úkol 4, Gersonides, 30 náhrdelníků (11, 7), okolní body, 3n+5.
* `a5_ansambl.py` → `a5_vystup.txt`: kalibrace na mapách 3x+d (`python3 a5_ansambl.py 32 3000`).
* `a6_obrazek.py` → `obrazek_heuristika.png`: obrázek (čte výstupy a1 a a5).
* `a7_teleso.py` → `a7_vystup.txt`: identita S_w = d(2 − x)B a normy N(2 − α).

Poctivost: literaturu jsem podle zadání nehledal. Kde píšu „typem známé“ nebo „folklor“, je to můj odhad, ne ověřený citát. Že jsem něco nenašel, neznamená, že je to nové. Kontrola původnosti teprve proběhne.
