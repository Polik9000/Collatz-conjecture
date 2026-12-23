# T0015: bloková věta (efektivní, s libovolně velkými písmeny)

## Značení

- **Mapa.** U_d(x) = (3x + d)/2^{a(x)} na lichých celých číslech, kde a(x) = v₂(3x + d), d je liché a 3 ∤ d. Pro 3x+1 je d = 1.
- **Cyklus.** Navzájem různá lichá celá čísla X_0, …, X_{u−1} s X_{i+1} = U_d(X_i), indexy mod u. Exponentové slovo je a_0 … a_{u−1}, dále n = Σa_i, D = 2^n − 3^u ≠ 0, μ = 3^u/2^n, Λ = |n ln 2 − u ln 3| a α = log₂3.
- **Slovo z = z_0 … z_{r−1}.** Platí F_z(x) = (3^r x + d·c_z)/2^{S(z)}, kde c_z = Σ_{i<r} 3^{r−1−i} 2^{z_0+…+z_{i−1}} a S(z) = Σz_i. Lichý x „sleduje z“, když jeho prvních r exponentů je přesně z. Pak je F_z(x) iterace U_d.
- **Perioda v.** Délka h = |v|, P = S(v), D_v = 2^P − 3^h ≠ 0 a pevný bod ρ_v = d·c_v/D_v, tj. F_v(ρ_v) = ρ_v. Slovo v^e má týž pevný bod.
- **Blokový rozklad.** Cyklické slovo zapíšeme jako B_1 B_2 ⋯ B_k (k ≥ 1), kde B_j = v_j^{e_j} w_j, e_j ≥ 0 a |v_j| < u, kdykoli e_j ≥ 1. Úsek v_j^{e_j} je periodický, okno w_j je libovolné (může obsahovat obří písmena). Označme h = max |v_j| přes e_j ≥ 1, q = max |w_j| (vše v lichých krocích) a pro e_j = 0 klademe ρ_j = 0.

## Věta A

Pro každý cyklus U_d a každý blokový rozklad platí

  u ≤ (λ + q)·(α^k − 1)/(α − 1),

kde λ = αh + 2,17h + 0,585q + log₂(1/|1−μ|) + log₂max(1, μ) + log₂k + log₂|d| + 2,33 + 1,71·log₂max(1, 1/μ).

(Zaokrouhleno nahoru: 2,17 > log₂4,5, 0,585 > α − 1, 2,33 > log₂5, 1,71 > 1/(α − 1).)

Pro kladný cyklus 3x+1 je μ < 1, takže max(1, μ) = 1. Dále 1/(1 − μ) ≤ 1 + 1/Λ ≤ 1 + 1092,3·n^{13,3} (Lagarias, Lemma 2.2(1), rovnice (2.4), přes Simons–de Weger a Rhin). Konečně log₂(1/μ) = Λ/ln 2 ≤ (1 + ln u)/(3 ln 2), protože Λ ≤ Σ1/(3X_i) a X_i jsou různá kladná celá čísla. Všechny členy kromě 3,76h + 0,585q jsou tedy O(log u + log k). **Na velikosti písmen nezáleží.**

### Důkaz

**L1 (afinní zobrazení).**

- c_{zz'} = 3^{|z'|}c_z + 2^{S(z)}c_{z'}.
- Vzhledem k zbylým písmenům ≥ 1 je 2^{z_0+…+z_{i−1}} ≤ 2^{S(z) − (r − i)}, tedy 0 ≤ c_z/2^{S(z)} ≤ Σ_{t=1}^{r} 3^{t−1}/2^{t} = (3/2)^r − 1.
- Pro W = F_w s r = |w| lichými kroky tedy |W(x)| ≤ (3/2)^r(|x| + |d|), sklon je 3^r/2^{S(w)} ≤ (3/2)^r.

**L2 (pevné body jsou malé).** |ρ_v| ≤ 2|d|·4,5^h nezávisle na P:

- P ≥ αh + 1: |D_v| ≥ 2^{P−1}, takže |ρ_v| ≤ 2|d|((3/2)^h − 1);
- P ≤ αh − 1: |D_v| ≥ 3^h/2 a 2^{P+1} ≤ 3^h, takže |ρ_v| ≤ |d|(3/2)^h;
- |P − αh| < 1: |D_v| ≥ 1 a c_v ≤ 2^P(3/2)^h < 2·4,5^h.

**L3 (2-adická podmínka úseku).** Sleduje-li lichý y slovo v^e, pak 2^{Pe} | D_v·y − d·c_v. Pro y ≠ ρ_v je to nenulové celé číslo, takže |y − ρ_v| ≥ 2^{Pe}/|D_v|.

- Důkaz: 3^{he}(y − ρ) = 2^{Pe}(F_{v^e}(y) − ρ). Vynásobením D_v dostaneme 3^{he}(D_v y − d c_v) = 2^{Pe}(D_v F_{v^e}(y) − d c_v). Obě závorky jsou celé a 3 je liché.
- Kdyby y_j = ρ_j na začátku úseku s e_j ≥ 1, pak U_d^{h_j}(y_j) = F_{v_j}(ρ_j) = y_j. Cyklus má u různých prvků, tedy u | h_j < u, spor.

**L4 (cyklická identita).** Nechť y_j je stav na začátku bloku j, E_j = y_j − ρ_j a M_j = 3^{a_j}/2^{b_j}, kde a_j a b_j jsou liché kroky a bity celého bloku. Dále κ_j = W_j(ρ_j) − ρ_{j+1}, kde W_j = F_{w_j}. Protože F_{v^e}(y) = ρ + (3^{he}/2^{Pe})(y − ρ):

- E_{j+1} = κ_j + M_j E_j;
- rozvinutím přes celý oběh (Π_j M_j = μ) vyjde E_i(1 − μ) = Σ_{r=1}^{k} (Π_{t=1}^{r−1} M_{i−t})·κ_{i−r};
- z L1 a L2: |κ_j| ≤ (3/2)^{|w_j|}(|ρ_j| + |d|) + |ρ_{j+1}| ≤ 5|d|(3/2)^q 4,5^h.

**L5 (potenciál).**

- Ψ_0 = 1, Ψ_{j+1} = Ψ_j M_j (j = 0 … k−2), j* = argmin Ψ_j a H_j = log₂(Ψ_j/Ψ_{j*}) ≥ 0.
- Součin po sobě jdoucích M přes souvislý cyklický úsek bloků končící před blokem i je ≤ max(1, μ)·2^{H_i}, protože začátek úseku má Ψ ≥ Ψ_{j*} a při přetečení přes konec přibude faktor μ.
- Tedy |E_i|·|1 − μ| ≤ k·max_j|κ_j|·max(1, μ)·2^{H_i}.

**L6 (nerovnost úseku).** Z L3 a L5 pro e_i ≥ 1:

  P_i e_i ≤ log₂|D_{v_i}| + log₂(1/|1−μ|) + log₂max(1, μ) + log₂(k κ_max) + H_i,

kde log₂|D_{v_i}| < max(P_i, αh_i). V obou případech (P_i ≥ αh_i nebo P_i < αh_i) a s h_i ≤ P_i vychází

  h_i e_i ≤ λ_0 + H_i,  λ_0 = αh + log₂(1/|1−μ|) + log₂max(1,μ) + log₂k + log₂|d| + 0,585q + 2,17h + 2,33.

Pro e_i = 0 platí triviálně.

**L7 (rekurze výšek).**

- Procházíme bloky cyklicky od j*. Označme G_t výšku t-tého bloku, G_1 = 0.
- Při kroku bez přetečení je G_{t+1} − G_t = log₂M = αa − b ≤ (α − 1)a, protože každé písmeno je ≥ 1. Při jediném kroku s přetečením přibude navíc log₂max(1, 1/μ).
- S L6: G_{t+1} ≤ G_t + (α−1)(λ_0 + G_t + q) + [přetečení]·log₂max(1, 1/μ) ≤ αG_t + (α − 1)(λ + q), protože λ ≥ λ_0 + log₂max(1,1/μ)/(α−1).
- Tedy G_t ≤ (λ + q)(α^{t−1} − 1).

**Závěr.** u = Σ_j(h_j e_j + |w_j|) ≤ Σ_t(λ + q + G_t) ≤ (λ + q)Σ_{t=1}^{k} α^{t−1}. ∎

**Kde nastává zesílení α^k.** V L5 se k členů sčítá trojúhelníkovou nerovností a každý úsek se omezuje jen výškou na svém začátku. Výška se dědí ze všech předchozích rostoucích úseků. Viz §5.

## Důsledky

**A1 (posun h, s = d_u(h) neshod; efektivní K1 bez podmínky na písmena).**

- Bloky: od pozice za neshodou k další neshodě včetně. Každý blok leží v h-periodickém úseku, takže B = v^e v' s |v| = h a |v'| ≤ h − 1 (případně e = 0 a |B| < h). Tedy k = s a q ≤ h − 1.
- Pro kladný cyklus 3x+1:

  u ≤ (5,34h + log₂(1 + 1092,3 n^{13,3}) + log₂s + 0,82(1 + ln u) + 0,75)·(α^s − 1)/(α − 1),  n ≤ 2u.

- Tedy d_u(h) ≥ log_α(1 + 0,585u/(5,34h + 13,3 log₂n + log₂s + 0,82 ln u + 12)).
- Pro h ≤ u^{1−ε} vychází d_u(h) ≥ (ε log₂u − 3,2 − o(1))/log₂α ≈ 1,505·ε·log₂u.
- **Efektivní verze K1 (T0012) pro C < ε/log₂α**: cyklů s h ≤ u^{1−ε} a d_u(h) ≤ C log₂u je konečně mnoho a všechny mají u pod explicitním prahem. Na a_max se nekladou žádné podmínky, a to je režim, který T0012 K4 označil za chybějící.
- Pro C ≥ ε/log₂α zůstává jen neefektivní K1, viz §5.

**A2 (neshody v málo oknech).**

- Jestliže všechny neshody posunu h leží v nejvýše W cyklických oknech po nejvýše ℓ písmenech, pak blok = (h-periodický úsek mezi okny) + (okno), q ≤ h − 1 + ℓ a k = W.
- Uvnitř oken může být neshod libovolně mnoho a písmena libovolně velká.
- Pro W = 2 a 3x+1: u ≤ 2,585·(5,34h + 1,585ℓ + 13,3 log₂(2u) + 0,82 ln u + 12,7).
- Případ „≤ 2 okna“ z T0015 je tedy elementární (jen Rhinova mez). S-jednotkové rovnice nejsou potřeba.

**A3 (explicitní vyloučení bez dalších předpokladů, `table15.py`).** U_0 je dolní mez délky cyklu, pod kterou nic není:

- `minbound.c` (vlastní výpočet): každé 2 ≤ n < 2^34 má iteraci menší než n. Minimum netriviálního cyklu je tedy ≥ 2^34.
- Pak 0 < n/u − α ≤ 1/(3·2^34 ln 2). Ve Stern–Brocotově stromu je první zlomek v tomto intervalu 301994/190537, takže u ≥ 190 537.
- Externě: u > 137 500 000 000 (Hercher, Cor. 29, s Barinou 2^71; nepřepočítáno).
- Protože F/u pro u ≥ U_0 klesá, stačí ověřit F(s, h, U_0) < U_0.
- Tabulka H(s): žádný netriviální kladný cyklus nemá d_u(h) ≤ s pro h ≤ H(s), viz `table15.out`. Např. s = 2: H = 13 755 (vlastní) a 9 961 377 276 (externě); s = 10: 161 a 152 080 790; s = 40: 0 a 52.

**A4 (cykly se dvěma běhy, úplně).**

- Slova a^p b^q (a ≠ b) mají d_u(1) = 2.
- Věta A bez jakékoli meze na minimum dává u ≤ 389.
- Hrubá síla do u = 400 (427 918 slov, přesně) nenašla žádný celočíselný cyklus.
- Tedy žádný kladný cyklus 3x+1 nemá exponentové slovo se dvěma běhy. Nepoužívá se Barina ani vlastní výpočet minima, jen Rhinova mez.
- Třída má neomezený počet minim m (1^p 2^q má q minim), takže ji Simons–de Weger ani Hercher nepokrývají.

## Test 3x+d

- **Kde vstupuje d.** Jen v L1 (konstanta okna ∝ d) a L2 (pevné body ∝ d), celkem jako člen log₂|d| v λ. Rhinova mez se týká jen n a u. Kladnost cyklu se nepoužívá, znaménko D jen v členech s μ.
- **Konzistence s Böhm–Sontacchi.** Každé primitivní slovo w je kladný celočíselný cyklus U_d pro d = D/gcd(D, c_w). Tam je log₂|d| ≈ n a věta je prázdná. `check15.py` (2), (3) ověřuje, že pro takové cykly všechny kroky platí přesně.
- **Pro pevné d** věta platí se ztrátou log₂|d|. Nevylučuje tedy nic, co existuje: všech 636 skutečných cyklů U_d (|d| ≤ 101) ji splňuje, nejtěsněji s rezervou 0,87 bitu.
- **d = 1 se použije** jen jako log₂|d| = 0 a v odhadu Λ ≤ (1 + ln u)/3 (pro d obecně je to |d|(1 + ln u)/3).
- **Vztah k slepé uličce T0009 C4.** Třída není definovaná jen slovem bez použití d. Vylučuje se pomocí malého |d| a Rhinovy meze, stejně jako v K1 (T0012 K2).

## Srovnání (co je nové a co ne)

- **C1 (astra-review CYCLES.md) a R3 (ROTATIONS.md).** Elementární nerovnosti se stejným zesílením G_e(α). Porovnávají ale dvě dráhy, a každý bit rozdílu písmen stojí jednu jednotku ceny (C1), resp. člen dD/2 ve výšce (R3). Při velkém písmeni jsou prázdné. Věta A porovnává dráhu s pevným bodem periody. Výška pevného bodu je O(h) nezávisle na písmenech a okna jsou zdarma až na (3/2)^q. Cena je závislost na h.
- **Weaver 15 v2, věta 9 (T0012 K3, nekontrolováno).** Silnější mez c(ε) log u log log u, ale jen pro h·a_max ≤ u^{1−ε}. Věta A dává slabší c·log u, zato pro všechna písmena.
- **K1 (T0012).** Libovolné C, ale neefektivně (věta o podprostorech).
- **Klasika.**
  - Že běh jedniček délky r vynutí 2^r | x + 1 a spolu s Bakerovou/Rhinovou mezí to dá konečnost: Steiner 1977, Simons 2005, Simons–de Weger 2005.
  - Racionální cykly a pevné body period: Lagarias 1990.
  - L3 je přímé zobecnění na libovolnou periodu.
- **Původnost.** Spojení „pevný bod periody + rekurze výšek přes bloky + okna zdarma“ jsem v čitelných zdrojích nenašel. Projekt stgoa (`short-rotation-mismatch-growth`, `largest-letter-rho-reduction`) číst nemohu a podle ROTATIONS.md obsahuje explicitní logaritmické meze pro krátké posuny. Může tedy obsahovat totéž. Tvrdím jen „nenalezeno v čitelných zdrojích“.

## §5 No-go pro „každé C“ efektivně

**N1 (metoda je pro své vstupy optimální, DOKÁZÁNO, triviální).** Vstupy Věty A pro každý blok zvlášť:

- 2-adická podmínka L3;
- archimédovská mez L5 s výškou H_i;
- růst potenciálu ≤ (α − 1) na lichý krok.

Profil G_1 = 0, h e_t = λ + G_t a G_{t+1} = G_t + (α − 1)(h e_t + q) je splňuje všechny s rovností. Celek uzavře jediné velké písmeno A ≈ G_{k+1} v posledním okně, protože okna jsou zdarma. Dává u = (λ + q)(α^k − 1)/(α − 1). Žádný argument, který používá jen tyto vstupy po blocích, tedy zesílení α^k neodstraní. Profil potřebuje právě jedno obří písmeno, tedy přesně režim T0012 K4.

**N2 (který člen nejde efektivizovat, HEURISTIKA + literatura).**

- Bez zesílení by se musela využít informace o několika blocích naráz. Podmínka na začátku bloku i + 2 je například v₂(K_0 + K_1·3^{x_1} + T·3^{x_1+x_2}) ≥ P_{i+2}e_{i+2} s malými racionálními K a T.
  - Pro dva členy (dva bloky) to je 2-adická lineární forma ve dvou logaritmech a existují efektivní meze (Bugeaud–Laurent 1996, Yu).
  - Pro tři a více členů s volnými exponenty je známa jen konečnost z p-adické věty o podprostorech (Schlickewei; Evertse). Ta je neefektivní a přesně tu používá E3(1) v K1.
  - Efektivní výsledky pro rovnice v S-jednotkách jsou známy pro dvě neznámé (Baker, Győry; Evertse–Győry, *Unit Equations in Diophantine Number Theory*, 2015). Pro tři a více jen neefektivní věty o podprostorech. Citováno zpaměti, kapitolu jsem neověřil.
- Při d_u(h) ≈ C log u je bloků k ≈ C log u. Odstranění zesílení by vyžadovalo efektivní kontrolu součtů s neomezeně mnoha členy.
- **HYPOTÉZA.** Párování sousedních bloků 2-adickým Bakerem by snížilo zesílení z α na blok zhruba na α na dva bloky, tedy C < 2ε/log₂α. Neprovedeno.
