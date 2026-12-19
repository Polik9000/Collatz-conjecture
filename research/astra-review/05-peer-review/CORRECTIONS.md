# Chyby, opravy a hraniční případy

Zkratky M, A–D označují [přesné verze](SOURCES.md). Historické texty zůstávají beze změny. Kategorie INVALID hodnotí konkrétní uvedený krok. U každé opravy uvádím, co po ní zůstane.

## 1. Dvě různé chyby v M 5.38

**§3, součin ořezů, INVALID.** A §7 správně našel $p=13$, $U(p)=5$, $a(p)=3$, $a(5)=4$, $F(p)=1$, $a(1)=2$. Odstraníme faktor $1/4$, krajní mocniny dávají $1/2$. Pro $a_i=a(F^i(p))$, $g_i$ počet následných sudých kroků v bloku $T$ platí

$$
\prod_{i<j}4^{-h_i}=2^{\sum_{i<j}(a_{i+1}-g_i-1)}.
$$

Pro test poklesu stačí vydělit $3F^j(p)+1=2^{a_j}\rho_j$ hodnotou $3p+1=2^{a_0}\rho_0$. Výsledná nerovnost $\rho_j<2^{a_0-a_j}\rho_0$ je **VERIFIED**. Teleskopovat lze poměry celých sousedních identit.

**§4 a A, LAG.md, důkaz 1 bod 2, INVALID.** A opakuje chybu z M. B ji opravuje správně. Pro $P_b(v)=(2^bv-1)/3$ platí

$$P_1(4v+1)=4P_1(v)+5/3.$$

U $v=1$ vyjde $3$ místo tištěného $7/3$. Potřebná dolní nerovnost získá rezervu $2/3$. Následuje úplná kontrola, protože samotná oprava konstanty by neprověřila poslední necelé kroky.

## 2. Společný důkaz opravených mezí A a B

Na kladných lichých číslech nechť $a(x)=v_2(3x+1)$, $U(x)=(3x+1)/2^{a(x)}$, $P=\{x:a(x)\in\{2,3\}\}$. Pro liché $y>1$, $D=v_3(y-1)\ge1$, $p=(4y-1)/3$ a $0\le i\le v_2(y+1)-1$ položme $x_i(t)=(3/2)^i(t+1)-1$. Je-li $m\in P$, $m<p$, $U^r(m)=x_i(y)$ a $r\ge1$, potom

$$r-i\ge D+2+{\bf1}_{D\ge2}.\tag{W}$$

Čtěme inverze $P_{b_j}$ od cíle, poslední exponent je 2 nebo 3. Zrušíme počáteční jedničky proti $i$ tak dlouho, jak to jde. Poslední písmeno zůstane. Při zbylém $i>0$ je první písmeno alespoň 3, protože $x_i(y)\equiv2\bmod3$. Na $t=1,y$ po $j$ inverzích dostáváme $v_j(t)\ge4x_{i-j}(t)+1$ pro $1\le j\le\min(i,r)$. Indukci zahajuje $P_3=4P_1+1$ a pokračuje podle opravy výše. Stačí monotonie na kladných vstupech. Tedy $r>i$.

Od $j=i$ do $\min(i+D,r)$ jsou $v_j(1)$ kladná lichá celá čísla. Rozdíl od skutečné hodnoty je
$2^{\sum_{s\le j} b_s-i}3^{i-j}(y-1)$, sudé celé číslo. Výchozí $v_i(1)$ je 1 pro $i=0$, jinak alespoň 5. Každý další celočíselný krok zachová kladnost. Při návratu na 1 musely být všechny tyto kroky z 1 s písmenem 2, jak je vidět i dopředným čtením $U$.

Označme výslednou afinní funkci $L$ a její směrnici $A$. Protože $L(-1)\le-1$, je $L(1)\le2A-1$. Při $L(1)\ge5/3$ by $A\ge4/3$ a $m>p$. Až do indexu $i+D$ tudíž zbývá jen konec v 1, který vyžaduje $i=0$, samé dvojky a $A\ge4/3$, tedy $m\ge p$. O krok dále může poslední inverze z kladného lichého čísla dát 1 nebo hodnotu alespoň $7/3$. Oba případy už jsou vyloučeny. To dokazuje A.

Při dalších dvou krocích od $u=v_{i+D}(1)\ge3$ máme $L(1)\ge P_2(P_1(3))=17/9$. Při $u=1$ muselo být $i=0$. Pro $D\ge2$ vyjde $A\ge(4/3)^D8/9\ge128/81$, $L(1)\ge1/9$ a $y\ge19$, takže opět $m>p$. To dokazuje B. Rovnost dávají $57\to43\to65\to49$ a $265\to199\to299\to449\to337\to253$. Také $121\to91\to137\to103$ vyhovuje A. Cesty procházejí přes $p$. Ostrost pro cesty vyhýbající se $p$ zůstává otevřená. Při $r=0$ selže mez na $p=17,y=m=13$.

### Přenos konečných výpočtů

Lze spojit kratší části obou důkazů. Nechť $e\ge1$. Stačí znát $T_e$ jako horní mez počtu kroků $U$ do 1 pro všechna kladná lichá $u$ s $u+1<(8/3)(3/2)^e$. Je-li $(4/3)^t(2/3)^e\ge5/3$ a $D\ge T_e+t$, pak $r-i>D+e$.

Vskutku při $r=i+D+f$, $1\le f\le e$, máme $L(1)<5/3$. Dopředná operace $v'=(3v+1)/2^b$ splňuje $\max(1,v'+1)\le(3/2)\max(1,v+1)$ i pro záporná reálná čísla. Proto $u=v_{i+D}(1)$ splňuje přísnou mez výše. Z $U^D(u)=1$ plyne $i=0$ a prvních alespoň $D-T_e$ zpětných písmen je 2. Zbytek do $u$ zobrazuje 1 na $u\ge1$ a $-1$ na nejvýše $-1$, má tedy směrnici alespoň 1. Posledních $f$ kroků použijeme v reálné dráze z $y$, kde $P_b(v)+1\ge(2/3)(v+1)$. Dostáváme

$$m+1\ge (2/3)^e(4/3)^{D-T_e}(y-1)\ge(5/3)(y-1)>p+1$$

pro $y>7$, protože $p+1=(4y+2)/3$. Zde opravdu $t\ge2$, takže $y\ge19$. To také odstraňuje potřebu odhadu absolutního členu v B. Pro $e=30$ stačí B s $T_e=189$, $t=45$. Pro $e=32$ stačí A s $T_e=196$, $t=48$. Obě konečné meze jsem přepočítal v [controls.py](controls.py). Věta pro libovolně zadané $e$ má explicitní předpoklad. Jeho automatické přijetí pro všechna $e$ by předpokládalo konvergenci všech kladných zdrojů.

## 3. Pořadí návratů, M 5.38–39

- **INCOMPLETE** v úvodu 5.38 je pozdější pokles každého členu rodiny. Prokázaný rozsah je $1\le j\le J$. V $j=0$ je rovnost. Z protipříkladů s různými počátky neplyne jediný trvale přežívající počátek.
- **INVALID** v 5.39 E1 je $F^j(p)<p$ právě pro všechna $j\ge j^*$. A uvádí platné $97\to73\to125$. Potřebujeme jen první index $j^*$ a vyloučení dřívějších. Pro $3\nmid w$ je jediným rodičem z $P$ číslo $(2^{\alpha(w)}w-1)/3$, kde $\alpha$ je 2 ve třídě 1 a 3 ve třídě 2 modulo 3. Proto má první vnitřní bod stoupání rodiče $(8x_i-1)/3>(8y-1)/3\ge p$. Totéž v segmentu $j$ dává rodiče většího než $F^j(p)$. Na návratech je rodičem přímo $F^j(p)$. První označení se vstupem hloubky 1 je tedy $j^*$, $J_1=\min(J_0,j^*)$. Prázdné minimum značí nekonečno.
- V důkazu C u výstupu stačí $m\ge p$. Pro $r=1,i=0$ je přípustná rovnost, pokud se předem nevyloučí $m=p$. Podmínka (G) chrání pozdější body, protože $w+1\ge G_s(y+1)$ a každá inverze zmenší posunutou hodnotu nejvýše faktorem $2/3$. Pro hloubku $d\ge2$ tedy stačí v CRT na počátku $3^{d-1}$, pro $d\ge276$ stačí $3^{d-32}$. V (G) stále musí být $d$. Užší modul sám nemění asymptotický koeficient.
- V C1 při $c_J=0$ volme $J=1$, při $c_D=0$ volme $D=1$ a rostoucí $J$ (obě nuly dovolují obě volby s růstem druhého parametru). Pro kladné koeficienty stačí uvedený paprsek. Počátky rostou díky $3^D\mid y-1$ nebo délce předepsaného počátečního stoupání. Přesná podmínka je $c_D\ln6+c_J(2+\lambda)\ln2<1$. Druhý koeficient je přibližně $1.8780901123$, proto samotné zaokrouhlení dolů na $1.878$ v úvodu není bezpečné odvození těsně u hranice. Bezpečné je $1.879$. Tato poznámka se týká odvození, nikoli protipříkladu k existenci.
- Finitnost $J_\infty(p)$ pro každé $p>1$ z $P$ je **ekvivalentní** domněnce. Setkání s menším členem implikuje dosažení 1 silnou indukcí, každá dráha sdílí ocas s ořezaným vrcholem v $P$. Obráceně při konvergenci stačí $m=1$. Kvantitativní horní mez je další požadavek. Z této úvahy samotné neplyne logická neekvivalence silnějšího odhadu. Nová [dolní mez](SURVIVAL.md) pouze vylučuje malé konstanty.

## 4. Další omezení tvrzení

- M 5.36, úvod. U konečných bezprefixových rodin se užívá supremum. Pro kořen nesoudělný se třemi se hodnoty $2^b w$ opakují modulo 9 s periodou 6 a mezi nimi je 4 nebo 7. Příslušný rodič je opět jednotka modulo 3. Přeskočíme konečně mnoho prvních použitých hran i zakázanou hranu a přidáme kladný příspěvek. Konečné maximum v této třídě neexistuje. Definice v těle textu je správná.
- M 5.43–47. Závislost hX je hypotézou funkce, proto se neukáže jako nový axiom. Logy v čistém stromu je třeba rozbalit. Protokol, generátor a úplné sestavení jsou tři odlišné úrovně kontroly. Viz [reprodukce](REPRODUCIBILITY.md).
- B a C. Při dovoleném synchronním splynutí dvou drah může libovolně dlouhý společný ocas zakrýt jednu změnu. Například $U(1)=U(5)=1$. Pro periodický kus se zase musí vyloučit vstup do jeho racionálního pevného bodu. Obě podmínky v auditovaných hlavních větách jsou podstatné a jsou tam uvedeny.
- C a D. Závěry pro jednu unikající dráhu se nesmějí změnit v tvrzení, že taková dráha existuje. Limitní poměr lichých stavů v C je dodatečný předpoklad, stejně jako vnější vstupy do druhých momentů v D. Kontrolu uvádím v [rozboru důkazů](PROOFS.md).
