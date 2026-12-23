# T0016 — jak krátké musí být opakované faktory v paritním slově cyklu

## 0. Proč by úspěch byl kvalitativně nový a co by vyloučil

Každé binární slovo délky k má opakovaný faktor délky ~log₂k (holubník). Kdybychom pro paritní slovo
netriviálního cyklu dokázali, že každý opakovaný faktor je kratší než c·log k, plynula by neexistence všech
netriviálních cyklů. To se (podle §5) touto cestou udělat nedá, ale (a) přesné místo selhání je samo
výsledek a (b) každá mez, která se přizpůsobí *tvaru* slova, vylučuje nekonečné třídy slov, které dosud
vyloučené nebyly (Knight 2026 vylučuje jen Christoffelova slova; T0014 bloková Christoffelova slova jen
výpočtem do k ≈ 4000). Hlavní výsledek: **věta H** (opakovaný faktor je kratší než rozkmit „procházky“
slova + O(log k)) a její **důsledek B**: žádné blokově-Christoffelovo slovo φ(C) s bloky délky ≤ 268
(vlastní mez min ≥ 2^34) resp. ≤ 262 115 (s Barinovou mezí 2^71 a Hercherovou mezí x > 1,375·10^11)
není paritním slovem kladného cyklu 3x+1.

## 1. Značení

T_d(y) = (3y+d)/2 pro y liché, y/2 pro y sudé (d liché, 3 ∤ d); d = 1 je Collatz (zkrácený tvar).
Cyklus X_0,…,X_{k−1} (navzájem různé), paritní slovo w = w_0…w_{k−1} (w_t = X_t mod 2), x jedniček,
D = 2^k − 3^x, g(w) = Σ_{w_i=1} 3^{#jedniček za i}·2^i, X_s = d·g(rot_s w)/D (rot_s = rotace od pozice s).
Slovo cyklu je primitivní (jinak by X_0 byl pevným bodem kratší afinní mapy). α = log₂3,
Λ = |k ln2 − x ln3|, ε = k − αx (pro kladný cyklus T_d s d > 0 je ε = Λ/ln2 > 0).
Procházka: S(t) = α·(#jedniček ve w_0…w_{t−1}) − t, H*(w) = max_t S(t) − min_t S(t) (0 ≤ t ≤ k).
p_w(L) = počet různých cyklických faktorů délky L (cyklická složitost; p_w(L) ≤ k).
Rhin (Lagarias 2006, arXiv math/0512006, Lemma 2.2(1), rov. (2.4); čteno v originále, T0015):
|log₃2 − p/q| ≥ 1/(1200 q^{14,3}) pro q ≥ 1, tedy 1/Λ ≤ (1200/ln3)·k^{13,3} = 1092,3·k^{13,3}.

## 2. K4 přesně (okénkové lemma pro r výskytů) a odkud 0,369

**Lemma W (T0014, zobecněno na r výskytů).** Nechť cyklický faktor P délky L (y jedniček, p₀ = L − y nul)
začíná na r ≥ 2 pozicích s₁…s_r a Z_i jsou zbytky (rot_{s_i} w = P Z_i, |Z_i| = l = k − L, z = x − y ≥ 1
jedniček). Pak g(P Z) = 3^z g(P) + 2^L g(Z), tedy X_{s_i} − X_{s_j} = d·2^L (g(Z_i) − g(Z_j))/D, a s
D′ = |D|/gcd(D, d):
* (C) čísla g(Z_i) jsou navzájem různá a **všechna v jedné třídě mod D′**;
* (W) (r − 1)·D′ ≤ max g(Z_i) − min g(Z_i) ≤ (2^{l−z} − 1)(3^z − 2^z) (extrémy dávají 1^z0^{l−z} a 0^{l−z}1^z);
* (Wt) logaritmicky: **α·y + p₀ < (k − x) + log₂(3^x|d|/|D|) − log₂(r − 1)**;
* (U) protože L = y + p₀ ≤ αy + p₀: každý cyklický faktor délky ≥ (k − x) + log₂(3^x|d|/|D|) je jedinečný.

Důkaz: dosazení; D liché, tedy D′ | g(Z_i) − g(Z_j); různost plyne z různosti X_s. (Wt) vznikne z
(r−1)|D|/|d| ≤ (r−1)D′ < 2^{l−z}3^z a l − z = (k − x) − p₀. ∎

**Odkud 0,369.** Pro d = 1 je log₂(3^x/D) = −log₂(e^Λ − 1) ≤ log₂(1/Λ) ≤ 10,093 + 13,3·log₂k =: T.
Z (Wt) s p₀ ≥ 0 plyne y < ((k − x) + T)/α a z (U) L < (k − x) + T. V cyklu je k/x ∈ (α, α + τ),
τ = 1/(3M₀ ln2) (T0015), takže k − x ≈ (α − 1)x ≈ (1 − 1/α)k a obě konstanty jsou **táž
1 − 1/α = 0,36907**: y < 0,369·x, L < 0,369·k (+ O(log k)). Člen k − x je přesně log₂ podílu rozsahu
g na slovech délky l s z jedničkami (2^{l−z}3^z) a modulu D′ ≈ 3^x·Λ; rozsah je dosažen extrémními slovy
1^z0^{l−z}, 0^{l−z}1^z. Znaménka a první odlišné písmeno (Z₁ = 1…, Z₂ = 0…) mění odhad jen o O(1) bitů.

**Víc výskytů (no-go N1).** r − 1 dělitelností D′ | g(Z_i) − g(Z₁) je *totéž* jako „r čísel v jedné
třídě mod D′“; z velikosti intervalu z toho plyne právě (r−1)D′ ≤ rozsah (rovnost u aritmetické
posloupnosti s diferencí D′), tj. zisk přesně log₂(r − 1) ≤ log₂k bitů. Konstantu 0,369 to nezmění.

## 3. Výšková forma: věta H

**Lemma T (Terras 1976, Everett 1977; pro liché d stejně).** Mají-li y, y′ stejných prvních L parit
pod T_d, je y ≡ y′ (mod 2^L). Důkaz: T_d^L(y) = (3^o y + d·c)/2^L, kde o a c závisí jen na paritách;
odečtením 3^o(y − y′) = 2^L(T_d^L y − T_d^L y′) a 3^o je liché. ∎

**Lemma V (procházka).** Kladný cyklus T_d, d > 0, pevné lineární pořadí 0 ≤ s ≤ t ≤ k − 1:
0 ≤ [log₂X_t − log₂X_s] − [S(t) − S(s)] ≤ ε, a proto log₂(X_max/X_min) ≤ H* + ε.
Důkaz: log₂X_{j+1} − log₂X_j = α − 1 + log₂(1 + d/(3X_j)) pro lichý krok, −1 pro sudý; přírůstky
log₂(1 + d/(3X_j)) jsou kladné a přes celý cyklus dávají k − αx = ε (součin X_{j+1}/X_j je 1). ∎
(Pro d < 0 platí totéž se znaménkem: −|ε| ≤ … ≤ 0.)

**Lemma M.** Kladný cyklus T_d, d > 0: Π_{lichá X}(3X + d) = 2^k·Π_{lichá X} X, tedy
Λ = Σ ln(1 + d/(3X_i)) ≤ d·x/(3X_min), tj. **X_min ≤ d·x/(3Λ)** (minimum kladného cyklu je liché).
(Pro d < 0: X_min ≤ |d|/3 + x|d|/(3|Λ|).) Fernández–Ibáñez (arXiv 2607.24844, Cor. 8.3) mají pro d = 1
o něco ostřejší X_min ≤ 1/(2^{k/x} − 3); stačí nám tato verze.

**Věta H.** Nechť w je paritní slovo kladného cyklu T_d (d ≥ 1), R = X_max − X_min. Pak pro každé L:
1. p_w(L)·(1 + R/2^L) ≥ k (každá třída mod 2^L obsahuje nejvýš 1 + R/2^L prvků cyklu);
2. je-li 2^L > R, je p_w(L) = k (všechny faktory délky L jsou různé);
3. R < X_max ≤ (d x/(3Λ))·2^{H* + ε}.
Každý cyklický faktor délky ≥ **Q := H* + ε + log₂(d·x/(3Λ))** je proto jedinečný.
Důkaz: podle lemmatu T jsou prvky se stejným faktorem délky L kongruentní mod 2^L a jsou různé, takže
r z nich zabírá interval délky ≥ (r−1)2^L ≤ R; počet tříd je p_w(L). Bod 3 z lemmat V a M. ∎

**Pro d = 1 (Rhin):** Q ≤ H* + ε + log₂(x/3) + 10,093 + 13,3·log₂k. Protože H* ≤ k − x
(stoupání ≤ (α−1)x, klesání ≤ k − x), věta H obsahuje (U) až na log₂(x/3) + ε; navíc se ale
přizpůsobí slovu: pro slova s malým rozkmitem H* je délka jedinečnosti O(log k) místo 0,369·k.

**Důsledek A (lineární složitost, z (U)).** Slovo kladného cyklu 3x+1 má p_w(n₀) = k pro
n₀ = ⌈(k − x) + log₂(3^x/D)⌉ ≤ ⌈(k − x) + 10,093 + 13,3·log₂k⌉. Slovo s p_w(n) ≤ c·n + C proto není slovem
cyklu, jakmile c·n₀ + C < k. S k ≥ 301 994 (min ≥ 2^34, minbound.c v T0015) vychází (table16.out):
c = 1: C ≤ 190 283; c = 2: C ≤ 78 573; c = 2,5: C ≤ 22 718; c = 2,7: C ≤ 376 (limita c < 1/(1−1/α) = 2,7095).
S externími mezemi (k ≥ 217 932 343 851): c = 2,7: C ≤ 765 014 073.

**Důsledek C (omezený rozkmit).** Má-li w rozkmit H* ≤ B a p_w(n) ≤ c·n + C pro všechna n, pak w není
slovem kladného cyklu 3x+1, jakmile c·⌈B + 2ε + log₂(x/3) + 10,093 + 13,3·log₂k⌉ + C < k.
(Pro pevné B, c, C to platí pro všechna dost velká k; s k ≥ 301 994 je ε < 10^{−4}.)

## 4. Důsledek B: bloková Christoffelova slova

C je primitivní vyvážené cyklické slovo nad {a, b} (tj. konjugát Christoffelova slova; i C = a, C = b),
A písmen a, B písmen b, m = A + B; φ(a) = X, φ(b) = Y neprázdná binární slova; w = φ(C), k = |w|.
λ = max |φ(c)|, μ = min |φ(c)| přes písmena, která v C jsou. σ_c = S(φ(c)) (koncová hodnota procházky
bloku), R⁺ = max_c max_{prefix} S, R⁻ = max_c max_{prefix} (−S) (prázdný prefix dává 0).

**Lemma K (složitost).** p_w(n) ≤ λ·(⌈(n − 1)/μ⌉ + 2) pro všechna n ≥ 1.
Důkaz: faktor délky n začínající v bloku φ(c_j) s posunem o je funkcí dvojice (o, c_j c_{j+1}…c_{j+M}) s
M = ⌈(n − 1)/μ⌉ (zbylých ≤ n − 1 písmen pokryje ≤ M dalších bloků). Pro daný faktor f ∈ C délky M + 1 je
|φ(f₀)| ≤ λ voleb posunu a vyvážené cyklické slovo má p_C(M + 1) ≤ M + 2 (Borel–Reutenauer, „On Christoffel
classes“, RAIRO ITA 40 (2006) 15–27: konjugát Christoffelova slova délky m má n + 1 cyklických faktorů délky n
pro n < m — znění převzato ze souhrnu Carey–Clampitt, arXiv 1804.08724, článek sám nečten; phi16.py to
navíc přímo ověřuje pro každé použité C). ∎

**Lemma O (rozkmit).** H*(w) ≤ R⁺ + R⁻ + |σ_a − σ_b| + |ε|.
Důkaz: přes j celých bloků od hranice bloku je přírůstek procházky σ_a·a + σ_b·b, a + b = j, a vyvážení
dává a = jA/m + θ, |θ| ≤ 1. Protože Aσ_a + Bσ_b = αx − k = −ε, je přírůstek −jε/m + θ(σ_a − σ_b),
v absolutní hodnotě ≤ |ε| + |σ_a − σ_b|. Uvnitř bloků přibude nejvýš R⁺ nahoru a R⁻ dolů. ∎

**Důsledek B.** Je-li w = φ(C) slovem kladného cyklu 3x+1, pak λ(⌈(n* − 1)/μ⌉ + 2) ≥ k, kde
n* = ⌈R⁺ + R⁻ + |σ_a − σ_b| + 2ε + log₂(x/3) + 10,093 + 13,3·log₂k⌉. (Věta H + lemmata K, O + Rhin.)
Hrubě R⁺ + R⁻ + |σ_a − σ_b| ≤ 2αλ. S k ≥ 301 994 a ε ≤ τx (table16.py; platnost pro všechna k ≥ k_min
ukazuje hladká horní mez U(k) s U(k_min) < k_min a U′ < 1):
* **žádné φ(C) s 1 ≤ |X|, |Y| ≤ 268 není slovem kladného cyklu 3x+1**; se shodnými délkami |X| = |Y| ≤ 48 902;
* s externími mezemi (Barina 2^71, Hercher x > 1,375·10^11): |X|, |Y| ≤ 262 115; |X| = |Y| ≤ 35 321 716 755.
Pro X = 1, Y = 0 je φ(C) = C a vychází jiný důkaz Knightovy věty (pro k ≥ 301 994, tj. pro každý cyklus).
Třída je nekonečná a obsahuje slova s libovolně mnoha běhy (mimo dosah vět o m-cyklech).

## 5. Test 3x+d a no-go

**Kde se používá d = 1.** Lemmata W, T, V, K, O platí pro každé liché d; d vstupuje jen (i) členem
log₂(3^x|d|/|D|) v (Wt)/(U), (ii) členem log₂d v Q (lemma M), (iii) mezí k ≥ k_min (minimum ≥ 2^34 je
výpočet pro d = 1). Rhinova mez na d nezávisí. Böhm–Sontacchi: každé primitivní slovo je cyklem T_d pro
d = D/gcd(D, g(w)); pro ta je |d| obrovské a podmínka důsledku B tam (správně) selže — phi16.py to ověřuje
pro všech 3829 vygenerovaných primitivních φ(C) s k ≤ 600 (log₂|d|/k ≥ 0,858 pro k ≥ 30; |d| ≤ 101 jen u slov
délky ≤ 9: 1, 0111, 0011, 0001, 000101, 0101011, 0010101, 00111101, 000111111). Pro d = D (D′ = 1) je (Wt) prázdné: αy + p₀ < k + (α−1)x platí vždy.

**N1 (víc výskytů)** — viz §2: r − 1 dělitelností = jedna třída, zisk log₂(r − 1).

**N2 (metoda zbytků = holubník).** Body 1–2 věty H platí pro *libovolnou* množinu k různých celých čísel s
rozsahem R (třídy mod 2^L) a jsou ostré (k po sobě jdoucích čísel má min(k, 2^L) tříd). Protože R ≥ k − 1,
vychází z bodu 2 jedinečnost jen pro L > log₂R ≥ log₂(k − 1), kde holubník nic netvrdí: **sama o sobě tato
metoda nikdy nedá spor**. Spor vzniká jen spojením s nízkou složitostí slova.

**N3 (co se dá vyloučit vůbec).** I s přesnou hodnotou R místo odhadu: z lemmatu V je
log₂(X_max/X_min) ≥ H* − ε a X_min ≥ M₀, tedy R ≥ M₀(2^{H*−ε} − 1). Metoda proto vyloučí slovo w jen
tehdy, když p_w(L)·(2^L + M₀(2^{H*−ε} − 1)) < k·2^L pro nějaké L — v praxi jen slova s malou složitostí na
délce ≈ H* + log₂M₀ − log₂k. Typické slovo má H* řádu √k (HEURISTIKA: náhodná procházka) a jedinečnost
už od délky ≈ 2·log₂k/0,906 ≈ 83 pro k ≈ 2^{37,7} (HEURISTIKA: nejdelší opakování v náhodném slově,
Arratia–Waterman), takže je mimo dosah. Ani optimální Bakerova mez (Λ ≥ k^{−1−δ}) to nezmění:
Q ≥ H* + log₂M₀ i pak. Mez typu „opakovaný faktor < c·log k pro každé slovo cyklu“ touto cestou nelze
dostat; potřeba je informace o tom, *které* množiny k čísel jsou cykly (dynamika), ne jen o jejich rozsahu.

**Hypotéza (nedokázáno).** Varianta (U) s členem log₂(3^x|d|/|D|)/α místo log₂(…) platila ve všech
testech (check16 do délky 18), ale důkaz nemám; nepoužívá se.

## 6. Ověření (VÝPOČET)

* `check16.py 101 20000 18` → `check16.out` (92 s, Python 3.13.18): 636 cyklů T_d (|d| ≤ 101, obě znaménka,
  záporné cykly převedeny na kladné cykly T_{−d}) + 31 041 primitivních slov délky ≤ 18 jako cykly T_d;
  665 698 opakovaných faktorů, 2 241 380 výskytů. Přesně (velká celá čísla): (C), (W), (Wt), (H), (U),
  profil (P) pro každé L, (R) poměrové nerovnosti lemmatu V a součinová identita lemmatu M; na 60 číslic
  (M) a (Q) = věta H. Nejtěsnější (Wt): rezerva 0,894 bitu (T_{101}, k = 14) — (Wt) je skoro ostrá.
  Nejtěsnější (Q): 2,753 bitu. Nic se nefiltruje (slovo samých nul = pevný bod 0, jinak nic vynecháno).
* `phi16.py 4000 64 12 40 16 600` → `phi16.out` (303 s): lemmata K a O na 4000 slovech φ(C) (náhodná X, Y délky
  ≤ 12, Christoffelova C s A, B < 40 vč. (1,0), (0,1)); 3829 Böhmových–Sontacchiho cyklů φ(C) s k ≤ 600: věta H
  platí, podmínka důsledku B selže u každého; největší poměr p/mez = 1,000 (lemma K je ostré), H*/mez ≤ 0,988.
* `demo16.py` → `demo16.out`: jedno φ(C) (X = 10, Y = 11) s k = 302 000: p_w(n* = 277) = 279 ≪ k.
* `table16.py` → `table16.out`: čísla důsledků A a B.
