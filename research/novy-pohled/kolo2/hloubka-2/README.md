# Hloubka 2: semenný invariant pro slova φ(C) a délková mez

Úkol: dokázat Větu S vedoucího, odvodit z ní délkovou mez pro slova φ(C), spočítat přesnou konstantu K0(d), porovnat výsledek s repem (T0028, T0033, T0036) a provést výpočty D1 až D3.

Štítky: **dokázáno** (důkaz je zde), **spočítáno** (přesná celočíselná aritmetika, skript ve složce), **známé** (literatura nebo repo), **hypotéza**.

## Shrnutí

1. **Věta S je pravdivá a má krátký důkaz** (dokázáno, oddíl 2). Pro každou rotaci W slova φ(C) dělí gcd(S(W), D(W)) číslo E*(X,Y). Je-li W slovem cyklu 3x+d, pak D(W) dělí d·E*(X,Y). Platí to pro každé liché d a pro kladná i záporná n.
2. **Obecnější tvar, Věta G („dvě čtení“), není nový.** Říká: když se dvě čtení cyklu liší jen v okně Z, pak |D| < |d|·2^{h(Z)}. Je to oboustranná verze „okenního lemmatu“ z preprintu repa (oddíl o Větě H, T0016). Otočením obou čtení se jedna verze převede na druhou.
3. **Hlavní důsledek (dokázáno + spočítáno).** Nechť C má aspoň dvě nuly a aspoň dvě jedničky. Pak |Λ| < |d|·2^{−U/2}, kde Λ = K ln 2 − U ln 3. Odtud **U ≤ 12 a K ≤ 19 pro všechna |d| ≤ 13**. Pro kladné cykly 3x+1 (D > 0) vychází dokonce K ≤ 8. Vedoucí odhadoval K0 ≈ 800. Takový řád (K ≲ 1400) vyjde, když se rozdíl dvou bodů cyklu odhadne jen rozsahem cyklu přes Lemma M (oddíl 4). Přesná hodnota je 19.
4. **Pro d = ±1 je celá třída prázdná** (spočítáno). Prošel jsem všech 50 805 slov s přípustnými (K, U). Žádný cyklus 3x+1 na celých číslech nemá slovo, které je rotací φ(C) s a, b ≥ 2. To platí tedy i pro kladné cykly 3x−1. Nepotřebuji T0046, hX ani Lemma M. Pro kladné cykly 3x+1 stačí znát cykly s K ≤ 8.
5. **Srovnání s repem** (oddíl 4). Nová mez obsahuje T0036 celou a třídu φ(C) z T0028 a T0033 pro min(a,b) ≥ 2. Pro slova X^aY nepřidává nic podstatného. Konstanty 0,369 a 0,315 v repu vznikají ze stejné nerovnosti jako nová mez. Kombinace s T0036 neuzavře žádnou další třídu.
6. **Filtr.** Argument nerozlišuje +1 a −1. Vidí jen velikost |d|. Cykly 1, 5, 17 čísla 3n−1 do třídy nepatří (spočítáno). Cyklus 23 čísla 3x+5 a cyklus 319 čísla 3x+13 do třídy patří. Mají ale U = 3 a U = 5, takže jsou pod mezí U0 = 12. S mezí jsou v souladu.
7. **Skóre:** 2 pro důsledek o třídě min(a,b) ≥ 2 (nová přesná věta na velké třídě slov, levně formalizovatelná). Skóre 1 dostává Věta G (známá v repu) a klasifikace rodin. Znaménková verze a kombinace s T0036 mají skóre 0.

## 1. Značení

Slovo je posloupnost nul a jedniček. Jednička znamená lichý krok T(n) = (3n+d)/2, nula sudý krok T(n) = n/2. Pro slovo w délky k s u jedničkami na pozicích a_0 < a_1 < … (číslujeme od 0):

* S(w) = Σ_i 3^{u−1−i}·2^{a_i},  D(w) = 2^k − 3^u,
* h(w) = k + (log₂3 − 1)·u, tedy 2^{h(w)} = 2^{k−u}·3^u („výška“ slova),
* E(X,Y) = S(X)D(Y) − S(Y)D(X),  E* = |E| bez všech faktorů 2 a 3.

Skládání: S(AB) = 3^{u(B)}·S(A) + 2^{|A|}·S(B). Přímým dosazením dostaneme

  **E(X,Y) = S(YX) − S(XY).**

Rovnice cyklu: je-li n bod cyklu T_d a w paritní slovo přečtené od n (délka K, U jedniček, K smí být i násobek periody), pak n·D(w) = d·S(w). Čtení od i-tého bodu cyklu značím W_i. Pro K, U ≥ 1 je D liché a nedělitelné 3, tedy nesoudělné s 6.

Christoffelovo slovo (dolní) s a nulami a b jedničkami, gcd(a,b) = 1: i-té písmeno je ⌊(i+1)b/(a+b)⌋ − ⌊ib/(a+b)⌋. Jedničky jsou v něm rozložené co nejrovnoměrněji. Příklad: a = 3, b = 2 dává 00101. φ(C) vznikne dosazením 0 → X, 1 → Y. Repo stejnou třídu nazývá „rotated mechanical word“.

## 2. Část A: důkazy

**Lemma 1 (posun).** Mají-li Z a Z' stejnou délku a stejný počet jedniček, pak pro libovolná P, Q
  S(PZQ) − S(PZ'Q) = 2^{|P|}·3^{u(Q)}·(S(Z) − S(Z')).
*Důkaz* (dokázáno). S(PZQ) = 3^{u(ZQ)}S(P) + 2^{|P|}(3^{u(Q)}S(Z) + 2^{|Z|}S(Q)). Členy se S(P) a S(Q) jsou pro Z i Z' stejné. ∎

**Lemma 2 (velikost).** Má-li Z délku m a v ≥ 1 jedniček, je 3^v − 2^v ≤ S(Z) ≤ 2^{m−v}(3^v − 2^v). Pro dvě taková slova tedy
  |S(Z) − S(Z')| ≤ (2^{m−v} − 1)(3^v − 2^v) < 2^{h(Z)}.
*Důkaz* (dokázáno). Posun jedničky o místo doprava („10“ → „01“) zvětší jeden člen z 3^e·2^j na 3^e·2^{j+1}, ostatní se nezmění. Minimum je tedy u 1^v0^{m−v}, kde S = Σ 3^{v−1−i}2^i = 3^v − 2^v. Maximum je u 0^{m−v}1^v, kde S = 2^{m−v}(3^v − 2^v). ∎

**Lemma 3 (prostota).** Mají-li Z, Z' stejnou délku, stejný počet jedniček a S(Z) = S(Z'), pak Z = Z'.
*Důkaz* (dokázáno). Nejnižší mocnina dvojky dělící S(Z) je 2^{a_0}, protože ostatní členy mají vyšší mocninu 2 a 3^{u−1} je liché. Pozice první jedničky je tedy určena. Odečteme první člen a pokračujeme indukcí. ∎

**Věta G (dvě čtení).** Nechť n_0, …, n_{K−1} je cyklus T_d na celých číslech s paritním slovem W, U = u(W) ≥ 1. Nechť W_i ≠ W_j a W_i = PZQ, W_j = PZ'Q, kde P je nejdelší společný začátek a Q nejdelší společný konec. Pak D(W) dělí d·(S(Z') − S(Z)) ≠ 0. Proto
  |D(W)| ≤ |d|·(2^{|Z|−u(Z)} − 1)(3^{u(Z)} − 2^{u(Z)}) < |d|·2^{h(Z)}.
*Důkaz* (dokázáno). Z rovnice cyklu n_i·D = d·S(W_i) a n_j·D = d·S(W_j). Odečtením a z Lemmatu 1 dostaneme (n_j − n_i)·D = d·2^{|P|}3^{u(Q)}·(S(Z') − S(Z)). Levá strana je celé číslo dělitelné D. D je nesoudělné s 6, proto D | d·(S(Z') − S(Z)). Rozdíl není nula podle Lemmatu 3. Velikost plyne z Lemmatu 2. ∎

*Poznámka (známé v repu).* Otočíme obě čtení o |P| + |Z| míst. Dostaneme čtení QPZ a QPZ' se společným začátkem QP. Věta G je tedy přesně okenní lemma z preprintu (`docs/preprint-cycles/main.tex`, odstavec „Window lemma“ za Větou H) pro faktor F = QP. Ekvivalentní zápis: **pro každý cyklický faktor F, který se vyskytne na dvou místech, platí h(F) < h(W) − log₂(|D|/|d|).** Ve Větě G je nová jen h-váha a oboustranný zápis. Matematicky nová není.

**Dva klasické fakty o Christoffelových slovech** (známé: Borel–Laubie 1993; Berstel, Lauve, Reutenauer, Saliola 2008. Knihy jsem neměl v ruce, fakty jsem ověřil výpočtem a fakt (ii) i dokázal.)
(i) Každé dolní Christoffelovo slovo C, |C| ≥ 2, má standardní rozklad C = C1C2 na dvě Christoffelova slova. Všechny takové dvojice (C1, C2) vzniknou ze dvojice (0, 1) kroky (U,V) → (U, UV) a (U,V) → (UV, V).
(ii) C2C1 se od C1C2 liší jen prohozením jedné sousední dvojice 01 → 10.
*Důkaz (ii)* (dokázáno). Pro (0,1) je to 01 proti 10. Platí-li UV = p01s a VU = p10s, pak pro dvojici (U, UV) je U·UV = Up01s a UV·U = U·VU = Up10s. Pro dvojici (UV, V) je UV·V = p01sV a V·UV = VU·V = p10sV. ∎ Skript `t1_veta_s.py` (bod 7) to ověřil pro všech 1101 dvojic s |C| ≤ 60.

**Věta S.** Nechť C je dolní Christoffelovo slovo (a nul, b jedniček, gcd(a,b) = 1, a, b ≥ 1) se standardním rozkladem C1C2 = p01s. Nechť X, Y jsou neprázdná slova a W je libovolná rotace φ(C) s u(W) ≥ 1. Pak:
(1) E(φ(C1), φ(C2)) = 2^{|φ(p)|}·3^{u(φ(s))}·E(X,Y);
(2) je-li E(X,Y) ≠ 0, pak gcd(S(W), D(W)) dělí E*(X,Y);
(3) je-li W slovem cyklu 3x+d (n ∈ Z), pak D(W) dělí d·E*(X,Y), tedy |2^K − 3^U| ≤ |d|·E*(X,Y).

*Důkaz* (dokázáno).
(1) Podle (ii) je φ(C1C2) = φ(p)·XY·φ(s) a φ(C2C1) = φ(p)·YX·φ(s). Podle identity v oddílu 1 je E(φ(C1), φ(C2)) = S(φ(C2C1)) − S(φ(C1C2)). Zbytek plyne z Lemmatu 1, protože S(YX) − S(XY) = E(X,Y).
(2) Číslo g = gcd(S, D) je stejné pro všechny rotace. Platí totiž identita 2^{|A|}·S(BA) = 3^{u(A)}·S(AB) + S(A)·D(AB). Proto gcd(S(BA), D) dělí 3^{u(A)}S(AB). Je nesoudělné s 3, takže dělí S(AB). Totéž platí obráceně. Číslo g tedy dělí rozdíl S(φ(C2C1)) − S(φ(C1C2)), což je číslo z bodu (1). Je nesoudělné s 6, proto dělí E*(X,Y).
(3) Plyne z Věty G pro W_i = φ(C1C2) a W_j = φ(C2C1). ∎

Vedoucí dokazoval (1) indukcí po stromu přes Lemma E: E(X, XY) = 2^{|X|}E, E(XY, Y) = 3^{u(Y)}E. Platí i E(X, YX) = 3^{u(X)}E a E(YX, Y) = 2^{|Y|}E. Všechny čtyři identity jsou okamžité z E = S(YX) − S(XY). Rotace o jedno písmeno jsou pokryté invariancí g.

**Případ E(X,Y) = 0** (dokázáno). E = S(YX) − S(XY), přičemž XY a YX mají stejnou délku i počet jedniček. Podle Lemmatu 3 je tedy E = 0, právě když XY = YX. To nastane, právě když X a Y jsou mocniny téhož slova (Lyndonova–Schützenbergerova věta, známé, Lothaire 1983). Pak je φ(C) mocninou tohoto slova. Je-li W primitivní (minimální perioda cyklu), je proto E ≠ 0 automaticky.

**Odhad |E|** (dokázáno). Lemma 2 pro Z = XY a Z' = YX dává
  |E(X,Y)| ≤ (2^{k−u} − 1)(3^u − 2^u) < 2^{h(X)+h(Y)},  k = |XY|, u = u(XY).
To je o faktor 2 lepší než odhad vedoucího. Spočítáno: 413 220 dvojic bez výjimky (`t1`, bod 5).

**Kontrola výpočtem** (`t1_veta_s.py`, výstup `t1_vystup.txt`, 0 chyb). Prošel jsem všechny identity vyčerpávajícím výpočtem. Věta S proběhla na 125 867 slovech φ(C) a 577 646 rotacích.

**Protipříklad pro nesoudělnost a, b.** C = 0101 (a = b = 2) a X = 0, Y = 1 dávají W = 0101. Je S = 14, D = 7, g = 7, ale E*(0,1) = 1. Věta S tedy pro neprimitivní C neplatí. Slovo W = (01)² je přitom „cyklem“ 3x+1 (bod 1, dvakrát dokola). Předpoklad gcd(a,b) = 1 je nutný.

## 3. Část B: délková mez

**Důsledek B** (dokázáno). Nechť v situaci Věty S navíc a ≥ 2, b ≥ 2 a E(X,Y) ≠ 0. Pak
  D(W)² < d²·2^{K−U}·3^U  a odtud  |Λ| < |d|·2^{−U/2},  Λ = K ln 2 − U ln 3.
*Důkaz.* Je h(W) = a·h(X) + b·h(Y) ≥ 2(h(X) + h(Y)). Proto |D| ≤ |d|E* < |d|·2^{h(X)+h(Y)} ≤ |d|·2^{h(W)/2} a 2^{h(W)} = 2^{K−U}3^U. Položme t = 3^U/2^K = e^{−Λ}. Nerovnost je pak (1 − t)²/t < d²·2^{−U}, tedy 2|sinh(Λ/2)| < |d|·2^{−U/2}. A platí 2|sinh(Λ/2)| ≥ |Λ|. ∎

**Přesné U0(d), K0(d)** (spočítáno, `t2_mez.py`, `t2_vystup.txt`). Pro U < 3000 jsem prošel všechna (K, U) celočíselně. Pro 3000 ≤ U < 10^36 jsem použil řetězový zlomek log₂3. Spočítal jsem ho intervalovou aritmetikou na 2000 bitů, 87 členů, největší člen je 55. K tomu Lagrangeova věta o nejlepších aproximacích (známé): pro 0 < q < q_{n+1} je |qα − p| ≥ |q_nα − p_n|. Ta vylučuje všechna U v [3000, 10^36) pro každé zkoušené |d| ≤ 5001. Pro U ≥ 10^36 platí Marshallova EffMeasure: |Λ| > e^{−U/2^80}. Ta je v repu v Leanu (`Gelfond100.lean`) a platí pro obě znaménka.

| \|d\| | U0 | K0 | K0 pro D > 0 | K0 pro D < 0 | přípustná (K,U) |
|---|---|---|---|---|---|
| 1 | 12 | 19 | 8 | 19 | (1,1) (2,1) (3,2) (5,3) (6,4) (8,5) (11,7) (19,12) |
| 5, 7, 11, 13 | 12 | 19 | 16 | 19 | 25, 25, 33, 34 dvojic |
| 17 až 55 | 17 | 27 | 27 | 22 | |
| 59 až 101 | 19 | 30 | 27 | 30 | |
| 1001 | 29 | 46 | 46 | 38 | |
| 5001 | 31 | 49 | 46 | 49 | |

Hodnoty D > 0 a D < 0 se liší jen tím, na které straně log₂3 leží sblížené zlomky (19/12 je nad). Neznamená to žádný hlubší rozdíl.

**Hrubá verze jen z formálních mezí repa** (spočítáno). T0022 dává Λ ≥ 2^{−163} pro Λ > 0 a U < 10^36. Z |Λ| < 2^{−U/2} pak plyne U < 326. Přesný průchod U ≤ 325 dává pro D > 0 jen (2,1), (5,3), (8,5). Tato cesta používá jen lemmata, která už jsou v Leanu, a konečný výpočet. Hodí se proto pro formalizaci.

**Explicitní mez pro obecné seminko** (dokázáno, `t6_analyticka_mez.py`). Pro 1 ≤ U < 10^36 je |Λ| > ln 2/(57U), protože q_n + q_{n+1} ≤ 57·q_n ≤ 57U. Dále |D| ≥ 2^{K−1}·min(|Λ|, 1) pro obě znaménka. Z Věty S tedy

  (B1)  K < h(X) + h(Y) + log₂|d| + log₂U + 7,36 = |X| + |Y| + 0,585·(u_X + u_Y) + log₂|d| + log₂U + 7,36.

Pro U ≥ 10^36 nahradí člen log₂U + 7,36 výraz 1 + U/(2^80·ln 2). Pro min(a,b) ≥ 2 z (B1) plyne U < 2·log₂|d| + 2·log₂U + 14,72 + |d|·2^{−U/2}/ln 2. Tato analytická mez dává U ≤ 23 pro |d| = 1, U ≤ 32 pro |d| = 13 a U ≤ 50 pro |d| = 5001. Přesná hodnota z tabulky je menší. Kontrola (B1) na 7032 reprezentacích cyklů: 0 porušení (`t6_vystup.txt`).

**Důsledek pro d = ±1** (dokázáno + spočítáno). *Žádný cyklus 3x+1 na celých číslech nemá primitivní paritní slovo, které je rotací φ(C) s Christoffelovým C, a ≥ 2, b ≥ 2. Speciálně to nemá žádný kladný cyklus 3x+1 ani žádný kladný cyklus 3x−1.*
*Důkaz.* Podle Důsledku B leží (K, U) mezi osmi dvojicemi z tabulky. Skript `t2` prošel všech 50 805 slov s těmito (K, U) a našel celé n jen pro slova 1, 01, 011, 011011 = (011)² a 00011110111 (cyklus 17). Žádné z nich nemá reprezentaci s a, b ≥ 2 a E ≠ 0. ∎

**T0046 není potřeba.** Ověřil jsem, že T0046 měří stejné veličiny: počet kroků T s lichým krokem (3n+1)/2 je naše K a počet různých lichých čísel je naše U. Mez K ≥ 301 994 je ale zbytečná, protože třída končí už u K ≤ 8 (D > 0).

**Kontrola předpokladů.**
* *Rotace:* Věta G pracuje s libovolnou dvojicí čtení. Invariance g je dokázaná a ověřená na 32 752 slovech.
* *Primitivnost C:* nutná, protipříklad C = 0101 výše.
* *min(a,b) = 1:* Důsledek B neplatí. Protipříklad: cykly 187 a 347 čísla 3x+5 mají K = 27 > K0(5) = 19 a mají reprezentace s min(a,b) = 1 (oddíl 5).
* *Dolní mez pro Λ:* T0022 platí jen pro Λ > 0, tedy jen pro kladné cykly 3x+1. Pro symetrickou verzi (d = −1, Λ < 0) jsem použil řetězové zlomky, které fungují pro obě znaménka. Bez dolní meze pro |Λ| mez nevyjde.

## 4. Část C: srovnání s repem

| výsledek repa | co říká | vztah k nové mezi |
|---|---|---|
| T0028 (Lean, s hX) | φ(C) s bloky ≤ 10^4 | obsaženo (přes T0036, potřebuje U ≥ 190 537 z T0046) |
| T0036 (Lean, bez hypotéz) | φ(C) s bloky < ≈ 0,315K a ≤ 95 000 | **obsaženo celé** (důkaz níže) |
| T0033 `no_repeat_syr_cycle` (Lean, s hX) | faktor na dvou místech, zbytek má ≤ 5·10^8 jedniček; obsahuje φ(C) s bloky ≤ 2,5·10^8 | obsaženo ve Větě G (s U ≥ 6,6·10^9 z hX): z h(F) < h(W) − log₂\|D/d\| a h(F) ≥ log₂3·u(F) plyne u(F) < 0,369U + c |
| `unique_long_parity_factor` (Lean) | faktor delší než ≈ 0,369K se neopakuje | tentýž jev, jednostranná verze bez h-váhy |
| okenní lemma (preprint, na papíře) | totéž co Věta G | **totéž** |

**Proč T0036 ⊂ nová mez** (dokázáno pro d = 1, Λ > 0). T0036 vylučuje případ 2λ + ⌊log₂U⌋ + ⌊U/2^79⌋ + 200 ≤ U, kde λ ≥ |X|, |Y|. Nová mez (Věta S a |D| ≥ 2^{K−1}Λ s T0022 a EffMeasure) vylučuje každé φ(C) s m ≥ 3 bloky, pro které h(X) + h(Y) < K − 164 − U/(2^80 ln 2). Za předpokladu T0036 je h(X) + h(Y) ≤ log₂3·(|X| + |Y|) ≤ 2·log₂3·λ ≤ log₂3·(U − 200 − U/2^79 + 1) < K − 315 − 3U/2^80. Použil jsem K > U·log₂3 (Λ > 0). To je menší než K − 164 − 1,45·U/2^80. ∎

**Co nová mez přidává:**
* třídu min(a,b) ≥ 2 pro **libovolné délky bloků** (repo: jen bloky < 0,315K nebo ≤ 95 000);
* obecné d se ztrátou jen log₂|d|; kladná i záporná n;
* žádné hX, žádné T0046, žádné Lemma M; pro d = 1 jen kontrolu K ≤ 8.

**Proč to repo nevidělo.** T0036 v Leanu dělá dvě hrubá zjednodušení:
(a) okno, ve kterém se dvě čtení liší, odhaduje číslem 2λ. Ve skutečnosti je to přesně jeden blok X a jeden blok Y. Faktor délky m − 2 z C se vyskytuje dvakrát a zbylá dvě písmena mají stejný počet nul a jedniček, takže jde o 01 proti 10;
(b) rozdíl |n_j − n_i| odhaduje rozsahem cyklu přes Lemma M (n_max ≲ 2^{K−U}·U/Λ) místo přesného rozdílu z Věty G.
Oprava (a) sama stačí na vyloučení min(a,b) ≥ 2. Vyjde ale jen K ≲ 1400 a pak je potřeba T0046. To je řád odhadu vedoucího (≈ 800). Teprve oprava (b) dá ostré K0 = 19 a obecné d.

**Co nová mez nepřidává: slova X^aY a XY^b** (dokázáno). Pro C = 0^a1 je h(X) + h(Y) = h(W) − (a−1)h(X). Z (B1) dostaneme
  (a−1)·h(X) < (log₂3 − 1)·U + log₂|d| + log₂U + 7,36 ≈ 0,369·K.
Repo má „faktor delší než 0,369K se neopakuje“. **Je to tentýž jev, ne náhoda.** Obě meze omezují společnou část dvou čtení: h(společná část) < h(W) − log₂|D/d|. Pro cyklus u kritické přímky je h(W) − log₂|D| ≈ (log₂3 − 1)U ≈ (1 − 1/log₂3)K = 0,369K. Konstanta 0,315 = 1/(2·log₂3) v T0036 vzniká ze stejné nerovnosti, jen s hrubým oknem 2λ: K − 2λ ≲ 0,369K dává λ ≳ 0,315K. Pro min(a,b) ≥ 2 je společná část vždy aspoň h(W)/2 ≈ 0,685K, proto je vyloučená celá třída.

**Kombinace s T0036 neuzavře nic nového.** Pro min(a,b) ≥ 2 je všechno vyloučeno už novou mezí. Pro C = 0^a1 je T0036 obsažena v nové mezi (viz důkaz výše). Asymptoticky: T0036 potřebuje |X|, |Y| < 0,315K, tedy (a−1)|X| > 0,685K − 0,315K = 0,37K. To už leží v oblasti nové meze. Zbývá třída X^aY s (a−1)·h(X) ≲ 0,369K a ta je otevřená pro obě metody. Jsou to vlastně obecná slova se čtvercem XX krátkého X.

## 5. Část D: výpočty

**D1: cykly 3x+d, |d| ≤ 100** (spočítáno, `t3_cykly.py`, `t3_vystup.txt`). Hledal jsem všechny cykly s nejmenší absolutní hodnotou členu ≤ 10^5 pro d > 0, gcd(d,6) = 1, na celých číslech. Záporný cyklus 3x+d je kladný cyklus 3x−d. Výsledky:
* 307 cyklů, všechny mají K ≤ 100. 241 z nich má reprezentaci s |C| ≥ 3, celkem 9262 reprezentací.
* **Věta S i mez (*) bez jediného porušení.** Ve třídě min(a,b) ≥ 2 je 42 reprezentací u 15 cyklů, všechny s U ≤ 6. Patří sem například cyklus 23 čísla 3x+5 (slovo 11010), cyklus 319 čísla 3x+13 a cyklus 7 čísla 3x+23. Tyto tři jsou Christoffelova slova se semenem (1, 0) a E* = 1, takže D | d.
* **Semenná složitost σ(W)** (min |X| + |Y|) nemá pevný vztah k K/log₂3. Platí σ ≥ K/log₂3 u 166 cyklů z 241 a σ < K/log₂3 u 75. Pro cyklus 17 je σ = 7 a K/log₂3 = 6,94. Vlastní mezí je h(X) + h(Y) > log₂(|D|/|d|). U reprezentací s nejmenším σ je nejmenší rezerva 1,85 bitu.
* **Těsnost.** Kofaktor q = d·E*/D je celé číslo. Těsná reprezentace (|q| = 1) se najde u 77 cyklů z 241, například u cyklů 5 a 17 čísla 3n−1 a u cyklů 1, 19, 23, 187, 347 čísla 3x+5. Těsnost má jednoduchý význam: |q| = 1, právě když je rozdíl dvou bodů cyklu n_j − n_i = ±2^α3^β. Pro semeno X = 1 je n_j − n_i = (n+d)/2. U cyklu 17 je to 25 − 17 = 8 = 2³. Těsnost u cyklu 17 tedy není nic výjimečného.

**D2: rodiny se semeny |X| + |Y| ≤ 12** (spočítáno, `t4_rodiny.py`, `t4_vystup.txt`, úplný výpis `t4_rodiny_vypis.txt`). Prošel jsem 43 692 dvojic. Po vyřazení komutujících, redukovatelných (jedno slovo je začátkem nebo koncem druhého) a po ztotožnění X ↔ Y a posunu společného písmene zbylo 16 575 semen. Z Věty S musí cyklus splnit |2^K − 3^U| ≤ 13·E*, a to dává K ≤ 21. Tím je klasifikace úplná pro **všechny délky C**:

| d (kladné cykly) | rodin s cyklem | cykly v rodinách (bez opakování) | ve třídě min(a,b) ≥ 2 |
|---|---|---|---|
| 3x+1 | 21 | jen triviální {1, 2} (slovo 01 a jeho mocniny) | žádný |
| 3x−1 | 48 | 5 (011) a 17 (00011110111) | žádný |
| 3x+5 | 74 | 1, 5, 19, 23 a jejich mocniny | 23 (semeno (0,1), a = 2, b = 3) |
| 3x−5 | 48 | 25, 85 (pětinásobky cyklů 3x−1) | žádný |
| 3x+13 | 144 | 1, 13, 211, 227, 251, 259, 283, 287, 319 a mocniny | 319 (semeno (0,1), a = 3, b = 5) |
| 3x−13 | 48 | 65, 221 (třináctinásobky) | žádný |

Opakování (např. (01)² = 0101 v rodině semene (0, 101)) vzniká, protože φ nemusí zachovávat primitivnost ani při E ≠ 0.

**D3: cykly 187 a 347 čísla 3x+5.** Oba mají K = 27 a U = 17, tedy jsou nad mezí U0(5) = 12. Nemají žádnou reprezentaci s min(a,b) ≥ 2. Cyklus 187 má σ = 22 se semenem (1, 011101101001011110000) a a = 6, tedy W ≅ 1^6·Y. Cyklus 347 má σ = 20 se semenem (1010001101101, 0111110), a = 1, b = 2, tedy W ≅ X·Y·Y. Leží ve zbývající třídě X^aY.

**Red team na seznamu repa** (`t5_redteam.py`, `t5_vystup.txt`). Seznam `T0020-luca/cyc5001.txt` má cykly pro |d| ≤ 5001. Z něj 27 794 cyklů s K ≤ 100 dává 2 130 992 reprezentací. Z nich 2348 je ve třídě min(a,b) ≥ 2. **Porušení: 0.** Největší U ve třídě je 12, mez U0(5001) = 31.

## 6. Filtr

* **(a) d = −1.** Všechno platí beze změny, protože vstupuje jen |d|. Třída min(a,b) ≥ 2 je prázdná i pro 3n−1. Cykly 1, 5, 17 do ní nepatří (spočítáno). Cyklus 17 je φ(001) se semenem (1110, 001), tedy min(a,b) = 1. Leží přesně na mezi: E = 139 = |D|. Argument tedy nic nevyvrací chybně.
* **(b) Kde vstupuje +1.** Ve Větě S, Větě G ani v Důsledku B nikde. Až v konečné kontrole (K ≤ 8 pro kladné cykly 3x+1, K ≤ 19 obecně). Protože je třída prázdná i pro d = −1, argument +1 a −1 vůbec nerozlišuje. Rozlišuje jen malé |d| (třída je prázdná) od větších |d|: 3x+5 a 3x+13 v ní cykly mají.
* **(c)** Nejde o m-cykly ani o Eliahouovu metodu. Závěrečná kontrola malých K je ale typu „ověření malých čísel“, i když triviálně malá.
* **(d) 3x+5:** cyklus 23 je ve třídě s U = 3 ≤ 12, souhlasí. Cykly 187 a 347 nad mezí do třídy nepatří, souhlasí. Pro 5n+1 jsem nic nepočítal (týká se divergence).

**Znaménková verze** (dokázáno, nic nového). Z Věty G je n_j − n_i = d·2^α3^β·E(X,Y)/D(W). Je n = d·S/D a S > 0, proto sign(d/D) = sign(n). Pro kladné cykly je tedy znaménko n_j − n_i rovno znaménku E(X,Y), a to pro d = +1 i d = −1 stejně. Vztah S(φ(C1)) − (n/d)·D(φ(C1)) = 2^{|φ(C1)|}·E(φ(C1), φ(C2))/D(W) je jen přepis téže identity. Nic, co by platilo pro +1 a ne pro −1, jsem nenašel.

## 7. Literatura a web (4 hledání)

* Speciální případ X = 0, Y = 1 dává E* = 1, tedy gcd(S, D) = 1 pro všechny rotace Christoffelových slov a D | d. To je obsah vyloučení Christoffelových cyklů (Knight 2026, preprint 2023; v repu citováno, článek jsem nečetl).
* Hledání nenašlo nic o slovech φ(C) s libovolnými semeny ani o invariantu E*. Nejbližší je preprint arXiv 2607.24844 (Christoffelova slova jako extremální konfigurace). Četl jsem jen abstrakt, φ(C) v něm není. **„Nenašel jsem“ neznamená „nové“.** Větu S ani Důsledek B nepovažuji za hluboké. Jsou snadným důsledkem okenního lemmatu a klasické vlastnosti Christoffelových slov, takže je mohl někdo udělat.
* Lagrangeova věta o nejlepších aproximacích, Lyndonova–Schützenbergerova věta a standardní rozklad Christoffelových slov jsou známé učebnicové výsledky.

## 8. Co dál (doporučení)

1. **Formalizace v Leanu** (nejlevnější užitek). Lean už má faktor délky m − 2 opakovaný v C (T0036), dále T0022, EffMeasure a hX33. Chybí tři věci: argument o počtu písmen (okno = jeden X a jeden Y), přesný rozdíl n_j − n_i = d·2^{|P|}3^{u(Q)}(S(Z') − S(Z))/D a konečná kontrola U ≤ 325. Výsledek by nahradil T0036 a φ(C)-část T0028 a T0033 jedinou větou bez hypotéz pro min(a,b) ≥ 2.
2. **Jednotná h-vážená verze okenního lemmatu v Leanu**, tedy h(F) < h(W) − log₂|D/d| pro každý opakovaný faktor. Obsahuje `unique_long_parity_factor`, T0036 a `no_repeat_syr_cycle` z T0033, a to s lepšími konstantami.
3. Zbývající třída X^aY s (a−1)h(X) ≲ 0,369K touto metodou nejde. Je to podstatná část všech slov, takže cesta k domněnce to není.

## 9. Tabulka nápadů

| nápad | kde vstupuje +1 | filtr | stav | skóre |
|---|---|---|---|---|
| Věta S: gcd(S(W),D(W)) \| E*(X,Y), D(W) \| d·E* | nikde (symetrické v d) | projde (není chybná), nerozlišuje | dokázáno, spočítáno (0 chyb na 2,1 mil. reprezentací) | 1 |
| Věta G (dvě čtení, h-váha) | nikde | projde, nerozlišuje | dokázáno; = okenní lemma preprintu (známé v repu) | 1 |
| Důsledek B: min(a,b) ≥ 2 ⇒ \|Λ\| < \|d\|2^{−U/2}, U ≤ 12, K ≤ 19 pro \|d\| ≤ 13; pro d = ±1 třída prázdná | jen konečná kontrola K ≤ 8 (D > 0) | projde (cykly 1, 5, 17 čísla 3n−1 mimo třídu) | dokázáno + spočítáno | 2 |
| Explicitní mez (B1) K < h(X)+h(Y)+log₂\|d\|+log₂U+7,36 | nikde | projde | dokázáno | 1 |
| Srovnání: T0036 ⊂ nová mez, X^aY = tentýž jev (0,369K) | — | — | dokázáno | 1 |
| Kombinace s T0036 pro další třídu | — | — | dokázáno: nic nového | 0 |
| Znaménková verze (sign E na stromu) | sign(n), stejné pro ±1 | neprojde | dokázáno, nic | 0 |
| Klasifikace rodin \|X\|+\|Y\| ≤ 12 pro d ∈ {±1, ±5, ±13} | — | 3n−1 má cykly ve 48 rodinách, 3x+1 jen triviální | spočítáno (úplné pro všechna C) | 1 |

## Soubory

* `semena_lib.py`: S, D, E, h, Christoffelova slova, strom dvojic, hledání reprezentací φ(C) (inverzní kroky po stromu).
* `t1_veta_s.py` → `t1_vystup.txt`: identity, Lemmata 1–3, Věta S, 0 chyb.
* `t2_mez.py` → `t2_vystup.txt`: řetězový zlomek, U0(d), K0(d), vyčerpávající průchod pro d = ±1.
* `t3_cykly.py` → `t3_vystup.txt`: cykly |d| ≤ 100, σ(W), těsnost, red team.
* `t4_rodiny.py` → `t4_vystup.txt`, `t4_rodiny_vypis.txt`: klasifikace rodin.
* `t5_redteam.py` → `t5_vystup.txt`: red team na `cyc5001.txt` z větve research/loop (příkaz na stažení je v hlavičce skriptu).
* `t6_analyticka_mez.py` → `t6_vystup.txt`: explicitní mez (B1), (B2).

Všechny výpočty běžely přes `nice` na jednom jádře, každý pod 2 minuty.
