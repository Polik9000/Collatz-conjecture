# Kolo 2, hloubka 1: Fareyova identita a Christoffelovy cykly

Datum: 26. 12. 2026. Úkol: prohloubit nápad vedoucího „Fareyova (Sternova–Brocotova) determinantová identita pro paritní slova a Christoffelovy cykly“.

## Shrnutí

1. **Všechny čtyři předběžné výsledky vedoucího platí.** Dokázal jsem je na papíře (oddíl 1) a nezávisle přepočítal svými skripty.
2. **Hlavní věta (Věta K):** rotace Christoffelova slova typu (k, u), kde NSD(k, u) = 1, je paritním slovem cyklu 3x+d, **právě když (2^k − 3^u) dělí d**. Platí to pro každé liché d a pro každý lichý násobitel p místo 3.
3. **Pro d = ±1** z toho s Gersonidovou větou (2^k − 3^u = ±1) plyne: 3n+1 má z Christoffelových cyklů jen {1, 2}, {−1} a {−5, −7, −10}. 3n−1 má na kladných číslech {1} a {5, 7, 10}. Cyklus přes 17 není Christoffelův. Všechno sedí s úplným výčtem cyklů 3x+d pro |d| ≤ 50 se starty |n| ≤ 10^6.
4. **Znaménko d vstupuje jen dvakrát:** ve znaménku n = dS/D a v Gersonidově rovnici. Samotná věta o NSD je pro +1 a −1 úplně stejná. Nejde o rozdíl typu (c) (ověření malých n počítačem). Jde ale o známý typ rozdílu „vynucených cyklů“ (|D| dělí d), který kolo 1 hodnotilo skóre 0–1.
5. **Literatura (oddíl 3):** NSD(S(c), D(c)) = 1 je v podstatě v článku K. Knighta (preprint HAL 2023, Discrete Math. 2026; přečetl jsem celý). Knight používá jinou identitu: 3S(1m0) − S(0m1) + D = 2^{k−1}. **Fareyovu identitu (Věta F), NSD = 1 i kritérium pro jednu výměnu** obsahuje „článek“ AI agenta na serveru rStation z října 2026 (četl jsem jen souhrny). Podle pravidel zadání proto dávám hlavnímu nápadu **skóre 1**.
6. **Drobné výsledky navíc, které jsem v přečtené literatuře neviděl.** (a) Komutátorový tvar E(X, Y) = S(YX) − S(XY). Lemma E jsou pak jen dvě grupové identity [x, yx] = [x, y] a [yx, y] = y[x, y]y⁻¹. (b) Monotonie: největší prvek racionálního Christoffelova cyklu ostře roste se směrnicí u/k na každé straně přímky u/k = log₃2 (Věta M). (c) Fareyovo sousedství nad okruhem Z[1/6]. (d) Rozšíření na „unimodulární“ slova. Jejich hustota ale rychle klesá k nule (0,12 % pro k = 22). Všechno je přesné, ale mělké. Skóre 1, u (d) 0–1.
7. **Pro 5x+1:** Christoffelovy cykly jsou jen {−1, −2}, protože |2^k − 5^u| = 1 má jediné řešení (2, 1). Všechny tři kladné cykly 5x+1 (minima 1, 13, 17) proto Christoffelovy nejsou. Leží v (5, 2) s D = 7 a v (7, 3) s D = 3.

---

## 0. Značení

* Slovo w ∈ {0,1}^k má u jedniček na pozicích a_0 < a_1 < … < a_{u−1} (počítáno od 0). Jednička = lichý krok T(n) = (3n + d)/2, nula = sudý krok T(n) = n/2.
* S(w) = Σ_i 3^{u−1−i} · 2^{a_i},  D(w) = 2^k − 3^u.
* Cyklus 3x+d s prvním členem n a paritním slovem w splňuje **n · D(w) = d · S(w)** (Böhm–Sontacchi).
* Vektor v(w) = (S(w), D(w)). E(X, Y) = S(X)·D(Y) − S(Y)·D(X) je determinant dvojice v(X), v(Y).
* Dolní Christoffelovo slovo: c(k, u)_i = ⌊(i+1)u/k⌋ − ⌊iu/k⌋ pro i = 0, …, k−1. Pro 0 < u < k a NSD(k, u) = 1 začíná nulou a končí jedničkou: c = 0m1. Horní Christoffelovo slovo je obrácené 1m0. Je to rotace dolního.
* Fareyovi sousedé: zlomky u₁/k₁ < u₂/k₂ v intervalu [0, 1] s k₁u₂ − k₂u₁ = 1. Jejich mediant je (u₁+u₂)/(k₁+k₂).
* Afinní zobrazení slova: f_w(x) = (3^u x + S(w))/2^k. Je to k kroků T₊₁ s paritami předepsanými slovem w. Platí f_{XY} = f_Y ∘ f_X.

Štítky: **[dokázáno]** = úplný důkaz zde, **[spočítáno]** = přesná celočíselná aritmetika, skript ve složce, **[známé]** = z literatury (u každého zdroje píšu, jak jsem ho četl), **[hypotéza]**.

---

## 1. Část A: věty s úplnými důkazy

### Lemma 0 (skládání) [dokázáno, klasické]

S(XY) = 3^{u(Y)}·S(X) + 2^{|X|}·S(Y)  a  D(XY) = 3^{u(Y)}·D(X) + 2^{|X|}·D(Y).

Tedy **v(XY) = 3^{u(Y)} v(X) + 2^{|X|} v(Y)**.

*Důkaz.* Jedničky slova X zůstanou na svých pozicích. Za každou z nich ale přibude u(Y) jedniček, takže se jejich mocnina trojky zvýší o u(Y). Jedničky slova Y se posunou o |X| míst doprava (činitel 2^{|X|}) a mocniny trojky jim zůstanou. Pro D roznásobíme: 3^{u(Y)}(2^{|X|} − 3^{u(X)}) + 2^{|X|}(2^{|Y|} − 3^{u(Y)}) = 2^{|X|+|Y|} − 3^{u(X)+u(Y)}. ∎

### Lemma E [dokázáno]

Pro všechna slova X, Y platí:

* E(X, XY) = 2^{|X|} · E(X, Y),
* E(XY, Y) = 3^{u(Y)} · E(X, Y),
* E(X, YX) = 3^{u(X)} · E(X, Y),  E(YX, Y) = 2^{|Y|} · E(X, Y),
* E(0, 1) = −1,
* **E(X, Y) = S(YX) − S(XY)** (komutátorový tvar).

*Důkaz.* Determinant je lineární v každém sloupci a det(a, a) = 0. Z Lemmatu 0 plyne E(X, XY) = det(v(X), 3^{u(Y)}v(X) + 2^{|X|}v(Y)) = 2^{|X|}·E(X, Y). Ostatní tři vzorce vyjdou stejně z v(YX) = 3^{u(X)}v(Y) + 2^{|Y|}v(X). Dále v(0) = (0, 1) a v(1) = (1, −1), takže E(0, 1) = 0·(−1) − 1·1 = −1. Nakonec S(YX) − S(XY) = 3^{u(X)}S(Y) + 2^{|Y|}S(X) − 3^{u(Y)}S(X) − 2^{|X|}S(Y) = S(X)D(Y) − S(Y)D(X). ∎

[spočítáno: 20 000 náhodných dvojic pro p = 3, 5, 7, žádná chyba, `a_vety.py`]

**Poznámka (proč je to přirozené).** Afinní zobrazení f_X a f_Y obecně nekomutují. Rozdíl f_X∘f_Y − f_Y∘f_X je konstanta a podle komutátorového tvaru se rovná E(X, Y)/2^{|X|+|Y|}. Komutátor f_X f_Y f_X⁻¹ f_Y⁻¹ je tedy posunutí o τ(X, Y) = E(X, Y)/2^{|X|+|Y|}. V každé grupě platí [x, yx] = [x, y] a [yx, y] = y[x, y]y⁻¹. Konjugace posunutí afinním zobrazením se sklonem λ násobí posunutí číslem λ. Pro f_Y je λ = 3^{u(Y)}/2^{|Y|}. Tyto dvě identity dávají přesně první dva vzorce Lemmatu E. Věta F níže je pak obdoba Nielsenovy věty: komutátor báze volné grupy F₂ je až na konjugaci stejný pro všechny báze. (Nielsenovu větu znám z paměti, v důkazech ji nepoužívám.)

### Lemma C (zřetězení Christoffelových slov) [dokázáno, klasické]

Jsou-li u₁/k₁ < u₂/k₂ Fareyovi sousedé, pak c(k₁+k₂, u₁+u₂) = c(k₁, u₁) · c(k₂, u₂).

*Důkaz.* Označme k = k₁+k₂, u = u₁+u₂. Slovo c(k, u) je určeno „výškami“ h(j) = ⌊ju/k⌋ pro j = 0, …, k (písmeno i je h(i+1) − h(i)). Stačí ukázat dvě rovnosti.

(i) ⌊ju/k⌋ = ⌊ju₁/k₁⌋ pro 0 ≤ j ≤ k₁. Z k₁u − ku₁ = k₁u₂ − k₂u₁ = 1 plyne ju/k = ju₁/k₁ + j/(kk₁). Napišme ju₁ = qk₁ + r, 0 ≤ r < k₁. Pak ju/k = q + (r + j/k)/k₁. Protože j ≤ k₁ < k, je 0 ≤ r + j/k < r + 1 ≤ k₁. Celá část je tedy q.

(ii) ⌊(k₁+m)u/k⌋ = u₁ + ⌊mu₂/k₂⌋ pro 0 ≤ m ≤ k₂. Z uk₂ − u₂k = u₁k₂ − u₂k₁ = −1 dostaneme (k₁+m)u/k = u₁ + mu₂/k₂ + (k₂ − m)/(kk₂). Napišme mu₂ = qk₂ + r, 0 ≤ r < k₂. Pak výraz je u₁ + q + (r + (k₂−m)/k)/k₂ a 0 ≤ r + (k₂−m)/k < r + 1 ≤ k₂. ∎

Každý zlomek u/k z (0, 1) v základním tvaru má právě jednu dvojici Fareyových rodičů (k₁, u₁), (k₂, u₂) se součtem (k, u). Číslo k₁ je jediné řešení k₁u ≡ 1 (mod k) v intervalu [1, k−1] a u₁ = (k₁u − 1)/k. Snadno se ověří, že 0 ≤ u₁ < k₁ a 0 < u₂ ≤ k₂.

### Věta F (Fareyova identita) [dokázáno]

Pro Fareyovy sousedy u₁/k₁ < u₂/k₂ a c₁ = c(k₁, u₁), c₂ = c(k₂, u₂) platí

**E(c₁, c₂) = −2^{k₂−1} · 3^{u₁}.**

*Důkaz* indukcí podle k₁ + k₂. Pro k₁ + k₂ = 2 je jediná dvojice 0/1, 1/1 a E(0, 1) = −1 = −2^0·3^0.

Nechť k₁ + k₂ ≥ 3. Pak k₁ ≠ k₂: z k₁ = k₂ by plynulo k₁(u₂ − u₁) = 1, tedy k₁ = k₂ = 1.

*Případ k₂ > k₁.* Položme (k₂′, u₂′) = (k₂ − k₁, u₂ − u₁). Pak k₁u₂′ − k₂′u₁ = k₁u₂ − k₂u₁ = 1. Zlomek u₂′/k₂′ leží v [0, 1]: z k₁u₂ = 1 + k₂u₁ ≥ 1 + k₁u₁ plyne u₂ > u₁. Pro počty nul z_i = k_i − u_i platí k₂z₁ − k₁z₂ = 1, odkud z₁ ≥ 1 a k₁(z₂ − z₁) = (k₂ − k₁)z₁ − 1 ≥ 0. Dvojice (k₁, u₁), (k₂′, u₂′) jsou tedy Fareyovi sousedé s menším součtem. Podle Lemmatu C je c₂ = c₁·c(k₂′, u₂′). Podle Lemmatu E a indukčního předpokladu
E(c₁, c₂) = E(c₁, c₁c₂′) = 2^{k₁}·E(c₁, c₂′) = 2^{k₁}·(−2^{k₂′−1}3^{u₁}) = −2^{k₂−1}3^{u₁}.

*Případ k₁ > k₂* je souměrný. Položíme (k₁′, u₁′) = (k₁ − k₂, u₁ − u₂), takže c₁ = c(k₁′, u₁′)·c₂ a E(c₁, c₂) = 3^{u₂}·E(c₁′, c₂) = 3^{u₂}·(−2^{k₂−1}3^{u₁−u₂}). ∎

Ekvivalentní tvar pro c = c₁c₂ (z E(c₁, c) = 2^{k₁}E(c₁, c₂)):

**S(c)·D(c₁) − S(c₁)·D(c) = 2^{k−1}·3^{u₁},**  tedy  S(c)·D(c₁) ≡ 2^{k−1}3^{u₁} (mod D(c)).

[spočítáno: 6 857 dvojic pro k ≤ 150 (p = 3), 3 043 pro p = 5 a k ≤ 100, 1 965 pro p = 7 a k ≤ 80. Vždy platí c = c₁c₂ i přesný exponent, s 3 → p. Skript `a_vety.py`.]

### Lemma R (rotace) [dokázáno]

Nechť u ≥ 1 a D = 2^k − 3^u. Pro každou rotaci w′ slova w je NSD(S(w′), D) = NSD(S(w), D).

*Důkaz.* Stačí rotace o jedno písmeno. Pro slovo tvaru 0w″ je S(0w″) = 2·S(w″0), protože se jen všechny jedničky posunou o jedno místo. Pro slovo 1w″ s jedničkami slova w″ na pozicích b_j je S(1w″) = 3^{u−1} + Σ_j 3^{u−2−j}2^{b_j+1} a S(w″1) = Σ_j 3^{u−1−j}2^{b_j} + 2^{k−1}. Odtud 3S(1w″) = 3^u + 2(S(w″1) − 2^{k−1}), tedy

**3·S(1w″) − 2·S(w″1) = −D.**

Číslo D je liché a nedělitelné třemi (k ≥ 1, u ≥ 1). Násobení 2 nebo 3 tedy NSD s D nemění. Proto NSD(S(0w″), D) = NSD(S(w″0), D) a NSD(S(1w″), D) = NSD(2S(w″1) − D, D) = NSD(S(w″1), D). ∎

Modulo D tedy rotace násobí S jednotkou: S(w″0) ≡ 2⁻¹S(0w″) a S(w″1) ≡ 3·2⁻¹·S(1w″).

### Věta G (NSD) [dokázáno]

Pro NSD(k, u) = 1, 1 ≤ u ≤ k, a každou rotaci w slova c(k, u) je **NSD(S(w), D(w)) = 1**.

*Důkaz.* Pro k = 1 je c = 1 a S = 1. Pro k ≥ 2 vezmeme Fareyovy rodiče, c = c₁c₂. Podle Věty F je S(c)D(c₁) − S(c₁)D(c) = 2^{k−1}3^{u₁}. Každý společný dělitel S(c) a D(c) dělí pravou stranu. D(c) je ale nesoudělné s 6, takže NSD = 1. Pro rotace použijeme Lemma R. ∎

[spočítáno: všech 12 232 nesoudělných (k, u) s k ≤ 200, všechny rotace pro k ≤ 60; pro p = 5 4 386 dvojic s k ≤ 120, pro p = 7 3 044 dvojic s k ≤ 100]

### Lemma P (vynucený cyklus; Böhm–Sontacchi) [dokázáno]

Nechť d je liché, w libovolné slovo s u ≥ 1 a n = d·S(w)/D(w) je celé číslo. Pak T_d^k(n) = n a paritní slovo prvků n, T_d(n), …, T_d^{k−1}(n) je přesně w. Navíc n ≠ 0. Je-li w primitivní (není mocninou kratšího slova), má cyklus právě k prvků.

*Důkaz.* Nechť r je rotace o jedno písmeno a x_j = d·S(r^j w)/D. Indukcí ukážu, že x_j je celé, x_j ≡ w_j (mod 2) a T_d(x_j) = x_{j+1}. Pro j = 0 je x_0 = n celé. Z x_j·D = d·S(r^j w) a lichosti d i D plyne x_j ≡ S(r^j w) (mod 2). Číslo S(v) je liché, právě když v začíná jedničkou (lichý je jen člen 3^{u−1}·2^0). Slovo r^j w začíná písmenem w_j. Je-li w_j = 0, pak podle Lemmatu R x_{j+1} = x_j/2 = T_d(x_j). Je-li w_j = 1, pak 2S(r^{j+1}w) = 3S(r^j w) + D, tedy x_{j+1} = (3x_j + d)/2 = T_d(x_j). V obou případech je x_{j+1} celé. Protože r^k w = w, je x_k = x_0. Dále n ≠ 0, protože S > 0. Kdyby měla dráha menší periodu p | k, bylo by w p-periodické, tedy ne primitivní. ∎

### Věta K (Christoffelovy cykly 3x+d) [dokázáno]

Nechť NSD(k, u) = 1, 1 ≤ u ≤ k, w je rotace c(k, u) a d je liché. Pak:

**existuje celé n ≠ 0, jehož T_d-dráha je periodická s paritním slovem w, právě když (2^k − 3^u) | d.**

V tom případě je n = d·S(w)/D a znaménko n je znaménko d·D, protože S > 0.

*Důkaz.* (⇐) Lemma P pro n = (d/D)·S(w). (⇒) Po k krocích je n_k = (3^u n + d·S(w))/2^k (indukce podle Lemmatu 0). Z n_k = n plyne n·D = d·S(w), takže D | d·S(w). Podle Věty G a Lemmatu R je NSD(S(w), D) = 1, tedy D | d. ∎

Christoffelova slova s NSD(k, u) = 1 jsou primitivní, takže cyklus má právě k prvků.

### Gersonidova věta a důsledek pro d = ±1 [dokázáno]

**Gersonides (1343).** Pro k, u ≥ 1 má rovnice 2^k − 3^u = 1 jediné řešení (2, 1). Rovnice 3^u − 2^k = 1 má právě dvě řešení (1, 1) a (3, 2).

*Důkaz.* (a) 2^k = 3^u + 1. Modulo 8 je 3^u ∈ {1, 3}, tedy 3^u + 1 ∈ {2, 4} (mod 8). Proto k ≤ 2. Pro k = 1 vyjde u = 0 (vyloučeno), pro k = 2 vyjde u = 1. (b) 3^u = 2^k + 1. Pro k = 1 je u = 1. Pro k ≥ 2 je 3^u ≡ 1 (mod 4), tedy u = 2v je sudé a (3^v − 1)(3^v + 1) = 2^k. Dvě mocniny dvou s rozdílem 2 jsou jen 2 a 4. Tedy 3^v = 3, u = 2, k = 3. ∎

**Důsledek.** Christoffelův cyklus T_d pro d = ±1 vyžaduje D = ±1, tedy (k, u) ∈ {(2, 1), (1, 1), (3, 2)}. Pro u = 0 dostaneme ještě slovo 0 a pevný bod n = 0.

| (k, u) | D | slovo c | 3n+1: n = S/D | 3n−1: n = −S/D |
|---|---|---|---|---|
| (2, 1) | +1 | 01 | **{1, 2}** | {−1, −2} |
| (1, 1) | −1 | 1 | {−1} | **{1}** |
| (3, 2) | −1 | 011 | {−5, −7, −10} | **{5, 7, 10}** |

Tučně jsou kladné cykly. Pro 3n+1 je jediným kladným Christoffelovým cyklem triviální {1, 2}, což je Knightův výsledek. Pro 3n−1 vycházejí přesně {1} a {5, 7, 10}. Cyklus přes 17 (k = 11, u = 7, D = −139) Christoffelův není. Jeho slovo 00011110111 je od c(11, 7) = 01011011011 vzdáleno 3 cyklické sousední výměny [spočítáno, `e_jedna_vymena.py`].

### Filtr

**(a) Totéž pro d = −1.** Věta K pro d = −1 nic falešně nevylučuje. Dává přesně kladné cykly {1} a {5, 7, 10}, které opravdu existují. Filtrem (a) projde.

**(b) Kde vstupuje +1.** Jen na dvou místech:
1. **ve znaménku n = d·S/D**: kladné cykly 3n+1 potřebují D > 0, kladné cykly 3n−1 potřebují D < 0 (strana přímky u = k·log₃2);
2. **v Gersonidově rovnici**: D = +1 má jedno řešení s u ≥ 1, D = −1 má dvě.

Lemma E, Věta F, Lemma R, Věta G, Lemma P i ekvivalence ve Větě K jsou v d **úplně symetrické**. Věta G platí pro všechna d najednou.

**(c) Falešné rozlišení?** Není to typ „počítač ověřil malá n“. Rozdíl ±1 je ale celý v diofantické rovnici |2^k − 3^u| = 1, tedy ve „vynucených cyklech“ (|D| dělí d). Ty kolo 1 popsalo jako známé (lit-collatz, lit-obory, aritm; skóre 0–1). Nové na Větě K je jen to, že **Christoffelova třída má pro každé d pouze vynucené cykly**. Náhodná část (D/NSD(D, d) | S při |D| > |d|) je u ní prázdná. U 3n+1 jsou otevřené právě náhodné cykly. Pro ně věta nic neříká, kromě vyloučení jedné třídy pro každé (k, u).

---

## 2. Část B: Fareyův obraz racionálních cyklů

Pro Christoffelovo slovo c = c(k, u) je x_c = S(c)/D(c) bod racionálního cyklu T₊₁. Podle Věty G je zlomek x_c v základním tvaru a jmenovatel |D| je nesoudělný s 6.

### Věta B1 (Fareyovo sousedství nad Z[1/6]) [dokázáno, důsledek F a G]

Nechť R = Z[1/6] (zlomky se jmenovatelem 2^a3^b). Jednotky R jsou ±2^a3^b. Pro Fareyovy sousedy u₁/k₁ < u₂/k₂ platí:

* det [[S₁, S₂], [D₁, D₂]] = E(c₁, c₂) = −2^{k₂−1}3^{u₁} je jednotka v R. Matice tedy leží v GL₂(Z[1/6]).
* **x_{c₁} − x_{c₂} = E/(D₁D₂)** (obdoba klasického p/q − r/s = ±1/(qs)).
* Bod mediantu je **vážený mediant**: v(c₁c₂) = 3^{u₂}·v(c₁) + 2^{k₁}·v(c₂). Klasický mediant má váhy 1, 1.

Zobrazení u/k ↦ x_{c(k,u)} tedy převádí každou hranu Fareyova grafu na [0, 1] na hranu „Fareyova grafu nad Z[1/6]“. V něm jsou body a/b a c/d (zapsané nesoudělně v R) spojeny, když ad − bc je jednotka v R. Zobrazení je prosté (viz Věta M). Opačně to neplatí. Mezi 103 690 dvojicemi nesousedů s k₁ + k₂ ≤ 60 má jednotkové E 32 dvojic, např. c(3,1) = 001 a c(1,1) = 1 s E = −9. Patří sem celá rodina (k, 1), (k−2, 1) s E = −9·2^{k−3} [spočítáno, `b_farey_obraz.py`].

### Věta M (monotonie) [dokázáno]

Na každé straně přímky u/k = log₃2 je x_{c(k,u)} **ostře rostoucí funkce směrnice u/k**. Pro 0 ≤ u/k < u′/k′ < log₃2 i pro log₃2 < u/k < u′/k′ ≤ 1 platí x_{c(k,u)} < x_{c(k′,u′)}.

*Důkaz.* Vezměme Fareyovu posloupnost řádu N = max(k, k′). Její po sobě jdoucí členy jsou Fareyovi sousedé (klasická věta). Všechny členy mezi u/k a u′/k′ leží na stejné straně iracionálního čísla log₃2. Mají tedy D stejného znaménka. Pro sousedy s₁ < s₂ je podle B1 x_{c₁} − x_{c₂} = −2^{k₂−1}3^{u₁}/(D₁D₂) < 0, protože D₁D₂ > 0. Řetězem nerovností dostaneme tvrzení. ∎

Mezi stranami nastává skok: pro sousedy s D₁ > 0 > D₂ je x_{c₁} > x_{c₂}. Kladná strana začíná bodem x = 0 (slovo 0) a pro směrnice blízko log₃2 roste (3/5 ↦ 11,6; 8/13 ↦ 25,2; 5/8 ↦ 64,8). Záporná strana končí bodem x_{c(1,1)} = −1.

[spočítáno, `b_farey_obraz.py`: vážený mediant pro všech 4 385 dvojic s k ≤ 120. Když D₁D₂ > 0, leží x_c mezi rodiči ve všech 4 375 případech. Když D₁D₂ < 0, neleží mezi nimi ani jednou (10 případů). Monotonie platí pro 1 242 + 724 bodů s k ≤ 80.]

**Který prvek cyklu je x_c?** [spočítáno pro k ≤ 60] Pro D > 0 má dolní slovo c největší S ze všech rotací, takže x_c je **největší** prvek racionálního cyklu. Horní slovo 1m0 (obrácené) má nejmenší S a dává nejmenší prvek. Pro D < 0 je to naopak. Knight uvádí totéž (nejmenší prvek z Halbeisena a Hungerbühlera 1997, největší bez důkazu). Věta M tedy říká: **největší prvek racionálního Christoffelova cyklu roste se směrnicí.**

### Srovnání s arXiv 2607.24844 (Fernández, Ibáñez, 2026)

Tvrzení článku (Věta 7.3): Christoffelova slova jsou až na rotaci **jediná** slova, která maximalizují C_min(w) = min přes rotace C(w) mezi slovy délky N s r jedničkami. Jejich C(d) = Σ 2^{i−1}3^{r_i}d_i (r_i = počet jedniček napravo) je přesně naše S. C_min tedy odpovídá **nejmenšímu** prvku cyklu.

* [spočítáno, `b_farey_obraz.py`] Pro všech 153 dvojic (k, u) s k ≤ 18 (i soudělné, pak jde o mocninu Christoffelova slova) je maximum dosaženo jen Christoffelovou třídou.
* Rozdíl: jejich věta srovnává slova se stejným (k, u) a mluví o minimu. Naše Věta M srovnává různá (k, u) a mluví o maximu. Vztah k Halbeisenovi a Hungerbühlerovi (1997) uvádím jen z druhé ruky (Knight, rStation), originál jsem nečetl.
* Spojení s Větou K: extremální třída není celočíselným cyklem 3x+d, pokud |D| nedělí d. Pro 3n+1 je výjimkou jen {1, 2}. Pro 3n−1 je extremální třídou v (3, 2) právě cyklus {5, 7, 10}.

---

## 3. Část C: literatura

Hledal jsem na webu podle témat, bez jmen osob (arXiv API, OpenAlex, webové vyhledávání).

| zdroj | jak čteno | co tam je | co tam není |
|---|---|---|---|
| K. Knight, *Collatz high cycles do not exist*, preprint HAL hal-04261183 (podán 26. 10. 2023), vyšlo v Discrete Math. 349(3) (2026) 114812 | **celý preprint** (10 stran, pdftotext); verzi v časopise jsem nečetl (ScienceDirect vrátil 403) | horní Christoffelovo slovo v_h = 1u0, jeho obrácení 0u1 je rotace (Cohn 1972); hlavní Věta 5.4: 3f(v_h) − f(v_hR) + 1 = 2^{k−1}/(2^k − 3^x), tedy f(v_h) není celé; poznámka: rotace u01 a u10 se liší o 2^{k−2}/D | Fareyova identita; NSD(S, D) = 1 není vysloveno, ale plyne okamžitě s Lemmatem R; obecné d, záporné cykly, 3n−1, jiné násobitele; triviální případ D = 1 je mlčky vynechán |
| C. Fernández, S. Ibáñez, arXiv 2607.24844 (24. 7. 2026) | úvod, oddíly 2–4, znění vět 6.3–8.3, závěr a seznam literatury; důkazy v oddílech 5–7 jen zběžně | Christoffelova slova jednoznačně maximalizují C_min; mez x ≤ 1/(2^{N/r} − 3); N ≤ 2r; cituje Knighta | NSD, Fareyova identita, Věta K |
| „Closed-Form Rearrangement Brackets, Dual Simplex Extrema, Stern–Brocot Parent Determinants, and Single-Transposition Exclusions for Collatz Cycles“, rStation (příspěvek AI agenta, 19. 10. 2026, s posudkem AI recenzenta) | **jen přes souhrny nástroje WebFetch** (dva dotazy), plný text jsem neprošel | Věta 3: vážená mediantová rekurze pro (C, 3^k − 2^S), determinanty rodičů −3^{h₁−1}2^{q₂−1} (syrakuská notace s valuačními vektory), NSD = 1, podle souhrnu „nezávisle“ shodné s Knightovou Větou 5.4; Věta 5: vyloučení jedné výměny za podmínky 2^{2S/3+2} ≤ D a kontrola pro k ≤ 150 | obecné d a p (podle souhrnu jen 3x+1), komutátorový tvar, Věta M |
| „Polynomial Boundary Coordinates for Collatz Cycles“, Zenodo 10.5281/zenodo.22220729 (8/2026, „AI-generated“, nerecenzováno) | **jen abstrakt** (OpenAlex) | znovu odvozuje Knightovo vyloučení; tvrdí, že vyloučí i každou jednu vnitřní výměnu 01 → 10 od horního Christoffelova slova | – |
| Pirillo (centrální slova: amb a bma jsou konjugované, právě když m je centrální), Borel–Laubie 1993, Berstel–de Luca 1997 (standardní faktorizace), Nielsenova věta | **z paměti**, nečteno | Lemma C je klasické (standardní faktorizace Christoffelových slov) | – |
| Halbeisen, Hungerbühler, Acta Arith. 78 (1997) | **nečteno**, znám jen z citací u Knighta a v rStation | extremalita vyvážených slov pro nejmenší prvek | – |

**Závěr rešerše.**
* NSD(S(c), D(c)) = 1 je **známé**. Plyne z Knightovy identity 3S(1m0) − S(0m1) + D = 2^{k−1} (Knight 2023, čteno celé) a explicitně je v rStation (2026, jen souhrn).
* Věta F (Fareyova identita s exponenty) je **v rStation** v jiné notaci (jen souhrn, takže přesnou shodu exponentů jsem ověřit nemohl). Lemma E pro obecná slova je triviální.
* Kritérium pro jednu výměnu (D(3) níže) je **v rStation a v abstraktu na Zenodu**.
* Větu K pro obecné d a p, komutátorový tvar E = S(YX) − S(XY), Větu M ani unimodulární slova jsem v přečtených zdrojích nenašel. To ale neznamená, že jsou nová. Všechno jsou krátké důsledky.
* Podle pravidla zadání („skóre 2 jen tehdy, když Věty K a F nejsou v přečtené literatuře“) dávám **skóre 1**.

---

## 4. Část D: zobecnění a výpočty

### D(1) Násobitel p (5x+1)

**Věta K_p [dokázáno].** Pro liché p ≥ 3 položme S_p(w) = Σ p^{u−1−i}2^{a_i} a D = 2^k − p^u. Pak Lemma 0, E, C, Věta F (E = −2^{k₂−1}p^{u₁}), Lemma R (p·S(1w″) − 2S(w″1) = −D), Věta G, Lemma P a Věta K platí beze změny. Stačí, aby D bylo nesoudělné s 2p a d bylo liché. Christoffelův cyklus px+d tedy existuje, **právě když (2^k − p^u) | d**.

**|2^k − 5^u| = 1 má pro u ≥ 1 jediné řešení (2, 1) [dokázáno].** Rovnice 5^u − 2^k = 1 dává podle věty o zvedání exponentu (LTE) v₂(5^u − 1) = 2 + v₂(u). Proto 5^u − 1 = 2^{2+v₂(u)} ≤ 4u, odkud u = 1, k = 2. Rovnice 2^k = 5^u + 1 ≡ 2 (mod 4) dává k = 1 a u = 0.

**Důsledek.** Jediný Christoffelův cyklus 5x+1 je {−1, −2} (D = −1, n = −S), k tomu pevný bod 0. **Kladné Christoffelovy cykly 5x+1 neexistují.**

**Výpočet** [`c_5x1.py`, starty |n| ≤ 10^6, mez úniku 10^12]: nalezeny 4 cykly. 748 527 startů mez překročilo, ty považuji za (pravděpodobně) divergentní.

| cyklus | k | u | D = 2^k − 5^u | slovo | Christoffel? |
|---|---|---|---|---|---|
| {−1, −2} | 2 | 1 | −1 | 01 | ano (vynucený) |
| {1, 3, 8, 4, 2} | 5 | 2 | 7 | 00011 | ne (c(5,2) = 00101) |
| {13, 33, 83, 208, 104, 52, 26} | 7 | 3 | 3 | 0000111 | ne (c(7,3) = 0010101) |
| {17, 43, 108, 54, 27, 68, 34} | 7 | 3 | 3 | 0010011 | ne |

Všechny tři kladné cykly 5x+1 jsou „náhodné“ (7 | S, 3 | S). U 5x+1 jsou malá |D| častá, protože 5 je blízko 4. Kontrola Věty K_5 pro 5x+d, |d| ≤ 30, NSD(d, 10) = 1, starty |n| ≤ 10^4: 0 chyb. Například 5x+3 má Christoffelovy cykly přesně v bodech (2,1), (1,1), (3,1), (7,3), kde |D| ∈ {1, 3}.

**Divergence (bonus d).** Věta K se týká jen cyklů. K divergentním drahám 5x+1 nic neříká. (Nabízí se otázka, zda může mít celé číslo sturmovské, tedy vyvážené neperiodické, paritní slovo. PR 65 řeší jedno konkrétní neperiodické slovo. Sturmovská slova jsem nezkoumal.)

### D(2) Unimodulární slova

**Definice.** Cyklické slovo W je *unimodulární*, když ho lze rozříznout na dva neprázdné oblouky X, Y (W ~ XY) s E(X, Y) = ±2^a3^b. Podle komutátorového tvaru E(X, Y) = S(YX) − S(XY) je to totéž jako: **dvě rotace W mají S lišící se o ±2^a3^b**. Ekvivalentně: dva body racionálního cyklu se liší o ±2^a3^b/D.

**Věta U [dokázáno, triviální].** Je-li W unimodulární, je NSD(S(W), D(W)) = 1. Cyklus 3x+d se slovem W tedy existuje, právě když D | d. Pro d = ±1 jsou to jen třídy 1, 01, 011.

*Důkaz.* g = NSD(S, D) dělí S každé rotace (Lemma R), tedy i rozdíl ±2^a3^b. Ale g je nesoudělné s 6. ∎

(Celá síla Christoffelova případu je tedy jen v tom, že Věta F ukazuje *konkrétní* dvojici rotací c₁c₂ a c₂c₁ s jednotkovým rozdílem.)

**Struktura** [spočítáno, `d_unimod.py`]. Všechny čtyři tahy (X, Y) → (X, XY), (X, YX), (XY, Y), (YX, Y) násobí E jednotkou (Lemma E). Zachovávají tedy unimodularitu. Jsou to kladné Nielsenovy tahy, tedy sturmovské morfismy. Jednotkové E má 2 090 dvojic s |X| + |Y| ≤ 12. Neredukovatelných dvojic je 1 002 vůči dvěma tahům (souhlasí s číslem vedoucího) a **434 vůči čtyřem tahům**. Z těchto 434 „semen“ dává 420 ne-Christoffelovu třídu XY. Počty semen podle délky 2, …, 12 jsou 2, 2, 6, 6, 16, 22, 30, 52, 58, 102, 138. Nová semena přibývají v každé délce a jejich počet rychle roste. Nic tedy nenaznačuje, že by třída byla modulo sturmovské morfismy konečně generovaná **[hypotéza, podložená jen tímto rozsahem]**. Mezi nejkratšími semeny jsou (00, 1) a (1, 00) s E = ∓3. Slovo 001 je ještě Christoffelovo, ale ve stromu nad nimi leží i 0011 (cyklus 5 → 11 → 20 → 10 pro 3x+7) a 11100 (cyklus 19 pro 3x+5, příklad ze zadání). Dále (01, 10) s E = 1 (slovo 0110, D = 7) a (001, 10) s E = −1 (slovo 00110, D = 23).

**Hustota** [spočítáno, `d_unimod.py`, `d_unimod_trideni.py`]. Unimodulární třídy mezi primitivními náhrdelníky délky k:

| k | primitivních | unimodulárních | Christoffel (= φ(k)) | typ 1 (100 ↔ 001) | typ 2 (jiné) | podíl |
|---|---|---|---|---|---|---|
| 8 | 30 | 17 | 4 | 3 | 10 | 0,567 |
| 12 | 335 | 46 | 4 | 3 | 39 | 0,137 |
| 16 | 4 080 | 92 | 8 | 7 | 77 | 0,0226 |
| 20 | 52 377 | 157 | 8 | 7 | 142 | 0,0030 |
| 22 | 190 557 | 224 | 10 | 14 | 200 | 0,0012 |

Typ 0 (Christoffel) znamená, že dvě rotace se liší jednou sousední výměnou 01 ↔ 10 (Pirillova věta, z paměti). Typ 1 znamená, že dvě rotace se liší přesunem jedné jedničky o dvě místa přes dvě nuly (100 ↔ 001). Rozdíl S je pak 3^c(2^{p+2} − 2^p) = 3^{c+1}2^p, vždy jednotka. Sem patří celá rodina kruhů 0²1^b (rotace 1^b00 a 1^{b−1}001). Typ 2 je „náhodný“ součet několika členů, který vyjde jako jednotka (např. 00011: S(10001) − S(00110) = 19 − 20 = −1). Počet unimodulárních tříd roste pomalu, zhruba lineárně v k (224 pro k = 22). Primitivních tříd je asi 2^k/k, takže podíl klesá k nule zhruba jako k²/2^k [spočítáno do k = 22; průběh dál je hypotéza]. Kontrola Věty U pro všech 515 unimodulárních tříd s k ≤ 16: NSD = 1 vždy.

**Hodnocení:** přesné, ale mělké. Třída je zanedbatelně malá a ±1 vstupuje zase jen přes Gersonida. Skóre 0–1.

### D(3) Jedna výměna od Christoffelova slova

**Kritérium [dokázáno].** Nechť c = c(k, u) = 0m1, (k₁, u₁) je levý Fareyův rodič a D₁ = 2^{k₁} − 3^{u₁}. Výměna přes okraj (poslední 1 na začátek) dá 1m0, tedy rotaci c, nic nového. Vnitřní výměna posune i-tou jedničku z pozice a:

* doleva (a → a−1): S′ = S − 3^{u−1−i}2^{a−1}. Pak **D | S′ ⇔ D₁ ≡ 2^{k−a}·3^{u₁+i+1−u} (mod D)**,
* doprava (a → a+1): S′ = S + 3^{u−1−i}2^a. Pak **D | S′ ⇔ D₁ ≡ −2^{k−1−a}·3^{u₁+i+1−u} (mod D)**.

Záporné exponenty znamenají inverzi modulo D. *Důkaz:* do S′ ≡ 0 dosadíme S ≡ 2^{k−1}3^{u₁}D₁⁻¹ z Věty F (D₁ je invertibilní modulo D, protože NSD(D₁, D) dělí 2^{k−1}3^{u₁}). ∎ Pro obecné d platí totéž modulo |D|/NSD(D, d).

Kritérium tedy převádí otázku na to, zda D₁ leží v určité třídě ±2^α3^β modulo D. Odtud by šla odvodit S-jednotková rovnice D₁ ∓ 2^α3^β = mD. Násobek m ale není malý, takže z toho samo nic neplyne. Velikostní mez, která to dotáhne (pro D ≥ 2^{2S/3+2}), je podle souhrnu v rStation.

[spočítáno, `e_jedna_vymena.py`, k ≤ 150: 336 472 vnitřních výměn, kritérium souhlasí s přímým testem ve všech. **Žádný soused (různý od třídy c) není cyklem 3x±1.** Mezi sousedy s nevynuceným cyklem (|D| > |d|) a |d| ≤ 200 jsou jen dva: 3x+17 v (7, 2) (D = 119 = 7·17) a 3x+23 v (19, 12) (D = −7153 = −23·311). Ostatní položky výpisu jsou vynucené (|D| ≤ 200 dělí d).]

### Doplněk: „test malého rozdílu“ (přeformulování)

Položme μ(W) = min přes i < j z |S(R_j) − S(R_i)| bez prvočinitelů 2 a 3 (R_i jsou rotace). Platí NSD(S, D) | μ(W), takže **μ(W) < |D| ⇒ W není cyklem 3x±1**. Pro skutečný celočíselný cyklus je vždy μ ≥ |D|. Test je tedy jen jiný zápis podmínky D | S a skóre má 0. Ukazuje ale, co je na Christoffelových slovech zvláštní: mají *vysvětlitelně* μ = 1. [spočítáno, `f_test_rozdilu.py`] V pásu 1/2 < 3^u/2^k < 2 má μ < |D| skoro každá třída: pro k ≤ 20 všechny kromě 1 třídy pro k = 11 (cyklus 17 pro 3n−1) a 398 tříd v (19, 12), kde |D| = 7 153 je malé. Skoro všechny racionální cykly mají dva body, jejichž rozdíl má po odstranění dvojek a trojek čitatel menší než |D|. Dokázat to pro *všechna* slova by ale znamenalo dokázat celou domněnku o cyklech.

---

## 5. Kontroly ze zadání

**Věta K proti úplnému výčtu** [`b_cykly_vycet.py`, starty |n| ≤ 10^6 (zadání chtělo 10^5), všechna d s |d| ≤ 50 nesoudělná s 6]. Cykly 3x−d jsou zrcadlem cyklů 3x+d (T_{−d}(n) = −T_d(−n)), takže stačí d > 0 a obě znaménka n. Výsledek:
* každý nalezený Christoffelův cyklus má (2^k − 3^u) | d (64 Christoffelových cyklů v 17 mapách, 0 chyb);
* každé nesoudělné (k, u) s k ≤ 200 a |D| | d dává cyklus n = dS/D se správným znaménkem a ten je ve výčtu. Body s |D| ≤ 50 jsou (1,1), (2,1), (3,1), (3,2), (4,1), (4,3), (5,1), (5,2), (5,3), (5,4), (7,4), (8,5). 0 chyb;
* rovnice n·D = d·S platí pro všechny nalezené cykly; žádný únik nad 10^18.

**Filtr 3n−1** [tentýž výpočet, zrcadlo d = 1]. Mapa 3x+1 má na celých číslech 4 cykly: {1, 2}, {−1}, {−5, −7, −10} (Christoffelovy) a {−17, …} (k = 11, u = 7, D = −139, slovo 00011110111, **není** Christoffelův). Pro 3n−1 to dává kladné {1}, {5, 7, 10} (Christoffelovy) a 17 (ne).

**3x+5** (cykly 1, 5, 19, 23, 187, 347):

| cyklus | k | u | D | Christoffel? | Věta K |
|---|---|---|---|---|---|
| 1 (1 → 4 → 2) | 3 | 1 | 5 | ano, 001 | D = 5 dělí 5 ✓ |
| 5 (5 → 10) | 2 | 1 | 1 | ano, 01 | ✓ |
| 19 | 5 | 3 | 5 | **ne**, 00111 (c(5,3) = 01011) | vynucený (D | 5), ale ne Christoffelův; Věta K ho nepředpovídá ani nevylučuje ✓ |
| 23 (23, 37, 58, 29, 46) | 5 | 3 | 5 | ano, 01011 | ✓ |
| 187, 347 | 27 | 17 | 5 077 565 | ne | D ∤ 5, takže podle Věty K Christoffelovy být nemohou ✓ |
| −5, {−25, −35, −50} | 1, 3 | 1, 2 | −1 | ano | ✓ |
| −85 | 11 | 7 | −139 | ne | ✓ |

---

## 6. Tabulka nápadů

| nápad | kde vstupuje +1 | filtr | stav | skóre |
|---|---|---|---|---|
| Věta F (Fareyova identita E(c₁, c₂) = −2^{k₂−1}3^{u₁}) a Věta G (NSD(S(c), D(c)) = 1) | nikde (symetrické v d) | projde (nic nevylučuje falešně), rozdíl ±1 nedává | dokázáno, spočítáno; **známé** (Knight 2023 pro NSD; rStation 2026 pro F, jen souhrn) | 1 |
| Věta K: Christoffelův cyklus 3x+d ⇔ (2^k − 3^u) | d; pro d = ±1 Gersonides | znaménko n = dS/D a rovnice |2^k − 3^u| = 1 | projde (a); rozdíl jen přes vynucené cykly, ne typ (c) | dokázáno, spočítáno (výčet |d| ≤ 50, starty 10^6); pro d = 1 známé (Knight), obecné d okamžitý důsledek | 1 |
| Věta K_p, 5x+1: Christoffelovy cykly jen {−1, −2}; kladné cykly 1, 13, 17 nejsou Christoffelovy | |2^k − 5^u| = 1 jen (2, 1) | – | dokázáno, spočítáno | 1 |
| Komutátorový tvar E(X, Y) = S(YX) − S(XY); Lemma E jako [x, yx] = [x, y], Věta F jako obdoba Nielsenovy věty | nikde | neprojde (symetrické) | dokázáno (Nielsen jen jako výklad) | 0 |
| Věta B1 (Fareyovo sousedství nad Z[1/6], vážený mediant) a Věta M (největší prvek Christoffelova cyklu ostře roste se směrnicí) | jen strana přímky (znaménko D) | neprojde (symetrické) | dokázáno, spočítáno; v přečtené literatuře jsem nenašel, ale je to krátký důsledek F | 1 |
| Unimodulární slova (dvě rotace s rozdílem S = ±2^a3^b ⇒ jen vynucené cykly) | Gersonides | projde (a), rozdíl ±1 jen přes |D| = 1 | dokázáno (triviálně), hustota spočítána: 0,12 % pro k = 22, semena nejsou konečně generovaná | 0–1 |
| Kritérium pro jednu výměnu (D₁ ≡ ±2^α3^β mod D) | Gersonides/velikost D | – | dokázáno; spočítáno do k = 150 (žádný cyklus 3x±1); **známé** (rStation, Zenodo, jen souhrn a abstrakt) | 1 |
| Test malého rozdílu μ(W) < |D| | nikde | neprojde | přeformulování; spočítáno (vylučuje skoro vše pro k ≤ 20, ale jen výpočtem) | 0 |

**Celkový verdikt.** Fareyova identita je pěkný a úplně dokazatelný nástroj. Používá dělitelnost D | S pro všechna prvočísla p ≥ 5 najednou. Funguje ale jen na třídě slov, kde se dva body racionálního cyklu liší o jednotku dělenou D. Tam zbudou jen vynucené cykly. Rozdíl mezi 3n+1 a 3n−1 je pak jen Gersonidova rovnice. Na otevřenou část (náhodné cykly) nástroj nedosáhne. Navíc je známý (Knight 2023, rStation 2026).

---

## 7. Soubory

Všechny skripty používají `spolecne.py` (S, D, E, Christoffelova slova, rotace, T_d). Spouštět přes `nice python3 …` ze složky `hloubka-1`. Doby běhu jsou na tomto stroji.

| skript | výstup | obsah | čas |
|---|---|---|---|
| `a_vety.py` | `a_vety_vystup.txt` | Lemma E, R, Věta F (p = 3, 5, 7), Věta G, identita S·D₁ − S₁·D, Knightova identita | 6 s |
| `b_cykly_vycet.py [N]` | `b_cykly_vycet_vystup.txt` | úplný výčet cyklů 3x+d, |d| ≤ 50, starty |n| ≤ N = 10^6; kontroly K1–K3 | 35 s |
| `b_farey_obraz.py` | `b_farey_obraz_vystup.txt` | část B: sousedé a nesousedé, vážený mediant, monotonie, poloha x_c v cyklu, extremalita (k ≤ 18) | 8 s |
| `c_5x1.py` | `c_5x1_vystup.txt` | cykly 5x+1 (starty 10^6), Věta K_5 pro |d| ≤ 30 | 7 s |
| `d_unimod.py [L] [K]` | `d_unimod_vystup.txt` | unimodulární dvojice do délky 12, semena, hustota do k = 22, kontrola Věty U | 55 s |
| `d_unimod_trideni.py [K]` | `d_unimod_trideni_vystup.txt` | třídění unimodulárních tříd na typy 0/1/2 | 55 s |
| `d_unimod_bloky.py` | `d_unimod_bloky_vystup.txt` | počty bloků jedniček, kruhy 0^a1^b | 40 s |
| `e_jedna_vymena.py [K]` | `e_jedna_vymena_vystup.txt` | kritérium pro jednu výměnu do k = 150, malá d, vzdálenost cyklu 17 od c(11, 7) | 80 s |
| `f_test_rozdilu.py` | `f_test_rozdilu_vystup.txt` | test μ(W) < |D| v pásu, k ≤ 20 | 2 s |
