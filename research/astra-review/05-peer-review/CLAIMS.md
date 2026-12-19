# Katalog výroků a verdiktů

Písmeno v ID značí [větev](SOURCES.md), M hlavní větev a E práci této oponentury. VERIFIED zde znamená kontrolovaný důkaz včetně standardních publikovaných vět, případně úplnou konečnou kontrolu v přesně uvedeném oboru. CONDITIONAL ponechává podstatnou hypotézu, například únik, vnější výpočet nebo nepřezkoušenou větu rukopisu. INCOMPLETE označuje neuzavřený krok. EMPIRICAL popisuje pozorování či model. INVALID patří chybnému výroku nebo kroku a UNVERIFIED vstupu bez dostačující kontroly. Historické označení vět písmeny v repozitáři nevyjadřuje tyto kategorie.

Doplňující důkazy jsou v [P](PROOFS.md), [O](CORRECTIONS.md), [K](CYCLES.md), [S](SURVIVAL.md), [Z](SEPARATION.md), [F](PRIMES.md), [experimenty v R](REPRODUCIBILITY.md) a [literatura v L](LITERATURE.md). Všechny počty kroků bez dalšího určení používají zkrácenou mapu $T$. Zásahy na lichých hodinách používají $U$. Zdroj je kladné celé číslo.

## A · Audit a jeho závěry o main

| ID a místo | Verdikt | Přesný rozsah, důvod nebo protipříklad |
|---|---|---|
| A01, §2 | VERIFIED | Neúspěch znamená netriviální cyklus nebo únik do nekonečna. Různé kladné stavy opustí každou konečnou množinu. Univerzální přísný pokles i univerzální setkání s menším zdrojem jsou každý zvlášť ekvivalentní domněnce silnou indukcí. |
| A02, §3 | VERIFIED | Pro kladné $D=2^j-3^q$ a $d=T^j(n)-n\ge0$ je $Dn=R-2^jd$. Proto $3^qd\equiv R\bmod D$, také při $D=1$. Kladnost kandidáta od 3 se testuje před přijetím. Při $d=0$ jde o cyklus. |
| A03, M 5.3 | VERIFIED | Posun startu o $2^j$ posune mezistav v $k$ o $3^a2^{j-k}$. Při stejné přenesené mezi má test stejné znaménko jako rozdíl v počátku. Zkombinování těchto testů nepřidá nezávislou překážku. 842 řádků souhlasí. |
| A04, M 1–2 | VERIFIED | Přímých 593 oken z 550 zdrojů $3\le n\le10^6$, nejdelší první pokles mezi 2 a milionem je 176. Zvlášť 588 oken do délky 80 bez omezení startu díky bezpečnému ořezu a úplnému běhu, R §4. |
| A05, M 3 | VERIFIED | Pro $k$ lichých běhů stačí řez v konci sudého běhu s hodnotou $x_s<(k+1)/\Lambda$. V proměnné $x+1$ je příspěvek každého sudého běhu proti půlení menší než převrácená hodnota konce, dohromady kryjí $\Lambda$. Z obou stran je $q\le(1+\alpha+\cdots+\alpha^{k-1})\log_2(x_s+1)$, protože $x_j\ge x_0$. Polynomická dolní mez na $\Lambda$ dává konečnost při pevném $k$. |
| A06, M 3 | CONDITIONAL | Při nejvýše sedmi bězích je úplný počet 38 za certifikovaného prahu a správného skenu M. Vlastní kontrola potvrdila všech 38 i kritérium konečnosti. Neprovedl jsem druhý úplný sken 2,44 miliardy kroků. |
| A07, M 5.2 | UNVERIFIED | Nezávislou existenci a znění samostatné 5.2 jsem nepotvrdil. |
| A07b, M 4 | INCOMPLETE | Z geometrického růstu v uvolněných nerovnostech nelze rozhodnout možnost lineárního počtu běhů na všech skutečných slovech. Otevřený je silnější závěr s přesnou rekurencí. |
| A08, §4 | CONDITIONAL | Při úniku je spodní podíl lichých aspoň $\log_3 2$, podíl vstupů do běhů délky aspoň dvě nejméně $2\log_3 2-1$. Součet oprav v logaritmu je nanejvýš harmonický, odečteme nejvýše jeden singleton za sudý vstup a jeden okraj. |
| A09, 5.4 a 5.12–14 | VERIFIED | Pro různé vstupy, pevné $S,n$ a $\ln b_S(\mu)\le\sqrt{\ln\mu}$ platí počet $O_{S,n}(N/\ln^2 N)$ a plná váha $O_{S,n}(N/\ln N)$. První mez je dělení (3) v F prahem $z^2/4$ plus malá oblast. Obě krajní váhy dokazuje F i pro rostoucí fondy. |
| A10, §4 | VERIFIED | Při této horní mezi je požadavek kladného horního podílu pro nějaký pevný fond na každé unikající dráze ekvivalentní absenci úniku, sporem a prázdnou kvantifikací. Cyklová otázka zůstává. |
| A11, archiv 5.7–8 | VERIFIED | Na $(110)^m$ je $8^m(x_{3m}+5)=9^m(n+5)$. Pro každý další blok musí růst dělitelnost $n+5$, žádný kladný start nevydrží navždy. Pro pevný start dává C2 na zdvojujících se oknech také superlogaritmický počet odchylek, nebo při dosažení periody 1 střídání. |
| A12, §4 a M 5.15–24 | CONDITIONAL | Na jedné neopakující se dráze $F(2^j)\le7\cdot2^{0.95j}$, součet převrácených hodnot konečný, součin oprav kladný. Pro $d_N$ platí zesílení na $N^{21/20}$ podle P §1. |
| A13, §4 a M 5.18–22 | INCOMPLETE | Z dolní meze přebytku nevzniká potřebná horní mez. Čtvercová kontrola skutečně plyne z $2\sum_{j<i}d_id_j=W^2-\sum d_i^2$ po sečtení přes dvojice. Mnoho malých podílů může mít velký součet. Přechody mezi běhy zůstávají i po případném vyloučení koncentrace. |
| A14, 5.23 | VERIFIED | Maxima měr klesajících uzavřených i otevřených okolí $-1$ na kompaktní množině hromadných měr klesnou na maximum atomu. Vybereme konvergentní podposloupnost maximalizátorů a teprve poté zúžíme pevná okolí. Pro pohyblivou hloubku jen horní mez. |
| A15, 5.25–26 | VERIFIED | Dvě použitelné inverze z každé ternární jednotky s exponenty do 6 dávají $2^m$ cest při nejvýše $5m+1$ časech, determinismus zajišťuje různost zdrojů při stejném čase. Není zajištěna realizace jedním startem pro všechna $m$. Výběr dokončených úseků navíc může vynechat celý poslední dlouhý úsek. |
| A16, 5.27–30 a 5.33–36 | CONDITIONAL | Oddělené větve k neperiodickému cíli dovolují použít F na konečná sjednocení, pak supremum. F vyžaduje tutéž konstantu u všech relevantních cílů. JF pro centrální pásmo je další vstup. Ztráty staré větve a nový příspěvek se musí oddělit. |
| A17, 5.31 | CONDITIONAL | Na unikající dráze při $k\ge j$ je nakonec $x_j<3^k$. Pro kopie v bočních větvích chybí nejmenší zástupce třídy $x_j\bmod3^k$. Do $H=3^{2k/(1-\gamma)}$ to stojí $O((1+k)3^{-k})$. Při počtu stavů $O(X^\gamma)$, $\gamma<1$, je počet jejich rodičů do $X$ nejvýše $O(X^\gamma\log X)$ až na konstantní změnu výšky, takže zbytek je menší po dyadickém součtu. |
| A18, §7 i LAG | INVALID | Součin ořezů, rovnost pro $P_1(4v+1)$ včetně jejího opakování v A, trvalé setrvání pod počátkem po $j^*$ a neomezené použití faktoru 4. Viz konkrétní protipříklady v O. |
| A18b, M 5.38 | INCOMPLETE | Pozdější pokles všech členů neomezené rodiny není doložen. U jednotlivých konečných příkladů jej lze ověřit zvlášť. |
| A18c, M 5.39 C | VERIFIED | Při výškové podmínce (G) a ternární třídě jsou chráněny všechny návraty včetně času nula podle O §3. Minimalita binární ceny platí v této třídě slov, neboť při $a$ jedničkách a $J$ dalších písmenech je konečný násobek nejvýše $(3/2)^a(3/4)^J$, dosažený všemi jedničkami před dvojkami. |
| A19, LAG věty 1–2 | VERIFIED | Po opravě při $m<p$, $r\ge1$ a $D=v_3(y-1)\ge1$ vychází $r-i\ge D+2$. Při $D\ge244$ dokonce $r-i>D+32$. O §2 dokazuje i převod konečných časů na nekonečnou rodinu. |
| A20, §7 | VERIFIED | V 5.36 jde o supremum. Přípustnou novou hranu najdeme modulo 9. V 5.39 je třeba připustit prázdné minimum a ošetřit $c_J=0$. V 5.38 není prokázán pozdější pokles všech členů. |
| A21, 5.39 | VERIFIED | Do $10^8$ rekord 69 u 85 387 433 v přesném pořadí $P$ včetně hloubky 0. Plyne z algoritmu sjednocení drah, nikoli odhadem trendu. |
| A22, 5.40–44 | VERIFIED | Sedm maxim tří stoupání z A včetně $B_3(2141)=2159$. Dvě nezávislé konečné kontroly, přímí svědci a pokrytí v K. |
| A23, 5.43–44 | CONDITIONAL | Alespoň 115 minim za hX. Kontrola původního protokolu a shody zdrojů v K, žádný nový build. |
| A24, 5.45–47 | EMPIRICAL | Zpracování naměřených dat se reprodukuje. Zrychlení celého nového ověřovače změřeno nebylo. |

## B · Pokračování

| ID | Verdikt | Výrok a odůvodnění |
|---|---|---|
| B01, cycles | VERIFIED | Řez ve více minimech, celočíselné zaokrouhlení vzhůru a následná neklesající obálka jsou bezpečné. Determinantový argument platí i při společném děliteli počtů kroků, K §§1–2. |
| B02, C117–119 | CONDITIONAL | Vyloučení až do 117, 118 a 119 platí za hX a uvedených mezí. Plný výpočet G a H prošel, od 119 se užívá jiný koncový odhad. Mez 119 znamená nejméně 120 minim. |
| B03, C135 | CONDITIONAL | Implikace z 29 konkrétních nerovností T, X a Simons–de Weger platí. K potvrzuje aritmetiku jinak. |
| B04, vstupy C135 | UNVERIFIED | Kompletní T jako celek. Nezávisle přepočteno 11 řádků, ostatních 18 takovou kontrolu nemá. Shoda s deklarací nebo svědkem nedává horní mez. |
| B05, D | VERIFIED | Omezený počet mocnin s celkovou délkou bází $o(L)$ bez zásahu pevných bodů vyžaduje $\log_2 x\ge L-o(L)$. Z dokazuje obecnější C2. |
| B06, D důsledky 1–2 | VERIFIED | Pro pevné $r$ je $B_r(N)=N+o(N)$ včetně horní meze celé délky do posledního stoupání. Na pevné neopakující se dráze nelze krátce periodicky pokrýt $[j,Cj)$ pro $C>\log_2 3$ omezeným počtem kusů, P §3. |
| B07, D důsledek 3 | VERIFIED | Pro paradoxická okna $j\to\infty$ je počet lichých běhů dělený $\ln j$ neomezeně rostoucí ve smyslu limity k nekonečnu. Řez v minimu a skutečné dva úseky po stranách švu, P §3. |
| B08, M | VERIFIED | Při nejvýše pevném počtu neshod exponentů a výšce první dráhy $o(j)$ bitů bez synchronního setkání do času $j$ je logaritmus mezery alespoň $A_j-o(j)$ v základu dvě. Z zahrnuje i poslední změnu. |
| B09, M hmota | CONDITIONAL | U pevného unikajícího zdroje s danou výškou je součet $1/z$ do $2^{Cj}$ nejvýše $2^{-A_j+o(j)}$. Polynomicky mnoho slov a harmonický součet v jediné třídě pro každé slovo. |
| B10, V | CONDITIONAL | $f(X)\ll X^{H_2(\log_3 2)}/\sqrt{\ln(2X)}$ na jedné neopakující se dráze a označená verze pro $x+1=2^Dv$. Fixní společný posun je prostý, P §1. |
| B11, W | VERIFIED | O §2 potvrzuje $r-i\ge D+2+{\bf1}_{D\ge2}$, oba malé případy ostré v dané definici a při $D\ge234$ navíc $r-i>D+30$. |
| B12, zesílení | INVALID | Univerzální $B_4(N)\le N+10$ vyvrací 20 s maximem 32. Přesná konečná mez bez chyby v M selhala 1 619krát v testovaném výběru. Růst přídavku pro všechna $D$ z těchto testů neplyne. |

## C · Alternativy

| ID | Verdikt | Výrok a odůvodnění |
|---|---|---|
| C01, C1 §§1–2 | VERIFIED | Obecná geometrická mez pro cenu uzavřeného zarovnání bez shodných indexů na primitivním cyklu. Variace logaritmu a dělitelnost rozdílu, P §4. |
| C02, C1 §3 a půlobrat | CONDITIONAL | Za uvedených publikovaných výpočtů alespoň 45 obecných chyb, 46 u každé nenulové binární rotace, 86 u půlobratu. Pro délky od $2^{42}$ a $2^{100}$ stačí diofantický vstup a jsou vyšší čísla v P. |
| C02b, obecné mezery | INVALID | Rozšíření sudosti na libovolné zarovnání vyvrací 379 260 malých racionálních příkladů s lichou cenou. Jde o kontrolu možného zesílení, které C nepoužívá. |
| C03, C1 §5 | VERIFIED | Při pevném řádu $r$ dolní mez $r(\log_\alpha n-\log_\alpha\log_2 n)-O_r(1)$. Při $r\to\infty$ roste poměr k $\ln n$ nade všechny meze. Důkaz používá jen pevně mnoho řezů před limitou. |
| C04, C1 §6 | VERIFIED | Přenos na součet absolutních změn exponentů, včetně půlobratu a řádu, s týmiž vstupy. Délka čekání je přesně zpoplatněná mezera, P §4. |
| C05, nevážený přenos | INCOMPLETE | Není znám růst samotného počtu změn pro všechny cykly. E3 vyžaduje k závěru o růstu subexponenciální maximum. |
| C06, C2 (3) | VERIFIED | Při vstupní výšce $O(L)$ bitů, pevně mnoha kusech period $o(L)$ a bez zásahu kotvy je $\log_2(\lvert Z\rvert/3^{v_3(Z)})\ge L-o(L)$. Důkaz Z. Ostrost na samých jedničkách, výjimka 1 s periodou 10. |
| C06b, rostoucí počet dílů | INCOMPLETE | Závěr nebyl odvozen pro počet dílů rostoucí třeba jako $\log\log L$. Měnila by se dimenze v použité větě. |
| C07, C2 (5) | VERIFIED | Při $N/B_0\to\infty$ a dovolených oknech roste počet rozdílů rychleji než $\log_2(N/B_0)$ pro $B_0=1+h+\log_2(x+1)$. Zdvojování intervalů, P §3. |
| C08, C3 (6)–(8) | CONDITIONAL | Při úniku je spodní limita lichého podílu podle výšky nejméně $\log_3 2$. Oprava od jedničky v $3x+1$ je integrovatelná, zdrojový člen se neztratí, P §2. |
| C09, C3 klasifikace | CONDITIONAL | Při úniku a existenci limity podílu platí tři uvedené režimy i obrácené implikace pro růst. V P je dokázána reprezentace, vyloučení střídání profilů a případ $p=1$. |
| C10, C3 doplnění | INCOMPLETE | Existence parity podle výšky v limitě, divergence Dirichletovy řady na hranici a vyloučení kladného indexu nemají důkaz. C je nepoužívá jako hotové. |
| C11, C4 (10) | VERIFIED | Pro každé $V\sim\log_2 x$ a $1<C<\alpha$ je dolní limita exponentu počtu zpoždění nad $C\log_2 x$ aspoň $H_2(C/\alpha)$. Minimum a násobnost v P §5. |
| C12, C4 (11) | VERIFIED | Při chybě $o(\log\log x)$ je normalizovaný limsup nejméně $\alpha$, při omezené chybě se ztrácí jen konstanta. Mocniny 9 a vynucený druhý běh, P §5. |

## D · Literatura

| ID | Verdikt | Výrok a odůvodnění |
|---|---|---|
| D01, APPLICATION | CONDITIONAL | Vyloučení 117 z existujících tabulek, X a Gelfond100 obstálo. Monotonie v přesunu délek je doložena jen tam, kde ji potřebujeme. K dává jinou cestu. |
| D02, SURVIVAL | VERIFIED | Pro pevné $J$ kladná dolní hustota, pro $J=\lceil(L+2)/256\rceil$ řádově zdola $2^{253L/256}$ v intervalu $(2^L,2^{L+2})$ bez menšího vstupu z $P$ při jakékoli hloubce. P §6 a S. |
| D03, DICTIONARY | CONDITIONAL | S A1 dostaneme $\gg\ln j\ln\ln j$ lichých běhů v obecném paradoxickém okně i analogii pro vadné trojice pevného startu. Vnitřní minimum a dvě aplikace, P §3. |
| D04, ORBIT A | CONDITIONAL | Totéž zlepšení 5.24 jako A, B, při úniku. Počítají se dokonce všechny stavy pod prahem. |
| D05, B1 | CONDITIONAL | S (V) a předpoklady 5.27–28 má profil druhý moment v Cesàrově průměru $\lambda^2 b_C^2$. Nejprve pevný posun, pak stejnoměrná aproximace, P §7. |
| D06, B2 | CONDITIONAL | Společná maska do $K+s$ dává $E_{K,s}/K\to A$ stejnoměrně pro $0\le s\le RK$, $R$ pevné. Konečné hlavy, levý ocas a Cauchyho–Schwarzova nerovnost v P §7. |
| D07, B2 tok a B3 | CONDITIONAL | Tok ke dvěma různým rodičům v průměru s majorantou 5.29 a $J_{K,\lfloor Ku\rfloor}/K\to Au$ stejnoměrně. Rovnoměrný zákon jen pro $A>0$ a vážené dvojice. |
| D08, vnější články | UNVERIFIED | Plná správnost A1, F, JF, stacionárních limit a všech vyšších veřejných tabulek nebyla samostatně certifikována. Zkontrolované aplikace a přesné vstupy jsou v L. |

## E · Nové výstupy této oponentury

| ID | Verdikt | Přesná změna |
|---|---|---|
| E1 | VERIFIED | [S](SURVIVAL.md) nahrazuje 256 číslem 60 při změně dolního počtu a dává jednotnou mez v celém pásmu $J$. |
| E2 | CONDITIONAL | [K](CYCLES.md) za X a po přesných kontrolách vylučuje až 122 minim, postačí 22 řádků. Větší kola i únik zůstávají. |
| E3a | VERIFIED | [Z](SEPARATION.md) dokazuje lemma o nenulových prefixech a separaci bez kontroly výšek mezi změnami. Pro mezeru bez trojek a neprázdnou množinu změn navíc $\log_2(z+1)=O(A_j)$. |
| E3b | VERIFIED | Při nejvýše $h$ změnách exponentů, $h$ pevné, je pro primitivní cykly délky $n\to\infty$ nutné $n\le(3h/2)\log_2 M+o(n)$ pro maximum $M$. Opakujeme pevně mnohokrát a až po limitě zvyšujeme počet opakování. |
| E4 | VERIFIED | [Z](SEPARATION.md) dává nekonečnou rodinu s jednou změnou, $A_j=2j$ a rozdílem po odstranění trojek přesně 10. Silnější verze bez omezení na druhý zdroj je tedy INVALID. |
| E5 | VERIFIED | [F](PRIMES.md) dokazuje oboustrannou váženou mez stejnoměrně přes pomalu rostoucí společné fondy, s výslovným použitím Yuovy konstanty. |
| Úplné řešení | INCOMPLETE | Žádný důkaz nezaručuje pokles pro každý start, nevylučuje neomezené počty minim ani nevede k rozporu na jedné unikající dráze. Žádný skutečný protipříklad nebyl nalezen. |
