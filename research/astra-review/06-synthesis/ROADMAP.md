# Výzkumné plány a pořadí dalších chatů

[Rozhodnutí](DECISION.md) · [30 směrů](DIRECTIONS.md) · [Vlastní věty](NEW-RESULTS.md) · [Prameny](SOURCES.md)

Navrhuji teď čtyři samostatné chaty. V každém je první kontrolní bod ještě před nákladnou částí. Ostatní spouštět pouze po popsaném výsledku. Všech osm zadání lze vložit beze změny do prázdného chatu. Odkazy v nich používají konkrétní commity, včetně [důkazů X](https://github.com/Polik9000/Collatz-conjecture/tree/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis).

| Kdy | Zadání | První rozhodnutí |
|---|---|---|
| Nyní | [Q · Nezávislá oponentura matematických příloh syntézy](prompts/00-review.md) | Oponentura před jakýmkoli tvrzením o novosti. Nejdřív R a M. |
| Nyní | [H · Výšky a rostoucí přesnost](prompts/01-heights.md) | Rostoucí přesnost má testovat reprezentanty jedné dráhy. |
| Nyní | [V · Které analytické předpoklady jsou opravdu nutné](prompts/03-inputs.md) | Stačí dva skalární řezy M4 a jaké jsou jejich závislosti? |
| Nyní | [K · Formální důkaz pro 117 minim](prompts/05-lean.md) | Máme formální vstupy G a levné lemma o obloucích? |
| Po kontrole | [R · Rotace a částečně periodická slova](prompts/02-rotations.md) | Po Q pro R1–R2. Priorita pro samostatnou práci při příznivém srovnání. |
| Po kontrole | [M · Váha dvojic s typickým počtem změn](prompts/04-meetings.md) | Po Q a místním V. Globální část čeká na lokalizaci a kladnost. |
| Po kontrole | [P · Vážené meze pro rostoucí fond prvočísel](prompts/06-primes.md) | Po Q pro E5 a P1. Nezávislé na ostatních programech. |
| Po kontrole | [S · Pozdní zásahy z neomezené hloubky](prompts/07-survival.md) | Po Q pro E1 a S1. Ověřit překryv s 28 v3 před další optimalizací. |

Q, H, V a K mohou běžet paralelně. H má zpočátku testovat kapacitu tříd nezávisle na H3. Pokud jsou limity výrazně napjaté, začal bych Q a H. V dalším kole nejvýše dva programy podle výsledků, přednostně R a M. Nezíská-li M ověřené předpoklady, nastoupí samostatný matematický text P nebo S. Programy bez formálního výsledku se nesčítají jako hlasy pro domněnku.

## Společné konvence

$T$ půlí sudá čísla a na lichých dává $(3x+1)/2$. Mapa $U$ vynechává všechna mezilehlá sudá čísla. Čísla v závorce patří původním 30 směrům E. Každý milník má skončit zápisem buď prokázaného lemmatu, nebo konkrétního selhání. Negativní závěr o jedné relaxaci se nepřenáší na celý problém.

## H · Výšky a rostoucí přesnost (19–22)

[Samostatné zadání](prompts/01-heights.md)

**Otázka.** Existuje při úniku $n$ a $\limsup F(t)/t=\infty$ omezení oscilací $p(t)$ či kladného indexu, které odporuje alespoň celé části režimů C3? Druhý cíl je horní hustota návštěv $x_i\equiv-1\bmod2^{d_N}$ menší než $(2\log_3 2-1)/16$ pro hloubku přesně z 5.22.

**Definice a předpoklady.** Pro jednu pevnou neopakující se dráhu počítáme za všechny časy $F(t)=\#\{i:x_i\le e^t\}$ a podíl lichých $p(t)$. Při $c=\log_3 2,\ \beta=H_2(c)$ je $p_-\ge c$. H1 dává pro $p_->c$ při neomezeném $F/t$ exponenciální dolní růst s každým exponentem $s$ s $P(s)=(1-2^{-s})/(1-3^{-s})<p_-$. H2 realizuje homogenní bilance pro každý $0<s\le\beta$ současně na všech pevných modulech. H3 omezuje rychlost přiblížení k $P(\beta)$. Existence limity ani mocninná mez z 28 v3 se nepředpokládají.

**První výzkumný úkol.** Odvoď pro výškový pás $(X,2X]$ kapacitní omezení pro libovolnou množinu tříd modulo $2^h3^k$ s $h,k$ úměrnými $\ln X$. Každá třída má nejvýše $1+X/(2^h3^k)$ celých zástupců. Urči přesně, jakou kvantitativní chybu přenosu by porušil konkrétní model H2. Rozliš zamítnutí tohoto modelu a všech možných limit.

### Milníky H

1. Zopakovat H1 a H3 pro jednostranné obálky se všemi koncovými členy. Přezkoušet možnou koncentraci při $p_-=c$.
2. Odvodit z dynamiky odhad souhrnné chyby při rostoucí přesnosti nebo zkonstruovat řídký konzistentní model přežívající daný test.
3. Převést jen prokázaný odhad na časy do $N$ a označené vysoké vstupy 5.22. I po omezení koncentrace vyhodnotit přechody mezi běhy zvlášť.

**Úspěch.** Vyloučení neprázdného dosud dovoleného pásma pro všechny takové dráhy, skutečná nová mez oscilace nebo důkaz nedostatečnosti i konkrétního rostoucího testu.

**Ukončení nebo změna.** Pokud je zapotřebí záměna limit pro pevný a rostoucí modul bez rychlosti, výsledek jen podmínit a přejít k odhadu chyby. Po konstrukci slučitelného modelu stejné bilance neopakovat.

**Ověření.** Na useknutých cestách včetně prázdného pásma ponechat chybějící koncový obraz. Porovnat přesný přenos na smíšených modulech s chybně nepřeváženými bity. Zvlášť zkontrolovat extrémy c a 1.

**Náročnost a závislosti.** Vysoká matematická, malá až střední výpočetní. Samostatný první běh, závěr H1–H3 podléhá kontrole Q. Nepotřebuje V ani K.

## R · Rotace a částečně periodická slova (07, 08, 12)

[Samostatné zadání](prompts/02-rotations.md)

**Otázka.** Musí počet odlišných exponentů při přesném půlobratu primitivního kladného cyklu s $u$ lichými vstupy jít do nekonečna? Co lze efektivně dokázat pro rostoucí řád binární rotace?

**Definice a předpoklady.** Srovnávej $a_i=v_2(3X_i+1)$ na hodinách $U$ s $a_{i+h}$. Cena $d_N(h)$ počítá neshody, veličina $\sum|a_i-a_{i+h}|$ váží jejich velikost. C1 kontroluje druhou. R1 pro pevně mnoho periodických a volných kusů dává $L-D\le\log_2(x+1)+(\log_2 3)q+o(L)$, kde $D,q$ jsou délka a počet jedniček volných kusů. R2 pro $B=1+h+\log_2(X_0+1)$ dává $d_N(h)/\log_2(N/B)\to\infty$ při $N/B\to\infty$. R4 připouští řídkou výjimku. Půlobrat do R2 nespadá. E3 vyžaduje pevnou dimenzi a nenulové prefixy.

**První výzkumný úkol.** Pro $u=2v$ a posun $v$ vyjádři obě poloviny jako soustavy afinních úseků shody mezi neshodami. Použij $X_{2v}=X_0$ a změnu znaménka rozdílu po $v$ krocích. Zjisti, zda s pevně mnoha neshodami může jediná změna řádu $u$ splnit obě soustavy současně.

### Milníky R

1. Znovu ověřit R1 a R2 při neomezených jednotlivých exponentech. Srovnat přesné kvantifikátory s předchůdcem stgoa a slovníky 15 v2.
2. Vyřešit nejprve případ dvou výjimečných párů v polovině, potom pevného počtu. Paralelně rozlišit efektivní cenu při rostoucím řádu binární rotace.
3. Až s novým uniformním lemmatem testovat počet dílů do $\log\log L$ a periody do $\sqrt L$. Pro spojení s neexistencí cyklů by navíc musel nějaký levný posun být vynucen.

**Úspěch.** Vyloučený nový rozsah dlouhých posunů, účinná mez pro cenu nebo samostatně přezkoumaná superlogaritmická věta s vyjasněným přínosem. Uvést, co výsledek říká pro všechny posuny.

**Ukončení nebo změna.** Pokud výsledek jen opakuje váženou cenu či předpokládá subexponenciální maximum, přejít ke klasifikaci možných velkých písmen. Racionální protipříklad k relaxaci nepoužívat jako kladný celočíselný cyklus.

**Ověření.** Enumerovat krátká primitivní slova, zlomkem obnovit periodický bod, zkontrolovat oba směry posunu, hranici minimu, trojúhelník a případy zakázané diagonály. Oddělit integrální a racionální případy.

**Náročnost a závislosti.** Vysoká důkazní, malá výpočetní. Navazuje na kladný posudek R1 od Q. Nevyžaduje výpočetní hranici hX pro asymptotiku.

## V · Které analytické předpoklady jsou opravdu nutné (23)

[Samostatné zadání](prompts/03-inputs.md)

**Otázka.** Lze pro každý pevný neperiodický lichý cíl $z$ doložit omezenost $h_t(z)$ a $\limsup(B(N)-H(N))/N\le0$ bez individuální věty o hodinách? Které další věty jsou nutné pro kladnou hmotnost divergentní komponenty a prostorovou lokalizaci?

**Definice a předpoklady.** Při prvním zásahu v čase $t$ polož $W_t(q)=\prod_{i<t}3U^i q/(3U^i q+1)$, $\sigma(q)=W_t(q)/q$. Potom $h_t(z)=\sum_{U^t q=z}\sigma(q)$, $H(N)=\sum_{t\le N}h_t(z)$, $B(N)=\sigma\{\ln q\le N\ln(4/3)\}$. M4 omezuje rychlé příchody, chybí opačný směr. Vážená hustota lichých návštěvníků $D_z$ má normalizaci $2/\ln X$. Obě očekávané směrnice jsou $D_z\ln(4/3)/2$. F je jednotná dolní mez v kořeni, JF se vztahuje i na konkrétní celkový exponent. (V) je Cesàrova konvergence absolutní odchylky. Tyto vstupy nepřijímat předem.

**První výzkumný úkol.** Při pevném z, nejprve 5, rekonstruuj z primárního zdroje každou rovnost pro B a H. Sestav seznam použitých vět s předpoklady. Zjisti, zda některá z nich sama vyžaduje závěr, který se snažíme vypustit.

### Milníky V

1. Přepočítat normování úplných zbytků, jednotek, lichých i všech zdrojů a návratový faktor v cyklu.
2. Prověřit omezení vrstvy, absolutní dolní mez, nekonečné větvení, odříznutí malých předků a globální masku. Oddělit vstupy potřebné pouze pro kladnost.
3. Vyčlenit minimální balík pro M2, jiný pro M3. Pokud jsou dostupné příslušné formální věty, ověřit typy, sestavení a vazbu na použité definice.

**Úspěch.** Uzavřený řetězec s přesnými větami a normalizacemi, prokázané oslabení vstupů nebo konkrétní neopravená mezera s dopadem na závěr.

**Ukončení nebo změna.** Při nedostupném či neúplném důkazu zaznamenat přesnou podmíněnou větu a pokračovat na nezávislých krocích. Shoda názvů není doklad identity měr.

**Ověření.** Na 5, 13, 53 a periodickém 1 srovnat konečné hladiny, úplnou ternární rekurzi a hodiny. Vyzkoušet syntetickou posloupnost se správným prvním a chybným druhým momentem.

**Náročnost a závislosti.** Vysoká náročnost čtení, střední výpočetní, velká při formálním sestavení. Lze zahájit zároveň s Q. Výsledek řídí globální část M.

## M · Váha dvojic s typickým počtem změn (24, 27)

[Samostatné zadání](prompts/04-meetings.md)

**Otázka.** Může u téže vážené míry $\nu_K$ nastat $o(K)$ na pásu $K/3<\tau\le2K/3$, $|D_\tau/\tau-2/3|<0.01$, kde M3 za svých předpokladů předpovídá $AK/3+o(K)$?

**Definice a předpoklady.** Uspořádané dvojice $q,r$ mají váhu $W_K(q)W_K(r)/(qr)$, $W_K$ je součin $3x/(3x+1)$ přes liché odchody. Společný cíl $y=U^Kq=U^Kr<3^K$ se nesmí vrátit do $K$ kroků. Čas $\tau$ je první synchronní rovnost včetně nuly, $D_t$ počet odlišných exponentů, $L_t$ součet absolutních rozdílů před $t$. M1 odstraňuje řídké neshody. Za (T) z M4, omezeností vrstev a prostorovou lokalizací dává M2 typické podíly $2/3,4/3$. M3 potřebuje též D–B3, včetně (V). Pro spor je nutné $A=\ln^2(4/3)\sum b_C^2/4>0$ při úniku.

**První výzkumný úkol.** Přepiš přesně zmíněný řez podle prvního cíle $z$ a dvojice různých rodičů. Izoluj člen závislý na společném pokračování délky $K-\tau$. Ověř, zda navržené omezení není po fixaci $z$ stejné pro všechny příchozí páry a automaticky splněné při úniku.

### Milníky M

1. Přezkoumat výjimky M4 a přenos z jednotlivců na páry. Protokol V má oddělit ověřené a stále podmíněné vstupy.
2. Odvodit horní mez na typické třídě se stejnou maskou. Srovnat s kladným příspěvkem dvou pevných rodičů, bez přenosu E3 přes první rovnost.
3. Pokud se podmínka redukuje na vlastnost samotné odchozí dráhy, dokázat přesnou větu o této redukci. Jako samostatný cíl zvážit profil na více souřadnicích.

**Úspěch.** Opravdu protichůdné odhady pro tutéž veličinu za prověřených vstupů, nebo věta vymezující celou třídu neúčinných ořezů. Samostatnou hodnotu má publikovatelný přenos M2–M4.

**Ukončení nebo změna.** Nepokračovat s malým počtem změn, samotným odhadem O(K) či globální horní mezí bez společného konce. Při nulovém A nepoužívat pravděpodobnostní normalizaci.

**Ověření.** Na cíli 5 s rodiči 13 a 53 a na cyklickém cíli 1 ověřit první rovnost odečtením kumulativních vah. Uvést, kdy konečný ořez vynechá část nekonečných vláken. Kontrolovat diagonálu i přechod k limitě.

**Náročnost a závislosti.** Velmi vysoká důkazní, střední výpočetní. Spustit po Q a místním auditu V. Globální interpretace čeká na celý V.

## K · Formální důkaz pro 117 minim (01–03, 05)

[Samostatné zadání](prompts/05-lean.md)

**Otázka.** Lze s existujícími důkazy G a Gelfond100 odvodit v Leanu vyloučení nejvýše 117 minim se stejnou jedinou věcnou hypotézou jako u 114?

**Definice a předpoklady.** hX je $\forall n\in\mathbb N,\ 0<n\le2^{71}\Rightarrow n$ dosáhne 1. Minimum je lichý stav se sudým cyklickým předchůdcem. Věta má připouštět i násobné periody. Pro $K$ lichých kroků a délku $p$ je $0<p\ln2-K\ln3<\sum_i1/n_i$. Vícenásobný řez z B a E omezuje pořadí minim. K1 má počáteční výšky 74, 75, 112 a poslední dělení v $10^{30}$. Mřížka G má 21 vstupů. Zkontroluj, zda je lze přímo získat s přesně použitou konvencí z deklarací M.

**První výzkumný úkol.** Při správném manifestu zjisti typy zákonů pro 114 včetně všech G. Zapiš a ověř v malém souboru abstraktní lemma o nejdelším oblouku a ostatních obloucích pro t označených pozic. Nespouštěj drahou sestavu, dokud není ověřeno napojení a dostupný rozpočet.

### Milníky K

1. Dokázat výškovou rekurzi, determinant bez předpokladu nesoudělnosti, šesticí intervalů pokrýt všechna K. Porovnat K1 s původní rekurzí.
2. Zapojit skutečná lemmata mřížky, uzavřít velký rozsah a vypsat typ i axiomy. Teprve poté test úplného čistého sestavení včetně historické věty 114.
3. Po 117 porovnat cenu nového H s trojicí J pro 118. Odděleně auditovat filtr 325 a 845, před 119 vyžadovat formální důkaz potřebné koncové meze.

**Úspěch.** Věta typu no_117_cycle_barina_only s jediným hX, bez dalších neprokázaných vstupů, přijatá jádrem, reprodukovatelná na čistém manifestu. Dílčí dokončená lemmata vykázat samostatně.

**Ukončení nebo změna.** Před nákladným během zastavit při chybějících certifikátech, nekompatibilním rozhraní nebo nedostupném výpočetním rozpočtu. Neoznačovat podmíněné pomocné lemma za konečný výsledek.

**Ověření.** Kontrolovat případy t=1, rovnost na prahu, shodná minima, násobnou periodu, sníženou mez, odstraněné či duplicitní záznamy. Vykázat #print axioms, absenci sorry, obsah pomocných předpokladů a celkový čas jádra.

**Náročnost a závislosti.** Velká technická a potenciálně velmi velká výpočetní. Historická 5.44 uvádí 27,3 h běhu Leanu a špičku 12 GB pro starší sestavu. To není odhad 117. Levný první krok nezávisí na jiných programech.

## P · Vážené meze pro rostoucí fond prvočísel (15)

[Samostatné zadání](prompts/06-primes.md)

**Otázka.** Je nutný logaritmický faktor v $\sum_{u\ge\sqrt w}\ln w\ll_n (s+1)\ln(s+2)N$ z P1? Lze řídit současné návraty různých valuací bez třídění do všech velikostních skupin?

**Definice a předpoklady.** U různých stavů do $N$ účtuj plnou délku $k=v_2(\mu+1)\ge2$ maximálního lichého běhu začínajícího před N. $\nu$ je první následující lichý vstup po sudé mezeře, i za horizontem. Pro jednu společnou množinu $S$ o $s$ lichých prvočíslech polož $u=\prod_{p\in S}p^{v_p(w)}$, $b=w/u$, $r(w)=\ln b/\sqrt{\ln w}$, $r(1)=0$. E5 a P1 omezují váhu s $\min(r(\mu),r(\nu))\le t$. P1 předpokládá $\ln p\le(\ln N)^C$ a $s\le c_0\sqrt{\ln N/\ln\ln N}$. Samotný součet výšek v první části na těchto podmínkách nezávisí.

**První výzkumný úkol.** Pro jednu barvu $p$ modeluj návratové časy a $l_i=v_p(w_i)\ln p$. Platí $\min(l_i,l_j)<(j-i)\ln3$ v časech $T$ a $\ln w_j\le\ln w_i+(j-i)\ln2$. Zkus vynutit ztrátu $\ln s$ v této relaxaci dyadickou hierarchií, při respektování omezení součtu přes různé barvy.

### Milníky P

1. Oddělit postačitelnost návratových mezer od přesné aritmetiky afinního zbytku.
2. Pro skutečné dráhy použít společnou dělitelnost zbytku několika prvočísly. V každém případě účtovat stejnou plnou váhu na obou koncích.
3. Odděleně zkontrolovat konstantu Yuovy věty, pohyblivou bázi a hraniční velikost fondu. Posoudit možnost kratšího samostatného textu.

**Úspěch.** Silnější uniformní horní mez, ostrá překážka přesně formulované relaxace nebo nová dynamická dolní mez na stejnou váhu v nekruhové třídě.

**Ukončení nebo změna.** Nepředpokládat kladné zachycení pevnou množinou. Pokud relaxace ztrátu vynucuje, stejný součet nepřeskupovat bez nové dělitelnosti. Nezaměnit lokálně volené fondy za jeden společný.

**Ověření.** Exaktní porovnání mocnin v malých dráhách, prázdná množina, w=1, předposlední a poslední vlna, dlouhé mezery, přechod mezi výškovými pásmy, násobnost posledního cíle.

**Náročnost a závislosti.** Střední až vysoká matematická, malá výpočetní. Po kontrole Q nezávislé na ostatních. K článku potřebuje bibliografické porovnání.

## S · Pozdní zásahy z neomezené hloubky (29)

[Samostatné zadání](prompts/07-survival.md)

**Otázka.** Lze bez dodatečného rukopisného vstupu posunout počet chráněných odchodů $J$ nad $(1-H_2(\log_3 2))L/3$ o pevný kladný násobek $L$?

**Definice a předpoklady.** Nechť $P$ jsou lichá čísla s $a(x)\in\{2,3\}$. Od $U(p)$ počítej odchody s $a\ge2$ včetně výsledku J-tého. Do okna nesmí přijít žádné menší $m\in P$ ani v čase nula. Pro $X=2^L$, $r=J+1$, $j=L-3r$ dává E1 ochranu do $\lceil(L+2)/60\rceil$ a S1 alespoň $2^j/384$ startů při $j\ge\beta L-\tfrac32\log_2 L+C$, $\beta=H_2(\log_3 2)$. Cíle jsou $z=9^r v-5$ pro $v=(y+5)/8^r$. S2 předpokládá (R), které odlišuj od (R) ve výškové analýze.

**První výzkumný úkol.** Odděl zdroje, které zůstávají nad vlastním minimem do $K=L-10$, od těch, které navíc skutečně mohou zasáhnout třídu $-5\bmod3^{2r}$. Odvoď nezávisle mezeru mezi $K$ a $L+\lfloor\delta L\rfloor$ ze S2. Poté prověř primární odhad (R17) přesně v potřebném pásmu.

### Milníky S

1. Bez použití původního programu potvrdit společnou ternární přesnost v E1 a chyby zaokrouhlení v S1.
2. Omezit pozdní cíle přes disjunktní cesty a rozestupy. Zkusit dokázat potřebnou speciální formu (R) nebo použít jen omezený soubor cílů.
3. Připravit samostatný text s E1 a S1. Podmíněnou S2 oddělit, dokud není její externí vstup zkontrolován.

**Úspěch.** Nezávisle zajištěná věta pro neomezenou příchozí hloubku s novou rezervou nebo prověřený samostatný článek vymezující překážku rychlé indukce.

**Ukončení nebo změna.** Jakmile nedoložený krok vyžaduje nekonečnou konvergenci všech pomocných stavů, vrátit se k počítání. Nikdy z prodlužování oken pro různé starty neusuzovat na jeden trvale přežívající start.

**Ověření.** Přímá enumerace prvních překročení, váhy tříd modulo 3, záporný cyklus, okraj posledního odchodu, nulový čas, první průchod, opakování i poslední část každé konečné cesty.

**Náročnost a závislosti.** Vysoká důkazní, malá až střední výpočetní. Po posudku Q, nezávisle na V. S H sdílí počítání slov s bariérou.
