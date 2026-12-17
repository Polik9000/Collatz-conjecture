# Kolik běhů potřebuje obecné paradoxické okno?

Ukážu, že při přijetí jedné věty z preprintu lze v asymptotické dolní mezi [fáze 3](../../../docs/phase3-report.md) získat navíc faktor $\log\log j$. Týká se to **všech** paradoxických oken, včetně oken s dřívějším poklesem. Druhá aplikace přímo srovnává [archivní fázi 5.8](https://github.com/Polik9000/Collatz-conjecture/blob/806e30c632e6283e87bf56cddca094ec0d7278b2/docs/phase5.8-report.md) se starším výsledkem. Žádné z obou tvrzení zde neoznačuji za ověřenou prioritu.

## 1. Externí vstup a jeho rozsah

Použiji přesně [V10, verze 2, věta 9, (A1)](https://rstation.ai/problems/collatz/papers/15/v2). Je to rukopis z 27. října 2026. Důkaz této věty jsem neověřil v plném rozsahu. Pro obě aplikace stačí speciální případy pro kladná lichá celá čísla a jednoprvkovou množinu slov.

Zápis $U(x)=(3x+1)/2^{e(x)}$ používá skutečné exponenty $e(x)=v_2(3x+1)$. V posloupnosti exponentů může libovolně dlouhý souvislý úsek jedniček stát nulu. Za jeden díl se počítá buď samostatný exponent alespoň dvě, nebo libovolný souvislý úsek nekonečně opakovaného slova ze slovníku $W$, při libovolné počáteční fázi. Každé slovo ve slovníku musí obsahovat exponent alespoň dvě. Označme $B$ součet všech exponentů ve slovníku.

Při rozkladu $t$ po sobě jdoucích exponentů od lichého $b$ s nejvýše $k$ placenými díly platí podle (A1)

$$
t+1\le L(k)(\log b+B+1),\qquad
L(k)=\exp\left(C_*\frac{k+1}{\log(k+2)}\right).
$$

Zde $C_*>0$ je absolutní efektivní konstanta. Funkce $L$ roste, protože $\log(k+2)>(k+1)/(k+2)$. Žádný z odchodů nesmí začínat v 1 ani na kladném racionálním cyklu reprezentovaném slovníkem. Koncový bod tam smí ležet. Výška racionálního čísla $b/1$ je $b$.

## 2. Dva odhady na jednom okně

**Podmíněná věta.** Nechť $n\ge3$, $x_i=T^i(n)$, $x_j\ge n$, $q$ je počet lichých vstupů do času $j$ bez konce a $\Lambda=j\log2-q\log3>0$. Nechť $k$ je počet maximálních souvislých úseků lichých vstupů. Za (A1) a [Rozier–Terracol, propozice 6.3](https://arxiv.org/pdf/2502.00948) existují absolutní konstanty $c_0>0$ a $j_0$, pro něž

$$
k\ge c_0\log j\log\log j\qquad(j\ge j_0).
$$

**Důkaz.** Okno nemůže navštívit 1 ani 2, protože pak by $x_j\le2$. Každý lichý krok násobí hodnotu faktorem menším než 2, sudý faktorem $1/2$. Proto $q>j/2$. Součin skutečných poměrů dává

$$
0<\Lambda\le\sum_{i<j,\ x_i\ \text{liché}}\log(1+1/(3x_i))\le q/(3y),
$$

kde $y$ je nejmenší lichý vstup. Pro $j\ge2$ dává uvedená propozice $\Lambda\ge j^{-13.3}$, tedy $y\le j^{14.3}/3$. Zatím není známo, jak velký je původní zdroj.

Zvolme $W=\{(2)\}$. Jeho jediným cyklem je 1. Vezměme skutečný exponent u každého lichého vstupu, včetně posledního, i kdyby část jeho následných půlení ležela za koncem okna. Uvnitř lichého běhu jsou kromě jeho posledního místa všechny exponenty jedna. Celé slovo i jeho libovolný závěrečný úsek tedy stojí nejvýše $k$ dílů. Případné kroky po posledním lichém vstupu nepřidají další lichý odchod.

Od jednoho výskytu $y$ do konce je $t\le L(k)(\log y+3)$ lichých vstupů. Pro návrat k původnímu času stačí hrubá horní mez růstu po lichém kroku. Platí

$$
\log n\le\log x_j\le\log y+t\log2\ll L(k)\log(2j).
$$

V druhém použití (A1) začneme v prvním lichém vstupu $b\le n$ po případných počátečních půleních. Dostáváme

$$
j/2<q\le L(k)(\log b+3)\ll L(k)^2\log(2j).
$$

Po zlogaritmování tedy $(k+1)/\log(k+2)\gg\log j$. Nejprve odtud plyne $k\gg\log j$, pak $\log(k+2)\gg\log\log j$. Dosazení zpět dokončuje důkaz.

**Co se přidalo.** [P9, rovnice (25)](https://rstation.ai/problems/collatz/papers/143/v1) používá stejný slovník pro první překročení koeficientu s počátečním minimem. U obecného okna to nelze předpokládat. První použití (A1) v malém vnitřním stavu poskytne chybějící kontrolu $\log n$. Tato část vychází z [oboustranného odhadu fáze 3](../../../docs/run-growth-bounds.md). Nová asymptotika neposkytuje rozumný číselný práh pro konečný soupis 38 případů a stále je slučitelná s $k=o(j)$.

## 3. Přímé srovnání s počtem odchylek v 5.8

**Podmíněný důsledek.** Pro každý pevný kladný celočíselný zdroj je počet $E_J$ bloků jiných než 110 mezi prvními $J$ disjunktními trojicemi vstupních parit alespoň řádu $\log J\log\log J$ pro dost velké $J$.

Pokud orbita dosáhne 1, je od té doby parita střídavá a výsledek je okamžitý. Jinak použijme $W=\{(1,2)\}$. Pevný bod mapy $U_2\circ U_1$ se skutečnými předepsanými exponenty je $-5$ a druhá fáze je $-7$, takže kladný zakázaný cyklus odtud nevznikne.

Každý úsek $m$ sousedních správných trojic přispívá posloupností $(1,2)^{m-1},1,e$, kde $e\ge2$ je skutečný poslední exponent. Může zahrnovat i další půlení. Potřebujeme nejvýše dva placené díly na úsek. Ostatní trojice mají nejvýše tři liché odchody každá. Po odstranění případných úvodních sudých vstupů je tak počet lichých odchodů $t\ge2(J-E_J)$ a cena nejvýše $2(E_J+1)+3E_J$. Poslední exponent opět dokončíme podle skutečné orbity.

Je-li $E_J\ge J/2$, máme hotovo. Jinak $t\ge J$ a (A1) od pevného počátečního lichého čísla dává výsledek stejnou inverzí jako v §2. Stačila by i samotná celočíselná věta 1, rovnice (2) v témže rukopisu. Slabší limitní závěr 5.8 tedy má silnější starší protějšek **za předpokladu správnosti V10**. Vlastní důkaz projektu může mít cenu jako jiná cesta přes kvalitativní větu o podprostorech. Podmínka 5.9 o dvou kofaktorech v tomto srovnání nezmizela.

## 4. Jak snížit závislost na rukopisu

Začal bych celočíselnou větou 1 z V10. V její rovnici (1) lze pro velká $j$ vzít $m=\lfloor\log\log j/(2C_W)\rfloor$ se zvětšeným kladným $C_W$. Při $k\le\epsilon\log j\log\log j$ pak člen $e^{C_Wm}$ stojí nejvýše $\sqrt{\log j}$ a $(k/m+1)\log 2$ nejvýše $(3C_W\epsilon\log 2)\log j+O(1)$. Po volbě dost malého $\epsilon$ stojí celá pravá strana méně než $(\log j)/3$. Dvakrát použité (1) by dalo $q\ll j^{2/3}\log(2j)$, což odporuje $q>j/2$. Pro nulovou cenu stačí v odhadu použít horní mez jedna.

Tím je matematický požadavek zúžen na oba pevné slovníky bez proměnného jmenovatele. Nejcitlivější je přechod od výjimečných podprostorů k počtu využitelných intervalů výšek po primitivním zkrácení. [Evertse–Ferretti, důsledek 1.3](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf) sám neudává polohu posledního intervalu. Bez prověření této části zůstává výsledek podmíněný.
