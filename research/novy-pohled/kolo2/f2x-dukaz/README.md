# Směr 3: Collatz nad F₂[x], úplný důkaz a místo, kde se láme

Složka: `research/novy-pohled/kolo2/f2x-dukaz`. Bez webu, vše vlastní výpočet a úvaha.
Kontrolu původnosti udělá později někdo jiný. U každého tvrzení je štítek:
**[dokázáno]** (důkaz je tady), **[spočítáno]** (přesná aritmetika, skript je tady),
**[hypotéza]**, **[přeformulování]**, **[známé z literatury]** (podle rešerše
`../../literatura.md`, oddíl 9; články jsem sám nečetl).

## Shrnutí v pěti větách

1. Nad F₂[x] je důkaz krátký: stupeň polynomu nikdy neroste, sudý krok ho sníží o 1
   a běh lichých kroků trvá nejvýš tolik kroků, kolik je stupeň. Dostaneme mez
   d(d+3)/2 kroků, ověřenou na všech 2 097 151 polynomech stupně ≤ 20 [dokázáno, spočítáno].
2. Rozložil jsem důkaz na 9 kroků. V Z platí všechny kroky, které nepotřebují velikost
   čísla (2-adické kroky), a to stejně pro 3n+1 i 3n−1. Selže jediný krok: „lichý krok
   nezvětší velikost“. V Z zvětší číslo zhruba 3/2krát, protože |3| > |2|.
3. Rozdíl mezi +1 a −1 se poprvé objeví ve stejném kroku, ale jen jako malá oprava
   log₂(1 + d/(3n)) řádu 1/n. Navíc přirozený obraz zobrazení z F₂[x] v přirozených
   číslech je **3n−1** (zaokrouhlení dolů), ne 3n+1 (zaokrouhlení nahoru). Důkaz z F₂[x]
   tedy „míří“ na 3n−1, které cykly má.
4. Experimenty: nad F_p[x] (p liché) může rozdíl ±1 nastat jen v některých stupních
   a umím přesně říct ve kterých [dokázáno]; směr rozdílu ale není stálý [spočítáno]. U aritmetiky
   s přenosem useknutým po c pozicích je hranice přesně c = 2: pro c ≤ 1 jdou všechny
   dráhy do 0 nebo 1 [dokázáno], pro c = 2 se objeví falešné cykly a dráha, která
   (podle výpočtu) diverguje [spočítáno, hypotéza].
5. Verdikt: F₂[x] je dobrá laboratoř, ale cestu k důkazu pro 3n+1 nedává.
   Celý obsah Collatzovy domněnky leží v jediném kroku (velikost), a ten je pro +1
   i −1 stejný až na člen řádu 1/n. Nejvyšší skóre nápadů: 1.

---

## 0. Značení

**Celá čísla.** Pro d = +1 nebo d = −1:
T_d(n) = n/2 pro sudé n, T_d(n) = (3n+d)/2 pro liché n.
Platí T₋₁(n) = −T₊₁(−n) pro všechna celá n (ověřeno ve skriptu `cela_cisla_kroky.py`, K5).
Velikost čísla měříme λ(n) = log₂|n|.

**Polynomy nad F₂.** Koeficienty jsou 0 a 1 a počítá se mod 2, takže 1 + 1 = 0 a −1 = +1.
„Dvojka“ je x, „trojka“ je x + 1. Polynom f je „sudý“, když x | f, tj. f(0) = 0.

T(f) = f/x, když x | f; jinak T(f) = ((x+1)f + 1)/x.

Polynom f = Σ bᵢxⁱ zapisujeme jako bitovou masku Σ bᵢ2ⁱ (tj. f(2) s koeficienty brány
jako celá čísla). Pak: sudý krok je posun `f >> 1` a lichý krok je **`f XOR (f >> 1)`**
(Grayův kód) [dokázáno: ((x+1)f+1)/x = f + (f+1)/x a (f+1)/x je `f >> 1`, protože
f+1 jen smaže bit 0].

---

## 1. Věta a důkaz nad F₂[x]

**Věta 1.** Nechť f ∈ F₂[x], f ≠ 0, d = deg f. Pak T^N(f) = 1 pro nějaké
N ≤ d(d+3)/2. Přesněji: trajektorie z f do 1 má přesně d sudých kroků
a nejvýš d(d+1)/2 lichých kroků. Polynom 1 je pevný bod: T(1) = ((x+1)+1)/x = 1.

Důkaz rozdělím na pět lemmat.

**Lemma 1 (T je dobře definované).** Když x ∤ f, pak f(0) = 1. Absolutní člen
polynomu (x+1)f + 1 je 1·f(0) + 1 = 1 + 1 = 0. Proto x | (x+1)f + 1 a T(f) je polynom.

**Lemma 2 (sudý krok).** Když x | f a f ≠ 0, pak deg T(f) = deg f − 1. (Dělení x posune
všechny exponenty o 1 dolů.)

**Lemma 3 (lichý krok zachová stupeň).** Když x ∤ f a deg f ≥ 1, pak deg T(f) = deg f.
Důkaz: stupeň součinu je součet stupňů (vedoucí koeficienty jsou 1 a 1·1 = 1), takže
deg((x+1)f) = deg f + 1 ≥ 2. Přičtení 1 nezmění vedoucí člen. Dělení x sníží stupeň o 1.

**Lemma 4 (vzorec pro běh lichých kroků).** Nechť f ≠ 1 je liché. Položme
m = ord_x(f+1), tj. největší m s x^m | f+1 (m ≥ 1, protože f+1 má nulový absolutní člen).
Pak f, T(f), …, T^{m−1}(f) jsou liché, T^m(f) je sudé a

  T^m(f) + 1 = (x+1)^m · (f+1)/x^m.

Důkaz: napišme liché f jako f = 1 + x·g. Pak
(x+1)(1 + xg) + 1 = x + x²g + xg (protože 1 + 1 = 0), tedy T(f) = 1 + (x+1)g, neboli
**T(f) + 1 = (x+1)(f+1)/x.** Je-li f + 1 = x^m·h s h(0) = 1, je T(f) + 1 = (x+1)·x^{m−1}·h.
Polynom (x+1)h má absolutní člen 1. Takže pro m ≥ 2 je T(f) zase liché
a ord_x(T(f)+1) = m − 1. Indukcí po m krocích dostaneme T^m(f) + 1 = (x+1)^m·h.
To má absolutní člen 1, takže T^m(f) má absolutní člen 0 a je sudé. ∎

**Lemma 5 (běh je krátký).** V Lemmatu 4 je m ≤ deg(f+1) = deg f. (Liché f ≠ 1 má
stupeň ≥ 1, takže f + 1 ≠ 0 a deg(f+1) = deg f.)

**Důkaz věty.** Podle Lemmat 2 a 3 stupeň podél trajektorie nikdy neroste a každý sudý
krok ho sníží přesně o 1. Polynomy stupně e ≥ 1 tvoří na trajektorii souvislý úsek:
(nejvýš jeden) běh lichých kroků a za ním sudý krok. Podle Lemmatu 5 má ten běh délku
nejvýš e, takže se z hladiny e vždy po nejvýš e + 1 krocích sestoupí na hladinu e − 1.
Hladina 0 obsahuje jediný nenulový polynom, totiž 1. Sudých kroků je tedy přesně d,
lichých nejvýš 1 + 2 + … + d = d(d+1)/2, celkem nejvýš d(d+3)/2. ∎

**Druhý, „lineární“ důkaz, že nad F₂ nejsou netriviální cykly.** Cyklus nemůže obsahovat
sudý krok (stupeň by se už nevrátil), je tedy čistě lichý. Lichý krok je lineární:
T(f) = f + (f >> 1), v koeficientech T(f)_j = f_j + f_{j+1}, tj. L = I + S
(S = posun dolů). Nad F₂ je L^{2^j} = I + S^{2^j} = I, jakmile 2^j > deg f. Čistě lichá
dráha tedy znamená, že všech 2^j čísel (L^i f)₀ = Σ_k C(i,k)·f_k (i = 0, …, 2^j − 1) je
rovno 1 (mod 2). Pascalova matice (C(i,k)) mod 2 je dolní trojúhelníková s jedničkami
na diagonále, tedy invertibilní, a konstantní posloupnost 1 je obrazem vektoru
(1, 0, 0, …), protože C(i,0) = 1. Tedy f = 1. [dokázáno] Pointa: **nad F₂ je jediný nenulový zbytek 1**
(F₂* = {1}). V oddílu 3b uvidíme, že nad F₃ a F₅ stejná lineární dynamika cykly má.

### Ověření výpočtem [spočítáno]

Skript `f2x_overeni.py` (numpy, bitové masky, přesně) prošel všechny nenulové polynomy
stupně ≤ 20 (2 097 151 kusů). Kontroluje: (a) všechny dojdou do 1; (b) počet kroků
≤ d(d+3)/2; (c) počet sudých kroků je přesně d; (d) lichý krok nemění stupeň;
(e) Lemma 4 (délka běhu i vzorec) pro všechna lichá f ≠ 1 stupně ≤ 16. Vše prošlo.
Doba běhu asi 1,5 s.

| d | nejvíc kroků | mez d(d+3)/2 | nejvíc lichých | průměr kroků |
|---|---|---|---|---|
| 1 | 2 | 2 | 1 | 1,50 |
| 2 | 4 | 5 | 2 | 3,00 |
| 3 | 7 | 9 | 4 | 4,75 |
| 5 | 13 | 20 | 8 | 8,31 |
| 10 | 29 | 65 | 19 | 17,90 |
| 15 | 48 | 135 | 33 | 27,86 |
| 19 | 68 | 209 | 49 | 35,83 |
| 20 | 71 | 230 | 51 | 37,83 |

Mez z důkazu je kvadratická. Skutečné maximum roste do d = 20 zhruba jako 3,5·d
a průměr jako 2d − 2 [spočítáno]. Mez tedy není ostrá. Lepší meze pro dobu zastavení
jsou podle rešerše předmětem článků z roku 2024 [známé z literatury, nečetl jsem].
Samotnou větu dokázali Hicks, Mullen, Yucas a Zavislak (2008) [známé z literatury];
výše uvedený důkaz jsem napsal sám a nevím, zda se shoduje s jejich.

---

## 2. Rozklad důkazu na kroky a jejich obdoba v Z

Celočíselná obdoba stupně je λ(n) = log₂ n (počet bitů). „Plati“ znamená, že tvrzení
v Z platí přesně; „přibližně“ znamená s chybou O(1) bitu nebo O(1/n).

| Krok | F₂[x] | Z, 3n+1 (n > 0) | Z, 3n−1 (n > 0) | Verdikt |
|---|---|---|---|---|
| K0 dobře definované | x \| (x+1)f + 1 pro liché f | 2 \| 3n+1 | 2 \| 3n−1 | platí obě |
| K1 velikost je „valuace“ | deg(fg) = deg f + deg g, deg(f+g) ≤ max | λ(ab) = λ(a)+λ(b), ale λ(a+b) ≤ max + 1 (přenos) | totéž | přibližně, obě stejně |
| K2 sudý krok | deg klesne o 1 | λ klesne o 1 | λ klesne o 1 | platí obě |
| **K3 lichý krok** | **deg se nezmění** | λ vzroste o log₂(3/2) + log₂(1 + 1/(3n)) | λ vzroste o log₂(3/2) + log₂(1 − 1/(3n)) | **NEPLATÍ, obě stejně** (+0,585 bitu); ± jen v členu řádu 1/n |
| K4 vzorec pro běh | T^m(f)+1 = (x+1)^m (f+1)/x^m | T^m(n)+1 = 3^m (n+1)/2^m, m = v₂(n+1) | T^m(n)−1 = 3^m (n−1)/2^m, m = v₂(n−1) | platí obě (zrcadlově) |
| K5 běh je krátký | m ≤ deg f | m ≤ log₂(n+1) | m ≤ log₂(n−1), n = 1 je pevný bod | platí obě |
| K6 blok „běh + sudý krok“ sníží velikost | deg klesne o ≥ 1 | λ se změní o m·0,585 − e + O(1/n) | totéž | **NEPLATÍ** (důsledek K3) |
| K7 velikost je přirozené číslo, klesá → konec | ano, mez d(d+3)/2 | chybí klesající veličina | chybí | neplatí (důsledek K6) |
| K8 cyklus je čistě lichý → f = 1 | ano | čistě lichá dráha jen n = −1 (záporné); cykly se sudými kroky nejsou vyloučeny | čistě lichá dráha jen n = 1; cykly {5,7,10}, 17-cyklus existují | K8a (čistě liché) platí obě; K8b (cyklus je čistě lichý) neplatí, důsledek K3 |

Vzorce v K3 a K4 jsou ověřené skriptem `cela_cisla_kroky.py` (ve skriptu značené K3 a K2); K4 má stejný důkaz
jako Lemma 4: pro liché n je T_d(n) + d = 3(n + d)/2 [dokázáno].

### Kde přesně to selže a proč

Selže jen K3 a všechno, co z něj plyne (K6, K7, K8b). Kroky K0, K2, K4, K5, K8a jsou
čistě 2-adické: mluví o dělitelnosti dvojkou a platí v Z přesně, pro +1 i −1.

Proč K3 platí nad F₂[x]: velikost |f| = 2^{deg f} je **ne-archimedovská** absolutní
hodnota. Platí |x+1| = |x| = 2 a |f + 1| = |f| pro deg f ≥ 1 (přičtení jedničky
„nepřeteče“ nahoru, žádný přenos). Kolem pevného bodu 1 je lichý krok násobení číslem
(x+1)/x = 1 + 1/x. V tělese F₂((1/x)) má absolutní hodnotu přesně 1, je to izometrie.

Proč K3 v Z neplatí: obvyklá absolutní hodnota je **archimedovská**. |3| = 3 > |2| = 2,
takže kolem pevného bodu −d je lichý krok násobení 3/2 > 1, rozpínání. K tomu
|n + 1| ≠ |n − 1| a |a + b| může být větší než max(|a|, |b|) (přenos).

Obě vlastnosti mají stejný zdroj: archimedovskou absolutní hodnotu. „|3| > |2|“ rozbije
K3 pro obě znaménka stejně. „|n+1| ≠ |n−1|“ znaménka odliší, ale jen o člen
log₂(1 ± 1/(3n)).

### Kde se poprvé objeví rozdíl mezi +1 a −1

1. **Nad F₂[x] nikde**, protože −1 = +1. Dokonce ani „znaménko“ polynomu neexistuje
   (jediný nenulový skalár je 1).
2. **V Z poprvé v K3**, jako člen log₂(1 + d/(3n)). Pro 3n+1 na kladných je lichý krok
   o chlup větší než ×3/2, pro 3n−1 o chlup menší. Kroky K0, K2, K4, K5 platí stejně
   pro všechna celá n a obě d. Nezávisí na znaménku součinu d·n, takže rozdíl „3n+1 na
   kladných“ proti „3n−1 na kladných“ vidět nemůžou. Na znaménku d·n závisí jen přesná
   podoba K3.
3. **U cyklů** se tento člen sečte: pro cyklus s k kroky, z toho u lichých, je
   k·log 2 − u·log 3 = Σ log(1 + d/(3nᵢ)) přes lichá nᵢ. Znaménko pravé strany je
   znaménko d·n. To je známá podmínka „strana přímky“: 2^k > 3^u pro kladné cykly 3n+1,
   2^k < 3^u pro kladné cykly 3n−1 [přeformulování známého faktu 2 ze zadání].
4. **Zaokrouhlení.** Pro n ≥ 1 a ε = n mod 2 platí [dokázáno, ověřeno skriptem, K1]:
   T₋₁(n) = ⌊3^ε·n/2⌋ (dolů), T₊₁(n) = ⌈3^ε·n/2⌉ (nahoru).
   Nad F₂[x] je T(f) = celá (polynomiální) část (x+1)^ε·f/x. V F₂((1/x)) je jen jedno
   přirozené „zaokrouhlení“: useknout záporné mocniny. Jeho obdobou v Z je useknutí
   směrem k nule, a to je na kladných číslech zaokrouhlení dolů, tedy **3n−1**.
   Totéž v bitech: zobrazení z F₂[x] je `n XOR (n>>1)`, 3n−1 je `n + (n>>1)`,
   3n+1 je `n + (n>>1) + 1` (pro liché n). **F₂[x] je 3n−1 bez přenosů.**
   [přeformulování; pravděpodobně folklór, nehledal jsem.]
5. **Pevný bod liché větve.** Nad F₂ je to 1 = −1 a zároveň je to konečný bod dynamiky.
   V Z je to −d: pro 3n−1 je to n = 1 (pevný bod na kladných), pro 3n+1 je to −1
   (na záporných). Cyklus {1, 2} u 3n+1 je smíšený (lichý i sudý krok) a nemá obdobu
   v F₂[x].

**Závěr oddílu 2.** Důkaz z F₂[x] nelze „opravit“ výměnou jednoho kroku tak, aby viděl
znaménko. Jediný krok, který selže, je pro obě znaménka stejný až na člen 1/n.
Kdyby nějaká oprava K3 fungovala bez citlivosti na tento člen, dokázala by i
neexistenci cyklů 3n−1, což je nepravda. Filtr (a) tedy přesně říká: oprava K3 musí
používat přesné velikosti čísel na cyklu, tedy znovu rovnici cyklu.

---

## 3. Experimenty mezi F₂[x] a Z

### 3a. Jiné „trojky“ nad F₂: T(f) = f/x nebo (q·f + r)/x

Skript `f2x_jine_trojky.py`, výstup `f2x_jine_trojky_vystup.txt`. Starty: všech
16 383 polynomů stupně < 14. „Únik“ = stupeň přesáhl 120 (to je jen náznak divergence,
ne důkaz). Heuristika: když jsou sudé a liché kroky stejně časté (podle rešerše je
paritní posloupnost náhodného polynomu rovnoměrná [známé z literatury]), mění se stupeň
v průměru o (D − 2)/2 za krok, kde D = deg q. D = 1 stahuje, D = 2 je kritické
(nulový drift), D ≥ 3 rozpíná.

| q (r = 1) | D | cykly (počet; délky) | podíl startů s únikem |
|---|---|---|---|
| x+1 | 1 | jen {1} [dokázáno] | 0 |
| x²+1 | 2 | 802; délky 2 až 128 | 25,5 % |
| x²+x+1 | 2 | 681; délky 4 až 768 (nejmenší {1, x+1, x², x}) | 6,9 % |
| x³+1 | 3 | 492 | 77,0 % |
| x³+x+1 | 3 | 344 | 86,4 % |
| x³+x²+1 | 3 | 36 | 95,7 % |
| x³+x²+x+1 | 3 | 12 | 98,5 % |
| x⁴+x+1 | 4 | 32 | 97,4 % |

Pro D = 2 je podíl únikových startů řádově takový, jaký čekáme u procházky s nulovým
driftem (prostá procházka ze stupně 13 dojde do 120 dřív než k 0 s pravděpodobností
asi 13/120 ≈ 11 %) [hypotéza: pro D = 2 divergence není]. Pro D ≥ 3 drtivá většina uteče [hypotéza:
divergence]. To odpovídá rešerši (cyklus pro x²+x+1, nekonečné doby zastavení pro větší
D) [známé z literatury].

**Obdoba 3n + d: q = x+1, obecné r s r(0) = 1.**

**Věta 2 [dokázáno].** Pro T(f) = ((x+1)f + r)/x (liché f) a f/x (sudé f) se každá
trajektorie dostane do stupně ≤ deg r a tam zůstane. Každé r je pevný bod.
Důkaz: T(f) + r = (x+1)(f + r)/x (stejný výpočet jako v Lemmatu 4, pevný bod liché
větve je r). Pro deg f > deg r: lichý krok zachová stupeň, běh má délku
ord_x(f + r) ≤ deg f a pak přijde sudý krok. Množina {deg ≤ deg r} je invariantní. ∎

| r | cykly (vše ve stupni ≤ deg r) |
|---|---|
| x+1, x²+1 | jen pevný bod r a {0} |
| x²+x+1 | r a {1, x} |
| x³+x+1 | r a {1, x², x} |
| x³+x²+1 | r a {1, x²+x+1, x} |
| x⁴+x+1 | r a {1, x³, x², x} |
| x⁵+x²+1 | r, {1, x⁴+x+1, x³, x², x}, {x²+x+1, x⁴+x²+x, x³+x+1, x⁴+x³+x², x³+x²+x} |

Srovnání se Z: 3n + 5 má cykly s prvky 187 a 347, tedy mnohem většími než 5. Nad F₂[x]
jsou cykly „3x + r“ uvězněné ve stupni ≤ deg r. Rozdíl je zase K3: v Z neexistuje
„jádro“ ohraničené velikostí d, protože lichý krok zvětšuje.

### 3b. Nad F_p[x] pro p = 3, 5 (kde −1 ≠ +1)

Skripty `fp_obdoby.py`, `fp_rodinaA_tridy.py`, `fp_podminka.py`; výstupy
`fp_obdoby_vystup.txt`, `fp_rodinaA_tridy_vystup.txt`.

„Dvojka“ je x, „sudé“ = f(0) = 0, sudý krok f/x. Lichý krok (f(0) = r ≠ 0) má tvar
T(f) = ((x+c)f + a)/x s podmínkou c·r + a = 0. V koeficientech
T(f)_j = f_j + c·f_{j+1} a vedoucí koeficient l se nemění. **Vedoucí koeficient je
obdoba znaménka** (zachovává se, jako T zachovává znaménko celého čísla). Stupeň nikdy
neroste, takže každý cyklus stupně n ≥ 1 je čistě lichý a leží v konečné množině
{deg = n, vedoucí koeficient l}. Cykly lze tedy najít úplně.

Jsou dvě přirozené volby a obě mají háček:

**Rodina B: pevná „trojka“ x + 1**, pak a = −r (přičteme mínus zbytek). Pro p = 2 je to
naše zobrazení. Je liché, T(−f) = −T(f), takže **varianty ±1 tu vůbec nejsou**.
Lichý krok je lineární (L = I + S), L^{p^j} = I pro p^j > n, takže délky cyklů jsou
mocniny p [dokázáno]. Cykly [spočítáno]:

| p | stupně s cykly | délky |
|---|---|---|
| 2 | žádné (n ≤ 16; obecně dokázáno, oddíl 1) | – |
| 3 | n = 2, 6, 7, 8 (n ≤ 9); žádné pro n = 1, 3, 4, 5, 9 | 3, 9 |
| 5 | n = 2, 3, 4 (n ≤ 6); žádné pro n = 1, 5, 6 | 5 |

Příklad nad F₃: x²+1 → x²+x+1 → x²+2x+2 → x²+1. Tedy nad F₃ „Collatz s trojkou x+1“
cykly má. Nad F₂ je nemá jen proto, že F₂* = {1} (druhý důkaz v oddílu 1).

**Rodina A_d: pevná přičítaná konstanta a = d = ±1**, pak c = −d/r (násobitel závisí
na zbytku). Pro p = 2 je to opět naše zobrazení.

**Věta 3 (symetrie) [dokázáno].**
(i) Pro každé b ∈ F_p* platí T_d(b·f) = b·T_{d/b}(f) pro všechna f. Pro b = −1:
T₋₁(−f) = −T₊₁(f), přesná obdoba T₋₁(n) = −T₊₁(−n).
(ii) Pro lichá f a a ∈ F_p* platí T_d(f)(ax) = T_{d/a}(f(ax)) (dosazení x → ax).
(Pro sudý krok to neplatí, ale cykly stupně ≥ 1 jsou čistě liché.)
(iii) Proto struktura cyklů T_d ve stupni n s vedoucím koeficientem l závisí jen na třídě
**l/d v grupě F_p* / (F_p*)^{n+1}**. Zvlášť: T₊₁ a T₋₁ na monických polynomech stupně n
mají stejné cykly, kdykoli je −1 (n+1)-ní mocnina v F_p*, tj. když v₂(n+1) < v₂(p−1).
Rozdíl ± je tedy možný jen ve stupních s v₂(n+1) ≥ v₂(p−1): pro p = 3 lichá n,
pro p = 5 jen n ≡ 3 (mod 4).

Důkaz (ii): T_d(f)(ax) = ((ax + c)f(ax) + d)/(ax) = ((x + c/a)f(ax) + d/a)/x a pro
f(ax) (stejný zbytek r) a konstantu d/a je c' = −(d/a)/r = c/a. Zobrazení
f ↦ b·f(ax) převádí lichý krok T₁ na lichý krok T_{b/a} a vedoucí koeficient l na
b·a^n·l. Volba b = d'·a dává třídu l ↦ d'·a^{n+1}·l. ∎

**Věta 4 (nutná podmínka) [dokázáno].** Nechť rodina A_d má cyklus stupně n ≥ 1 délky k
se zbytky r₁, …, r_k a p ∤ k. Pak n ≤ p − 2, Σᵢ rᵢ^{−t} = 0 pro t = 1, …, n
a Σᵢ rᵢ^{−(n+1)} = (n+1)·k/(l·d^n) (vše v F_p).
Důkaz (náčrt, úplný v poznámce níže): v F_p((1/x)) je f_{i+1} = (1 + cᵢ/x)fᵢ + d/x.
Po k krocích f(1 − U) = (d/x)·Σ, kde U = Π(1 + cᵢ/x) a Σ = k + O(1/x). Pro p ∤ k má
pravá strana stupeň −1, takže 1 − U má stupeň −(n+1). Tedy polynom
P(t) = Π(1 + t/rᵢ) = 1 + E·t^{n+1} + … s E ≠ 0. Logaritmickou derivací: první nenulový
koeficient P − 1 je na místě N·p^j s 1 ≤ N ≤ p − 1, a protože p ∤ k, je j = 0.
Tedy n + 1 ≤ p − 1 a mocninné součty dávají zbylé rovnosti. ∎
Ověřeno na 1 338 cyklech pro p = 3, 5, 7, 11, 13 (`fp_podminka.py`) [spočítáno].
Zvlášť pro p = 2: čistě lichý cyklus stupně ≥ 1 by musel mít sudou délku.

**Data (rodina A, cykly podle třídy l/d) [spočítáno]:**

| p | n | třída l/d = 1 („jako 3n+1 na kladných“) | třída l/d = −1 („jako 3n−1 na kladných“) |
|---|---|---|---|
| 3 | 1 | žádný | 1 cyklus délky 2 |
| 3 | 3 | žádný | 1 délky 6 |
| 3 | 4 | (jedna třída) 1 délky 6 | stejně |
| 3 | 5, 7 | žádný | žádný |
| 3 | 9 | žádný | 2 délky 18 |
| 3 | 11 | 1 délky 18 | 18 délky 18 |
| 3 | 12 | (jedna třída) 12 délky 18 | stejně |
| 5 | 3 | žádný | 6 délky 4, 1 délky 8 |
| 5 | 7 | 1 délky 20, 2 délky 30 | 2 délky 10, 3 délky 20 |
| 7 | 1 | 1 délky 2 | 1 délky 4 |
| 7 | 3 | 1 délky 16 | **žádný** |
| 7 | 5 | žádný | 120 délky 6, 7 délky 12 |

(V ostatních stupních do n = 12 pro p = 3, n = 8 pro p = 5, n = 6 pro p = 7 padnou
l/d = 1 a l/d = −1 do stejné třídy (Věta 3), takže mají stejné cykly. Úplný výpis,
i pro další třídy a pro p = 13, je v `fp_rodinaA_tridy_vystup.txt`.)

**Co z toho plyne.** Rozdíl ±1 nad F_p[x] existuje a umím přesně říct, kde může být
(Věta 3). Strana „−1“ má cyklů většinou víc. Ale není to pravidlo: pro p = 7, n = 3 je
to obráceně a pro p = 3, n = 11 má cykly i strana „+1“. Mechanismus je algebraický
(třídy zbytků modulo (n+1)-ní mocniny), ne velikostní. Nemá nic společného s |3| > |2|,
protože lichý krok tu zase stupeň zachovává. Pro Z to nic nedává [skóre 1].

### 3c. Aritmetika s omezeným přenosem

Skripty `prenos.c` (hledání cyklů, C, __int128), `prenos_lib.py`, `prenos_lemmata.py`,
`prenos_unik.py`, `prenos_tabulka.py`; výstupy ve složce `vystupy_prenos/`.

**Definice (přesná).** ADD_c(a, b): spočítej s = a XOR b a k = (a AND b)·2 (přenosy).
Pak c-krát opakuj (s, k) ← (s XOR k, (s AND k)·2). Výsledek je s, zbylé k se zahodí.
Přenos tedy smí urazit nejvýš c pozic. c = 0 je XOR (sčítání v F₂[x]),
c = ∞ je obyčejné sčítání. Pro liché n:

- d = +1: 3n+1 = n + (2n+1), T_c(n) = ADD_c(n, 2n+1)/2,
- d = −1: 3n−1 = (n−1) + 2n, T_c(n) = ADD_c(n−1, 2n)/2.

Obě dvojice sčítanců vzniknou bez přenosu (2n+1 a n−1 jen mění bit 0). Mají stejný XOR;
liší se jediným vygenerovaným přenosem v bitu 0 (pro +1). Pro c = 0 jsou obě varianty
rovny `f XOR (f>>1)`, tj. zobrazení z F₂[x]. Sudé n: T_c(n) = n/2.

**Lemma 6 [dokázáno níže; navíc ověřeno pro všechna n < 2¹⁸ a c ≤ 8 skriptem `prenos_lemmata.py`].**
(a) Vždy s + k = a + b a k je dělitelné 2^{t+1} po t kolech. Proto ADD_c(a,b) ≤ a + b
a ADD_c(a,b) ≡ a + b (mod 2^{c+1}); T_c(n) ≤ T(n) a T_c(n) ≡ T(n) (mod 2^c).
(b) Pro c ≤ 1 má T_c(n) nejvýš tolik bitů jako n. Pro c ≥ 2 může mít o 1 bit víc
(a to se stává). Důvod: horní přenos z n + 2n do nového bitu potřebuje dvě kola.
(c) Pro d = −1 a každé c ≥ 0 má běh lichých kroků z lichého n ≠ 1 délku přesně
v₂(n − 1). Pro d = +1 a každé c ≥ 1 přesně v₂(n + 1).
(d) Pro c = 1 platí T₁,₊₁(n) = T₁,₋₁(n) XOR 1.
(e) Cyklus T_c, jehož všechny prvky jsou < 2^{c−1}, je pravý cyklus v Z (pro n s L bity
stačí L + 1 kol přenosu).

*Důkaz.* Pozorování, které používám pořád: přenosy se pohybují jen nahoru (k se posouvá
doleva). Jsou-li tedy bity pod pozicí p po některém kole hotové a žádný přenos na pozici
pod p nečeká, už se nezmění.

(a) V každém kole je (s XOR k) + 2·(s AND k) = s + k, takže s + k = a + b pořád.
Na začátku je k = 2·(a AND b) dělitelné 2. Každé kolo k znovu posune doleva. Po c kolech je
zahozené k ≥ 0 dělitelné 2^{c+1}. Proto ADD_c(a,b) = a + b − k ≤ a + b
a ADD_c(a,b) ≡ a + b (mod 2^{c+1}). Po vydělení dvěma: T_c(n) ≤ T(n), T_c(n) ≡ T(n) (mod 2^c).

(b) Nechť n má L bitů (pozice 0 až L−1). Sčítance (n a 2n+1, nebo n−1 a 2n) mají bity
jen na pozicích 0 až L a ten menší jen na 0 až L−1. Tedy a XOR b má bity na 0 až L
a první přenosy k = 2·(a AND b) mají bity na 1 až L. Pro c = 0 je výsledek a XOR b, pro c = 1
je to (a XOR b) XOR k. V obou případech jsou bity jen na 0 až L, po vydělení dvěma
na 0 až L−1. Pro c ≥ 2 dává horní mez T_c(n) ≤ T(n) = (3n+d)/2 < 2^{L+1}, tedy nejvýš
L + 1 bitů. Že L + 1 bitů opravdu nastane pro každé c = 2, …, 8, ukazuje skript.

(c) *Případ d = −1.* Napišme n − 1 = 2^m·h, h liché, m ≥ 1. Pak a = n − 1 = 2^m·h
a b = 2n = 2 + 2^{m+1}·h.
- Je-li m ≥ 2, je bit 1 čísla b osamocený. Číslo a má bity až od pozice m ≥ 2, zbytek b
  od pozice m + 1. Na bitu 1 tedy přenos nevznikne ani nepřijde. Iterace s XOR, AND a
  posunem doleva komutuje s posunem o m pozic, proto ADD_c(a, b) = 2 + 2^m·ADD_c(h, 2h).
  Číslo ADD_c(h, 2h) je liché (bit 0: h má 1, 2h má 0, přenos tam nikdy nepřijde).
  Tedy T_c(n) = 1 + 2^{m−1}·(liché číslo). T_c(n) je liché a v₂(T_c(n) − 1) = m − 1.
- Je-li m = 1, je a + b = 2 + 6h ≡ 0 (mod 4), protože h je liché. Pro c ≥ 1 je podle (a)
  ADD_c ≡ a + b (mod 4), takže T_c(n) je sudé. Pro c = 0 mají a = 2h i b = 2 + 4h bit 1
  roven 1, takže a XOR b je dělitelné 4 a T_0(n) je sudé.

Indukcí po m: z n jde přesně m lichých kroků a pak přijde sudé číslo.

*Případ d = +1, c ≥ 1.* Napišme n + 1 = 2^m·h, h liché, m ≥ 1, a g = (h − 1)/2. Pak
n = (2^m − 1) + 2^{m+1}·g (bity 0 až m−1 jsou 1, bit m je 0) a 2n + 1 = (2^{m+1} − 1) + 2^{m+2}·g
(bity 0 až m jsou 1). Dolní a horní části se nepřekrývají. Na pozicích 0 až m je
a XOR b = 2^m (jen bit m) a první přenosy mají bity 1 až m. Po prvním kole je na pozicích
0 až m: bit 0 = 0, bity 1 až m−1 = 1, bit m = 1 XOR 1 = 0. Nový přenos z této části
je jen (bit m) posunutý na pozici m + 1. Přenosy z horních částí jsou na pozicích ≥ m + 3.
Bity 0 až m jsou tedy po prvním kole hotové: ADD_c(a, b) ≡ 2^m − 2 (mod 2^{m+1}) pro každé
c ≥ 1. Proto T_c(n) ≡ 2^{m−1} − 1 (mod 2^m). Pro m ≥ 2 je T_c(n) liché
a v₂(T_c(n) + 1) = m − 1. Pro m = 1 je T_c(n) sudé. Indukcí: běh má délku přesně m.
(Pro c = 0 je ADD_0 = a XOR b ≡ 2^m (mod 2^{m+1}), takže to neplatí. Tam je délka běhu
v₂(n − 1), jako nad F₂[x].)

(d) Pro d = +1 a d = −1 je stejné X = a XOR b = (n XOR 2n) XOR 1. Prvotní přenosy jsou
2·(A + 1) a 2·A, kde A = n AND 2n je sudé. Liší se tedy jen bitem 1: k₊ = k₋ XOR 2. Při c = 1
je výsledek X XOR k (další přenos se zahodí), takže výsledky se liší o XOR 2 a po vydělení
dvěma o XOR 1.

(e) Pro n s L bity je a + b < 2^{L+2}. Po t = L + 1 kolech je k dělitelné 2^{L+2}
a zároveň 0 ≤ k ≤ a + b < 2^{L+2}, tedy k = 0 a součet je přesný. Má-li každý prvek cyklu
nejvýš c − 1 bitů, je c ≥ L + 1, tedy T_c = T na celém cyklu. ∎

**Věta 5 [dokázáno].** Pro c = 0 jde každé n ≥ 1 do 1 (je to Věta 1). Pro c = 1 a d = +1
jde každé n ≥ 1 do 0. Pro c = 1 a d = −1 jde každé n ≥ 1 do 0 nebo do 1.
Důkaz: stejný jako Věta 1. Podle Lemmatu 6b je počet bitů nerostoucí. Dráha tedy zůstane
v konečné množině čísel s nejvýš L bity a skončí v cyklu. Sudý krok počet bitů sníží,
takže cyklus kromě {0} sudý krok neobsahuje a je čistě lichý. Podle 6c je pro c = 1
každý běh lichých kroků konečný, kromě pevného bodu n = 1 u d = −1
(T₁,₋₁(1) = ADD₁(0, 2)/2 = 1). U d = +1 je T₁,₊₁(1) = ADD₁(1, 3)/2 = 0, takže 1 není pevný
bod. Zbývá pevný bod 0. ∎

**Hledání cyklů pro c ≥ 2 [spočítáno].** Program pro každé liché n < 2^B iteruje T_c,
dokud hodnota neklesne pod n, nevrátí se na n (nalezen cyklus s minimem n), nebo
nepřekročí 2^120 („únik“). Delší dráhy rozhodne Brentova detekce cyklu. Minimum každého
cyklu (kromě {0}) je liché, takže se najdou všechny cykly s minimem < 2^B **a maximem
< 2^120** (cyklus, který by vystoupal nad 2^120, by se počítal jako únik).
Pro c = ∞ program najde přesně známé cykly ({1,2} pro 3n+1; {1}, {5,7,10}, 17-cyklus
pro 3n−1), což je kontrola správnosti.

Výsledky pro B = 32, tj. všechny cykly s minimem < 2³² ≈ 4,3·10⁹ [spočítáno,
`prenos_tabulka.py`; jeden běh trvá 1 až 3 minuty]. „Pravý“ cyklus = cyklus, který je
i cyklem obyčejného T v Z. „Falešný“ = existuje jen kvůli useknutému přenosu.

| c | d | pravé cykly Z (minima) | falešné cykly: počet; nejmenší minima (délka) | liché starty s únikem nad 2¹²⁰ |
|---|---|---|---|---|
| 0 | +1 | – | 1; pevný bod 1 | 0 |
| 0 | −1 | 1 | 0 | 0 |
| 1 | +1 | – | 0 | 0 |
| 1 | −1 | 1 | 0 | 0 |
| **2** | **+1** | 1 | **15**; 7 (4), 43 (3), 135 (12), 4711 (6), … | 0 |
| **2** | **−1** | 1, 5 | **30**; 49 (6), 441 (6), 1241 (7), 2085 (12), … | **5 608** |
| 3 | +1 | 1 | 0 | 0 |
| 3 | −1 | 1, 5 | 0 | 0 |
| 4 | +1 | 1 | 3; 47 (14), 79519 (18), 2216408679 (18) | 0 |
| 4 | −1 | 1, 5, 17 | 0 | 0 |
| 5 | +1 | 1 | 0 | 0 |
| 5 | −1 | 1, 5, 17 | 1; 961 (11) | 0 |
| 6 | +1 | 1 | 2; 35483 (19), 44911 (19) | 0 |
| 6 | −1 | 1, 5, 17 | 0 | 0 |
| 7 až 12 | +1 | 1 | 0 | 0 |
| 7 až 12 | −1 | 1, 5, 17 | 0 | 0 |
| 16 | +1 | 1 | 0 | 0 |
| 16 | −1 | 1, 5, 17 | 0 | 0 |
| ∞ | +1 | 1 | 0 | 0 |
| ∞ | −1 | 1, 5, 17 | 0 | 0 |

(Cyklus „1“ u d = +1 je {1, 2}, u d = −1 je to pevný bod {1}. Cyklus „5“ je {5, 7, 10},
„17“ je 11-prvkový cyklus 3n−1. Úplné výpisy jsou ve `vystupy_prenos/c*_d*_B32.txt`.)

Poznámky k tabulce. (1) Při c = 0 jsou obě varianty totéž zobrazení z F₂[x] s pevným bodem 1.
U d = +1 je tento pevný bod „falešný“, protože v Z je 1 → 2 → 1. (2) Při c = 1, d = +1 není
kromě {0} žádný cyklus (Věta 5). (3) Nejmenší falešné cykly: c = 2, d = +1: 7 → 11 → 9 → 14 → 7
(např. 11 → ADD₂(11, 23)/2 = 18/2 = 9, kdežto pravé T(11) = 17). (4) Úniky jsou jen při c = 2,
d = −1: 5 608 lichých startů pod 2³² překročí 2¹²⁰. (5) Kontrola: všech 104 cyklů z výstupů
programu v C jsem znovu prošel nezávislou implementací v Pythonu (`prenos_lib.py`): jsou to
cykly T_c, jejich minimum je uvedené minimum a délka sedí [spočítáno]. Příklad falešného
3-cyklu (c = 2, d = +1): 43 → 57 → 86 → 43 (pravé T(43) = 65).

Pravé cykly Z se objeví takto [spočítáno, `prenos_lib.needed_c`]: {1, 2} (3n+1) od c = 2,
{5, 7, 10} (3n−1) od c = 2, 17-cyklus (3n−1) od c = 4, {1} (3n−1) pro každé c.

**Únik při c = 2, d = −1 [spočítáno; divergence je hypotéza].** Dráha z n = 65 má po
10 000 krocích 3 151 bitů, po 60 000 krocích 17 953 bitů. Roste lineárně, asi 0,3 bitu
za krok. Lichých kroků je 86,6 % (!). Dráhy z 97 a 129 se k ní připojí. Pro d = +1
při c = 2 žádný únik do 2^32 není (viz tabulka).

**Odpovědi na otázky ze zadání.**
- *Při jakém c se objeví cykly?* Netriviální cykly (a únik) se objeví přesně při c = 2.
  Pro c ≤ 1 je to dokázané (Věta 5). Hranice c = 2 je přesně okamžik, kdy počet bitů
  přestane být nerostoucí (Lemma 6b): ×3 pak přidá 1 nebo 2 bity, jako log₂3 ∈ (1, 2).
  Je to tedy čistá obdoba přechodu „|3| = |2|“ → „|3| > |2|“.
- *Liší se +1 od −1?* Ano, ale nepravidelně: při c = 2 má −1 víc cyklů a únik; při
  c = 4 a c = 6 má falešné cykly naopak +1; při c = 5 je falešný cyklus jen u −1.
  Pro c = 3 a c = 7 až 12 a 16 nejsou falešné cykly (s minimem < 2³²) ani úniky
  u žádného znaménka; zůstanou jen pravé cykly Z.
  Na úrovni bitů se varianty liší jediným přenosem z bitu 0. Neviděl jsem žádný vzor,
  který by připomínal „3n+1 nemá cykly, 3n−1 má“.
- *Je to přesně definované a dokazatelné?* Definice je přesná. Pro c ≤ 1 je vše
  dokázané (důkaz je doslova důkaz z F₂[x] s bitovou délkou místo stupně). Pro c ≥ 2
  máme jen výpočty, protože chybí klesající veličina, přesně jako v Z.

---

## 4. Celkový verdikt

- Důkaz nad F₂[x] se skládá ze dvou částí: (I) velikost je Ljapunovova funkce
  (K1–K3, K6, K7) a (II) běh lichých kroků je konečný (K4, K5, K8a).
- Část (II) platí v Z přesně, pro +1 i −1, a dokonce přežije useknutí přenosu
  (Lemma 6c). Je to 2-adický jev.
- Část (I) v Z selže, protože |3| > |2|. Přesně v tom kroku se objeví i rozdíl ±1,
  ale jen jako člen řádu 1/n. Experiment s přenosem to potvrzuje: dokud ×3 nezvětší
  počet bitů o víc než 1 (c ≤ 1), je všechno triviální a dokazatelné; jakmile může
  (c ≥ 2), objeví se cykly i únik.
- Nad F_p[x] jde ± rozlišit (Věta 3), ale mechanismem, který se Z netýká.
- **Žádný z kroků důkazu z F₂[x] nedává nový nástroj pro 3n+1.** Celá obtížnost je
  v jediném kroku a ten je pro +1 a −1 stejný až na člen 1/n.

Co by stálo za další práci (nízká priorita): (1) dokázat divergenci dráhy 65 pro
c = 2, d = −1 (hledat samopodobný vzor bitů); (2) zjistit, zda je Věta 3/4 známá;
(3) formalizovat Větu 1 v Leanu (to dělá jiný agent ve složce `../f2x-lean`).

---

## 5. Tabulka nápadů

| Nápad | Kde vstupuje +1 | Filtr 3n−1 | Stav | Skóre |
|---|---|---|---|---|
| Úplný důkaz nad F₂[x] + rozklad na kroky K0–K8 | nikde (−1 = +1); v Z poprvé v K3 jako log₂(1 + d/(3n)) | neprojde: důkaz znaménko nevidí; jediný selhávající krok je pro ± stejný | dokázáno + spočítáno (deg ≤ 20) | 1 |
| Zaokrouhlení: 3n−1 = ⌊3^ε n/2⌋, 3n+1 = ⌈3^ε n/2⌉, F₂[x] = celá část; F₂[x] = 3n−1 bez přenosů | směr zaokrouhlení | ukazuje, že přirozený přenos důkazu míří na 3n−1 (které cykly má) | dokázáno (triviální identity); přeformulování | 1 |
| Jiné trojky nad F₂ a „3x + r“ nad F₂ (Věta 2: jádro stupně ≤ deg r) | – (charakteristika 2) | nelze použít (−1 = +1) | dokázáno + spočítáno; částečně známé z literatury | 0 |
| F_p[x], rodina B (pevná trojka x+1, lineární unipotentní krok) | – (zobrazení je liché, ± neexistuje) | neprojde (± nerozlišuje) | dokázáno + spočítáno | 1 |
| F_p[x], rodina A_d: symetrie (Věta 3), nutná podmínka (Věta 4), data | třída l/d v F_p*/(F_p*)^{n+1} | částečně: ± rozliší, ale algebraicky a bez stálého směru | dokázáno + spočítáno | 1 |
| Omezený přenos c: Věta 5 (c ≤ 1 triviální), hranice c = 2, falešné cykly, únik | jediný přenos z bitu 0 | částečně: ± se liší, ale nepravidelně; hranice c = 2 je pro ± stejná | dokázáno (c ≤ 1) + spočítáno (do 2³²) + hypotéza (divergence) | 1 |

---

## 6. Soubory a jak je spustit

Všechny výpočty jsou přesné (Python int, bitové masky, C s unsigned __int128).

| Soubor | Co dělá | Doba |
|---|---|---|
| `f2x_overeni.py [D]` | ověření Věty 1 pro deg ≤ D (výchozí 20), tabulka kroků | 1,5 s |
| `cela_cisla_kroky.py` | celočíselné obdoby kroků (K1–K5) | 2 s |
| `f2x_jine_trojky.py [S]` → `f2x_jine_trojky_vystup.txt` | jiné trojky nad F₂ | ~ 1 min |
| `fp_obdoby.py` → `fp_obdoby_vystup.txt` | rodiny A a B nad F₂, F₃, F₅ | 1 s |
| `fp_rodinaA_tridy.py p maxdeg` → `fp_rodinaA_tridy_vystup.txt` | rodina A po třídách l/d | ~ 1 min |
| `fp_podminka.py` | kontrola Vět 3 a 4 na datech | 2 s |
| `prenos.c` (`gcc -O2 -o prenos prenos.c`; `./prenos c d B`) | cykly s omezeným přenosem | ≤ 3 min pro B = 32 |
| `run_prenos.sh c1 c2 ...` | dávka pro B = 32 → `vystupy_prenos/` | |
| `prenos_lib.py`, `prenos_lemmata.py` | definice v Pythonu, kontrola Lemmatu 6 | 13 s |
| `prenos_unik.py` | dlouhý běh únikových drah (c = 2, d = −1) | ~ 10 min |
| `prenos_tabulka.py` | souhrnná tabulka z `vystupy_prenos/` | 1 s |

### Poznámka: úplný důkaz Věty 4

Nechť f₀ → f₁ → … → f_k = f₀ je cyklus rodiny A_d, všechny stupně n, vedoucí koeficient l,
zbytky rᵢ = fᵢ(0) ≠ 0, cᵢ = −d/rᵢ. V tělese F_p((1/x)) je x·f_{i+1} = (x + cᵢ)fᵢ + d,
tj. f_{i+1} = uᵢfᵢ + d/x s uᵢ = 1 + cᵢ/x. Po k krocích f₀ = U·f₀ + (d/x)·Σ, kde
U = u_{k−1}⋯u₀ a Σ = Σᵢ u_{k−1}⋯u_{i+1} = k + O(1/x). Je-li p ∤ k, má pravá strana
f₀(1 − U) = (d/x)Σ stupeň −1 a vedoucí koeficient d·k. Protože deg f₀ = n, je
1 − U = −Σ_{j≥1} e_j(c)·x^{−j} stupně −(n+1): e₁(c) = … = e_n(c) = 0
a −l·e_{n+1}(c) = d·k. Se sᵢ = 1/rᵢ je e_j(c) = (−d)^j e_j(s), tedy
P(t) = Πᵢ(1 + sᵢt) = 1 + E·t^{n+1} + O(t^{n+2}), E = (−1)^n k/(l d^n) ≠ 0.
Seskupme P(t) = Π_{s∈F_p*}(1 + st)^{m_s}. Nechť p^j je nejvyšší mocnina p dělící všechna m_s.
Protože (1 + st)^{p^j} = 1 + s·t^{p^j}, je P(t) = Q(t^{p^j}) s Q(u) = Π(1 + su)^{m_s/p^j}.
Je-li Q = 1 + a·u^N + O(u^{N+1}), a ≠ 0, pak Q'/Q = Σ_{i≥0}(−1)^i π_{i+1}u^i, kde
π_t = Σ_s (m_s/p^j)·s^t, a zároveň Q'/Q = N·a·u^{N−1} + O(u^N). Tedy π₁ = … = π_{N−1} = 0.
Vektor (π₁, …, π_{p−1}) určuje (m_s/p^j mod p) přes invertibilní Vandermondovu matici
(s^t), a ten není nulový; proto N ≤ p − 1. Dále k = Σ m_s = p^j·Σ(m_s/p^j) a p ∤ k,
takže j = 0. Tedy n + 1 = N ≤ p − 1 a z (−1)^{N−1}π_N = N·a plyne
Σᵢ sᵢ^{n+1} = (n+1)k/(l d^n), Σᵢ sᵢ^t = 0 pro t ≤ n. ∎
