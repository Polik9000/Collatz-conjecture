# Vyřešené lehčí obdoby Collatze: proč tam důkaz funguje a kde se láme

Kolo 2, směr 3 (literatura). Datum 25. 12. 2026.

## 0. Shrnutí

Prošel jsem vyřešené obdoby Collatzovy úlohy: polynomy nad F₂ a nad F_q, polynomy v charakteristice 0, 2-adická čísla a mocninné řady, q-analogie, okruhy celých čísel, racionální čísla s lichým jmenovatelem, dvourozměrné rekurence se znaménky, Conwayovy permutace a Mahlerův problém 3/2.

Hlavní zjištění:

1. **Žádnou „ideální“ obdobu jsem nenašel.** Ideální by byla obdoba, kde −1 ≠ +1, jedna verze je dokázaná a druhá má cykly. V literatuře, kterou jsem prošel, taková není.
2. **Dá se říct proč (oddíl 3).** V nearchimédovských okruzích (polynomy nad konečným tělesem) má každá zbytková třída jediného nejmenšího zástupce. Proto existuje jen jedno přirozené zobrazení a komutuje s násobením jednotkami. Otázka „+1, nebo −1“ tam vůbec nevzniká. U celých čísel má třída „liché“ dva nejmenší zástupce, +1 a −1. To je archimédovský jev.
3. **Důkaz nad F₂[x] zabije i triviální cyklus 3n+1.** Napsal jsem ho jako rovnici cyklu f·(x^k − (x+1)^u) = S(w). Stupeň levé strany je k, pravé nejvýš k − 1, pokud u < k. Přežije jen slovo ze samých jedniček, tedy obdoba pevného bodu −1 pro 3x+1 (nebo +1 pro 3x−1). Kladný cyklus {1, 2} existuje jen díky krácení 4 − 3 = 1, a takové krácení ve F₂[x] chybí. Celočíselný „stín“ polynomiálního kroku je navíc 3n−1, ne 3n+1 (oddíl 3.2).
4. **Jedinou dokázanou znaménkovou asymetrii** jsem našel u Lagariase (1990, Věta 3.5). Říká ale něco o straně −1: každý prvek kladného cyklu 3x−k je aspoň k. Pro 3x+k nic takového neplatí. Ověřil jsem ji pro všechna slova délky ≤ 16.
5. **Vedlejší výpočet.** V otevřeném případě (1, −1, 1, 1) dvourozměrné rodiny Amleh–Grove–Kent–Ladas jsem našel cykly délky 70 a 336. Autoři v roce 1998 domněnkově tvrdili, že tam jsou jen tři cykly (délky 3, 3, 10). V literatuře, kterou jsem četl, nové cykly nejsou. To neznamená, že jsou nové.

Skóre: nic nad 1. Přínos je hlavně negativní, ale přesný: ukazuje, které vlastnosti obdoby nutně ztratí znaménko.

## 1. Značení a filtr

- T_d(n) = n/2 pro sudé n, T_d(n) = (3n + d)/2 pro liché n. Collatz je d = +1.
- Rovnice cyklu: slovo w délky k s u jedničkami, pozice jedniček a_0 < … < a_{u−1}. Pak n·(2^k − 3^u) = d·S(w), kde S(w) = Σ_i 3^{u−1−i}·2^{a_i} > 0.
- T_{−d}(n) = −T_d(−n). Proto 3n−1 na kladných číslech je totéž co 3n+1 na záporných.
- Filtr: (a) projde-li argument i pro d = −1, je chybný nebo jen přeformuluje; (b) kde přesně vstupuje d = +1; (c) pozor na rozlišení jen konečným výpočtem.

U zdrojů píšu, co jsem četl: **plný text**, **část** (jen některé strany), **abstrakt**, nebo **sekundárně** (z cizího shrnutí).

## 2. Katalog obdob

### 2.1 Polynomy nad F₂ (vyřešeno)

**Věta** (Hicks–Mullen–Yucas–Zavislak 2008; nezávisle Snapp–Tracy 2008, Thm 2.1). Pro f ∈ F₂[x] definujme T(f) = f/x, když x dělí f, jinak T(f) = ((x+1)f + 1)/x. Pak každý nenulový polynom dojde do 1.

**Navazující výsledky.**
- Nichols (2016/17) studuje obecná zobrazení „mx+1“ nad F₂[t] a nad křivkami nad F₂. Pro většinu m se snadno najdou netriviální cykly. Dokázal obdobu Terrasovy věty o rozdělení dob zastavení. (abstrakt + sekundárně)
- Alon–Behajaina–Paran (2024): doba zastavení je O(deg f^{1,5}), zlepšení kvadratické meze HMYZ. (abstrakt)
- Inselmann (2024/25): průměrná doba zastavení přes polynomy stupně n je asymptoticky 2n. (abstrakt)
- Gallardo–Rahavandrainy (2025): varianta s „2“ = x(x+1) a „3“ = x²+x+1. Všechny posloupnosti jsou konečné. Důkaz: stupně neklesají, pak cirkulantní soustava s determinantem M^t + (1+M)^t ≠ 0. (část)
- Monks (2025, JIS): rodina T_{A,B}(f) = (Af + B)/q na F₂[[q]], všechna konjugovaná s 2-adickým 3x+1. Pro T_{1,1+q²} skončí každá polynomiální dráha v 2-cyklu {1, q} nebo v pevném bodě 0 či 1+q (Thm 5). (plný text)

**Hlavní myšlenka důkazu** (Snapp–Tracy, plný text). Stupeň nikdy neroste. Lichý krok stupeň zachová, sudý ho sníží. Polynomů daného stupně je konečně mnoho, takže dráha skončí v cyklu. V cyklu je pořád f(0) = 1. Porovnání koeficientů pak dá a_1 = a_2 = … = 0, tedy f = 1.

**Stejný důkaz přes rovnici cyklu** (moje formulace, dokázáno; pravděpodobně folklor). Pro slovo w délky k s u lichými kroky platí přesně jako u celých čísel:

  f · (x^k − (x+1)^u) = S(w),  S(w) = Σ_i (x+1)^{u−1−i} · x^{a_i}.

Platí a_i ≤ k − u + i, proto deg S(w) ≤ k − 1. Je-li u < k, má levá strana stupeň k + deg f ≥ k. To nejde. Zbývá u = k (samé liché kroky). Pak S = ((x+1)^k − x^k)/((x+1) − x) a f = −1 = 1.

**Který krok selže nad Z.**
- *Stupeň neroste*: obdoba je |x+1| = |x|, tedy „log₂ 3 = 1“. Nad Z je 3 > 2. Lichý krok číslo zvětší.
- *Žádné krácení*: deg(x^k − (x+1)^u) = max(k, u). To je ultrametrická nerovnost. Nad Z může být |2^k − 3^u| mnohem menší než 3^u. Kladná dolní mez je jen Bakerova, |2^k − 3^u| ≥ 3^u/k^C.
- *Jednotky*: ve F₂ je jediná nenulová konstanta. Viz 2.2.

**Rozdíl +1 / −1.** Neexistuje, protože −1 = +1. Navíc celočíselný stín je spíš 3n−1 (oddíl 3.2).

### 2.2 Polynomy nad F_q, q ≥ 3 (vyřešeno: cykly existují)

**Věta** (Snapp–Tracy 2008, Thm 2.5, plný text). Pro T(f) = ((x+1)f − f(0))/x nad Z_n[x] existuje netriviální cyklus pro každé n ≠ 2. Pro prvočíslo p je T^p(x^{p−1} + 1) = x^{p−1} + 1.

**Věta** (Behajaina–Paran 2023, FFA 91; 2024, arXiv 2312.00390, Thm 2.12; část). Nad F_q charakteristiky p (nezkrácená forma) je q − 1 cyklů délky 2 a ((q−1)^{p^k} − (q−1)^{p^{k−1}})/p^k cyklů délky 2p^k. Periodický polynom stupně d má k = 1 + ⌊log_p d⌋. Každý polynom stupně d je periodický nejpozději po pd(d+1) − d krocích. Nad libovolným okruhem kladné charakteristiky je každý polynom nakonec periodický.

**Moje kontrola** (`fq_cykly.py`, spočítáno). Výčtem všech polynomů (zkrácená forma, cyklus délky p^k):

| q | stupně | nalezené cykly (délka: počet) | vzorec BP |
|---|---|---|---|
| 2 | 0–15 | 1: 1 | jen pevný bod 1 |
| 3 | 0–8 | 1: 2, 3: 2, 9: 56 | 2, 2, 56 |
| 4 | 0–7 | 1: 3, 2: 3, 4: 18, 8: 810 | 3, 3, 18, 810 |
| 5 | 0–4 | 1: 4, 5: 204 | 4, 204 |

Případ q = 4 je důležitý. Charakteristika je 2, tedy −1 = +1, a přesto cykly existují. Pro q = 2 je vzorec nula jen proto, že (q − 1) = 1: jediný vektor bez nul je vektor samých jedniček. **Důkaz nad F₂ tedy nestojí na −1 = +1, ale na tom, že F₂* = {1}.** V jazyce rovnice cyklu: pro samé liché kroky je S = Σ_i c_i (x+1)^{k−1−i} x^i s konstantami c_i ∈ F_q*. Ve F₂ jsou všechny c_i = 1, jinde jsou volné.

**Rozdíl +1 / −1.** Nevzniká. Konstanta −f(0) je určena jednoznačně. Násobení jednotkou komutuje s T (oddíl 3.1).

### 2.3 Polynomy v charakteristice 0 (vyřešeno, opačný problém)

**Věta** (Behajaina–Paran 2024, Thm 1.1(1), Prop. 2.8; část). Nad okruhem charakteristiky 0 má T jen cykly (0) a (a, ax). Netriviální cykly nejsou. Nad Z ale T^{2k}(x+1) = x + k + 1, takže existují neomezené dráhy.

**Proč.** Lichý krok přičte k předposlednímu koeficientu vedoucí koeficient. V charakteristice 0 se nikdy nevrátí. Cykly zakáže, ale divergenci vyrobí.

**Rozdíl +1 / −1.** Nevzniká (stejná ekvivariance jako v 2.2).

### 2.4 2-adická čísla a mocninné řady (vyřešeno, ale „všechno je cyklus“)

**Věty.** T na Z₂ je konjugované s posunem (Lagarias 1985, Bernstein 1994). Každé periodické paritní slovo má právě jeden racionální cyklus (Böhm–Sontacchi; Lagarias 1990, Thm 2.1, plný text). Behajaina–Paran (2024) spočítali cykly nezkrácené mapy na Z₂: Z_n = (1/n) Σ_{d|n} μ(d)(φ^{n/d} + ψ^{n/d}), φ, ψ = (1 ± √5)/2. Monks (2025) ukázal, že T_q na F₂[[q]] je konjugované s T na Z₂.

**Proč to nepomáhá.** Je to přesně no-go „každé slovo je cyklem 3x+d“. Znaménko d nehraje roli: Lagarias (1990, s. 40) poznamenává, že T_{−k} a T_k jsou v podstatě totéž zobrazení, protože T_k(n) = −T_{−k}(−n), a dál bere jen k ≥ 1.

### 2.5 q-analogie (Monks 2025)

**Věta** (plný text). Pro liché A, B ∈ F₂[[q]] je T_{A,B} konjugované s T. Pro T_{1,1+q²} odpovídají kladná čísla, jejichž dráha obsahuje 1, právě polynomům. Collatz platí, právě když konjugace H pošle každé kladné celé číslo na polynom (Conj. 6).

**Hodnocení.** Přesné přeformulování. Monks sám poznamenává, že T_q má pevný bod 1, kdežto T má 2-cyklus {1, 2}, takže polynomy a kladná čísla nejsou konjugované přirozenou bijekcí. Znaménko vidí jen konjugace H, ne zobrazení na F₂[[q]].

### 2.6 Okruhy celých čísel číselných těles (obdoba neplatí)

- Kionke (2015, arXiv 1511.05893; část): pro C(z) = z/√2 nebo (3z+1)/√2 na Z[√2] mají body v „krotkém kuželu“ (2. a 4. kvadrant vzhledem k oběma vnořením) divergentní dráhy. Dolní hustota divergentních bodů je aspoň 1/2. Přímé zobecnění Collatzovy domněnky na okruhy celých čísel K ≠ Q neplatí.
- Gaussova celá čísla: Joseph (1998, Fibonacci Quart.), Kucinski (2000, nepublikovaný preprint). Znám jen z citací u Kionkeho. Nečetl jsem.
- Matthewsova–Wattsova domněnka (součin násobitelů < d^d ⇒ každá dráha nakonec periodická) je pořád domněnka, ne věta. Kionke ukazuje, že ve vyšší dimenzi neplatí.

**Znaménko.** V reálném kvadratickém tělese je negace symetrie, která prohazuje kvadranty 1 ↔ 3 a 2 ↔ 4. Volba d = ±1 je zase jen volba kuželu.

### 2.7 Racionální čísla s lichým jmenovatelem (část vyřešena)

Zdroj: Lagarias, *The set of rational cycles for the 3x+1 problem*, Acta Arith. 56 (1990). Četl jsem s. 33–45 (sken).

- Thm 2.1: každé slovo v dává jediný racionální cyklus x(v) = N(v)/(2^n − 3^l).
- Racionální cykly se jmenovatelem k odpovídají celočíselným cyklům 3x+k. Lagarias formuluje dvě domněnky: každé k ≡ ±1 (mod 6) má primitivní cyklus; a má jich konečně mnoho. Obě jsou otevřené.
- Thm 3.1: pro nekonečně mnoho k nemá 3x+k primitivní cyklus délky ≤ (5/4)·k^{1/3}.
- Thm 3.3: pro nekonečně mnoho k má 3x+k aspoň k^{1 − c/log log k} krátkých primitivních cyklů.
- Thm 3.4: kladné n₀, které leží v primitivním cyklu jednoho 3x+k, leží v primitivních cyklech nekonečně mnoha 3x+k.
- **Thm 3.5: záporné n₀ neleží v primitivním cyklu žádného 3x+k s k > |n₀|.** Důkaz: pro x(v) < 0 je N(v) ≥ 3^l − 2^l ≥ |D(v)|, tedy x(v) ≤ −1, rovnost jen pro v = 1^n.

Další (sekundárně): Belaga a Mignotte (1998) ověřili domněnky pro d ≤ 19 999. Pro pevné d a pevný počet lichých členů je cyklů 3x+d konečně mnoho (Belaga; krátký důkaz Kaneda 2015, z Bakerovy věty). Brent (2002, abstrakt) navrhuje nekonečnou třídu jmenovatelů s „přesnou obdobou“ Collatzovy domněnky. Je to jen návrh.

**Znaménko.** Věta 3.5 je jediná *dokázaná* znaménková asymetrie, kterou jsem našel. Přeloženo: **každý prvek kladného cyklu 3x−k je ≥ k**, rovnost jen v pevném bodě k. Pro 3x+k to neplatí, např. 3x+5 má cyklus 1 → 4 → 2 → 1. Lagarias sám píše, že cykly přes −1, −5, −17 jsou ve vztahu ke všem k „výjimečné“, kdežto cyklus přes 1 ne.

**Moje kontrola** (`lagarias_asymetrie.py`, spočítáno, přesné zlomky). Věta 3.5 platí pro všech 65 535 slov délky n ≤ 16. Navíc „velikostní filtr“: aby cyklus ležel v kladných celých číslech, musí mít všechny rotace |x(v)| ≥ 1. Pro n = 16 to splňuje 830 z 3681 kladných náhrdelníků (asi 23 %), ale všech 434 záporných náhrdelníků (100 %). Pro n = 4 … 16 se kladný podíl pohybuje mezi 10 % a 40 %, záporný je vždy 100 %.

**Proč to nepomůže dokázat Collatze.** Velikostní filtr vyplývá z dělitelnosti (celé kladné n je vždy ≥ 1). Je to jen heuristický faktor v očekávaném počtu cyklů. A asymetrie mluví ve prospěch cyklů na straně −1, ne proti cyklům na straně +1.

### 2.8 Dvourozměrné rekurence se znaménky (část vyřešena)

**Rodina** (Amleh–Grove–Kent–Ladas, J. Math. Anal. Appl. 223 (1998); Clark–Lewis 1995). Značení podle Lagariasovy bibliografie (plný text hesla):

  x_{n+1} = (α x_n + β x_{n−1})/2, když x_n + x_{n−1} je sudé; jinak x_{n+1} = γ x_n + δ x_{n−1};  α, β, γ, δ ∈ {−1, +1}.

**Výsledky** (sekundárně, Lagariasova bibliografie a Zeilberger 2009). Dualita (α, β, γ, δ) ↔ (−α, β, −γ, δ) přes x_n ↦ (−1)^n x_n zredukuje 16 voleb na 8 tříd. Z nich (1, 1, 1, 1) má neomezené dráhy, pět dalších je vyřešeno (všechny dráhy nakonec periodické, cykly vypsané) a dvě jsou otevřené: (1, −1, 1, 1) a (1, −1, −1, −1). Zeilberger (2009, plný text) zautomatizoval důkazovou metodu a dokázal 144 z 256 obecnějších rekurencí. Dva otevřené případy nedokázal.

**Hlavní myšlenka důkazu.** (1) Lineární omezenost |x_n| ≤ c₁|x_{−1}| + c₂|x_0| indukcí přes soustavu nerovností. (2) Paritní slova možných cyklů tvoří regulární jazyk s několika parametry. (3) Cyklus znamená M_w v = v pro součin matic, tedy det(M_w − I) = 0. To je obecně nenulový exponenciální polynom v parametrech.

**Který krok selže pro 3n ± 1.**
- Krok (1): lineární mez neplatí. Pro d = +1 je T^m(2^m − 1) = 3^m − 1, pro d = −1 je T^m(2^m + 1) = 3^m + 1. Tedy růst ≈ n^{log₂ 3} pro obě znaménka.
- Krok (3): rekurence AGKL jsou homogenní. Afinní 3n + d po homogenizaci (n, 1) ↦ ((3n + d)/2, 1) má matici s vlastním číslem 1 vždy. Determinant je tedy pro každé slovo nulový a krok nic nevyloučí. To je jen jiný zápis známého faktu „každé slovo je racionální cyklus“ (preformulování).

**Moje výpočty** (`agkl_znamenka.py`, `agkl_overeni.py`, spočítáno, přesná celá čísla). Počáteční dvojice |a|, |b| ≤ N, gcd(a, b) = 1.

| (α,β,γ,δ) | cykly pro N = 40 (délky) | únik nad 10^30 |
|---|---|---|
| (1,1,1,1) | 1, 1 | 3858 startů |
| (1,1,1,−1) Clark–Lewis | 1, 1, 6 | 0 |
| (1,1,−1,1) | 1, 1, 4, 4, 6 | 0 |
| (1,1,−1,−1) | 1, 1, 3, 3 | 0 |
| (1,−1,1,1) otevřený | 3, 3, 10 | 0 |
| (1,−1,1,−1) | 6 | 0 |
| (1,−1,−1,1) | 8 | 0 |
| (1,−1,−1,−1) otevřený | 3, 3, 4, 4, 33, 33 | 0 |

(Duální případy dávají stejná data, cyklus délky 33 a jeho negace se u duálu spojí do jednoho cyklu délky 66.) Výsledky souhlasí s publikovanými seznamy. Jen u (1, −1, 1, −1) uvádí bibliografie „dva“ cykly, já našel jeden 6-cyklus; ten je symetrický vůči negaci, takže jde nejspíš o způsob počítání.

**Nové cykly v otevřeném případě (1, −1, 1, 1).** Pravidlo: x_{n+1} = (x_n − x_{n−1})/2 při sudém součtu, x_{n+1} = x_n + x_{n−1} při lichém. AGKL domněnkově tvrdili, že jediné cykly jsou (0, 1, 1), (0, −1, −1) a 10-cyklus (2, 5, 7, 1, −3, −2, −5, −7, −1, 3). Pro N = 2000 jsem našel navíc **dva cykly délky 70** (každý symetrický vůči negaci, max |x| = 1251 a 1491) a **dva cykly délky 336** (navzájem opačné, max |x| = 5331). Každý cyklus je přímo ověřený dosazením. Objeví se až pro starty s max(|a|, |b|) > 100, což vysvětluje, proč je hledání do 100 nenašlo. Pro (1, −1, −1, −1) nic nového do N = 2000. Uniklé dráhy: žádné.

Status: spočítáno. V literatuře, kterou jsem četl (Zeilberger 2009, Lagariasovy bibliografie I a II), tyto cykly nejsou. Novějších 25 let literatury o diferenčních rovnicích jsem neprocházel. Pro Collatze je to jen poučení: v modelu se znaménky „úplný seznam cyklů“ z malého hledání nebyl úplný. Stejně jako 17-cyklus u 3n−1.

### 2.9 Collatzovská zobrazení s dokázanou konvergencí

- **Kontrakce.** Když je každý násobitel menší než modul, je |T(n)| < |n| pro velká |n|. Pak je každá dráha nakonec periodická a cykly najde konečný výpočet. Funguje pro obě znaménka stejně. Rozdíl je jen v seznamu cyklů, což je falešné rozlišení typu (c).
- **Diskretizované rotace.** Clark (2006, abstrakt) tvrdí, že všechna řešení y_{n+1} = ⌈a y_n⌉ − y_{n−1} jsou periodická pro |a| < 2, a ≠ 0, ±1. Pro a = 3/2 je to „druhořádová obdoba 3x+1“ (Lagarias, bibliografie II). Novější literatura (Vivaldi 2006; Akiyama–Pethő; Akiyama–Mance) ale uvádí obecnou domněnku periodicity pro |λ| < 2 jako otevřenou. Stav Clarkova obecného tvrzení je tedy sporný, neověřoval jsem ho. Myšlenka: zobrazení (y_{n−1}, y_n) ↦ (y_n, ⌈a y_n⌉ − y_{n−1}) je bijekce Z², a omezená bijekce je periodická. Collatzovo zobrazení prosté není. Znaménko: ⌈−t⌉ = −⌊t⌋, takže verze se zaokrouhlením nahoru a dolů jsou konjugované negací.
- **Matthewsova–Wattsova domněnka** pro součin násobitelů < d^d je otevřená (viz 2.6). Kurtz–Simon (2007): obecná otázka je Π⁰₂-úplná.

### 2.10 Conwayovy permutace (otevřené)

- *Amuzikální permutace* (Conway 1972): n ↦ 3n/2 (n sudé), (3n+1)/4 (n ≡ 1 mod 4), (3n−1)/4 (n ≡ 3 mod 4). Otevřené: je dráha čísla 8 nekonečná? (Conway 2013; OEIS A028393; sekundárně.)
- *Původní Collatzova permutace*: n ↦ 2n/3, (4n−1)/3, (4n+1)/3 podle n mod 3. Také otevřená.
- Conway (1972): zobecněná Collatzova zobrazení simulují libovolný počítač; Kurtz–Simon (2007): Π⁰₂-úplnost.

**Znaménko.** Obě permutace používají „vyvážené“ zbytky ±1 a jsou liché: μ(−n) = −μ(n). Varianta s opačným znaménkem je tedy totéž zobrazení. Přesto jsou otevřené. Symetrie znaménka úlohu nezjednoduší.

### 2.11 Mahlerův problém 3/2 ve funkčních tělesech

- Mahler (1968): existuje ξ > 0 s {ξ(3/2)^n} ∈ [0, 1/2) pro všechna n? Otevřené. Mahler ukázal, že posloupnost ⌊ξ(3/2)^n⌋ se řídí krokem typu g ↦ ⌈3g/2⌉ (sekundárně).
- Funkční tělesa: Allouche–Deshouillers–Kamae–Koyanagi (2001; sekundárně): rozdělení posloupnosti {(P/Q)^n} je v konkrétních případech Diracova míra v 0 nebo spojitá míra. Loquias–Mkaouar–Scheicher–Thuswaldner (2016, Thm 8.1; plný text oddílu 8): obdoba věty Akiyamy–Frougny–Sakarovitche pro deg P > deg Q.
- **Moje poznámka** (dokázáno, triviální). Přímá obdoba 3/2 je P/Q = (x+1)/x. Ta má |P/Q| = 1, protože deg(x+1) = deg x. Pak každé α s |α| < 1/2 splňuje |{α(P/Q)^n}| = |α| < 1/2 pro všechna n. Obdoba „Z-čísel“ tedy existuje triviálně. Je to stejná degenerace „log₂ 3 = 1“, která dělá snadnou úlohu nad F₂[x]. Nedegenerovaná obdoba potřebuje deg P > deg Q, a ta už není přímým obrazem 3/2.

## 3. Proč žádná nearchimédovská obdoba nevidí znaménko

### 3.1 Tvrzení (slepota ke znaménku)

*Tvrzení A* (dokázáno, elementární; pravděpodobně folklor). Buď R = F_q[x], π = x a a ∈ R s a(0) ≠ 0. Collatzovské zobrazení má tvar T(f) = f/x pro f(0) = 0 a T(f) = (a f + c)/x jinak, kde c ≡ −a(0) f(0) (mod x). Požadujeme-li deg c < deg x (nejmenší zástupce), je c = −a(0) f(0) určeno jednoznačně. Pak T(u f) = u T(f) pro každou jednotku u ∈ F_q*.

*Důkaz.* Jednoznačnost: zbytky modulo x stupně < 1 jsou konstanty, a dvě konstanty shodné mod x jsou si rovny. Ekvivariance: (a·uf − a(0)·u f(0))/x = u·(af − a(0)f(0))/x. ∎

*Důsledek.* Nad F_q[x] existuje pro dané a jediné přirozené zobrazení. „Varianta se znaménkem“ T_c(−f) = −T_{−c}(f) nedává nic nového, protože −1 je jednotka a T s ní komutuje. Množiny polynomů se stejným vedoucím koeficientem jsou invariantní a násobení jednotkou je navzájem konjuguje. Neexistuje „kladný kužel“, který by negace nezachovávala.

*Srovnání se Z.* Modulo 2 má třída 1 dva zástupce nejmenší absolutní hodnoty, +1 a −1. To je archimédovský jev. Pro lichý modul p jsou vyvážené zbytky jednoznačné a zobrazení n ↦ ((p+1)n − r)/p s vyváženým zbytkem r je liché. Stejně tak u Conwayových permutací v 2.10 jsou liché třídy ±1 (mod 4), resp. ±1 (mod 3), s jednoznačným vyváženým zástupcem. V této třídě zobrazení tedy rozdíl 3n+1 / 3n−1 vzniká, jen když platí současně (i) archimédovská absolutní hodnota, (ii) zbytková třída se dvěma nejmenšími zástupci (u Z jen sudý modul) a (iii) invariantní kužel (kladná čísla), který negace nezachovává. Žádná obdoba v oddílech 2.1–2.5 a 2.11 nesplňuje (i).

### 3.2 Celočíselný stín F₂[x] je 3n−1

*Lemma B* (dokázáno; ověřeno v `hmyz_stin.py`). Ztotožněme f ∈ F₂[x] s n = f(2). Pro liché n odpovídá polynomiálnímu kroku číslo H(n) = ((n XOR 2n) − 1)/2. Protože n XOR 2n = 3n − 2·(n AND 2n), platí

  H(n) = T_{−1}(n) − (n AND 2n).

Tedy H(n) ≤ T_{−1}(n) < T_{+1}(n). Rovnost H(n) = T_{−1}(n) nastane, právě když n nemá ve dvojkovém zápisu dvě sousední jedničky. H(n) = T_{+1}(n) nenastane nikdy. (Pro lichá n < 2^22: 17 711 rovností s T_{−1}, což je Fibonacciho číslo, a 0 s T_{+1}.) Důvod: „+1“ ve F₂[x] jen vynuluje poslední bit, a to je v celých číslech odečtení 1.

*Lemma C* (dokázáno, viz 2.1). Ve F₂[x] přežije z rovnice cyklu jen slovo 1^k. Jeho celočíselná obdoba je n = d·S(1^k)/(2^k − 3^k) = −d. Pro 3x+1 je to pevný bod −1 (záporný), pro 3x−1 pevný bod +1. Všechna slova s u < k zabije nerovnost stupňů. Mezi nimi je i slovo 10 triviálního cyklu {1, 2} čísla 3n+1: ve F₂[x] by bylo f·(x² + x + 1) = 1, což nejde. V Z je n·(4 − 3) = 1, tedy n = 1.

*Výklad.* Věta HMYZ je ve slovníku „kladná čísla ↔ polynomy“ tvrzením „jediný cyklus je pevný bod 1“. To je tvar tvrzení o 3n−1 (nepravdivého: má cykly přes 5 a 17), ne o 3n+1 (které má cyklus {1, 2}). Monks (2025) si všiml stejného nesouladu (pevný bod 1 proti 2-cyklu). Vysvětlení přes rovnici cyklu jsem v literatuře nenašel. Pravděpodobně je to folklor.

*Co z toho plyne.* Každý kladný cyklus 3n+1, i triviální, potřebuje archimédovské krácení: |2^k − 3^u| musí být malé vůči S(w). Obdoba nad F₂[x] krácení zakazuje úplně, proto je triviální. Zajímavá obdoba by musela krácení povolit, ale kontrolovaně. V Z tuto kontrolu dává jen Bakerova teorie, a to je známá cesta (Steiner, Simons–de Weger; typ (c)).

## 4. Hledání ideálního modelu

Ideální model: −1 ≠ +1, jedna verze dokázaná, druhá má cykly, a důkaz selže právě kvůli znaménku.

**Co jsem našel.**
- Nearchimédovské obdoby (2.1–2.5, 2.11): znaménko neexistuje (Tvrzení A).
- Archimédovské obdoby s dokázanou dynamikou: kontrakce a diskretizované rotace (2.9), dvourozměrné homogenní rekurence (2.8). Důkaz je tam vždy typu „omezenost + konečný výčet cyklů“. Znaménko mění jen seznam cyklů, ne dokazatelnost.
- Rodina AGKL je nejbližší: znaménka koeficientů rozhodují mezi „dokázáno“ a „otevřeno se sporadickými cykly“. Ale nemá aditivní konstantu, takže to není model pro d = ±1.
- Lagarias, Věta 3.5: dokázaná asymetrie, ale ve prospěch strany −1.
- Z[√2], Z[i]: obdoba neplatí kvůli divergenci.

**Meta-pozorování** (hypotéza o stavu literatury, ne věta). Ve všech vyřešených obdobách, které jsem našel, je důkaz jednoho ze dvou typů: (i) kontrakce nebo lineární omezenost, pak konečný výčet; (ii) nearchimédovský stupeň. Typ (i) rozliší znaménka jen konečným výpočtem, tedy falešně (filtr c). Typ (ii) znaménko nevidí (Tvrzení A). Mechanismus, který by rozlišil 3n+1 od 3n−1 jinak, jsem v žádné obdobě nenašel.

**Co by ideální model potřeboval.** Archimédovskou velikost s krácením (jinak zmizí i triviální cyklus), invariantní kužel bez symetrie negace a zobrazení, které není prosté ani kontrahující. To jsou přesně vlastnosti Z. Možný směr pro další práci (hypotéza): reálná kvadratická tělesa omezená na „divoký“ kužel (Kionke). Tam negace prohazuje kvadranty 1 a 3, takže d = ±1 odpovídá volbě kuželu. Dalo by se počítačem porovnat strukturu cyklů v obou kuželech. Nevím, zda by to vedlo k něčemu dokazatelnému.

## 5. Tabulka nápadů

| Nápad | Kde vstupuje +1 | Filtr | Stav | Skóre |
|---|---|---|---|---|
| F₂[x] (HMYZ, Snapp–Tracy) a důkaz přes rovnici cyklu | nikde (−1 = +1) | neprojde | známé z literatury; přepis dokázán | 1 |
| F_q[x], q ≥ 3, i F₄: cykly existují, důkaz nad F₂ stojí na F₂* = {1} | nikde | neprojde | známé (BP); spočítáno | 1 |
| Tvrzení A: nearchimédovské obdoby jsou slepé ke znaménku | chybí druhý nejmenší zástupce zbytku | neprojde (vysvětluje proč) | dokázáno, asi folklor | 1 |
| Lemma B, C: stín F₂[x] je 3n−1; F₂[x] zabije i cyklus {1, 2} | krácení 4 − 3 = 1 je archimédovské | částečně | dokázáno; spočítáno | 1 |
| Lagarias 1990, Věta 3.5 a velikostní filtr | S(w) > 0 a znaménko 2^k − 3^u | projde, ale mluví pro stranu −1 | známé; spočítáno | 1 |
| Racionální cykly 3x+k (Lagarias Thm 3.1–3.4, Belaga–Mignotte, Kaneda) | symetrie T_{−k}(n) = −T_k(−n) | neprojde | známé z literatury | 1 |
| AGKL 2D rodina: nové cykly délky 70 a 336 v otevřeném případě | znaménka koeficientů (ne konstanta d) | neprojde (lineární omezenost selže pro obě d) | spočítáno | 1 |
| Homogenní vs afinní (determinant AGKL je pro Collatze vždy 0) | vlastní číslo 1 pro každé d ≠ 0 | neprojde | přeformulování | 0 |
| Z[√2], Z[i] (Kionke, Joseph, Kucinski) | volba kuželu | nelze použít (obdoba neplatí) | známé z literatury | 0 |
| q-analogie (Monks 2025) | jen v konjugaci H | neprojde | přeformulování | 0 |
| Mahler 3/2 ve funkčních tělesech | nikde; deg(x+1) = deg x, takže (x+1)/x má velikost 1 | nelze použít | známé; poznámka dokázána | 0 |
| Conwayovy permutace | vyvážené zbytky, liché zobrazení | nelze použít | otevřené (kontrola stavu) | 0 |
| Diskretizované rotace, Clark 2006 | ⌈·⌉ vs ⌊·⌋ konjugované | neprojde | sporný stav | 0 |
| Meta: vyřešené obdoby = kontrakce nebo nearchimédovský stupeň | – | – | hypotéza o literatuře | 1 |

## 6. Soubory

Všechny skripty používají přesnou celočíselnou aritmetiku (Python int, Fraction). Každý běží pod 2 minuty na jednom jádře.

- `fq_cykly.py` → `fq_cykly_vystup.txt`: cykly nad F₂, F₃, F₄, F₅ a srovnání se vzorcem Behajaina–Paran.
- `lagarias_asymetrie.py` → `lagarias_asymetrie_vystup.txt`: Věta 3.5 pro n ≤ 16, velikostní filtr, celočíselné body.
- `hmyz_stin.py` → `hmyz_stin_vystup.txt`: Lemma B pro lichá n < 2^22. (Druhý řádek výstupu, shoda celých drah, je triviální: shodují se jen mocniny dvojky.)
- `agkl_znamenka.py` → `agkl_znamenka_vystup_N40.txt`, `agkl_otevrene_N500.txt`: 16 voleb znamenek.
- `agkl_overeni.py` → `agkl_overeni_vystup.txt`: kontrola známých cyklů (10, 33) a výpis nových (70, 336) pro N = 2000.

Spuštění: `cd` do této složky, `nice python3 <skript>.py` (u `agkl_znamenka.py` volitelně `N` a volba znamenek, např. `500 1,-1,1,1`).

Sousední složka `../f2x-dukaz` se podrobně věnuje důkazu nad F₂[x], obdobám s pevnou konstantou nad F_p a omezenému přenosu. Tady to neopakuji.

## 7. Zdroje

Plný text nebo jeho podstatná část:
- K. Hicks, G. L. Mullen, J. L. Yucas, R. Zavislak, A polynomial analogue of the 3n+1 problem, Amer. Math. Monthly 115 (2008) 615–622. **Nečetl jsem**, znám ze Snapp–Tracy a z abstraktů navazujících prací.
- B. Snapp, M. Tracy, The Collatz problem and analogues, J. Integer Seq. 11 (2008), Art. 08.4.7. **Plný text.** https://cs.uwaterloo.ca/journals/JIS/VOL11/Snapp/snapp.pdf
- K. G. Monks, On q-analogs of the 3x+1 dynamical system, J. Integer Seq. 28 (2025), Art. 25.6.8; arXiv 2508.10153. **Plný text** (do s. 7).
- A. Behajaina, E. Paran, The Collatz map analogue in polynomial rings and in completions, arXiv 2312.00390 (2024). **Část** (věty a poznámky, přes HTML). Starší: The Collatz problem in F_p[x] and F_p[[x]], Finite Fields Appl. 91 (2023) 102265, **nečetl jsem**.
- J. C. Lagarias, The set of rational cycles for the 3x+1 problem, Acta Arith. 56 (1990) 33–53. **Část** (s. 33–45, sken). https://doi.org/10.4064/aa-56-1-33-53
- D. Zeilberger, Teaching the computer how to discover(!) and then prove(!!) … analogs of Collatz's notorious 3x+1 conjecture, arXiv 0903.4050 (2009). **Plný text.**
- J. C. Lagarias, The 3x+1 problem: an annotated bibliography (1963–1999), arXiv math/0309224 (heslo AGKL, **plný text hesla**); II (2000–2009), arXiv math/0608208 (heslo Clark 2006, **plný text hesla**).
- S. Kionke, A geometric approach to divergent points of higher dimensional Collatz mappings, arXiv 1511.05893 (2015). **Část** (úvod, hlavní věta, příklad Z[√2]).
- M. J. C. Loquias, M. Mkaouar, K. Scheicher, J. M. Thuswaldner, Rational digit systems over finite fields and Christol's theorem, arXiv 1512.07824 (2016). **Úvod a oddíl 8.**
- L. H. Gallardo, O. Rahavandrainy, A variant of Collatz's conjecture over binary polynomials, arXiv 2510.07530 (2025). **Část** (věta a idea důkazu, přes HTML).

Jen abstrakt nebo sekundárně:
- D. Nichols, Analogues of the 3x+1 problem in polynomial rings of characteristic 2, arXiv 1610.02545; Experimental Math. (abstrakt).
- G. Alon, A. Behajaina, E. Paran, On the stopping time of the Collatz map in F₂[x], arXiv 2401.03210 (abstrakt).
- M. Inselmann, On the average stopping time of the Collatz map in F₂[x], arXiv 2401.12781 (abstrakt).
- A. M. Amleh, E. A. Grove, C. M. Kent, G. Ladas, On some difference equations with eventually periodic solutions, J. Math. Anal. Appl. 223 (1998) 196–215 (sekundárně).
- D. Clark, J. T. Lewis, A Collatz-type difference equation, Congr. Numer. 111 (1995) (sekundárně).
- D. Clark, Periodic solutions of arbitrary length in a simple integer iteration, Adv. Difference Equ. 2006, 35847 (abstrakt).
- S. Akiyama, A. Pethő, Discretized rotation has infinitely many periodic orbits, arXiv 1206.3868; Akiyama–Brunotte–Pethő–Steiner, Periodicity of certain piecewise affine planar maps, arXiv 0704.3674 (jen informace o otevřenosti domněnky, ze shrnutí vyhledávání).
- E. G. Belaga, M. Mignotte, Embedding the 3x+1 conjecture in a 3x+d context, Experiment. Math. 7 (1998) (sekundárně); M. Kaneda, Fibonacci Quart. 53 (2015) (sekundárně).
- B. Brent, 3x+1 dynamics on rationals with fixed denominator, arXiv math/0204170 (abstrakt).
- J. H. Conway, Unpredictable iterations (1972); On unsettleable arithmetical problems, Amer. Math. Monthly 120 (2013) (sekundárně); OEIS A028393.
- J.-P. Allouche, J.-M. Deshouillers, T. Kamae, T. Koyanagi, Automata, algebraicity and distribution of sequences of powers, Ann. Inst. Fourier 51 (2001) (sekundárně, přes Loquias a kol.).
- S. A. Kurtz, J. Simon, The undecidability of the generalized Collatz problem, TAMC 2007 (sekundárně).
- J. A. Joseph (1998), G. I. Kucinski (2000): obdoby nad Z[i], jen citace u Kionkeho.
