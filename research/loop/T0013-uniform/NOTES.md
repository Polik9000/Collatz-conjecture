# T0013 — uniformní dolní mez hustoty předchůdců

## 0. Proč by úspěch byl kvalitativně nový a co by vyloučil

Mazur (2026, ProofAtlas, Lean) dokázal, že pro každé pevné a, 3 ∤ a, mají předchůdci P(a) = {n : orbita n
projde a} kladnou dolní přirozenou hustotu c(a) > 0. Výslovně ale netvrdí ani efektivitu, ani uniformitu v a
(jeho Remark 4.3: výběr semínka je existenční). Cílem je explicitní funkce c(a) platná pro **všechna** a,
ideálně κ·a^{−θ}. Tím by se odpodmínkoval vstup F našich vět 5.27–5.36 (F chce řád 1/a) a vznikla by
explicitní verze Mazurova důsledku „protipříklad ⇒ kladná hustota protipříkladů“, v níž by hustota byla
omezena zdola v závislosti na nejmenším nekonvergujícím čísle. Domněnku to neimplikuje.

## 1. Kde v Mazurově důkazu vzniká závislost na a

Zdroje (čteno celé, PDF z proofatlas.ai, 2026-12-23):
[P] L. Mazur, *Positive Lower Density of Collatz Predecessors*, v1.0, 6. 9. 2026 (8 stran);
[E] L. Mazur, *Explicit Positive-Density Collatz Convergence in Logarithmic Time*, v2.0, 5. 9. 2026.

Důkaz [P] má tvar c_a = 3/(256·R·3^m) (rov. (4.6)) se třemi zdroji závislosti na a:
1. **semínko R** (lemma 2.3): liché R ≥ B₀ = 16^b (b = 2^80) ve třídě y mod 3^q, které dosáhne a a nemá
   kladný návrat; existence přes lemma 2.1 (podle toho, zda je lichá část a periodická) — **neefektivní**;
2. **faktor 1/R** z ω(w) ≤ R/x_w (lemma 4.1) — počet zdrojů je váhový součet děleno R;
3. **faktor 3^{−m}** z hrubé meze ρ_m ≤ (2/3)3^m, kde m = 132·R·C\* + 1 je nutné, aby chyba míchání
   33R·⟨|ρ_k − ρ_m∘π|⟩ ≤ 44RC\*/m² byla ≤ 1/3 — dává c_a ≈ 3^{−132RC\*}, tj. exp(−Ω(a)).

## 2. Výsledky

**Lemma S (efektivní semínko; DOKÁZÁNO, zde).** Pro a ≥ 1, 3 ∤ a, buď e = 2 (a ≡ 1 mod 3) nebo e = 1
(a ≡ 2), R_k = ((2^e a)·4^k − 1)/3 (k ≥ 1). Pro každé q, každou jednotku y mod 3^q a každé B₀ ≥ 1 existuje
k s R_k ≡ y (mod 3^q), R_k ≥ B₀, R_k bez kladného návratu pod Syracusovou mapou S a
**R_k < 5^{2·3^q}·max(6a, 5B₀) ≤ Ω·max(a, B₀),  Ω = 6·5^{2·3^q}.**
Důkaz. 3R_k + 1 = 2^{2k+e}a, takže S(R_k) = u (lichá část a) pro všechna k; R_{k+1} = 4R_k + 1;
v₃(R_{k+h} − R_k) = v₃(h) ([P] lemma 2.3), takže třídu y mod 3^q má právě jedno k z každých 3^q po sobě
jdoucích. Nechť k\* je nejmenší k ≥ 1 s R_k ≥ B₀ (pak R_{k\*} < max(6a, 5B₀)), k₁ nejmenší k ≥ k\* ve třídě y a
k₂ = k₁ + 3^q. **Nejvýš jedno z R_{k₁}, R_{k₂} je periodické:** periodický bod, který dosáhne u, leží v cyklu
čísla u, a v cyklu má u jediný S-vzor; obě R_{k_i} jsou ale S-vzory u. Vyhovuje tedy jedno z nich a
R_{k₂} < 5^{2·3^q−1}·R_{k\*}·5. ∎ (Nahrazuje neefektivní lemma 2.1 z [P]; Mazurovo B se nepotřebuje.)

**Věta U1 (uniformní explicitní mez; DOKÁZÁNO zde z lemmatu S a převzatých vstupů [P] Prop. 3.1,
lemmata 4.1–4.2, [E] lemma 8.1 a (8.9) — vstupy jsme nekontrolovali, Mazur je deklaruje jako formalizované
v Leanu kromě kombinace Prop. 3.1).** Pro každé a ≥ 1, 3 ∤ a, platí s M′ = max(a, B₀) a C z [E] lemma 8.1:

  d̲(P(a)) ≥ 3 / (256·Ω M′·2^{m}),   m = ⌈(88·Ω M′·C)^{1/6}⌉,

tedy d̲(P(a)) ≥ exp(−K·max(a, B₀)^{1/6}) s explicitním K (např. K = 2·(88ΩC)^{1/6} pro velké a).
Důkaz: stejný jako [P] §4, ale (i) semínko z lemmatu S (R ≤ ΩM′), (ii) místo ρ_m ≤ (2/3)3^m použijeme
ρ_m ≤ (2/3)2^m ([E] (8.9): µ_m ≤ (2/3)^m, elementární — injektivita z ↦ 2^{−a}(3z+1) a Σ_{a dané parity}2^{−a}
≤ 2/3), (iii) míchání s exponentem 6: ⟨|ρ_k − ρ_m∘π|⟩ ≤ 2C/(3m^6) ([E] lemma 8.1). Pak (4.4) zní
2/3 ≤ (8/9)2^m U + 44R·2C/(3m^6) a m^6 ≥ 88RC dává U ≥ 3/(8·2^m) a P(a)(Y) ≥ YU/(32R). ∎
Totéž pro T-mapu (n/2, (3n+1)/2) dává [P] (1.3): P(2a) ⊆ P_T(a).

**Věta U2 (polynomiální mez podmíněně; DOKÁZÁNO, zde, za HYPOTÉZY L2(B)).** Hypotéza L2(B):
⟨ρ_m²⟩_m ≤ K(1 + m)^B pro všechna m (ekvivalentně 3^m·P(Y_m = Y′_m) ≤ (9/4)K(1+m)^B pro dvě nezávislé
kopie Syracusovy veličiny). Pak d̲(P(a)) ≥ κ_B·a^{−2−B/6} pro všechna a ≥ B₀ (a explicitní konstantu pro a < B₀).
Důkaz: v (3.6) nahradíme hrubou mez Cauchyovou–Schwarzovou nerovností
Σ_w v_w ρ_m(Ψ_j x_w) ≤ √U·√(Σ_w v_w ρ_m²(Ψ_j x_w)) ≤ √U·√(33R⟨ρ_m²⟩) (lemma 4.2 s g = ρ_m²∘Ψ_j; Ψ_j permutuje
G_m). Tedy 2/3 ≤ (4/3)√(33RK_mU) + 1/3, U ≥ 1/(528RK_m), P(a)(Y) ≥ Y/(16896R²K_m), a m ~ (RC)^{1/6}. ∎
Obecněji s Hölderem: ⟨ρ_m^p⟩ ≤ K_p(1+m)^B dává θ = p/(p−1) + B/(6(p−1)).

**Výpočet k hypotéze (VÝPOČET, mu13.py 16, 54 s; mu13.py 14, 4 s).** Přesné zákony µ_m pro m ≤ 16 (FFT
v diskrétním logaritmu, 2 je primitivní kořen mod 3^m): ⟨ρ_m²⟩ = 0,7407; 0,9524; …; 3,8600 pro m = 1…16.
Přírůstky rostou jen pomalu (0,20689 → 0,20949 pro m = 7…16) a jejich druhé diference klesají
(0,00035 → 0,00023). Data odpovídají **lineárnímu růstu se sklonem ≈ 0,21 (B = 1)**, ale pomalejší
superlineární růst nevylučují. Omezené L² to není. Vysvětlení lineárního členu: v rekurzi pro
3^m·P(Y_m = Y′_m) má diagonála B = B′ váhu přesně 3·Σ_a 4^{−a} = 1 (kritický případ τ_sim(2) = 1 = q − 1).
max µ_m = 1,4619·2^{−m} (m ≥ 10, ostře pod Mazurovou mezí (2/3)^m). ⟨ρ_m³⟩ roste geometricky (×1,3 na
úroveň). Do m = 16 tedy data odpovídají θ = 2 + 1/6 v U2. Pro všechna m je to HEURISTIKA.

**No-go N1 (DOKÁZÁNO, zde): počítací krok [P] §4 nedá lepší exponent než θ = log₂3.** Krok převádí váhovou
nerovnost (3.6) na počet zdrojů jen pomocí (a) v_w ≤ R/X, (b) různosti zdrojů v [X, 32X), (c) kapacity tříd
mod 3^k. Vezmeme-li za zdroje všechna x ∈ [X, 32X) v jedné třídě z_j mod 3^j, kde µ_j(z_j) ≥ 2^{−j} (cesta
A₁ = … = A_j = 1), a váhy R/X, pak (3.6) platí, jakmile 2^j ≤ 31R, a přitom U = 31R·3^{−j}. S 2^j ≈ 31R je
U ≈ (31R)^{1−log₂3} a počet zdrojů UX/R ≈ X·R^{−log₂3}. Z (a)–(c) tedy nelze odvodit víc než
d̲(P(a)) ≳ R^{−log₂3} ≥ a^{−1,585}; pro θ = 1 je nutná informace o tom, *kde* skutečné zdroje leží.
(Atomy 2^{−j} na množině míry 3^{−j} jsou přesně důvod, proč ⟨ρ_m^p⟩ pro p > 1/(1 − log₃2) = 2,71 roste
exponenciálně — viz ⟨ρ³⟩.)

**Výpočet hustot (VÝPOČET, pred.c, N = 10^9, A = 10^4, 24 s; kontrola hrubou silou pro A = 300, N = 2·10^4).**
Pro všech 6667 cílů a ≤ 10^4, 3 ∤ a (obyčejná mapa C): min a·P(a)(N)/N = 0,380 (a = 7369); po pásmech
a ∈ [10,100): 0,531, [100,1000): 0,418, [1000,3000): 0,419, [3000,10^4]: 0,380; mezi N = 10^8 a 10^9 se
hodnoty mění o < 1 %. Střední a·d závisí silně na a mod 9 a paritě (lichá a ≡ 7 (mod 9): 1,98; sudá
a ≡ 7: 66,1). HEURISTIKA: data jsou slučitelná s θ = 1 (Wirschingova předpověď c/a), nikoli důkaz.

**Souvislost s interním KLADNOST.md.** Válcová mez ρ_n(y) ≥ α je *dolní* mez reference a dává uniformní
mez 1/z jen v logaritmické hustotě; pro přirozenou hustotu je potřeba *horní* kontrola ρ (zde ρ_m ≤ (2/3)2^m
nebo L2(B)). Tato dvě vstupní místa se nezastupují.

**Test „není to přeformulovaná domněnka?“** Ne: U1 platí bez ohledu na to, zda a dosáhne 1, a uniformní mez
c(a) ≥ κa^{−θ} by domněnku neimplikovala (Mazur [P] Cor. 1.2 potřebuje hustotu konvergence 1, ne
dolní meze pro jednotlivé cíle).

## 3. Literatura

Krasikov–Lagarias 2003 (Acta Arith. 109, Thm 6.1): P(a)(X) ≥ X^{0,84} pro každé pevné a, 3 ∤ a — počty, ne
hustota. Mazur [P]: c(a) > 0, neefektivně. Mazur, *Certified X^{0.90} lower bounds* (2026): X^{0,90},
c′_a X^{0,901}. Wirsching, *On positive predecessor density in 3n+1 dynamics* (nedatovaný předběžný
rukopis, citováno podle [P]; nečetl jsem): navrhuje uniformní c/a pro necyklické cíle; podle [P] argument
není dokončen. Uniformní explicitní mez (ani exp(−Ka^{1/6})) jsem v těchto zdrojích nenašel; nenalezeno ≠ nové.

## 4. Reprodukce

```
python3 seed13.py 1000 3 > seed13.out          # lemma S s malými q, B0 (0,8 s)
python3 mu13.py 14 > mu14.out                  # zákony mu_m, m <= 14 (4 s, numpy)
python3 mu13.py 16 > mu16.out                  # m <= 16 (54 s, ~2 GB RAM)
gcc -O2 -o pred pred.c && ./pred 10000 1000000000 > pred_A10000_N1e9.txt   # 24 s, 2 GB RAM
python3 pred_summary.py pred_A10000_N1e9.txt 1e9 > pred.out
```
