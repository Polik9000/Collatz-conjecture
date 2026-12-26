# Předávací prompt: nový pohled na Collatze

Vlož celé do Claude Code na druhém účtu. Ten účet potřebuje přístup na GitHubu k repu Polik9000/Collatz-conjecture.

---

Navazuješ na výzkum Collatzovy domněnky v repu https://github.com/Polik9000/Collatz-conjecture. Píšu ti já, Tobias (gymnazista). Piš mi česky, jednoduše, celými větami.

## Můj cíl
Vylučování dalších a dalších vzorů cyklů (m ≥ 119, strukturovaná slova…) už mi nepřijde smysluplné. Chci opravdu nový pohled. Tři směry:
1. Literatura o Collatzovi, i nepřímo související, i články z jiných oborů, jejichž metody by šly nasadit.
2. Vlastní nápady z geometrie, stereometrie a jiných věd, vymyšlené nezávisle na literatuře a teprve pak s ní porovnané.
3. Vyřešit podobný lehčí problém a zjistit, který krok důkazu se u 3n+1 rozbije a proč.
Nadějné nápady rovnou zkoušej výpočtem, ne jen vypisuj. Hodnoť upřímně: co má šanci a co je jen přeformulování.

## Klíčový test každého nápadu
T_d(n) = n/2 pro sudé, (3n+d)/2 pro liché. 3n−1 (= 3n+1 na záporných číslech) má kromě 1 cykly přes 5 (5,7,10) a 17 (11 členů). 3n+5 má cykly přes 1,5,19,23,187,347. Nápad, který nerozliší +1 od −1 (tj. nevyužije kladnost / znaménko), nemůže Collatze dokázat.

## Co už je hotové (čti nejdřív)
Větev `claude/project-thread-ilafz5`, složka `research/novy-pohled/`:
- `literatura.md`: mapa 9 rodin přístupů (komplexní dynamika, buněčné automaty a dlaždice, přepisovací systémy, funkcionální rovnice, logika, Tao/míra, Krasikov–Lagarias, 2-adická konjugace, ML, F2[x] obdoba). Filtrem 3n−1 projdou z konstrukce jen přepisovací systémy (Yolcu–Aaronson–Heule). Krasikov–Lagarias používá konstanty, ale ne znaménko. F2[x] obdoba (Hicks–Mullen–Yucas–Zavislak) je dokázaná, protože tam nejsou přenosy a stupeň se sčítá přesně; v charakteristice 2 je −1 = +1, takže filtr selže u kořene.
- `prepis/`: vlastní reimplementace Yolcu–Aaronson–Heule (z3 + CaDiCaL přes pysat, přirozené a arktické matice, odebírání pravidel, nezávislý ověřovač). Výsledky: systém simuluje Collatze správně pro n < 10^4. Tabulka 1 (bez jednoho pravidla): 10 z 11 dokázáno, odebrání `/2→/ft` nedokázáno (článek to zvládl, náš prover je slabší). Zbytkové třídy mod 4: 1,2,3 ano, 0 ne; mod 8: třída 6 ano, 2,3,4 ne. Pro 3n−1 má 5 z 11 podsystémů explicitní nekonečný přepis (cyklus 5→7→10); pro 3n+1 jsou všech 5 dokázané. Mod 8 třída 6: pro 3n+1 dokázáno, pro 3n−1 nenalezeno za 19 min (jen náznak). Opravená chyba: první afinní arktické kódování bylo nekorektní („dokázalo“ i otevřené třídy), log je označen jako neplatný. Skripty mají natvrdo cestu /home/claude/prepis. Hodnocení 1/3.
- `geometrie/`: 4 geometrické pohledy, žádný nerozliší ±1 tak, aby vyloučil cykly. (A) celá funkce f(z): multiplikátor celočíselného cyklu je přesně 3^u/2^k; každý kladný cyklus 3n+1 musí přitahovat, každý 3n−1 odpuzovat (skutečný rozdíl!), ale nic to nevylučuje (velký cyklus by měl multiplikátor těsně u 1). (B) base-6 buněčný automat + LP hledání potenciálu: nerozliší. (C) 2-adický obraz: totožný až na x↦−x. (D) mřížkové body (k,u) u přímky: cykly 3n+1 pod, 3n−1 nad přímkou; vede jen ke známým mezím. Závěr: vše se zredukuje na to, jak blízko je 2^k k 3^u.
- `starsi/`: starší rešerše metod (new-method-survey-claude.md, -chatgpt.md), profil protipříkladu (protipriklad-profil.md: co víme o hypotetickém cyklu/divergenci a proč „falešné objekty“ splní všechny naše podmínky), jednoducha-pravidla.md (divergence).

Další kontext v repu: `research/loop/SUMMARY.md` na větvi `research/loop` (výsledky výzkumné smyčky T0001–T0052, no-go věty), `docs/phase*.md` na main. PR #64 (opravy nesrovnalostí) a PR #65 (důkaz: žádné racionální číslo nemá paritní slovo u v u v² u v³ …, Padé + q-binomická věta, jen na papíře, větev research/divergence-simple-rules) jsou otevřené. Ověř stav čisté CI kontroly Lean důkazu m ≤ 118 (každý cyklus má aspoň 119 údolí).

## Doporučené další kroky (návrh, rozhodni sám)
1. Nitka „znaménko“: proč musí kladný cyklus 3n+1 přitahovat a 3n−1 odpuzovat (geometrie A). Dá se z toho vytěžit víc, např. v kombinaci s kritickými body f, které musí do přitahujícího cyklu „spadnout“ (Fatouova věta)? Kladný cyklus 3n+1 by musel mít ve své přitažlivé pánvi kritický bod; to je globální podmínka, ne lokální. Zjisti, jestli to něco dává, nebo to selže (multiplikátor → 1).
2. Přepisovací systémy: silnější prover (zkus získat AProVE/matchbox), dotáhnout `/2→/ft` a mod 8 třídy; systematicky srovnat 3n+1 a 3n−1 podsystém po podsystému.
3. F2[x] laboratoř: formalizovat důkaz HMYZ, pak postupně přidávat přenosy (omezená hloubka c) a najít práh, kdy se u −1 objeví cykly a u +1 ne.
4. Krasikov–Lagarias exponent 0,84 přes lineární programy (oficiálně otevřené číslo, ale Collatze samo nedokáže).

## Pravidla
- Agenti (subagenti) jsou vždy povolení, čas je neomezený.
- Nic neposílej mimo repo (žádné e-maily, příspěvky, preprinty).
- Commituj často na vlastní větev, otevři draft PR. Merge dělám já.
- U každého tvrzení uveď, jak je ověřené: Lean / výpočet / jen papír / heuristika / literatura (recenzovaná, nebo ne).
