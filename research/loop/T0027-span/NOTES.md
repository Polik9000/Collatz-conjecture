# T0027 — rozpětí cyklu a celočíselnost (pracovní poznámky)

## 1. Numerika rozpětí (ana27.py, span27.c)
- span27.c najde kladné cykly U_d pro liché d ∈ [1, D], 3 ∤ d, ze všech lichých startů ≤ Y.
  - Brentova detekce, strop 2^61 nebo 5·10^6 kroků. Starty, které na strop narazí, se počítají a hlásí (stderr).
  - Běhy: D = 10001, Y = 10^5 (cycA, 7 min) a D = 1001, Y = 2·10^6 (cycB).
  - Ani jeden start nenarazil na strop.
- ana27.py (cycA + cycB + T0020 cyc5001): 39 509 různých kladných cyklů. Z nich 8 631 má x_min > d, zbytek se jen počítá.
- Výsledek pro c ≤ 32 (u ≤ 126): max log x_max / log x_min = 2,22, max span/L = 1,18.
  - Rozpětí s c neroste exponenciálně, roste nanejvýš mírně.
  - Data pokrývají jen malé cykly; jako důkaz je nelze brát.

## 2. Normalizace (proč 3x+d rodina z T0025 není no-go pro x_max ≤ x_min^{poly(c)})
- Racionální cyklus x_i = N_i/D cyklu U_1 je celočíselný cyklus N_i zobrazení U_D (D = 2^n − 3^u).
- Pro tuto rodinu je x_min = N_0 > D a log N_max / log N_min ≈ 1 + H/n ≤ 1,2. Tvrzení „x_max ≤ x_min^{poly(c)}“ tedy splňuje triviálně.
- Exponenciální rozpětí má jen v normalizaci x/d. Škálově invariantní polynomiální mez je pro 3x+d nepravdivá, ale to je jen T0025 v jiném jazyce.

## 3. Které podmínky celočíselnosti virtuální cykly T0025 splňují (virt27.py, pair27.py)
- Jmenovatel q = D/gcd(S, D) je nesoudělný s 6 (c = 9..14). Proto jsou všechna x_i 2-adická i 3-adická celá čísla.
  - Všechny kongruence (2^{r+1} | x+1, posloupnost exponentů, x_{j+1} ≡ 2^{−a} mod 3, ...) platí.
- Nejmenší prvočinitel q: 47 (c = 9), 661 (c = 10), 7 (c = 11), > 10^6 (c = 12, 13, 14).
- Rozestupy hodnot jsou ≥ 3,6, takže se chovají jako různá lichá čísla.
- **Poruší párovou podmínku (P):**
  - porušení až o 632 / 1314 / 1972 bitů (c = 9 / 10 / 11), nejhorší dvojice je v sestupu 2^{D−t}, tedy partner ρ = 1;
  - v přední části (stejné mezery „2“) porušení o 44 / 68 / 107 bitů;
  - kontrola na celočíselných cyklech cyc101: 0 porušení, nejhorší rezerva −0,006 (podmínka je těsná).

## 4. Lemma P (DOKÁZÁNO, pro každé d)
x, y lichá (nebo 2-adická celá s lichým jmenovatelem). Jejich slova pro U_d mají společný prefix a_1..a_ℓ se součtem m a pak se liší (a ≠ a'). Potom v₂(x − y) = m + min(a, a').

*Důkaz.* Na shodném písmenu je (3x+d)/2^a − (3y+d)/2^a = 3(x−y)/2^a, takže v₂ klesne přesně o a. V místě neshody je v₂(3x_ℓ+d) = a ≠ a' = v₂(3y_ℓ+d), tedy v₂(3(x_ℓ − y_ℓ)) = min(a, a'). ∎

**Důsledek:** pro celá x ≠ y platí 2^{m+min(a,a')} ≤ |x − y|. Totéž pro partnera y = p/q, periodický bod U_1 nebo U_d: |xq − p| ≥ 2^{m+min(a,a')}.
- Partner −1 dává podmínku L2 Věty L.
- Partneři ρ_v dávají Větu A (T0015).
- Partner x_{k+h} dává posunovou větu T0029.

**Test 3x+d:** d se v důkazu ani jednou nepoužije. Lemma tedy nerozliší 3x+1 od 3x+d a racionální cyklus U_1 ⇔ celočíselný cyklus U_D.

## 5. Virtuální cykly, které splňují i všechny podmínky stupně 1 (build27.py, strong27.py)
**Konstrukce:**
- přední část 1^{r_1} g_1 … 1^{r_c} s navzájem různými mezerami g_j nad {2, 3};
- sestup X 2^{l_1} s_1 2^{l_2} s_2 …, kde l_i ≤ (z_i − marg)/2 (místo pro partnera ρ = 1) a s_i jsou navzájem různé oddělovače nad {2, 3, 4} začínající i končící písmenem ≥ 3;
- X ∈ {5..9} a délka horního běhu ladí δ.

**Kontrola (přesně, na čitatelích nad D):**
- minimum v x_0, silná L2, δ > 0;
- (P) přes společné prefixy (rychlé, numpy);
- (A) partneři: všechna primitivní v délky ≤ 3 nad {1..4} se všemi rotacemi, plus cykly −5/−7 a −17;
- nakonec **silná přesná kontrola (strong27.py):** pro VŠECHNY dvojice i < j a všechny partnery platí 2^{v₂(z)} 3^{v₃(z)} ≤ |z| pro z = x_i − x_j a z = x_i − ρ (v čitatelích nad D).
  - To jsou všechny 2- a 3-adické velikostní podmínky stupně 1. Celé číslo z ≠ 0 je dělitelné 2^{v₂}3^{v₃}, takže |z| ≥ 2^{v₂}3^{v₃}.

**Sanity (sanA27.py):** podmínka (A) na všech kladných cyklech U_d, d ≤ 1001 (cyc1001), s partnery d·ρ_v: 5 227 188 dvojic, 0 porušení, nejhorší rezerva přesně 0 (rovnost nastává, mez je tedy optimální).

Výsledky: build27.out, verify27.out (viz results).

**Výsledky (rodina „rozdíly“, build27_a/b/c.out, nezávisle verify27.out):**

| c | u | u/B | nejmenší prvočinitel q |
|---|---|---|---|
| 5 | 94 | 0,336 | 7 |
| 6 | 147 | 0,322 | 5 |
| 7 | 253 | 0,279 | 53 |
| 8 | 453 | 0,393 | 47 |
| 9 | 865 | 0,429 | 5 |
| 10 | 1171 | 0,375 | 181 |
| 11 | 918 | 0,157 | 7 |
| 12 | 3472 | 0,451 | 439 |

- c = 4 nenalezeno.
- c = 13: build27 našel u = 5520, u/B = 0,424 a silná kontrola prošla (0 porušení párů i partnerů, build27_b_snapshot.out, 09:53 UTC). Slovo ještě není zapsané a verify27 na něm neběželo. c = 14: první kandidáti silnou kontrolou neprošli, běh pokračuje (build27_c_snapshot.out).
- Rozdíly i partneři mají 0 porušení. Součty (x_i + x_j) porušují 1–7 dvojic, přebytek 0,2–4 bity (sumloc27.out).

## 6. Součty (sums27.sh, sums27b.sh, words27s/, verify27s.out)
Se zapnutými součty (T27_SUMS=1) a náhodným pořadím prvních 10 mezer a oddělovačů (T27_SEED = 1..16) najde hledání cykly splňující rozdíly, součty i partnery:

| c | u | u/B | semínko |
|---|---|---|---|
| 7 | 253 | 0,295 | 4 |
| 8 | 253 | 0,174 | 4 |
| 9 | 253 | 0,110 | 4 |
| 10 | 918 | 0,248 | 8 |
| 11 | 918 | 0,158 | 14 |
| 12 | 2248 | 0,249 | 14 |

- verify27s.out: 0 porušení všech tří druhů.
- c = 6 se semínky 1–8 nenašel.

## 7. Závěr
Párové (stupeň 1) 2- a 3-adické podmínky celočíselnosti nestačí k omezení rozpětí ani u/B. Celočíselnost musí vstoupit přes prvočísla p ≥ 5, p | 2^n − 3^u, tedy globálně (D | S).
