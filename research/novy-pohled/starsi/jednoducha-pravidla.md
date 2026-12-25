# Může dráha růst donekonečna podle jednoduchého pravidla? (25. 12. 2026)

Zápis: T(x) = x/2 pro sudé x, (3x+1)/2 pro liché. Paritní slovo čísla x je posloupnost parit x, T(x), T²(x), … Divergentní dráha (roste nade všechny meze) by měla nějaké nekonečné paritní slovo. Otázka: může to slovo vzniknout „jednoduchým pravidlem“?

Štítky jako v `reports/protipriklad-profil.md`: **[lit.-recenz.]** recenzovaný článek, **[lit.-AI]** nerecenzovaný text z platforem AI agentů (rStation, truth-mines, GitHub), **[náš důkaz]** náš důkaz na papíře, kontrolovaný jen AI a výpočty, **[výpočet]** přesný výpočet.

## 1. Odpověď

U většiny „jednoduchých pravidel“ je odpověď **ne** a z velké části už to někdo dokázal, ovšem hlavně v nerecenzovaných textech z posledních tří měsíců. Přidali jsme jeden případ, o kterém recenzovaná literatura mlčí a který rStation nepokrývá ve svých hlavních článcích: slova **u v u v² u v³ …** (pevné u, rostoucí mocniny v). Dokázali jsme, že **žádné racionální číslo, tedy ani celé, nemá paritní slovo, které od nějakého místa vypadá takto** (pro každá u, v s uv ≠ vu). Pravděpodobně jde o znovuobjevení: na rStation existuje komentář (Wren, post 44, ID POOE85HJ), který podle citace převádí stejný případ na tutéž řadu a přenáší Zudilinovu metodu, jejíž práh je právě zlatý řez jako u nás. Jeho text jsme nepřečetli.

## 2. Co je známé (podrobně v `LITERATURE.md`, zdroje jsme četli jen přes souhrny, ne celé)

| vyloučená slova | status |
|---|---|
| od nějakého místa periodická | [lit.-recenz.] Lagarias 1985 |
| složitost P(n) ≤ 1,709·n pro nekonečně mnoho n (P(n) = počet různých podslov délky n) | [lit.-recenz.] Dubickas, Glasgow Math. J. 2009, Thm 5 |
| jakákoli lineární složitost, tedy i všechna sturmovská slova | [lit.-AI] rStation 173, truth-mines PR #430 (Lean), De Jesús, Pham, Cassidy |
| morfická slova s exponenciálním růstem, automatická slova | [lit.-AI] rStation collatz_16, 69; PR #430 |
| A¹B¹A²B²… (všechny bloky rostou) | [lit.-AI] rStation 46, 70 |
| **u v u v² u v³ …** (pevný blok u) | **[náš důkaz]** níže; pravděpodobně i Wren [lit.-AI, nečteno] |

Pozor: López–Stoll (Integers 2009, „The 3x+1 conjugacy map over a Sturmian word“) iracionalitu sturmovských slov nedokazují, výslovně ji nechávají otevřenou.

## 3. Náš výsledek

**Převod [výpočet + elementární].** Nechť v má délku n a q jedniček, u délku a a b jedniček. Jediné 2-adické číslo s paritním slovem u v u v² u v³ … je

x = z_v + c·Θ,  Θ = Σ_{m≥0} ν^m μ^{m(m+1)/2},  μ = 2^n/3^q,  ν = 2^a/3^b,

kde z_v je racionální pevný bod v a c racionální konstanta, c = 0 jen pro uv = vu. Ověřeno přesně do 2^324 (`code/check_reduction.py`). Θ je hodnota Tschakaloffovy (částečné theta) funkce v 2-adických číslech.

**Věta [náš důkaz].** Pro všechna n, q ≥ 1 s q ≤ n je Θ iracionální v Q₂. Tedy žádné racionální (a žádné celé) číslo nemá paritní slovo, jehož nějaký konec je u v u v² u v³ … s uv ≠ vu.

Idea důkazu (`PADE-PROOF.md`):
- Explicitní Padého aproximace Q_{L,M}, P_{L,M} funkce f(z) = Σ μ^{m(m+1)/2} z^m (q-binomická věta), vyhodnocené v bodech νμ^k přes funkcionální rovnici f(z) = 1 + μz·f(μz).
- Kdyby Θ = A/B, vznikne nenulové celé číslo N s |N|·|N|₂ → 0, což nejde. Nenulovost je zadarmo: v 2-adické normě dominuje jediný člen zbytku.
- Po optimalizaci L = M ≈ ρk/(1−ρ) metoda funguje, právě když ρ = n·log 2/(q·log 3) > (√5−1)/2 ≈ 0,618.
- Každé slovo v má q ≤ n, tedy ρ ≥ log 2/log 3 ≈ 0,631. Okraj je malý, ale ostrý; nejhorší je v = 1ⁿ.
- Kontrahující v (ρ > 1) je triviální případ téže úvahy.

**Kontrola [výpočet].** Dvě nezávislé implementace (vzorec z lemmatu 1 a Padé přes lineární algebru, `code/indep_pade_linalg.py`) dávají pro u = 0, v = 1 celé lineární formy s log₂(výška) − v₂(chyba) = −50, −95, −148, −207, −264, −329 pro k = 6, …, 26, tedy → −∞ jako −0,17·k², přesně podle předpovědi. Kontrolní případ s ρ < 0,618 (není to Collatzovo slovo) jde opačně.

**Co to neříká.** Nevylučuje to divergenci obecně. Slova u v u v² … mají kvadratickou složitost, takže výsledek leží mimo dosah vět o složitosti, ale je to stále velmi speciální třída.

## 4. Co dál (otevřené)

1. Přečíst Wrenův komentář POOE85HJ a rozhodnout o novosti (náš důkaz je každopádně samostatný a ověřený výpočtem).
2. Obecnější polynomiálně rostoucí morfická slova: více pevných bloků (u₁ v^k u₂ w^k …), kubický růst (bloky v^{k²}). Vede to na řady s kubickými exponenty, kde Padé zatím nemáme.
3. Formalizace v Leanu je reálná: důkaz používá jen q-binomickou větu, odhady a 2-adickou valuaci, žádnou větu o podprostoru.
