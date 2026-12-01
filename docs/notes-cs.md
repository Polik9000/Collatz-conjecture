# Stručné shrnutí česky

## Cíl

Cílem projektu je přispět k důkazu nebo vyvrácení Collatzovy domněnky. Zatím nemáme důkaz ani protipříklad. Proto oddělujeme známé matematické výsledky, vlastní výpočty a neprokázané hypotézy.

## Co už víme

Původní nápady s binárními zakončeními, exponenty dělení dvěma, afinními vzorci a 2-adickým modelem jsou známou součástí teorie Collatzovy posloupnosti. Nejde o nové objevy projektu.

## Hlavní směr: paradoxní úseky

Používáme zkrácenou Collatzovu mapu:

    T(n) = (3n + 1)/2, pokud je n liché;
           n/2,       pokud je n sudé.

Po j krocích platí přesný vztah:

    T^j(n) = (3^q / 2^j) * n + E_j(n), kde E_j(n) >= 0,

kde q je počet lichých vstupů během prvních j kroků.

Úsek nazýváme paradoxní, když současně:

    3^q / 2^j < 1
    T^j(n) >= n.

Koeficient tedy naznačuje pokles, ale samotná hodnota ještě neklesla pod začátek. Rozhodující je kladný zbytek E_j(n).

Olivier Rozier a Claude Terracol v recenzovaném článku z roku 2026 dokázali, že pokud existuje pouze konečně mnoho takových paradoxních úseků se začátkem větším než 2, pak platí Collatzova domněnka. To je přímá cesta k našemu cíli.

Jejich článek uvádí:
- přesně 593 paradoxních úseků se začátkem nejvýše 4 614;
- tyto úseky začínají v 550 různých číslech;
- v rozsahu od 4 615 do 2,8 × 10^19 nebyly nalezeny další úseky podle výpočtů popsaných v článku;
- domněnka, že nad 4 614 už žádné další nejsou, zůstává nedokázaná.

## Naše nezávislá reprodukce

Napsali jsme vlastní enumerátor s celočíselnou aritmetikou. Pro počáteční čísla 3 až 5 000 reprodukuje všech 593 úseků a všech sedm dvojic (j,q), které uvádí článek. Přímý sken až do 1 000 000 nenalezl další.

To je kontrola reprodukovatelnosti, nikoli nový důkaz a ani rozšíření publikovaného ověřeného rozsahu.

Spuštění:

    python -m pip install -e .
    python -m collatz_research.paradoxical --max-n 5000 --out-dir results/generated/paradoxical

## Vedlejší směr: Terrasova koeficientní domněnka

Ta se ptá, zda první pokles koeficientu pod 1 vždy nastane přesně ve chvíli, kdy posloupnost poprvé klesne pod počáteční číslo. Je to související, ale odlišná otázka.

Preprint Eliase De Jesúse z listopadu 2026 tvrdí, že případný protipříklad této dílčí domněnky by vyžadoval nejméně 82 souvislých běhů lichých vstupů. Jde o preprint, nikoli recenzovaný článek nebo formální Lean důkaz. Samo o sobě to Collatzovu domněnku neřeší.

## Další práce

Nejbližším cílem je nezávisle reprodukovat jednotlivá tvrzení a výpočty v oddílech 2–5 článku Roziera a Terracola:
1. přesné meze pro zbytek E_j(n);
2. uspořádání paritních vektorů;
3. nutné podmínky paradoxního úseku;
4. rozsah a předpoklady velkých výpočtů;
5. matematické překážky, které zbývají pro důkaz, že paradoxních úseků je konečně mnoho.

Konečný počet testovaných čísel nikdy sám o sobě nedokazuje, že žádný větší protipříklad neexistuje.
