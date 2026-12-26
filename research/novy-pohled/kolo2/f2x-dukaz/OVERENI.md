# Oponentura zprávy „f2x-dukaz“ (Směr 3: Collatz nad F₂[x])

Oponent: nezávislá kontrola zprávy `README.md` v této složce. Původní README jsem neměnil.
Nové soubory mají v názvu `overeni`.

## Shrnutí

1. **Výpočty sedí přesně.** Spustil jsem znovu všechny krátké skripty a 12 z 30 běhů
   `prenos.c`. Běhy pro c = 0, 1, 7, 8 pokrývá moje nezávislá kontrola (jen pro minimum
   < 2¹⁸). Běhy pro c = 9 až 12 a 16 jsem neopakoval. Výstupy jsou
   stejné do posledního znaku. Dlouhý `prenos_unik.py` jsem nahradil vlastním přepočtem
   dráhy 65. Navíc jsem napsal nezávislé kontroly jiným algoritmem. I ty souhlasí.
2. **Důkazy jsou správné.** Prošel jsem řádek po řádku Větu 1 (i Lemmata 1–5), lineární
   důkaz, Větu 2, délky cyklů rodiny B, Věty 3 a 4, Lemma 6 a Větu 5. Mezeru jsem nenašel.
3. **Problémy jsou ve výkladu, ne v matematice:**
   - Tvrzení „F₂[x] je 3n−1 bez přenosů“ není kanonické. Stejně dobře je to „3n+1 bez
     přenosů“ (sama zpráva to v oddílu 3c ukazuje).
   - Experiment s useknutým přenosem porovnává +1 a −1 podle libovolně zvoleného rozkladu.
     U 3n−1 existují dva stejně přirozené rozklady. S tím druhým zmizí všech 5 608 úniků
     při c = 2 a zmizí i „jediný přenos v bitu 0“ jako rozdíl mezi znaménky.
   - Několik vět v oddílu 2 je heuristika vydávaná za závěr („nelze opravit“, „filtr přesně
     říká“).
4. **Opravená skóre:** dva nápady z 1 na 0 kvůli výkladu (zaokrouhlení, omezený přenos)
   a jeden z 1 na 0, protože se znamének vůbec netýká (rodina B). Zbylé nechávám.
   Nejvyšší skóre po kontrole: 1.
5. Webovou kontrolu původnosti jsem nedělal. Pravidla ji ukládají jen u skóre ≥ 2, a žádný
   nápad ho nemá ani před kontrolou, ani po ní.

---

## 1. Co jsem spustil a jak to dopadlo [spočítáno]

Vše přes `nice`, přesná celočíselná aritmetika.

| Skript | Co tvrdí README | Výsledek kontroly |
|---|---|---|
| `f2x_overeni.py` | Věta 1 pro všech 2 097 151 polynomů stupně ≤ 20, tabulka kroků | stejná tabulka do posledního čísla (1,7 s) |
| `cela_cisla_kroky.py` | obdoby kroků v Z | vše ok |
| `prenos_lemmata.py` | Lemma 6 pro n < 2¹⁸, c ≤ 8 | vše ok (7 s) |
| `fp_obdoby.py` | rodiny A a B nad F₂, F₃, F₅ | výstup totožný s `fp_obdoby_vystup.txt` |
| `fp_rodinaA_tridy.py` (p = 3, 5, 7, 13) | data rodiny A po třídách | výstup totožný s `fp_rodinaA_tridy_vystup.txt` |
| `fp_podminka.py` | Věty 3 a 4 na 1 338 cyklech | „ok … 1338 cyklech“ |
| `f2x_jine_trojky.py` | tabulka jiných trojek | výstup totožný s `f2x_jine_trojky_vystup.txt` |
| `prenos.c`, 12 běhů (c = 2…6 a c = ∞, obě d) | tabulka cyklů s minimem < 2³² | všech 12 výstupů bajtově totožných s `vystupy_prenos/` |
| `prenos_tabulka.py` | souhrnná tabulka oddílu 3c | totožná s tabulkou v README |
| dráha 65, c = 2, d = −1 | 3 151 bitů po 10 000 krocích, 17 953 po 60 000, lichých 86,6 % | sedí (86,6 % je podíl za 60 000 kroků; za prvních 10 000 je to 87,6 %) |

**Nezávislé kontroly (nové skripty):**

- `f2x_overeni_overeni.py` (výstup `f2x_overeni_overeni_vystup.txt`): počítá přímo
  s polynomy (bezpřenosové násobení a dělení x), ne přes zkratku `f XOR (f>>1)`.
  (A) Věta 1 pro všech 131 071 polynomů stupně ≤ 16, včetně „na hladině e nejvýš e lichých
  kroků za sebou“. (B) Věta 2 pro všechna r s r(0) = 1 a deg r ≤ 5 a všechna f stupně ≤ 12.
  Tabulka cyklů pro r z README sedí. (C) Identity zaokrouhlení platí pro **všechna** celá n,
  i záporná. (D) Bez přenosů dávají rozklady 3n+1 = n + (2n+1) i 3n−1 = (n−1) + 2n stejné
  zobrazení n XOR (n>>1).
- `prenos_overeni.py` (výstup `prenos_overeni_vystup.txt`): ADD_c jiným algoritmem
  (bit po bitu, každý přenos si nese „věk“). Shoda s iterací ze zprávy na 20 000 náhodných
  dvojicích a na všech dvojicích < 256. Všech 104 cyklů z `vystupy_prenos/` přepočítáno.
  Úplné vlastní hledání cyklů s minimem < 2¹⁸ (c = 0…8 a ∞) dává přesně stejné seznamy jako
  program v C.
- `prenos_rozklad_overeni.c`: kopie `prenos.c`, jediná změna je jiný rozklad pro d = −1
  (viz problém P2). Výstupy jsou ve `vystupy_prenos_rozklad_overeni/`. Všech 41 cyklů
  přepočítáno v Pythonu (`python3 prenos_overeni.py alt`).

**Závěr oddílu 1:** číselné údaje ve zprávě jsou správné a jdou zopakovat. Chybu ve skriptech
jsem nenašel. Opravený skript proto není potřeba. Nové skripty jsou jen kontrolní.

---

## 2. Kontrola důkazů

**Věta 1 a Lemmata 1–5 [dokázáno, souhlasím].** Klíčová identita
T(f) + 1 = (x+1)(f+1)/x platí: ((x+1)f + 1 + x)/x = (x+1)(f+1)/x. Z ní plyne délka běhu
m = ord_x(f+1) ≤ deg f. Stupeň neroste, sudý krok ho sníží o 1. Na hladině e je nejvýš
e lichých kroků a jeden sudý. Součet dává mez d(d+3)/2. Drobnost: T^m(f) nemůže být 0,
protože T^m(f) + 1 = (x+1)^m·h ≠ 1. Zpráva to neříká, ale je to zřejmé.

**Lineární důkaz [souhlasím].** L = I + S, nad F₂ je (I+S)^{2^j} = I + S^{2^j} = I.
Pascalova matice mod 2 je dolní trojúhelníková s jedničkami na diagonále. Soustava
„všechny (L^i f)₀ = 1“ má jediné řešení f = 1. Argument dokonce nepotřebuje cyklus:
stačí, že je dráha od začátku čistě lichá.

**Rozklad na kroky K0–K8 [souhlasím s pravdivostí jednotlivých řádků].** Vzorce
T_d(n) + d = 3(n+d)/2, změna velikosti log₂(3/2) + log₂(1 + d/(3n)) a podmínka strany
přímky jsou správně. Výhrady k výkladu jsou v P3.

**Věta 2 [souhlasím].** T(f) + r = (x+1)(f+r)/x. Pro deg f > deg r se stupeň zachová,
běh má délku ord_x(f+r) ≤ deg f a pak přijde sudý krok. Množina {deg ≤ deg r} je
invariantní. Ověřeno i výpočtem (viz výše).

**Rodina B nad F_p [souhlasím].** Lichý krok je lineární, L^{p^j} = I pro p^j > n, takže
délky cyklů jsou mocniny p. Příklad nad F₃ (x²+1 → x²+x+1 → x²+2x+2 → x²+1) jsem přepočítal ručně.

**Věta 3 [souhlasím].** Spočítal jsem znovu: T_d(bf) = b·T_{d/b}(f) a
T_d(f)(ax) = T_{d/a}(f(ax)) pro lichá f. Zobrazení f ↦ b·f(ax) převádí T₁ na T_{b/a}
a třídu l/d násobí (n+1)-ní mocninou a^{n+1}. Podmínka „−1 je (n+1)-ní mocnina
⇔ v₂(n+1) < v₂(p−1)“ je správná (F_p* je cyklická).

**Věta 4 [souhlasím].** Prošel jsem úplný důkaz v poznámce na konci README. Znaménka
i E = (−1)^n k/(l d^n) sedí. Poznámka: oklika přes p^j není potřeba. Protože
k = Σ m_s a p ∤ k, nemohou být všechna m_s dělitelná p, takže j = 0 hned. Pak N = n+1,
a kdyby n+1 ≥ p, byly by všechny mocninné součty π₁ … π_{p−1} nulové a všechna m_s ≡ 0 (mod p),
spor. Výsledek je stejný.

**Lemma 6 (a)–(e) a Věta 5 [souhlasím].** Prošel jsem všech pět částí. (a) invariant
s + k = a + b a dělitelnost k číslem 2^{t+1} jsou správně. (b) pro c ≤ 1 má výsledek bity
jen na pozicích 0…L. (c) oba případy (d = −1 pro každé c, d = +1 pro c ≥ 1) jsem přepočítal
včetně rozboru bitů 0…m. (d) k₊ = k₋ XOR 2. (e) po L+1 kolech je k = 0. Věta 5 z toho plyne.
**Ale:** všechno platí pro rozklad, který si zpráva zvolila. Viz P2.

---

## 3. Nalezené problémy

### P1. „F₂[x] je 3n−1 bez přenosů“ není kanonické [vyvrací výklad, ne identity]

Identity T₋₁(n) = ⌊3^ε n/2⌋ a T₊₁(n) = ⌈3^ε n/2⌉ jsou správné (dokonce pro všechna celá n).
Závěr „přirozený obraz F₂[x] v Z je 3n−1“ ale není podložený:

1. **Sama zpráva to vyvrací v oddílu 3c.** Pro 3n+1 = n + (2n+1) je bezpřenosová část
   také n XOR (n>>1), tedy zobrazení z F₂[x] (Lemma 6d, ověřeno v
   `f2x_overeni_overeni.py`, část D). „Bez přenosů“ tedy dává F₂[x] pro obě znaménka.
   Výsledek závisí jen na tom, zda +1 zapíšeme jako zvláštní sčítanec (n + (n>>1) + 1)
   nebo ho schováme do 2n+1.
2. **Zaokrouhlení nemá jednoznačnou obdobu.** V F₂((1/x)) je „polynomiální část“ F jediný
   polynom P s |F − P| < 1. V reálných číslech mají tuto vlastnost dvě celá čísla, ⌊F⌋ i ⌈F⌉.
   „Useknutí směrem k nule“ potřebuje znaménko, a to F₂((1/x)) nemá. Volba je tedy
   libovolná.
3. Co zbývá: pevný bod 1 nad F₂[x] odpovídá pevnému bodu 1 u 3n−1 (u 3n+1 je 1 → 2 → 1).
   To je triviální cyklus a nic dalšího z toho neplyne.

Zpráva nápad sama označuje jako „přeformulování“. Podle stupnice to znamená **skóre 0**, ne 1.

### P2. Experiment s omezeným přenosem: srovnání +1 a −1 závisí na volbě rozkladu

Zpráva zdůvodňuje své rozklady tím, že „obě dvojice sčítanců vzniknou bez přenosu“.
Ale pro 3n−1 jsou **dva** takové rozklady:

- (n−1) + 2n (zvolila zpráva; n−1 se od n liší jen v bitu 0),
- n + (2n−1) (2n−1 se od 2n liší jen v bitech 0 a 1, protože bit 1 čísla 2n je 1).

Pro 3n+1 je mezi rozklady tvaru (n + malé číslo) + (2n + malé číslo) bezpřenosový jen
jeden, n + (2n+1). (Rozklad (n+1) + 2n potřebuje přenos už při tvorbě n+1, rozklad
(n−1) + (2n+2) při tvorbě 2n+2.) Už to je drobná asymetrie mezi znaménky, ale jen
v zápisu.

Spočítal jsem druhý rozklad pro 3n−1 se stejným programem (`prenos_rozklad_overeni.c`,
cykly s minimem < 2³², únik = nad 2¹²⁰) [spočítáno]:

| c | rozklad ze zprávy (n−1) + 2n | rozklad n + (2n−1) |
|---|---|---|
| 0 | pevný bod 1 (= F₂[x]) | pevný bod **3** (to není F₂[x], je to F₂[x] XOR 1) |
| 1 | pevný bod 1 | pevný bod 1 |
| 2 | 30 falešných cyklů, **5 608 úniků** | 19 falešných cyklů, **0 úniků** |
| 3 | jen {1}, {5,7,10} | totéž |
| 4 | {1}, {5,7,10}, 17-cyklus | totéž |
| 5 | navíc falešný cyklus 961 (délka 11) | totéž |
| 6, 7, 8 | jen pravé cykly | totéž |

Navíc: číslo 65, jehož dráha ve zprávě „diverguje“, leží ve druhém rozkladu na cyklu
délky 42 s maximem 110 616 [spočítáno, přepočítáno i v Pythonu].

Co z toho plyne:

- „5 608 úniků jen pro d = −1“ a „při c = 2 má −1 víc cyklů a únik“ jsou vlastnosti
  zvoleného rozkladu, ne pravidla 3n−1. S druhým rozkladem jsou při c = 2 bez úniků obě
  znaménka (+1 má 15 falešných cyklů, −1 jich má 19).
- „Varianty se liší jediným přenosem v bitu 0“ platí jen pro rozklad ze zprávy. Ve druhém
  rozkladu má i 3n−1 přenos v bitu 0 (bit 0 čísla n AND (2n−1) je 1).
- „Při c = 0 jsou obě varianty F₂[x]“ také platí jen pro zvolený rozklad.
- **Co obstojí:** Lemma 6 a Věta 5 (pro model ze zprávy, dokázané). Hranice c = 2 (i ve
  druhém rozkladu je pro c ≤ 1 jen pevný bod, ale to jsem jen spočítal, nedokázal).
  Pozorování pro c = 4, 5, 6 vyšla v obou rozkladech stejně.
- Poznámka: když se u 3n+1 dovolí rozklad (n+1) + 2n (jeden sčítanec s přenosem), objeví se
  falešný cyklus 7 → 11 → 9 → 14 → 7 už při c = 1 (`prenos_overeni.py`, bod 5). Tvrzení
  „pro c ≤ 1 je vše triviální“ tedy stojí na tom, že oba sčítance vzniknou bez přenosu.

Zpráva sama píše, že rozdíl ± je „nepravidelný“. Kontrola ukazuje víc: tento rozdíl
při konečném c **není vůbec dobře definovaný**, protože závisí na zápisu. Hranice c = 2
je pro obě znaménka stejná. Pro filtr 3n−1 tedy experiment nedává nic. **Skóre 1 → 0.**

Vedlejší postřeh: bity únikové dráhy 65 (model ze zprávy) tvoří pravidelné bloky
„110000“. Divergence je proto nejspíš dokazatelná. Pro 3n+1 to ale nic neznamená.

### P3. Přehnané formulace v oddílu 2 (výklad rozkladu K0–K8)

1. „Důkaz z F₂[x] nelze ‚opravit‘ výměnou jednoho kroku tak, aby viděl znaménko“ a
   „Filtr (a) tedy přesně říká: oprava K3 musí používat přesné velikosti čísel na cyklu,
   tedy znovu rovnici cyklu.“ To není dokázané. Je to rozumná **heuristika**. Měla by mít
   štítek [hypotéza]. Oprava K3 by mohla použít i jinou informaci než rovnici cyklu.
2. „Rozdíl ± se poprvé objeví v K3.“ To je otázka podání. Čistě lichý bod −d (kroky K5
   a K8a, oba 2-adické) leží u 3n−1 mezi kladnými čísly (n = 1) a u 3n+1 mezi zápornými.
   Znaménko vůči kladnosti se tedy ukáže už ve 2-adických krocích, i když jen u triviálního
   cyklu. Zpráva to zmiňuje až v bodě 5.
3. „Jen malá oprava log₂(1 + d/(3n)) řádu 1/n.“ Pro malá n oprava malá není: pro n = 1 je
   log₂(4/3) ≈ +0,415 proti log₂(2/3) ≈ −0,585, pro n = 5 asi +0,093 proti −0,100. Cykly 3n−1 leží právě
   u malých čísel (5, 7, 17). Přes cyklus se tyto členy sčítají a vyrovnávají
   k·log 2 − u·log 3. Slovo „jen“ tedy zlehčuje člen, na kterém stojí všechny známé výsledky
   o cyklech. Zpráva to v bodě 3 sama uznává (podmínka strany přímky).

Matematika rozkladu je správná. Skóre 1 („skutečný, ale známý rozdíl“) odpovídá
a nechávám ho.

### P4. Rodina B nad F_p se znamének netýká

Zobrazení je liché, T(−f) = −T(f), takže varianty ±1 v ní vůbec nejsou (zpráva to sama
říká). Se Z ji nic nespojuje. Výsledek „délky cyklů jsou mocniny p“ plyne přímo
z unipotence L. Podle stupnice je to **skóre 0**, ne 1.

### P5. Drobnosti (bez vlivu na závěry)

- λ(n) = log₂ n se v K1 zaměňuje s „počtem bitů“. Rovnost λ(ab) = λ(a) + λ(b) platí přesně
  jen pro logaritmus. Počet bitů součinu je součet nebo součet minus 1.
- Identity zaokrouhlení platí pro všechna celá n, ne jen pro n ≥ 1.
- Docstring `fp_podminka.py` mluví o „Větě 6“. V README je to Věta 4.
- „Maximum roste zhruba jako 3,5·d“: pro d = 10 je to 2,9·d, pro d = 20 je to 3,55·d.
  Přesnější je „mezi 2,9·d a 3,6·d pro d ≤ 20“.
- Odhad „ze stupně 13 … 13/120“ v oddílu 3a: starty mají stupně 0 až 13, ne jen 13.
  Je to jen heuristika s řádovou přesností.
- Počty cyklů v oddílu 3a (802, 681, …) jsou počty cyklů, **do kterých se dostanou**
  starty stupně < 14. Nejsou to všechny cykly daného zobrazení.
- Úplnost seznamu cyklů v oddílu 3c: kde je 0 úniků, je seznam s minimem < 2³² úplný bez
  ohledu na mez 2¹²⁰. Cyklus s minimem m a maximem nad 2¹²⁰ by se totiž ze startu m počítal
  jako únik. Výhrada „maximum < 2¹²⁰“ se tedy týká jen případu c = 2, d = −1.

---

## 4. Kontrola původnosti

Nedělal jsem ji. Žádný nápad nemá skóre ≥ 2 a pravidla povolují webové hledání jen tam.
Původnost Vět 3 a 4 (F_p[x]) a modelu s omezeným přenosem tedy zůstává **neověřená**.
Zpráva to sama poctivě uvádí („nenašel jsem, nehledal jsem“). Samotná Věta 1 je podle
rešerše známá (Hicks–Mullen–Yucas–Zavislak 2008). Jejich článek jsem nečetl, takže nevím,
zda je důkaz stejný.

---

## 5. Tabulka verdiktů

| Nápad | Kde vstupuje +1 (po kontrole) | Filtr 3n−1 | Verdikt | Skóre (zpráva → oponent) |
|---|---|---|---|---|
| Úplný důkaz nad F₂[x], rozklad K0–K8 | nikde v F₂[x]; v Z v členu log₂(1 + d/(3n)) a v poloze bodu −d | neprojde | potvrzeno (matematika i výpočty); věty o „neopravitelnosti“ jsou jen heuristika | 1 → 1 |
| Zaokrouhlení, „F₂[x] = 3n−1 bez přenosů“ | ve volbě zápisu (+1 jako zvláštní sčítanec) | neprojde | oslabeno: identity platí, výklad není kanonický (n + (2n+1) dává bez přenosů totéž) | 1 → 0 |
| Jiné trojky nad F₂, Věta 2 | nikde (charakteristika 2) | nelze použít | potvrzeno (výpočty i důkaz zopakovány) | 0 → 0 |
| F_p[x], rodina B | nikde (zobrazení je liché) | neprojde | oslabeno: matematika správně, ale se znaménky ani se Z nesouvisí | 1 → 0 |
| F_p[x], rodina A_d, Věty 3 a 4 | třída l/d v F_p*/(F_p*)^{n+1} | částečně, jen algebraicky | potvrzeno (důkazy prošly, data zopakována); původnost neověřena | 1 → 1 |
| Omezený přenos c, Věta 5, hranice c = 2 | v modelu ze zprávy přenos v bitu 0; ve druhém rozkladu 3n−1 tento rozdíl mizí | neprojde: rozdíl ± závisí na zápisu, hranice c = 2 je pro obě znaménka stejná | oslabeno: Lemma 6 a Věta 5 platí, výpočty sedí; úniky a „víc cyklů u −1“ jsou artefakt rozkladu | 1 → 0 |

## 6. Soubory oponentury

| Soubor | Co dělá | Doba |
|---|---|---|
| `OVERENI.md` | tato zpráva | |
| `f2x_overeni_overeni.py` → `f2x_overeni_overeni_vystup.txt` | Věta 1 a 2 přímou polynomiální aritmetikou, identity zaokrouhlení, bezpřenosová část obou rozkladů | 9 s |
| `prenos_overeni.py` → `prenos_overeni_vystup.txt` | jiný algoritmus pro ADD_c, přepočet 104 cyklů, úplnost pro minimum < 2¹⁸, dráha 65, citlivost na rozklad | asi 5 min |
| `prenos_overeni.py alt` | přepočet 41 cyklů druhého rozkladu | < 1 s |
| `prenos_rozklad_overeni.c` → `vystupy_prenos_rozklad_overeni/` | `prenos.c` s rozkladem 3n−1 = n + (2n−1) (`gcc -O2`, `./a.out c -1 32`) | 10 s až 3 min na běh |
