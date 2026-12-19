# K · Formální důkaz pro 117 minim

Zadání: [`06-synthesis/prompts/05-lean.md`](https://github.com/Polik9000/Collatz-conjecture/blob/fb81e2a99ba154734cca9e01ee817cf6e86436e2/research/astra-review/06-synthesis/prompts/05-lean.md) (commit `fb81e2a`). Větev `research/round2-lean` vychází z M = `3a95b0b`. Výsledky ostatních souběžných větví jsem nečetl. Stav CI je v oddílu 6 a v [STATUS.md](STATUS.md).

**Výchozí otázka.** Lze s existujícími důkazy G a Gelfond100 odvodit v Leanu vyloučení nejvýše 117 minim se stejnou jedinou věcnou hypotézou jako u 114?

**Odpověď: ano.** `Collatz.no_117_cycle_barina_only` se samotnou hypotézou `hX` je **přijata jádrem Leanu**. Sestavení proběhlo v GitHub Actions z čisté cache (jen Mathlib) a audit vypsal axiomy `[propext, Classical.choice, Quot.sound]`, viz oddíl 6. Věta dosazuje za meze G skutečná lemmata mřížky `grid111_ok` a `grid3_114_ok`. Podmíněná věta `no_117_cycle_of_rises` (`hX` a dva seznamy mezí G) je přijata jádrem i lokálně. Neplatný krok jsem nenašel.

## 0. Výsledky podle síly důkazu

| Výsledek | Kategorie | Kde |
|---|---|---|
| `MCycles.R2.no_117_cycle_of_rises`: za `hX`, `TwoRiseBound` pro 13 dvojic G2 a `ThreeRiseBound` pro 8 dvojic G3 má každý netriviální kladný `T`-cyklus alespoň 118 minim | **DOKÁZÁNO, jádro Leanu**, axiomy `[propext, Classical.choice, Quot.sound]` | [`Main117.lean`](../../../lean/MCycles/R2/Main117.lean) |
| Abstraktní lemma o nejdelším oblouku (`arc_sum_le`) | DOKÁZÁNO, jádro | [`Arc.lean`](../../../lean/MCycles/R2/Arc.lean) |
| Výšková rekurze a její korektnost (`S_sound`, `height_step`) | DOKÁZÁNO, jádro | [`Height.lean`](../../../lean/MCycles/R2/Height.lean) |
| Fareyho dolní mez bez nesoudělnosti (`farey_lower`), pořadové prahy (`sum_inv_le_costBound`) | DOKÁZÁNO, jádro | [`Lower.lean`](../../../lean/MCycles/R2/Lower.lean) |
| Věta na úrovni cyklu pro libovolný seznam řezů (`no_cycle_of_cuts`) | DOKÁZÁNO, jádro | [`Cuts.lean`](../../../lean/MCycles/R2/Cuts.lean) |
| Konečné kontroly: 5 řezů, `ceilOK m 10²⁶` pro m = 1…117, pokrytí `1 ≤ K < 10²⁶` | KONEČNÉ OVĚŘENÍ jádrem (`decide +kernel`) | `cuts117_ok`, `ceil117`, `cuts117_cover` |
| Záporné kontroly (bez řádku 2141, M = 118, každý jednotlivý řádek G, těsnost 4. řezu, strop 10²⁵) | jádrem dokázáno `= false` | [`Neg117.lean`](../../../lean/MCycles/R2/Neg117.lean) |
| `Collatz.no_117_cycle_barina_only` (jen `hX`): každý netriviální kladný `T`-cyklus má alespoň 118 lokálních minim | **DOKÁZÁNO, jádro Leanu (CI)**, axiomy `[propext, Classical.choice, Quot.sound]`, audit běhu [50422323266](https://github.com/Polik9000/Collatz-conjecture/actions/runs/50422323266) | [`NoRhin117.lean`](../../../lean/MCycles/NoRhin117.lean) |
| `no_118_cycle_of_rises_J` / `_H`: 118 za `hX`, G a buď tří mezí J pro čtyři vzestupy, nebo `B₃(3499) ≤ 3539`; strop V zvýšen na 2048 | DOKÁZÁNO, jádro, **podmíněně na nedokázané J resp. H₁** | oddíl 7.1, `Main118.lean` |
| Audit filtru E pro N = 325 a 845 | EMPIRIE / opakovaný výpočet, ne důkaz | oddíl 7.2, [filter/](filter/) |
| Pro m ≥ 119 metoda konce s Gelfond100 (2⁸⁰) nestačí (`G₁₁₉/2⁸⁰ > ln 2`) | výpočet racionální nerovnosti | oddíl 7.3 |
| `Gelfond.effMeasure100_200`: `|p ln 2 − K ln 3| > exp(−K/2²⁰⁰)` pro `K ≥ 10¹⁰⁰` (Marshallův Gelfondův důkaz s 2²⁰⁰ místo 2⁸⁰) | **DOKÁZÁNO, jádro** | [`Gelfond200.lean`](../../../lean/MCycles/R2/Gelfond200.lean) |
| Formální konec `K < 10²⁷` pro všechna m ≤ 122 (`ceil122`) | **DOKÁZÁNO, jádro**: nahrazuje Simons–de Wegera / Rhina z E a X | [`Ceil200.lean`](../../../lean/MCycles/R2/Ceil200.lean) |
| `no_119_cycle_of_rises` (G + volné H ⇒ ≥ 120 minim), `no_122_cycle_of_rises` (22 řádků E2 ⇒ ≥ 123 minim) | **DOKÁZÁNO, jádro, podmíněně** na nedokázané nové řádky (2 resp. 8) | [`Main122.lean`](../../../lean/MCycles/R2/Main122.lean) |

Hypotéza `hX` zůstává v typu věty a není dokázána. Je to stejná hypotéza jako u `no_114_cycle_barina_only`, totiž Bařinova verifikace do 2⁷¹.

## 1. Přesné znění

```lean
theorem MCycles.R2.no_117_cycle_of_rises
    (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    (h2 : ∀ e ∈ G2_117, TwoRiseBound e.1 e.2) (h3 : ∀ e ∈ G3_117, ThreeRiseBound e.1 e.2) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 118 ≤ numLocalMin x p

theorem Collatz.no_117_cycle_barina_only (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 118 ≤ numLocalMin x p
```

Definice jsou Marshallovy (commit `4c5dfaf`) a nezměněné:

* `T n = if n % 2 = 0 then n / 2 else (3n+1)/2`, zkrácená mapa ze zadání;
* `numLocalMin x p` je počet `i < p` s lichým `T^[i] x` a sudým `T^[i+p-1] x`, tedy lichých stavů se sudým cyklickým předchůdcem. Pozice se počítají s násobností. Pro `p` rovné násobku nejmenší periody se počet minim násobí. Věta tak pokrývá i násobné periody;
* `TwoRiseBound N B`: pro každé liché `n < 2^N` je `orun n + orun (nextMin n) ≤ B`. `ThreeRiseBound N B` je obdobou pro tři vzestupy. `orun n` je délka běhu lichých vstupů od `n` v krocích `T`. `nextMin n` je první lichý stav po následujícím sudém běhu;
* `G2_117 = [(123,128), (3485,3494), (5613,5626), (9040,9054), (14558,14573), (23446,23458), (37763,37775), (60821,60836), (97951,97965), (151960,151978), (247533,247549), (403213,403231), (647476,647493)]`;
* `G3_117 = [(79,88), (122,135), (203,216), (325,340), (522,539), (845,866), (1371,1390), (2141,2159)]`.

Jde přesně o 21 řádků `grids.json["117"]` z X. Všechny leží se stejnými N a B v `grid111` (Marshall) a `grid3_114` (M), tedy v deklaracích, z nichž plyne věta 114. Konvence řádku „první r vzestupů od **každého** lichého n < 2^N" je stejná jako v E/X. Rovnost `x_i = N` odpovídá `n + 1 = 2^N`, tedy `n < 2^N`, a je přípustná.

## 2. Důkaz

Značení: cyklus `x`, perioda `p > 0`, `T^[p] x = x`, `x ∉ {1, 2}`, `m = numLocalMin x p`, `K = oddCount T x p` (počet lichých vstupů za periodu), `δ = log₂ 3`, `Λ = p ln 2 − K ln 3`. Předpokládejme sporem `m ≤ M = 117`.

**Krok 0 (prahová hodnota).** Z `hX` má každý prvek cyklu hodnotu větší než 2⁷¹. Jinak by některý prvek dosáhl 1, takže by 1 ležela na cyklu, cyklus by byl {1, 2} a to je spor s `x ∉ {1, 2}`. V Leanu `cycle_gt_of_hX` (Marshallova `cycle_gt_of_verified`, znovu dokázaná, aby nebyl potřeba těžký modul `MCycle101`).

**Krok 1 (rotace a minima).** Netriviální cyklus má aspoň jedno minimum (`numLocalMin_pos`). Otočením do minima `y` se nezmění `m` ani `K` (`numLocalMin_rotate`, `oddCount_rotate`). Minima jsou `n_r = nextMin^[r] y`, jsou lichá, větší než 2⁷¹ a mají periodu `m` (`nextMin_periodic`). Dále `K = Σ_{r<m} k_r` s `k_r = orun(n_r)` (`oddCount_eq_sum_orun`). Vše je Marshallovo.

**Krok 2 (horní mez Λ).** `3Λ ≤ Σ_r R(n_r)`, kde `R(n) = Σ_{t<k} 1/T^t(n)` je Hercherův součet podél vzestupu (`riseSum`, věta 16, `theorem16_of_isMin`), a `R(n) < 3/n` (`riseSum_lt`). Proto `0 < Λ < Σ_{r<m} 1/n_r`. Kladnost plyne z `δ < p/K` (`logb_lt_ratio`). Předpoklad nesoudělnosti se nikde nepoužije.

**Krok 3 (strop K < 10²⁶).** Marshallovo `K_lt_of_ceilOK` dává `K < Kf` pro cyklus s přesně `m` minimy z `EffMeasure` a racionální kontroly `ceilOK m Kf`. `EffMeasure` plyne z `Gelfond.effMeasure100` (M, `Gelfond100.lean`) a `effMeasure_of_100` (Marshall, `MidRange`). Kontrola `ceilOK m (10^26)` platí pro **každé** `1 ≤ m ≤ 117` (`ceil117`, jádro). Uvnitř se používá Marshallovo lemma 7, `Λ < 2m·2^{−K/G_m}`, s Fareyho úseky až za 10³⁶. Tento krok nahrazuje poslední interval E i oddělení K1 v 10³⁰. Pro `10²⁵` kontrola u m = 114…117 selže (`neg_ceil_1e25`).

**Krok 4 (výšková rekurze, nové).** Pro liché `n₀ < 2^b`, jehož řetězec minim zůstává nad 2²¹, a pro platné řádky `(r, N, B)`:

* `10⁶ log₂(n' + 1) ≤ 10⁶ log₂(n + 1) + 584963 k − 10⁶ + 1` pro `n' = nextMin n`, `k = orun n` (`height_step`).

  Důkaz: z `n + 1 = 2^k a` a `3^k a = 2^ℓ n' + 1`, `ℓ ≥ 1`, dostaneme `2^{k+1}(n' + 1) ≤ 3^k(n + 1) + 2^k ≤ 3^k(n + 2)` (Marshallovo `one_step_core`). Logaritmováním: `log₂(n'+1) ≤ k(δ−1) − 1 + log₂(n+1) + 2/(n+1)`. Pak `10⁶(δ − 1) ≤ 10⁶ · 0,584962501 ≤ 584963` a `2·10⁶/(n+1) ≤ 1` pro `n ≥ 2²¹`;
* tedy `10⁶ log₂(n_j + 1) ≤ H_j := 10⁶(b − j) + j + 584963·A_j`, kde `A_j = Σ_{i<j} k_i`;
* `S₀ = 0` a `S_j` je minimum z `S_{j−1} + ⌊H(S_{j−1})/10⁶⌋` a z `S_{j−r} + B` pro řádky s `r ≤ j` a `H(S_{j−r}) ≤ 10⁶ N`. Indukcí `A_j ≤ S_j` (`S_sound`). První kandidát platí, protože `k ≤ log₂(n+1) ≤ H/10⁶` (`orun_le_logb`) a `k` je celé. Druhý platí, protože `H ≤ 10⁶N` dává `n_{j−r} + 1 ≤ 2^N`, tedy `n_{j−r} < 2^N`, a řádek omezuje dalších r vzestupů. Rovnost na prahu je tedy přípustná. V Leanu je `H` počítáno v přirozených číslech s ořezaným odčítáním. Ořez může H jen zvětšit, a důkaz ho proto pokrývá. Pro použitá data H nikdy záporné není (`cuts.py`) a hodnoty jsou shodné s `arc()` z X.

**Krok 5 (nejdelší oblouk, nové, abstraktní).** Nechť `k` má periodu `m ≤ M`, `P` je `m`-periodická množina označených pozic s aspoň `t ≥ 1` prvky v periodě a každý prefix délky `1 ≤ l ≤ m` od označené pozice má součet `≤ F l`. Pak

`Σ_{i<m} k_i ≤ max_{1≤l≤M+1−t} F l + (t−1) · max_{1≤l≤⌊M/2⌋} F l` (`arc_sum_le`).

Důkaz: periodu rozřízneme v přesně `t` označených pozicích (`decompose`, indukcí podle `t`, vždy u nejbližší další označené pozice). Vznikne `t` oblouků kladných délek se součtem `m`. Nejdelší má délku nejvýše `m − (t − 1) ≤ M + 1 − t`. Každý jiný oblouk `l` splňuje `2l ≤ l + l_max ≤ m`, tedy `l ≤ ⌊M/2⌋` (`list_arc_bound`). Monotonie ani konvexita `F` se nepoužívá. Případ `t = 1` je obsažen, člen s `B` pak odpadá. Pozice se počítají s násobností, takže shodná minima ani násobná perioda nevadí.

**Krok 6 (pořadové testy).** Test `(b', t)` v řezu `[lo, hi)`: kdyby aspoň `t` minim bylo pod `2^{b'}`, kroky 4 a 5 s `F = S(b')` dávají `K ≤ A + (t−1)B < lo ≤ K`, spor. Proto pod `2^{b'}` leží nejvýše `t − 1` minim.

**Krok 7 (Σ 1/n bez řazení, nové).** Pro testy s neklesajícími prahy `71 ≤ b₁ ≤ b₂ ≤ …` majorizuje `1/n` (pro `n ≥ 2⁷¹`) schodová funkce `2^{−b_q} + Σ_j [n < 2^{b_j}](2^{−b_{j−1}} − 2^{−b_j})`. Sečtením přes minima dostaneme `Σ 1/n_r ≤ costBound = M·2^{−b_q} + Σ_j (t_j − 1)(2^{−b_{j−1}} − 2^{−b_j})` (`sum_inv_le_costBound`). Je to přesně `XΛ < Σ_i 2^{71−b_i}` z E, bez řazení minim.

**Krok 8 (Fareyho dolní mez bez nesoudělnosti, nové).** Pro `c/e < δ < a/b`, `ae − bc = 1`, `K < b + e` a `p > Kδ` platí `p − Kδ ≥ a − bδ` (`farey_lower`). Důkaz: `u = pe − Kc`, `v = aK − bp` jsou celá a `(p, K) = u(a, b) + v(c, e)`. Platí `u > K(eδ − c) ≥ 0`, tedy `u ≥ 1`. Kdyby `v ≥ 1`, bylo by `K ≥ b + e`, spor, tedy `v ≤ 0`. Proto `p − Kδ = u(a − bδ) + v(c − eδ) ≥ a − bδ`. Nesoudělnost `p, K` ani nejmenší perioda se nepoužívají. Pak `Λ = ln 2 (p − Kδ) ≥ ln 2 (a − bδ) > 0,6931471803 (a − b δ⁺)`, kde `δ⁺ = deltaHi80` je Marshallova 80místná horní mez.

**Krok 9 (pět řezů).** Konečná data (`Data117.lean`, generuje [cuts.py](cuts.py)). Ověřuje jádro.

| K od | K do | `a/b` (nad δ) | `2⁷¹·0,693…(a − bδ⁺)` | testy `(b', t)`: `A + (t−1)B` | `2⁷¹·costBound` |
|---:|---:|---|---:|---|---:|
| 1 | 4640282259296926456 | 630118245525664765/397560349370386783 | 358,16 | — | 117 |
| 4640282259296926456 | 27444133206411171953 | 7354673373747273033/4640282259296926456 | 63,678 | (112,20): 68187055992432064 | 19,000… |
| 27444133206411171953 | 205632218873398596256 | 123139092617126647266/77692117359936589403 | 8,0385 | (112,8): 17136865877000892988 | 7,000… |
| 205632218873398596256 | 7941964418702608664581 | 325919355854421968365/205632218873398596256 | 0,210163 | (74,1): 171407697543605791720; (75,2): 171407421559592593707; (112,3): 171406402207732481383 | 0,1875… |
| 7941964418702608664581 | 10²⁶ | 156915426854617986426535512/99002611596944180757169709 | 2,03·10⁻⁴ | (112,1): 430591344760641319543 | 5,32·10⁻¹¹ |

Dolní sousedé `c/e` jsou v `Data117.lean`. Každá hodnota `A + (t−1)B` je menší než levý kraj řezu a každý `costBound` je nejvýše dolní mez. Kroky 2, 7 a 8 dávají `Λ < Σ 1/n ≤ costBound ≤ 0,693…(a − bδ⁺) < Λ`, spor. Pokrytí `1 ≤ K < 10²⁶` ověřuje `coverOK` a `K ≥ 10²⁶` vylučuje krok 3. ∎

**Nejtěsnější místo** je čtvrtý řez: `0,1875 ≤ 0,2102` a arc mez `1,714·10²⁰ < 2,056·10²⁰` (rezerva 16,6 %). Test (74,1) nelze zvýšit na 75 a pořadí 2 a 3 nelze snížit (`neg_tight_cut4`, jádro).

## 3. Inventura M a typy zákonů pro 114

| Objekt | Typ / obsah | Původ |
|---|---|---|
| `Collatz.no_114_cycle_barina_only` | `hX → ∀ x p, 0<x → 0<p → T^[p] x = x → x≠1 → x≠2 → 115 ≤ numLocalMin x p` | M, `NoRhin114.lean` |
| jeho důkaz | `no_113…` + `mOK3D_sound_eff hE grid111_ok grid3_114_ok … data114_ok (ceilOK 114 Kceil)` | M + Marshall |
| `grid111_ok` | `∀ e ∈ grid111, TwoRiseBound e.1 e.2`, 105 řádků | Marshall (`MCycleGrid111` → `grid110` … `grid103`, `TwoRise2_*`) |
| `grid3_114_ok` | `∀ e ∈ grid3_114, ThreeRiseBound e.1 e.2`, 13 řádků | `grid3_111_ok` (Marshall: 79, 122, 203, 325, 498, 522) + `Join3.allTriples_N_B` (M: 731, 767, 845, 1185, 1244, 1371, 2141) |
| `effMeasure_of_100 Gelfond.effMeasure100` | `EffMeasure` (K ≥ 10³⁶) | Marshall `MidRange` + M `Gelfond100.lean` |
| G (21 řádků) | 13 ⊆ `grid111`, 8 ⊆ `grid3_114`, stejná N, B | ověřeno skriptem nad zdroji; v Leanu `decide +kernel` v `NoRhin117.lean` |

Cesta 117 **nepoužívá** historický řetězec `no_111…no_114`, jeho tvary a Fareyho procházky (`M112`–`M114`) ani Marshallova data `MCycle103`–`MCycle111`. Všechna `1 ≤ m ≤ 117` vylučuje najednou. Importní uzávěr cíle `MCycles117` má 1253 modulů (114,5 MB) proti 8576 (248,9 MB) u `MCycles114`. Je podmnožinou uzávěru 114 plus 10 nových modulů.

## 4. Kontroly ze zadání

| Kontrola | Jak | Výsledek |
|---|---|---|
| t = 1 | `arc_sum_le` pro každé `t ≥ 1`. Testy (74,1) a (112,1) v datech | pokryto obecným důkazem |
| rovnost na prahu | podmínka řádku `H ≤ 10⁶N` (rovnost povolena, důkaz v kroku 4). Rovnost v `hX` (`n ≤ 2⁷¹`) a ostrá nerovnost prvků cyklu (`> 2⁷¹`) se nepletou | `<` místo `≤` nemění žádné S (cuts.py), tedy žádná závislost na hraničním případu |
| shodná minima | počítají se pozice, ne hodnoty (Finset indexů `range m`) | pokryto |
| násobná perioda | věta pro každé `p` s `T^[p] x = x`. `m`, `K` i pozice se násobí | pokryto. Nesoudělnost nikde |
| snížená mez | `neg_M118`, `neg_ceil_1e25`, `neg_cover_to_1e27`, `neg_tight_cut4`, `neg_cut4_without_rank1` | jádrem dokázáno `= false` |
| odstraněné záznamy | `neg_each_row`: odebrání **kteréhokoli** z 21 řádků rozbije některý řez. `neg_without_2141` zvlášť | jádrem `= false` / `true` |
| duplicitní záznamy | `pos_duplicate`: zdvojený řádek 2141 nic nemění | jádrem `= true` |
| `#print axioms` | `scripts/AuditR2.lean` (lokálně), `scripts/Audit117.lean` (lokálně i v CI, audit běhu 50422323266) | `[propext, Classical.choice, Quot.sound]` u všech nových vět včetně `no_117_cycle_barina_only`. `G2_117_sub_grid111`, `G3_117_sub_grid3_114`: jen `[propext, Quot.sound]` |
| absence `sorry` atd. | grep workflow (`sorry`, `native_decide`, `ofReduceBool`, `axiom`, `unsafe`, `extern`, `skipKernelTC`, `run_cmd`, `addDecl`) | čisté |
| obsah pomocných předpokladů | `no_117_cycle_of_rises`: jen `hX`, `h2`, `h3` (výše). `no_cycle_of_cuts`: `EffMeasure`, platnost řádků, Bool kontroly | žádný skrytý předpoklad. `LEAN_NAT_MAX_SIZE` je jen limit prostředků |
| čas jádra | lokálně (4 jádra, souběžně jiná zátěž): `Arc` 4,0 s, `Height` 4,3 s, `Lower` 8,6 s, `Cuts` ~5 s, `Main117` ~10 s (z toho `decide +kernel` < 1 s na řez), `Neg117` 45 s. Celý `MCyclesR2` nad cache 52 s. V CI: `NoRhin117` 10 s, `Grid3_114` 6,0 s, `J2141.All` 58 s, celý uzávěr `MCycles117` ~143 000 s CPU | měřeno, podrobně v oddílu 6 |

## 5. K1 proti původní rekurzi

| Řez od | E původní (88, 120, 400) | K1 (74, 75, 112) | B, původní rekurze `y_j` (317/200) |
|---|---|---|---|
| 4,64·10¹⁸ | (88,20): 68185422012636522 | (112,20): 68187055992432064 | (88,20) |
| 2,74·10¹⁹ | (88,8): 17136455222922806988 | (112,8): 17136865877000892988 | (88,13) od 2,74·10¹⁹, (88,7) od 7,77·10¹⁹ |
| 2,06·10²⁰ | (74,1) 171407697543605791720; (75,2) 171407421559592593707; (88,3) 171402294762498217390 | (74,1), (75,2) stejně; (112,3) 171406402207732481383 | 171688105014294688775; 171687845674124918594; 171682714689418446676 |
| 7,94·10²¹ | (120,1): 682474789458576861981, do 10²⁵ | (112,1): 430591344760641319543, do 10²⁶ | (120,1) |
| dál | (400,1) do 10²⁶ (E: do 10¹⁰⁰) | — (Marshallův `ceilOK`) | (400,1) od 10³⁰ |
| `2⁷¹·cost` ve 4. řezu | 24691/131072 ≈ 0,18838 | 0,1875 | 0,189 |

Obě varianty E/X používají tutéž rekurzi S/H a **obě prošly jádrem Leanu**: K1 v `Main117.lean`, původní varianta E v [`Compare117.lean`](../../../lean/MCycles/R2/Compare117.lean) (`cutsE117_ok`, `no_117_cycle_of_rises_E`, stejný typ). K1 má tři výšky a o jeden řez méně. Rozdíl je v ceně: s prahem 112 místo 88 je arc mez o 0,0024 % vyšší a cost nižší. Původní rekurze B (s obálkou `Y_j` a odhadem `(t−1)b` pro krátké oblouky) dává ve 4. řezu o 0,16 % vyšší meze. Všechny tři projdou s rezervou ~16,5 %. Pro Lean byla zvolena K1, protože má méně výšek, neodkazuje na Simons–de Wegera a konec přebírá hotové `ceilOK`.

## 6. Náklady a sestavení

Před spuštěním jsem sepsal rozpočet ([BUDGET.md](BUDGET.md)). Shrnutí:

* Lean 4.35.0-rc3 a Mathlib cache se v této relaci instalují (`elan` už blokován není), podle beze změny ponechaného manifestu;
* levná část (lehký uzávěr + R2) se sestaví lokálně za ~2,5 min. Podmíněná věta je tedy **lokálně reprodukovatelná** bez certifikátů mřížky;
* drahá část jsou jen certifikáty mřížky: J2141 (~32 CPU h), J731–J1371 (6,6 CPU h), Marshallovy mřížky dvojic a trojic. Odhad celkem ~45 CPU h, ~17–21 runner-hodin. Repozitář je veřejný, takže minuty nejsou účtovány;
* lokální měření: Marshallovy moduly `MCycleThreeRiseN522_*` trvají přes 25 min CPU každý (2–2,6 GB RAM). Viz [STATUS.md](STATUS.md).

CI: workflow `lean-m-cycles.yml` jsem rozšířil o `MCycles117` a `MCyclesAll` (audit `Audit117.lean`). Pro `MCycles117` se už nestaví fasáda m ≤ 113, která není závislostí.

**Skutečné sestavení `MCycles117`** (prefix cache `r2k-clean-117`, start z prázdné cache, obnovena jen Mathlib cache):

| Běh | Commit | Etapa | Výsledek | CPU (user) | špička RSS |
|---|---|---|---|---|---|
| [50284511895](https://github.com/Polik9000/Collatz-conjecture/actions/runs/50284511895) | `71f7058` | 1 | konec etapy (`exit 124`): Marshallovy lehké moduly, R2, mřížka dvojic, část mřížky trojic | 34 333 s | 10,6 GB |
| | | 2 | konec etapy: zbytek mřížky trojic, data a `Y*` všech J, 14 × `J1371.C*` | 37 192 s | 4,0 GB |
| | | 3 | konec etapy: certifikáty J731 … J1371, 140/380 × `J2141.C*` | 34 823 s | 5,1 GB |
| | | 4 | **síť** (github.com nedostupný při stahování Mathlibu), běh skončil | – | – |
| [50378986642](https://github.com/Polik9000/Collatz-conjecture/actions/runs/50378986642) | `f6c3069` | 1 | konec etapy: nové moduly R2 (zdroje změněné od `71f7058`) a 227 × `J2141.C*` | 33 980 s | 7,4 GB |
| | | 2 | **`lake exit code 0`, `Build completed successfully (10221 jobs)`**: zbylé `J2141.C*`, `J2141.All` (58 s), `Grid3_114` (6,0 s), `NoRhin117` (10 s), `MCycles117` (3,1 s) | 2 661 s | 7,5 GB |
| | | 3 | **síť** (timeout `git` u závislosti `plausible`), audit přeskočen | – | – |
| [50422323266](https://github.com/Polik9000/Collatz-conjecture/actions/runs/50422323266) | `eb6a091` | 1–20 | `already up to date` (zdroje Leanu shodné s `f6c3069`). Stahování závislostí se nově opakuje a bylo potřeba ve 4 úlohách (etapy 4, 5, 7, 20) | – | – |
| | | audit | **prošel**: `'Collatz.no_117_cycle_barina_only' depends on axioms: [propext, Classical.choice, Quot.sound]`, kontrola řetězce axiomů, zákaz `sorry`/`native_decide`/… v projektu i v Marshallově závislosti (`4c5dfaf`) | – | – |

Součet: **~142 990 s ≈ 39,7 CPU h** (user, bez systémového času). Runner-hodiny podle časů úloh: 8,60 + 3,27 + 1,32 = **13,2**. Odhad v BUDGET.md byl 45, resp. upravených 50–60 CPU h a 17–24 runner-hodin. Repozitář je veřejný, minuty se neúčtují.

Sestavení navazuje přes etapy a běhy na stejnou cache. Lake přestavuje každý modul, jehož zdroj nebo závislost se změnila (stopy podle hashů), takže výsledný stav odpovídá zdrojům `f6c3069` = `eb6a091`. Typ přijaté věty vypsaný auditem:

```
Collatz.no_117_cycle_barina_only : (∀ (n : ℕ), 0 < n → n ≤ 2 ^ 71 → Collatz.Reaches Collatz.T n 1) →
  ∀ (x p : ℕ), 0 < x → 0 < p → Collatz.T^[p] x = x → x ≠ 1 → x ≠ 2 → 118 ≤ Collatz.numLocalMin x p
```

**Úplné čisté sestavení včetně historické věty 114** (`target=MCyclesAll`, stejný prefix, navazuje na cache výše, běh [50431590127](https://github.com/Polik9000/Collatz-conjecture/actions/runs/50431590127), commit `83344ba`):

| Etapa | Výsledek | CPU (user) | špička RSS |
|---|---|---|---|
| 1 | konec etapy: 1154 Marshallových modulů `Collatz.*` (historický řetězec 103–111), ~345 modulů každého z `M112`, `M113`, `M114` | 36 350 s | 12,3 GB |
| 2 | konec etapy: dalších 1246 modulů `M112`–`M114`, 394 Marshallových, nejdelší `MCycle111Shapes` 1067 s | 34 573 s | 12,8 GB |
| 3 | konec etapy: 1262 modulů `M112`–`M114` | 23 144 s | 5,3 GB |
| 4 | konec etapy: 1152 modulů `M113`, `M114` | 17 808 s | 7,7 GB |
| 5 | **`lake exit code 0`, `Build completed successfully (17557 jobs)`**: zbytek `M114`, `NoRhin114` (17 s), `MCycles114`, `MCyclesAll` | 21 679 s | 8,5 GB |
| 6–20 | `already up to date` | – | – |
| audit | **prošel** (18:00–18:05 UTC): `Audit.lean`, `Audit114.lean` a `Audit117.lean`, všechny hlavní věty `[propext, Classical.choice, Quot.sound]` | – | – |

Audit vypsal mimo jiné:

```
'Collatz.no_111_cycle_2_71' depends on axioms: [propext, Classical.choice, Quot.sound]
'Collatz.no_113_cycle_barina_only' depends on axioms: [propext, Classical.choice, Quot.sound]
'Collatz.Gelfond.effMeasure100' depends on axioms: [propext, Classical.choice, Quot.sound]
'Collatz.no_114_cycle_barina_only' depends on axioms: [propext, Classical.choice, Quot.sound]
'Collatz.no_117_cycle_barina_only' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Zbytek 114 stál **133 554 s ≈ 37,1 CPU h** a 15,6 runner-hodiny, z toho ~1,1 h prázdné etapy. Odhad v BUDGET.md byl ~30 CPU h a 11–13 runner-hodin. Vše dohromady (`MCycles117` + `MCyclesAll`) vyšlo na **~276 500 s ≈ 76,8 CPU h a 28,8 runner-hodin**, pod stropem ~40 runner-hodin. To odpovídá historickému sestavení 114 v 5.44 (75,6 CPU h): uzávěr `MCycles117` je podmnožinou uzávěru `MCycles114` plus 10 nových modulů. Opakované stažení závislostí bylo v běhu `MCyclesAll` potřeba jednou (etapa 1, timeout u `Qq`).

## 7. Krok 3: 118, filtr 325/845 a konec před 119

### 7.1 Cena H proti J pro 118

Konečná část ve stejném formátu řezů (K1, do 10²⁶, `cuts.py`):

| Mřížka | M = 118 | M = 119 | M = 120 |
|---|---|---|---|
| G | selže (4. řez) | selže | selže |
| G + H₁ = G + (3, 3499, 3539) | projde | selže | selže |
| G + J = G + (4,74,89), (4,76,91), (4,123,144) | projde | selže | selže |
| G + H (obě volné meze) | projde | projde | selže |
| G + H + J | projde | projde | projde |

**Konec pro 118.** Marshallův `ceilOK 118 Kf` selže pro každé Kf (jádrem: `neg_ceil118_cap1024`). Důvodem není matematika, protože `G₁₁₈/2⁸⁰ ≈ 0,566 < ln 2`. Kontrola ale omezuje exponent `V ≤ 1024`, zatímco potřeba je `V ≥ 236/0,127 ≈ 1854`. [`Ceil.lean`](../../../lean/MCycles/R2/Ceil.lean) je Marshallův kód doslova, jen s parametrem `cap` místo 1024. Se stropem 2048 platí `ceilOKc 2048 m 10²⁶` pro všechna m ≤ 118 (`ceil118`, jádro).

**Formální redukce 118 (DOKÁZÁNO, jádro, podmíněně).** [`Main118.lean`](../../../lean/MCycles/R2/Main118.lean) obsahuje dvě věty se závěrem `119 ≤ numLocalMin x p`. Liší se jen novými, **nedokázanými** řádky:

* `no_118_cycle_of_rises_J`: `hX`, G a `RiseBound 4 N B` pro J = (74,89), (76,91), (123,144);
* `no_118_cycle_of_rises_H`: `hX`, G a `ThreeRiseBound 3499 3539`.

Řezy jsou tytéž jako pro 117 a jejich kontrola s M = 118 prochází (`cuts118J_ok`, `cuts118H_ok`). Samotná G pro 118 nestačí (`neg_118_G_only`). Jde o formalizaci, ne o důkaz 118: čísla J a H₁ spočítaly E/X a v Leanu nejsou.

**Cena nových řádků** (odhady, ne měření):

| | H₁ = B₃(3499) ≤ 3539 | J = tři meze pro čtyři vzestupy |
|---|---|---|
| teorie v Leanu | hotová (`Join3`, `ThreeRiseBound`, `riseBound_three`) | **chybí**: neexistuje checker čtyř vzestupů. `Join4.lean` v M je jen kbelíková varianta pro tři vzestupy. Je potřeba nový `FourRiseBound`, checker a jeho korektnost, pak `RiseBound 4` |
| velikost úlohy | 6,1·10⁶ přehrání v E/X | 1,15 + 1,29 + 9,09 = 11,5·10⁶ přehrání v E/X, ale N ≤ 123 |
| odhad jádra | podle 5.44 §5 (N⁴ škálování Join3): ~110 CPU h generování + ~226 CPU h kontrola, 10krát J2141 | nové. Malé N dávají malá čísla. Neznámý je počet a struktura certifikátů |
| riziko | jen výpočetní | nová teorie, ale levný výpočet |

Doporučení: strop je zobecněn (hotovo). Pro 118 dál J. Krátká formalizace checkeru čtyř vzestupů pro N ≤ 123 je pravděpodobně levnější než 300+ CPU h pro H₁. Ověří to až pilot na (4,74,89).

### 7.2 Audit filtru pro 325 a 845 (směr 05)

Program `rises.cpp` z E (Git objekt `95ce15c`, beze změny) jsem auditoval dvěma způsoby ([filter/](filter/)):

1. **Test přes maximum** ([audit.sh](filter/audit.sh), [audit.txt](filter/audit.txt)). Originál a sedm mutantů (jedna přihrádka, vynechaný koncový řádek tabulky, posunutá hranice `e.i+g`, bez přímého testu mezery, odebrané řádky `t=1`, zdvojené řádky, okno `w=1`) se spustí s přesným B (340, 866) a s `B − 1`. **Všechny** varianty projdou s B a odhalí `B − 1`. Tento test tedy porušení pokrytí neodhalí, protože svědek maxima leží mimo zasažené části. Potvrzuje to varování E, že přítomnost svědka zaručuje jen jednu nerovnost.
2. **Test množin** ([coverage.sh](filter/coverage.sh), [coverage.txt](filter/coverage.txt), [brute.py](filter/brute.py)). Program je upraven tak, aby vypsal **každý** simulovaný start se součtem ≥ b. Pro 6 ≤ N ≤ 20 a každé N ≤ b ≤ max se výsledek porovná s úplným výčtem: originál souhlasí ve **102 ze 102** případů. Mutanty vynechávají starty (`one_bin` v 52, `no_endpoint` v 13, `edge_shift` v 59, `no_gap_test` v 73, `drop_t1` v 65 případech), zdvojení nic nemění. Pro N = 325 a 845 a b od B−4 do B se mutanty porovnají s originálem. `one_bin` vynechá 3 starty (325, b = 336) a 1 start (845, b = 862), `drop_t1` vynechá i jeden ze dvou startů se součtem 340 u N = 325. Ostatní mutanty v tomto pásmu nic nevynechají.

Shrnutí: pro 325 a 845 se výsledek filtru shoduje s jádrem ověřenými mezemi `B₃(325) ≤ 340` (Marshall) a `B₃(845) ≤ 866` (M, `J845`) a maxima jsou dosažena. Dvě přihrádky i řádky `t = 1` jsou nutné. Jde o **empirii a opakovaný výpočet**, ne o důkaz pokrytí. Formální důkaz pokrytí filtru v Leanu zůstává otevřený. Pro 325 a 845 není pro důkaz 117 potřeba, protože obě meze už jádro ověřilo jinou cestou.

### 7.3 Koncová mez před 119 — dodána formálně

Pro m = 119 je `G₁₁₉/2⁸⁰ ≈ 0,897 > ln 2`, pro 120 je to 1,42, pro 122 už 3,57. Odhad `Λ < 2m·2^{−K/G_m}` proto proti `exp(−K/2⁸⁰)` z Gelfond100 nedává spor při **žádném** K. E a X zde citovaly Simons–de Weger, lemma 12 (Rhinovu míru), kterou Marshallova knihovna nese jen jako hypotézu `RhinBound` / `RhinAll`. Zadání před 119 požaduje formální důkaz koncové meze.

**Dodáno (jádro).** Konstanta 2⁸⁰ vstupuje do Marshallova Gelfondova důkazu (`Collatz/Gelfond/Params.lean`) jen přes nerovnost `10¹⁵ b⁶ 2⁸¹ ≤ 2^b` pro bitovou délku `b ≥ 333`, která má obrovskou rezervu (~2¹⁸¹ ≤ 2³³³).

* [`GelfondParams200.lean`](../../../lean/MCycles/R2/GelfondParams200.lean) je Marshallův soubor, v němž je jen `2 ^ 80` nahrazeno `2 ^ 200` (a `2 ^ 81` za `2 ^ 201`). Prošel jádrem beze změny důkazu.
* [`Gelfond200.lean`](../../../lean/MCycles/R2/Gelfond200.lean) dokazuje `effMeasure100_200 : ∀ p K, 10¹⁰⁰ ≤ K → exp(−K/2²⁰⁰) < |p ln 2 − K ln 3|`.
* [`Ceil200.lean`](../../../lean/MCycles/R2/Ceil200.lean) je Marshallův strop s Fareyho úseky `fareySegs ++ midSegs` (za 10¹⁰⁰), 215místným obalem δ a koncem od 10¹⁰⁰ s touto mírou. Platí `ceilOK2 1024 m 10²⁷` pro všechna `1 ≤ m ≤ 122` (`ceil122`). Výpočtem ověřeno i pro m ≤ 135 s Kf = 10³⁰.

**Důsledek (jádro, podmíněně).** [`Main122.lean`](../../../lean/MCycles/R2/Main122.lean) formalizuje implikaci E2 bez citace Simons–de Wegera:

* `no_119_cycle_of_rises`: `hX`, G a dvě volné meze B `B₃(3499) ≤ 3539`, `B₃(5582) ≤ 5622` ⇒ alespoň 120 minim;
* `no_122_cycle_of_rises`: `hX` a 22 řádků E2 ⇒ alespoň 123 minim. 14 z nich jsou řádky G (`E122_old_sub_G`), tedy už jádrem ověřená lemmata. 8 je nových a **nedokázaných**: `B₃(3499) ≤ 3519`, `B₃(5582) ≤ 5604`, `B₃(2228) ≤ 2246` a čtyřvzestupové `(74,89), (76,91), (123,144), (201,221), (326,349)`.

Záporné kontroly: stejná data nedají 123 (`neg_123`) a G + H nedá 120 (`neg_120`). Je to formalizace implikace, ne důkaz 119 nebo 122. Čísla nových řádků jsou výpočty B/E/X, ověřené jen opakovaným výpočtem (X: 565 211 933 přehrání), ne jádrem. Brána „před 119 formální koncová mez" je tím splněna. Zbývá formálně dokázat nové řádky.

## 8. Závislosti a verze

| Co | Verze |
|---|---|
| M (základ, = `origin/main` v době práce, žádná novější main) | `3a95b0bc17deb45e6588c5090c756ea249f16805` |
| E (oponentura) | `95ce15c3412a0d4ea2d479e3e66aba1f0beb6784` |
| B | `14e1d9ef31a07bca58053071023b9fa5926fb99a` |
| D | `b83b6fcdb2755c768a96d250d1077d2b7e6c7b19` |
| X (G = `grids.json["117"]`, K1 = `cycles.py`) | `f4b26d01663b07e8b0d1300859fa0c939275557b` |
| zadání | `fb81e2a99ba154734cca9e01ee817cf6e86436e2` |
| Lean | `leanprover/lean4:v4.35.0-rc3` (commit `470d5ce`) |
| Mathlib | `c55e6e786f49471c72fbddbec5415808896aec1e` (v4.35.0-rc3), cache 8943 souborů |
| Marshall `collatz-m-cycles` | `4c5dfafd793e408578ef41d1608aee876587e40d` |
| `lake-manifest.json`, `lean-toolchain` | beze změny proti M |
| Python | 3.10+, jen standardní knihovna. C++ audit: g++, GMP 6.3.0 |

Nové soubory: `lean/MCycles/R2/{Arc,Lower,Height,Cuts,Data117,Main117,Neg117,Ceil,Main118,Compare117,GelfondParams200,Gelfond200,Ceil200,Data122,Main122}.lean`, `lean/MCycles/NoRhin117.lean`, fasády `MCyclesR2`, `MCycles117`, `MCyclesAll`, `lean/scripts/{AuditR2,Audit117}.lean`, cíle v `lakefile.toml`, úprava auditu v `.github/workflows/lean-m-cycles.yml`, tento adresář.

## 9. Nejbližší existující výroky

* **Projekt, M:** `no_114_cycle_barina_only`, jádrem ověřeno v 5.44 (běh 49217939882, audit 49485262190) a znovu v čistém sestavení `MCyclesAll` této větve (běh 50431590127), stejné `hX`. Nová věta posouvá mez ze 114 na 117 s toutéž jedinou věcnou hypotézou a bez nového certifikátu mřížky.
* **Marshall (`4c5dfaf`):** `no_111_cycle_2_71` (s `RhinBound`) a Rhin-free verze přes `EffMeasure`.
* **Literatura:** Hercher (2023) 92 minim. Simons–de Weger 68. Neformální výsledky [č. 206](https://rstation.ai/problems/collatz/papers/206/v1) a [č. 247](https://rstation.ai/problems/collatz/papers/247) uvádějí vyšší meze a už pracují s oblouky a rozdělením příspěvků k Λ. Nepřisuzuji si prvenství metody ani čísla. Přínosem je ověření jádrem Leanu a malý, auditovatelný důkaz z existujících certifikátů.
* Metoda řezu ve více malých minimech je převzata z B/D/E. Zápis rekurze je z X. Nové jsou formální důkazy a volba stropu 10²⁶ přes `ceilOK`.

## 10. Co je co

* **Logický důkaz (jádro):** kroky 0–9 v Leanu, `no_117_cycle_of_rises`.
* **Předpoklady:** `hX` (Bařina, mimo Lean), jediný předpoklad věty `no_117_cycle_barina_only`. `h2`/`h3` z podmíněné věty jsou splněny lemmaty M a Marshalla. Ta jádro znovu ověřilo v čistém sestavení CI (oddíl 6).
* **Konečné ověření:** 5 řezů, 117× `ceilOK`, pokrytí a záporné kontroly, vše `decide +kernel` bez `native_decide`.
* **Empirie:** audit filtru (oddíl 7.2), časy a paměť sestavení.
* **Otevřené:** 118 až 122 (formální důkazy nových řádků J, H, R; redukce a konec jsou hotové), formální pokrytí filtru.

## 11. Pro středoškoláka

Collatzova hra: liché číslo vynásob třemi, přičti jedna a vyděl dvěma, sudé vyděl dvěma. Nikdo neví, jestli se nějaká jiná posloupnost než 1 → 2 → 1 nemůže zacyklit. Víme ale, že počítače prošly všechna čísla až do 2⁷¹ a všechna skončila v jedničce. Případný jiný cyklus by proto musel obsahovat jen obrovská čísla. Na cyklus se díváme jako na horskou dráhu a počítáme „údolí", místa, kde se po klesání začne stoupat. Dřív projekt počítačem dokázal (v programu Lean, který kontroluje každý logický krok), že cyklus by musel mít aspoň 115 údolí. Teď je dokázáno, že aspoň 118. Nový nápad: pokud by některá údolí byla nízko, cyklus se dá rozříznout na kousky začínající v těchto údolích. Každý kousek umíme omezit, a celé stoupání by pak bylo příliš krátké na to, aby se dráha uzavřela do kruhu. Pokud jsou naopak všechna údolí vysoko, rovnice cyklu vyžaduje tak přesnou shodu mocnin 2 a 3, jaká neexistuje. To se ověří pomocí zlomků blízkých log₂ 3. Většinu výpočtů a celou logiku zkontroloval Lean. Jediný předpoklad, který zůstává, je, že ono počítačové ověření do 2⁷¹ je správné.

## 12. Reprodukce

```bash
cd lean && lake exe cache get                     # bez lake update: manifest zůstane pevný
export LEAN_NAT_MAX_SIZE=2147483648
lake build MCyclesR2 && lake env lean scripts/AuditR2.lean      # ~2,5 min nad cache
lake build MCycles117 && lake env lean scripts/Audit117.lean    # drahé, oddíl 6
python3 -I ../research/round2/K-lean/cuts.py                   # data, záporné kontroly, varianty
../research/round2/K-lean/filter/audit.sh; ../research/round2/K-lean/filter/coverage.sh   # g++, libgmp-dev
```
