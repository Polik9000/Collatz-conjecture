# Kolo 2, směr 1: Kde literatura o Collatzovi „vidí“ znaménko +1?

Datum: 25. 12. 2026. Rešerše doplňuje `../../literatura.md` a nic z ní neopakuje.

Značení. T_d(n) = n/2 pro sudé n a (3n+d)/2 pro liché n. Collatz je d = +1. Platí T_{-1}(n) = −T_{+1}(−n). Proto 3n−1 na kladných číslech je totéž co 3n+1 na záporných. Paritní slovo v délky n s u jedničkami má jediný periodický bod (Böhm–Sontacchi, Lagarias 1990, Věta 2.1):

x_d(v) = d · N(v) / (2^n − 3^u),  kde N(v) = Σ_j v_j · 3^(počet jedniček za pozicí j) · 2^j.

Slovo v dává cyklus na kladných celých číslech, právě když je x_d(v) kladné celé číslo. Píšu D = 2^n − 3^u.

## Shrnutí

1. **Farkasova „3x+1 pologrupa“ znaménko nevidí. To je nový přesný výsledek (počítačově asistovaný).** Applegate a Lagarias (2006) dokázali, že pologrupa S₊ = ⟨2, (2k+1)/(3k+2)⟩ je rovna množině všech kladných zlomků a/b s 3 ∤ b. Přenesl jsem jejich důkaz na 3n−1. Vyšlo, že pologrupa S₋ = ⟨2, (2k+1)/(3k+1)⟩ je **přesně stejná množina**. Pologrupa tedy nerozliší 3n+1 od 3n−1, i když 3n−1 má tři cykly.
2. **Jediné místo, kde AL důkaz narazil, je zrcadlový svět.** Třída −1 (mod 2^j) nejde odstranit, protože −1 je pevný bod 3n+1 na záporných číslech, tedy pevný bod 3n−1. U 3n−1 je to naopak třída +1. Netriviální cykly 5 a 17 nevadí vůbec.
3. **Znaménko v literatuře vstupuje jen na třech místech:** (a) „zbytek“ E v rovnici T^j(n) = (3^q/2^j)·n + E má znaménko d (Terras, Rozier–Terracol 2025/26); (b) strana přímky u = n·log₃2, tedy jestli 2^n > 3^u (Lagarias 1990, Věty 3.4 a 3.5); (c) malá čísla: Gersonidova rovnost 3² − 2³ = 1 a počítačové ověření (Steiner, Simons–de Weger, Hercher, Eliahou).
4. **Metody na m-cykly najdou u 3n−1 přesně známé cykly 1, 5, 17.** Potvrzuje to Simons (2007, jen náčrt) i můj úplný výpočet pro m ≤ 3. Znaménko u nich vstupuje jen přes ověření malých čísel (typ (c) z filtru).
5. **Proč jsou zrovna −1, −5, −17:** cykly přes −1 a −5 jsou „vynucené“ rovnicí 2^n − 3^u = −1 (Gersonides). Cyklus přes −17 je „náhodný“: D = 2¹¹ − 3⁷ = −139 a 139 shodou okolností dělí N(v). Pro −17 jsem v literatuře žádné hlubší vysvětlení nenašel.
6. **Žádný napad nedostal skóre 2 nebo 3.** Nejbližší „novému pohledu“ je linie Terras → Rozier–Terracol (paradoxní posloupnosti), ale projekt ji už zná (T0050–T0052).

---

## 0. Jak jsem četl zdroje

| zdroj | jak čteno |
|---|---|
| Applegate, Lagarias, *The 3x+1 semigroup*, J. Number Theory 117 (2006), arXiv math/0411140 | **plný text** (pdftotext) |
| Lagarias, *Wild and Wooley numbers*, Amer. Math. Monthly 113 (2006), arXiv math/0411141 | úvod a hlavní tvrzení (plný text staženy, čten částečně) |
| A. Caraiani, *Multiplicative semigroups related to the 3x+1 problem* (preprint z autorčiny stránky, kolem 2010; publikační údaje neověřeny) | **plný text**, 8 stran |
| Lagarias, *The set of rational cycles for the 3x+1 problem*, Acta Arith. 56 (1990) 33–53 | sken, **přečteny strany 33–37 a 40–47** (z 33–53) jako obrázky |
| Rozier, Terracol, *Paradoxical behavior in Collatz sequences*, arXiv 2502.00948v5 (2026) | úvod, oddíly 1–3 (plný text staženy) |
| Hercher, *There are no Collatz m-cycles with m ≤ 91*, J. Integer Seq. 26 (2023), arXiv 2201.00406 | abstrakt, úvod, důkaz Důsledku 13 |
| Kontorovich, Lagarias, *Stochastic models for the 3x+1 and 5x+1 problems*, arXiv 0910.1944 | úvod a vybrané pasáže (grep) |
| Brent, *3x+1 dynamics on rationals with fixed denominator*, arXiv math/0204170 | **plný text** |
| Kaneda, arXiv 1010.6206; Aliyev, arXiv 2307.11990 | úvod |
| Lagarias, anotované bibliografie I a II (arXiv math/0309224, math/0608208) a přehled arXiv 2111.02635 | hesla k Belaga–Mignotte, Belaga 2003, Simons 2007/2008, Simons–de Weger, Halbeisen–Hungerbühler, Steiner, Eliahou, Sinisalo, Monks, Andrei–Kudlek–Niculescu, Mimuro |
| Belaga–Mignotte 1999 (Exp. Math.), 2000 (HAL), 2006; Belaga 2003 (Acta Arith.); Simons 2007 (JNT), 2008 (Acta Arith.); Halbeisen–Hungerbühler 1997; Steiner 1978; Eliahou 1993; Monks 2006 (PAMS); Sinai 2003 | **jen souhrn z Lagariasovy bibliografie**, originál nečten (Project Euclid a HAL blokovaly stažení) |

Všechny výpočty jsou přesná celočíselná aritmetika (Python int, Fraction). Skripty a jejich výstupy jsou v této složce.

---

## 1. Farkasova pologrupa: pro 3n−1 vyjde totéž

### Co to je

Farkas (2005) navrhl „slabou“ verzi Collatze. Vezmi všechny zlomky n/T(n), tedy 2 a (2k+1)/(3k+2), a utvoř z nich všechny konečné součiny. Vznikne multiplikativní pologrupa S₊. Když orbita n dojde do 1, je n součinem takových zlomků, takže n ∈ S₊. **Slabá 3x+1 domněnka:** S₊ obsahuje všechna kladná celá čísla.

Applegate a Lagarias (2006) dokázali víc: S₊ = {a/b v základním tvaru : 3 ∤ b} (Věta 1.1). Důkaz je indukce s počítačovými tabulkami. Klíčový trik: číslo x se smí vynásobit „divokým“ celým číslem m (takovým, že 1/m ∈ S₊). Tím se x přesune do jiné třídy mod 2^j, kde iterace rychle klesá.

### Kde AL narazili na znaménko (plný text, s. 4–5)

Pro třídu −1 (mod 2^j) žádné násobení nepomůže. Důvod: čísla ≡ −1 (mod 2^j) se prvních j kroků chovají jako −1, a −1 je pevný bod T₊₁ na záporných číslech. Hodnoty zůstávají záporné, tedy ≤ −1. Z toho AL odvodí, že po j krocích nemůže dojít k poklesu. Překážkou je tedy **pevný bod zrcadlového zobrazení 3n−1**, žádný netriviální cyklus. AL tuto třídu obešli zvláštním multiplikátorem m = (2^j+1)/3 (jejich Lemma 2.2).

### Co jsem spočítal: pologrupa pro 3n−1

Pro 3n−1 je n/T(n) = (2k+1)/(3k+1) pro liché n = 2k+1. Definuji S₋ = ⟨2, (2k+1)/(3k+1) : k ≥ 0⟩ a W₋ = S₋^{−1}.

Postupoval jsem přesně podle AL a každý krok přenesl:

1. **1/2 ∈ S₋.** U 3n+1 dává 1/2 triviální cyklus (1 → 2). U 3n−1 je pevný bod 1 k ničemu (dává zlomek 1/1). Polovinu dodá až cyklus 5: (5/7)·(7/10) = 1/2. Zajímavé: netriviální cyklus 3n−1 pologrupě **pomáhá**.
2. **Certifikáty** (`semigroup_certificates.py`, celočíselné programování a přesná kontrola zlomky). Například 5 = (11/16)·(25/37)·(37/55)·2⁴. Čísla 25, 37, 55 leží na cyklu přes 17. Dále 1/5 = (29/43)·(425/637)·(6517/9775)·(12857/19285). Certifikáty jsem našel pro všechna čísla 5, 7, …, 47 i pro 1/p, p = 5, …, 47. Totéž funguje pro 3n+5.
3. **Analog Lemmatu 2.1** (`semigroup_descent.py`). Pro d = +1 jsem nejdřív zreprodukoval tabulku AL: s H = {5, 7, 11, 13, 23, 29, 43} a poměrem 76/79 zbude neuzavřená jen třída 4095 (mod 4096). Pro d = −1 stačí H₋ = {5, 11, 13, 23, 25, 29, 35, 43} ⊂ W₋. Každé x > 1, které není ≡ 1 (mod 4096), lze vynásobit prvkem W₋ tak, že vznikne celé číslo ≤ (127/129)·x. **Jediná neuzavřená třída je 1 (mod 4096)**, tedy pevný bod 1 zobrazení 3n−1. Třídy 5 a 17 se uzavřou normálně. Prefixový kód má 28 tříd. U d = −1 je zbytek po cestě vždy ≤ 0, takže nejhorší poměr je asymptotický koeficient.
4. **Analog Lemmatu 2.2 a 2.3** (na papíře). Pro x ≡ 1 (mod 2^k), j ≡ 1 (mod 6) a m = (2^j+1)/3 platí T₋^j(m·x) = x + (x−1)/2^j. Výpočet: m·x je liché, T₋(m x) = (2^j x + (x−1))/2, a protože 2^j | x−1, následuje j−1 půlení. Výsledek je ≡ 1 (mod 2^{k−j}), ale ne mod 2^{k+1−j}. Pak se použije bod 3 a celkový poměr je ≤ (127/129)·(129/128) = 127/128 < 1.
5. **Analog Lemmatu 3.2** (na papíře, beze změny). Místo nq ≡ −1 (mod 9) se bere nq ≡ 1 (mod 9). Pak nq = 3l+1, nq = [(3l+1)/(2l+1)]·(2l+1) a 2l+1 = 6qk + r s r = (2aq+1)/3 ≡ 1 (mod 6). Zbytek důkazu (q-hladká čísla zaplní víc než polovinu tříd mod 6q, Rosserovy–Schoenfeldovy odhady) je doslova stejný.
6. **Báze indukce** (`semigroup_base.py`). Každé n ≤ 10⁵ dojde pod 3n−1 do jednoho ze tří cyklů. Protože 1, 5, 17 ∈ S₋, je každé takové n v S₋. Všech 73 prvočísel 13 ≤ q < 400 jsem certifikoval metodou q-hladkých čísel. Kontrola: pro d = +1 vyšel pro q = 13 přesně příklad z AL (78k + 17 obsahuje 875 = 5³·7).

**Výsledek (dokázáno počítačově asistovaně podle AL; tabulky ve skriptech; žádný člověk to nekontroloval):** S₋ = {a/b : 3 ∤ b} = S₊. Inkluze ⊆ je triviální: žádný generátor nemá ve jmenovateli trojku. Body 1–6 dávají opačnou inkluzi stejnou indukcí jako u AL (hypotézy (1)–(3) jejich oddílu 4, s třídou +1 místo −1). Jinak řečeno: pro zobrazení T₊₁ na celých číslech platí ⟨n/T(n) : n > 0⟩ = ⟨n/T(n) : n < 0⟩.

**Filtr.** Neprojde, a to úplně: obě pologrupy jsou stejné. Slabá 3n−1 domněnka platí, ačkoli 3n−1 má netriviální cykly. Caraiani dokázala podobnou „slepotu“ pro 5x+1 (pro pologrupu s několika přidanými generátory, v jejím značení W₅[5, −1] = Q*) a výslovně píše, že tyto pologrupové úlohy o pravdivosti 3x+1 ani 5x+1 nic neříkají. Verzi pro 3n−1 jsem v literatuře nenašel. To ale neznamená, že je nová; je to spíš snadné cvičení.

**Skóre: 0** jako cesta k důkazu. Poučení (skóre 1, známé): překážkou sestupu „s multiplikátory“ je jen 2-adické okolí odpuzujícího pevného bodu zrcadlového zobrazení. Souvisí to s pozorováním Andrei–Kudlek–Niculescu (2000): čísla 2^m k − 1 dojdou na 3^m k − 1, čísla 2^{3m} k − 5 na 3^{2m} k − 5 a čísla 2^{11m} k − 17 na 3^{7m} k − 17. Okolí záporných cyklů rostou, protože jejich koeficient 3^u/2^n je větší než 1.

---

## 2. Terras a Rozier–Terracol: znaménko „zbytku“

### Co to je

Po j krocích platí T^j(n) = C·n + E, kde C = 3^q/2^j (q = počet lichých kroků) a E je zbytek, který závisí jen na paritním slově. **Pro d = +1 je E ≥ 0, pro d = −1 je E ≤ 0.** Tady znaménko vstupuje přímo.

- Terras (1976) definoval stopping time σ(n) (první pokles pod n) a koeficientový stopping time τ(n) (první C < 1). Pro d = +1 vždy platí σ ≥ τ. Terrasova domněnka CST tvrdí σ = τ pro n ≥ 2. Ta by vyloučila všechny netriviální cykly (projekt: T0049–T0052).
- Rozier a Terracol (arXiv 2502.00948, verze 5 z května 2026, math.GM, nerecenzováno) zavedli **paradoxní posloupnosti**: n > 2 a j kroků s C < 1 a přesto T^j(n) ≥ n. Výsledky: přesně 593 paradoxních posloupností začíná číslem ≤ 4614. Mezi 4614 a 2,8·10¹⁹ žádná další nezačíná. **Je-li jich konečně mnoho, platí Collatzova domněnka** (Důsledek 3.3, včetně divergence).

### Co jsem spočítal

`paradoxical.py`: pro d = +1 a n ≤ 4614 vyšlo přesně **593 posloupností z 550 startovních čísel**, shodně s článkem. Pro d = −1 vyšlo **0**. To je nutné: E ≤ 0 a C < 1 dávají T^j(n) < n.

### Kde vstupuje +1

V Rozier–Terracolově Větě 3.2 (divergentní orbita ⇒ nekonečně mnoho paradoxů) se používá dolní mez E_j ≥ (3^a − 2^a)/2^j > 0. To platí jen pro d > 0.

**Filtr: projde** v tomto smyslu: tvrzení „konečně mnoho paradoxů ⇒ žádné netriviální cykly“ je pro 3n−1 se stejnou definicí nepravdivé. Paradoxů je tam 0, a cykly přesto existují. Důkaz tedy +1 opravdu používá. Pro 3n−1 dává smysl jen zrcadlová definice (C > 1 a T^j(n) ≤ n), a takových posloupností je kvůli cyklům 5 a 17 nekonečně mnoho. **Bonus 5x+1:** podle mého čtení (neověřeno) funguje konstrukce z Lemmatu 3.1 a Věty 3.2 i pro 5x+1. Tam se divergence čeká, takže se čeká i nekonečně mnoho paradoxů. Filtr 5x+1 tedy konečnost paradoxů nevyvrací.

**Stav:** známé z literatury, reprodukce spočítána. Jde o zesílení domněnky, ne o důkaz. **Skóre: 1.** Pro projekt je to přirozené pokračování T0050–T0052. Malý konkrétní krok: formalizovat v Leanu výčet 593 paradoxů pro n ≤ 4614 a prázdnost pro 3n−1.

---

## 3. Lagarias 1990: kladné a záporné cykly v rodině 3x+k

Lagarias studuje všechna zobrazení T_k (3x+k) najednou. Racionální cyklus x = N/D zobrazení 3x+1 se jmenovatelem k je totéž co celočíselný cyklus T_k (s prvky nesoudělnými s k).

- **Věta 3.4 (plný text, s. 44):** je-li kladné n₀ v primitivním cyklu jednoho T_k, je v primitivních cyklech **nekonečně mnoha** T_k. Důkaz: za slovo v se přidají nuly, v ↦ v0^m. Čitatel N se nezmění a jmenovatel 2^{n+m} − 3^u roste.
- **Věta 3.5 (plný text, s. 45):** záporné n₀ leží v primitivním cyklu T_k **jen pro k ≤ |n₀|**. Důkaz: pro D < 0 platí N(v) ≥ 3^u − 2^u ≥ 3^u − 2^n = |D|, tedy x(v) ≤ −1. Rovnost nastane jen pro v = 1^n.
- Lagarias sám píše, že cykly přes −1, −5, −17 jsou proto v rodině T_k „výjimečné“ a cyklus přes 1 „nevýjimečný“.

**Kde vstupuje znaménko:** nerovnost N(v) ≥ |D| platí jen na straně 3^u > 2^n. V řeči 3x−k je to jednoduché: pro x < k klesají oba kroky, takže 3x−k nemá kladné cykly pod k.

**Filtr: částečně.** Znaménko vstupuje skutečně, ale pro k = 1 je podmínka k ≤ |n₀| prázdná. O 3n+1 tedy nic neříká. Navíc jde „špatným směrem“: v rodině T_k jsou kladné cyklické body hojné (Lagariasova domněnka P), záporné vzácné. Hypotetický další kladný cyklus 3n+1 by v rodině nebyl ničím zvláštní.

**Skóre: 1.**

---

## 4. Vynucené a náhodné cykly: proč −1, −5, −17

Z Böhmova–Sontacchiho vzorce plyne: **když D = 2^n − 3^u dělí d, je každé slovo délky n s u jedničkami cyklem 3x+d**, protože x = (d/D)·N(v) je celé. Takové cykly nazývám vynucené. Ostatní cykly potřebují „náhodnou“ dělitelnost (D/gcd(D,d)) | N(v) při |D| > |d|. Belaga a Mignotte (2006, tabulky čísel 2^l − 3^k; jen souhrn) využívají právě tuto souvislost: čísla D = 2^l − 3^k dávají problémy 3x+D s mnoha cykly.

`forced_cycles.py` (všechny starty ≤ 200 000):

| d | cykly (minimum, n, u, D) | vynucené / náhodné |
|---|---|---|
| +1 | 1 (2, 1, D = 1) | 1 / 0 |
| −1 | 1 (1, 1, D = −1); 5 (3, 2, D = −1); 17 (11, 7, D = −139) | 2 / **1** |
| +5 | 1 (3, 1, 5); 5 (neprimitivní); 19, 23 (5, 3, D = 5); 187, 347 (27, 17, D = 5 077 565) | 4 / 2 |
| +13 | 1 (4, 1, 13); 13 (neprim.); sedm cyklů 211, …, 319 (8, 5, D = 13); 131 (24, 15, D = 2 428 309) | 9 / 1 |

Sedm cyklů 3x+13 s (n, u) = (8, 5) je přesně C(8,5)/8 = 7 náhrdelníků. Souhlasí to s tabulkou v Brentovi (2002).

**Kde se liší +1 a −1:** vynucené cykly pro d = ±1 jsou řešení |2^n − 3^u| = 1. Podle Gersonida (1343) jsou to jen 2² − 3 = 1 na straně +1 a 3 − 2 = 1, 3² − 2³ = 1 na straně −1. **Cyklus 5 → 7 → 10 existuje, protože 9 − 8 = 1.** Cyklus přes 17 je náhodný (139 | N(v)). Collatzova domněnka o cyklech je tedy přesně tvrzení „3n+1 nemá žádný náhodný cyklus“. Rozdíl ±1 je zde jen v malých číslech.

**Filtr: částečně** (Gersonides je skutečný aritmetický rozdíl, ale týká se jen |D| = 1). **Stav:** známé (Böhm–Sontacchi, Belaga–Mignotte), tabulka spočítána. **Skóre: 1.** Hlubší důvod existence cyklu −17 jsem v literatuře nenašel. Všude (Lagarias 1985, 1990; Kontorovich–Lagarias 2010; Kaneda 2014) je jen výsledkem výpočtu a předmětem domněnky, že jiné záporné cykly nejsou.

---

## 5. Metody na m-cykly: Steiner, Simons, Simons–de Weger, Hercher, Eliahou

**Co dokazují.** Steiner (1978): jediný 1-cyklus („circuit“) na kladných číslech je {1, 2}. Simons (2005): žádné 2-cykly. Simons–de Weger (2005): m ≤ 68 (později 74). Hercher (2023): m ≤ 91. Eliahou (1993): délka netriviálního cyklu je 301994A + 17087915B + 85137581C. Všude: z rovnice cyklu plyne, že n/u je velmi blízko log₂ 3. Baker nebo Rhin omezí délku a zbytek pokryje ověření malých čísel.

**Pro 3n−1 (literatura).** Simons (2007, J. Number Theory; jen souhrn z bibliografie) v posledním oddílu načrtl důkaz, že 3n−1 má jediný 2-cyklus s minimem 17. Metoda podle souhrnu dává pro 3x ± q konečný seznam 2-cyklů. Simons (2008, Acta Arith. 131) zobecňuje Simons–de Weger na 3x+q a px+1. Sinisalo (2003+, preprint) počítal meze délky i pro 3x−1.

**Pro 3n−1 (můj výpočet, `mcycles.py`).** Úplné prohledání: m = 1 pro u ≤ 2000, m = 2 pro délku ≤ 90, m = 3 pro délku ≤ 36.

| d | m = 1 | m = 2 | m = 3 |
|---|---|---|---|
| +1 | {1, 2} | žádný | žádný |
| −1 | {1}, {5, 7, 10} | cyklus přes 17 | žádný |
| +5 | 1, 5, 19 | 23 | žádný (187 a 347 mají m ≥ 4) |

Metoda tedy u 3n−1 najde přesně známé cykly a nic nepravdivého nedokáže. Steinerovu rovnici lze napsat pro obě znaménka najednou: ±(2^{k+l} − 3^k)·h = 2^l − 1. Pro znaménko − má řešení (k, l, h) = (2, 1, 1), protože 3² − 2³ = 1. To je cyklus 5.

**Kde vstupuje znaménko:** (i) strana řetězového zlomku log₂ 3 (`convergents.py`). Sblížené zlomky střídají strany: 2/1, 8/5, 65/41, …, 301994/190537, 17087915/10781274 leží na straně 3n+1 (2^p > 3^q). Naopak 1/1, 3/2, 19/12, …, 85137581/53715833 leží na straně 3n−1. Cykly 3n−1 mají (n, u) = (1, 1), (3, 2) (sblížené zlomky) a (11, 7) (mezilehlý zlomek mezi 3/2 a 19/12). Bakerovy a Rhinovy meze pro |n log 2 − u log 3| jsou symetrické. (ii) Ověření malých čísel, typ (c) z filtru. Hercherovy lokální lemmaty (třídy jako 16a + 7 ↦ 27a + 13 a „slučování“ drah) mají zrcadlové verze se třídami −r. To je moje úvaha: n ↦ −n převádí T₊₁ na záporných číslech přesně na T₋₁ na kladných. Potřebují jen, aby všechna čísla pod X₀ došla do 1.

**Filtr: neprojde** (typ (c)). **Skóre: 1.**

---

## 6. Další metody, krátce

| metoda | co dělá | znaménko | skóre |
|---|---|---|---|
| Belaga–Mignotte 1999; Belaga 2003 (jen souhrn) | pro 3x+d nejvýš d·k^c cyklů s k lichými prvky; minimum cyklu ≤ d/(2^{l/k} − 3); log₂ 3 < l/k ≤ log₂(d+3) | zrcadlově symetrické (pro d = −1: 1 ≤ l/k < log₂ 3) | 0 |
| Halbeisen–Hungerbühler 1997 (jen souhrn) | optimální meze pro minimum racionálního cyklu, Fareyovy posloupnosti | strana log₂ 3 a ověření | 0 až 1 |
| Monks 2006, PAMS (jen souhrn) | domněnka platí, platí-li na libovolné aritmetické posloupnosti A + Bn | strom předchůdců zasáhne každou třídu, pro 3n−1 stejně | 0 |
| Monks 2002 | součet sudých prvků cyklu = součet lichých + počet lichých | jen sečtená rovnice cyklu (u 3n−1 je „− počet lichých“) | 0 |
| Monks–Yazinski 2004 (jen souhrn) | autokonjugace Ω (doplněk paritního slova); jediný samokonjugovaný celočíselný cyklus je {1, 2}; samokonjugované cykly jsou kladné | samokonjugace vynutí u = n/2 < n·log₃2, tedy kladnost. Ω posílá cykly 3n−1 na kladné racionální cykly, např. −5 ↦ 4/5, tj. cyklus 1 → 4 → 2 zobrazení 3x+5 (můj výpočet) | 0 |
| Lagarias 1990, heuristika (3.10) | očekávaný počet cyklů je konečný | nerozlišuje znaménko; předpovídá konečně mnoho cyklů i pro 3n−1 (tam jsou tři), ne nulu | 0 |
| Sinai 2003, Kontorovich–Lagarias 2010 (stochastické modely) | náhodná procházka s driftem log 3 − 2 log 2 < 0 | znaménko nevidí. Projde filtrem 5x+1 (drift log 5 − 2 log 2 > 0). KL sami varují, že model nevidí množiny míry nula ani konečné cykly 5x+1 | 0 |

---

## 7. Výsledky 2023–2026 (kontrola stavu)

- Hercher 2023: m ≤ 91 (existuje korigendum k Větě 21). Typ (c).
- Rozier–Terracol 2025/26: viz oddíl 2.
- Aliyev 2023 (arXiv 2307.11990): celočíselné lineární kombinace prvků racionálních cyklů 3x+k. Neřeší znaménko.
- Nerecenzované „důkazy neexistence cyklů“ z let 2025–26 (např. arXiv 2112.12962 ve verzích 2025, preprints.org 202504.1491, záznamy na Zenodu): četl jsem **jen abstrakty**. Podle abstraktů argumentují asymptotikou mocnin 2 a 3 nebo algebraicky a žádný nezmiňuje roli +1. Přesně takové argumenty by stejně „dokázaly“ neexistenci cyklů 3n−1. Filtr je tedy vyřadí, pokud v plném textu není krok, který +1 používá. Ten jsem nekontroloval.

---

## 8. Co z toho plyne pro „nový pohled“

1. V literatuře jsem nenašel žádnou metodu, která by znaménko používala jinak než třemi známými způsoby: znaménko zbytku E, strana přímky log₂ 3 (přitahování a odpuzování, 2-adická okolí) a malá čísla (Gersonides, ověření).
2. Pologrupový pohled (Farkas, AL) je ke znaménku slepý úplně: S₋ = S₊. Sestup s multiplikátory blokuje jen pevný bod zrcadlového zobrazení. Tato cesta je uzavřená.
3. Linie Terras → Rozier–Terracol používá znaménko nejpřímočařeji (E ≥ 0). Je to ale jen silnější domněnka. Kdo chce pokračovat, má konkrétní a ověřitelnou úlohu: konečnost paradoxů, nebo aspoň jejich výčet formálně v Leanu.
4. Cyklus −17 je jediný „náhodný“ cyklus v okolí d = ±1. Tvrzení „3n+1 nemá náhodný cyklus“ je přesná, ale ekvivalentní formulace problému.

---

## 9. Tabulka nápadů a metod

| nápad / metoda | kde vstupuje +1 | filtr 3n−1 | stav | skóre |
|---|---|---|---|---|
| Farkasova pologrupa pro 3n−1: S₋ = S₊ | nikde: výsledek je pro ±1 stejný | neprojde | dokázáno (počítačově asistovaně podle AL), nové? | 0 |
| AL překážka −1 (mod 2^j) = pevný bod 3n−1; 2-adická okolí záporných cyklů | koeficient 3^u/2^n > 1 u záporných cyklů | částečně | známé (AL 2006, Andrei a kol. 2000) | 1 |
| Terras CST a paradoxy Rozier–Terracol | E ≥ 0 pro d > 0 (Věta 3.2) | projde (tvrzení je pro 3n−1 nepravdivé) | známé; 593 paradoxů zreprodukováno | 1 |
| Lagarias 1990, Věty 3.4 a 3.5 | N(v) ≥ \|D\| jen pro 3^u > 2^n | částečně (pro k = 1 prázdné) | známé | 1 |
| vynucené a náhodné cykly, Gersonides | 2^n − 3^u = ±1: jen (2, 1) proti (1, 1), (3, 2) | částečně (jen \|D\| = 1) | známé; tabulka spočítána | 1 |
| m-cykly (Steiner, Simons, Simons–de Weger, Hercher, Eliahou) | strana řetězového zlomku a ověření malých čísel | neprojde (typ c) | známé; pro 3n−1 a m ≤ 3 spočítáno | 1 |
| Belaga–Mignotte, Belaga 2003, Halbeisen–Hungerbühler | zrcadlově symetrické meze | neprojde | známé | 0 |
| Monks 2002, Monks 2006, Monks–Yazinski 2004 | triviálně nebo vůbec | neprojde | známé | 0 |
| stochastické modely (Sinai, Kontorovich–Lagarias, Lagarias 1990) | nikde (rozliší jen 3 proti 5) | neprojde (5x+1 projde) | známé | 0 |
| nerecenzované důkazy 2025–26 | nenalezeno (jen abstrakty) | neprojde | kontrola stavu | 0 |

## Soubory

- `semigroup_certificates.py`, `semigroup_certificates_results.txt`: certifikáty, že 1/2, malá čísla a 1/p leží v S_d pro d = +1, −1, +5.
- `semigroup_descent.py`, `semigroup_descent_results.txt`: analog Lemmatu 2.1 (prefixový kód tříd mod 2^12) pro d = +1 (reprodukce AL) a d = −1.
- `semigroup_base.py`, `semigroup_base_results.txt`: báze indukce (n ≤ 10⁵, prvočísla 13 ≤ q < 400).
- `mcycles.py`, `mcycles_results.txt`: úplný výčet m-cyklů pro m ≤ 3, d = +1, −1, +5.
- `convergents.py`, `convergents_results.txt`: sblížené zlomky log₂ 3 a jejich strana.
- `forced_cycles.py`, `forced_cycles_results.txt`: vynucené a náhodné cykly pro d = ±1, ±5, ±7, ±11, ±13.
- `paradoxical.py`, `paradoxical_results.txt`: paradoxní posloupnosti (593 pro d = +1, 0 pro d = −1).
