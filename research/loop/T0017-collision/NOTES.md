# T0017 — kolizní energie 3-adické Syracusovy míry

## 0. Proč by úspěch byl kvalitativně nový

T0013 K3: pokud D_m := 3^m·P(Y_m ≡ Y′_m mod 3^m) ≤ K(1+m)^B pro dvě nezávislé kopie Syracusovy veličiny, má
každý cíl a (3 ∤ a) předchůdce dolní přirozené hustoty ≥ κ·a^{−2−B/6}: první uniformní polynomiální mez
(Mazur: jen c(a) > 0 neefektivně; T0013 K2: exp(−K a^{1/6})). Recenze T0013: „pokud T0017 nedá aspoň
polynomiální mez pro D_m, stopu uzavřít“. **Polynomiální mez jsem nedokázal; stopu uzavírám.** Níže je to,
co je přesně dokázáno, a numerika.

Značení: Y_0 = 0, Y_n = 2^{−A_n}(3Y_{n−1}+1) mod 3^n, P(A = a) = 2^{−a}, µ_n = zákon Y_n, Lµ = rovnoměrné
zdvižení. ρ_n = (2/3)3^nµ_n (Mazur), D_n = (9/4)⟨ρ_n²⟩, S_n = D_n − D_{n−1}. Pro afinní φ(y) = λy + c
(λ jednotka) E_n(φ) = 3^n·P(Y_n ≡ φ(Y′_n) mod 3^n); φ_δ(y) = 2^δ y + (2^δ − 1)/3 (δ sudé ≠ 0, tj.
3φ_δ(y)+1 = 2^δ(3y+1)).

## 1. Přesné identity (DOKÁZÁNO, zde; numericky ověřeno e17.py, chars17.py)

(I1) D_m = 1 + Σ_{n=1}^m S_n a S_n = 3^n‖µ_n − Lµ_{n−1}‖_2² ≥ 0 (projekce µ_n na úroveň n−1 je µ_{n−1}).

(I2) **S_{n+1} = Σ_{δ sudé ≠ 0} 2^{−|δ|}·E_n(φ_δ).** Důkaz: podmíníme (A, A′) u Y_{n+1}, Y′_{n+1};
P(A − A′ = δ) = 2^{−|δ|}/3. Shoda 2^{−A}(3Y+1) ≡ 2^{−A′}(3Y′+1) mod 3^{n+1} ⟺ 3Y+1 ≡ 2^δ(3Y′+1); mod 3
to vyžaduje δ sudé a pak je to Y ≡ φ_δ(Y′) mod 3^n. Člen δ = 0 dává D_n, tedy D_{n+1} = D_n + 3^{n+1}Σ_{δ≠0}
(2^{−|δ|}/3)·3^{−n}E_n(φ_δ). Ze záměny Y ↔ Y′ plyne E_n(φ_δ) = E_n(φ_{−δ}). ∎

(I3) Pro k ≥ 2: S_k = (3/2)·Σ_{χ primitivní mod 3^k} |E χ(Y_k)|² (rozvoj aditivního charakteru na
jednotkách přes Gaussovy sumy; imprimitivní a hlavní charakter mají pro k ≥ 2 nulovou Gaussovu sumu).

(I4) Rekurze: E_n(λ, c) = 3·Σ_{a,a′} 2^{−a−a′}·1[λ2^{a−a′} + 2^a c ≡ 1 (mod 3)]·E_{n−1}(λ2^{a−a′},
(λ2^{a−a′} + 2^a c − 1)/3). Celková váha W(λ mod 3, c mod 3) ∈ {1/3, 2/3, 4/3, 5/3}; identita má smyčku
o váze přesně 1 (proto je růst D „kritický“). Průměr přes c: 3^{−n}Σ_c E_n(λ, c) = 1.

(I5) Žádné přesné shody: pro slova w ≠ w′ téže délky není 3Y(w)+1 = 2^δ(3Y(w′)+1) v Z[1/2] pro žádné δ
(ani δ = 0). (T = Σ_{i≤n}3^i2^{−t_i}; 2^{t_n}T je liché celé číslo a z něj se exponenty t_i čtou postupně
přes v₂.) Celé E_n(φ_δ) tedy tvoří „náhodné“ shody mod 3^n.

## 2. Nepodmíněné meze (DOKÁZÁNO, zde)

(U) D_n ≤ (5/3)·D_{n−1}, tedy ⟨ρ_n²⟩ ≤ (4/9)(5/3)^n. Důkaz: µ_n = Σ_a 2^{−a}ν_a, ν_a = obraz µ_{n−1}
při y ↦ 2^{−a}(3y+1), nosič ν_a je třída 2^{−a} mod 3. Jensen zvlášť pro lichá a (váha 2/3) a sudá a
(váha 1/3) dává Σµ_n² ≤ ((2/3)² + (1/3)²)·Σµ_{n−1}². Je to lepší než mez z ρ ≤ (2/3)2^m, ale pořád
exponenciální: v T0013 U2 to nezlepší řád exp(−K a^{1/6}), jen konstantu v exponentu (ln(5/3) místo ln 2).

(E) Podmíněná poznámka: exponenciální míchání ‖µ_q − Lµ_m‖_1 ≤ Cγ^m by s T0013 U1 dalo m ≍ log a, tedy
polynomiální mez c(a) ≥ a^{−1−log 2/log(1/γ)}. Data (§4) exponenciální míchání do m = 15 nepodporují.

## 3. No-go (DOKÁZÁNO, zde)

(N1) **Mez stejnoměrná přes všechna afinní φ ≠ id neexistuje:** E_n(2^j·y) ≥ 2^{−|j|}·D_{n−1}. Důkaz: při
A′ = A + j (pravděpodobnost 2^{−|j|}/3) je Y_n ≡ 2^jY′_n ⟺ Y_{n−1} ≡ Y′_{n−1} mod 3^{n−1}. (Numericky:
E_16(2y) = 4,70 ≥ 4,11.) Důkaz omezenosti S_n proto musí využít konkrétní tvar φ_δ (pevný bod −1/3 ∉ Z₃);
indukce přes (I4) se „sup přes stavy“ selže, protože stavy blízké dilatacím 2^j a mapám fixujícím −1
mají E rostoucí s n (corr17.py: maxima pro c = λ − 1, tj. y + 1 ↦ λ(y + 1)).

(N2) Podmíněně dolní mez: platí-li interní KLADNOST (20) (3^nµ_n ≥ α na jednotkách), je E_n(φ) ≥ α²/3 pro
každé φ (aspoň 3^{n−1} jednotek y má φ(y) jednotku). Pak S_{n+1} ≥ 2α²/9 a D_m ≥ 1 + (2α²/9)m. L² tedy
není omezené, B ≥ 1 je nutné a cesta L² v T0013 U2 nedá θ < 2 + 1/6 (při Mazurově exponentu 6).

## 4. Výpočet (VÝPOČET; přesné zákony µ_n do zaokrouhlení FFT < 10^{−12})

- mix17.py 15 (13 s): S_n = 0,4762; 0,4616; 0,4642; …; 0,4708 (n = 2…15); e17.py 16 (81 s) S_16 = 0,47135.
  Přírůstky Off_n = S_n − S_{n−1} ≈ +5·10^{−4} a klesají (7,8 → 5,2·10^{−4} pro n = 11…16).
- e17.py: (I2) ověřeno na 9 platných míst pro n ≤ 15. E_n(φ_δ) se pro δ ≥ 4 ustálí na 4 desetinná místa
  už kolem n ≈ 10 (E(φ_4) = 0,4734, E(φ_6) = 1,2371, E(φ_18) = 2,1117). Driftuje jen δ = 2: přírůstky
  C_n(2) = 1,82; 1,68; 1,50; 1,39; 1,27; 1,15; 1,03; 0,91 (·10^{−3}, n = 9…16), kvocient ≈ 0,9.
  Extrapolace: S_∞ ≈ 0,476, D_m ≈ 0,476·m + O(1), tj. **B = 1** (HEURISTIKA).
- chars17.py 14 (4 s): (I3) ověřeno pro 2 ≤ k ≤ 14; D_k ≤ (5/3)^k.
- mix17.py: sousední vzdálenosti ‖µ_{m+1} − Lµ_m‖_1 ≈ 1,7/m pro m ≤ 14 (kvocienty 0,85 → 0,93 rostou):
  žádný náznak exponenciálního míchání v dosažitelném rozsahu.
- min17.py 16 (36 s): min_{jednotky} 3^nµ_n klesá pomalu (0,075 při n = 8; 0,043 při n = 16). To KLADNOST (20)
  nevyvrací: α z jeho důkazu je ≤ 3·2^{−2·3^q}p_*/2 a nejlepší válec mod 81 má při n = 16 na všech
  zdviženích hustotu ≥ 1,046 (slučitelné s jeho válcovou větou).

## 5. Test 3x+d a „není to přepis domněnky?“

Nejde o argument o cyklech; míra µ_n na d nezávisí (pro 3x+d je Syracusova veličina d·Y). Výsledek se týká
míry, ne dynamiky čísel; domněnku ani její přepis neobsahuje.

## 6. Literatura

Tao (Forum Math. Pi 2022, Prop. 1.14, 1.17): rozklad Fourierových koeficientů n^{−A} pro aditivní charaktery,
míchání v L¹. Kolizní energii, L² hustotu ani absolutní spojitost limitního zákona na Z₃ jsem ve stručném
hledání nenašel (nenalezeno ≠ nové). Analogie se samopodobnými mírami s překryvy: podobnostní L^q spektrum
τ(q) = log₃(2^q − 1) dává kritické q = 2 (τ(2) = 1 = q − 1), což odpovídá lineárnímu růstu D_m. Že tak
L^q dimenze skutečně vychází, by bylo nutné dokázat analogií Hochman–Shmerkinovy teorie na Z₃ (nečteno,
neověřeno); i tak by dala jen D_m = 3^{o(m)}, ne polynom.

## 7. Reprodukce

```
python3 mix17.py 15 > mix15.out      # 13 s
python3 e17.py 16 60 > e16.out       # 81 s, ~1,5 GB RAM
python3 chars17.py 14 > chars14.out  # 4 s
python3 corr17.py 7 > corr_3to7.out  # (smyčka n = 3..7 v jednom souboru; < 1 s)
python3 min17.py 16 > min16.out      # 36 s
```
