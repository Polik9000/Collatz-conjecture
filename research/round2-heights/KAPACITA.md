# 1. Kapacita tříd a přesnost přenosu

Uvažujme zkrácenou mapu $T(x)=x/2$ pro sudé $x$ a $T(x)=(3x+1)/2$ pro liché $x$. V tomto oddílu stačí pro kapacitu libovolná množina různých kladných celých čísel $\mathcal D$. V aplikaci jde o všechny stavy jedné neopakující se dráhy. Píšeme $c=\log_3 2$, $\beta=H_2(c)$, kde $H_2$ je binární entropie v bitech. Přirozený logaritmus značíme $\ln$.

## K1. Přesná cena v jednom pásmu

Pro $I=(X,2X]$, $M=2^h3^k$ a $0\le i<M$ položme

$$
C_i=\left\lfloor\frac{2X-i}{M}\right\rfloor-
\left\lfloor\frac{X-i}{M}\right\rfloor,\quad
n_i=\#\{x\in I\cap\mathcal D:x\equiv i\bmod M\},\quad B=\sum_i n_i.
$$

Pro libovolnou množinu tříd $A$, i zvolenou podle dat, platí

$$
n(A)\le C(A)\le |A|(1+X/M).
$$

První mez je přesné sčítání celých zástupců. Při $B=0$ jsou všechny počty nulové a podíly nedefinujeme. Pro $B>0$ a cílový zákon $\mu$ označme

$$
D=\sup_A|n(A)/B-\mu(A)|=\frac{1}{2B}\sum_i|n_i-B\mu_i|.
$$

Položme $w_i=B\mu_i$. Nutně

$$
BD\ge L=\max_A\{w(A)-C(A)\}=\sum_i(w_i-C_i)_+ . \tag{1}
$$

Maximum bere všechny kladné rozdíly. Pro reálné váhy je mez dosažitelná oříznutím a doplněním do volných kapacit, protože $B\le\sum C_i$.

**Celočíselná verze.** Vezměme $b_i=\min(C_i,\lfloor w_i\rfloor)$, $R=B-\sum b_i$. Zlomky $w_i-\lfloor w_i\rfloor$ pouze u $b_i<C_i$ seřaďme sestupně jako $f_1,f_2,\ldots$ a doplňme nulami. Přesné minimum $D$ při daném $B$ a kapacitách je

$$
D_{\min}=\frac{R-\sum_{j=1}^R f_j}{B}. \tag{2}
$$

Skutečně $BD=B-\sum_i\min(n_i,w_i)$. Na každé souřadnici mají postupné jednotky zisk nejprve 1 až do $b_i$, pak uvedený zlomek, zbývající zisk je nula. Volba největších zisků respektuje pořadí při vhodném rozhodnutí rovností. Jednotky s nulovým ziskem se vejdou díky celkové kapacitě. Každý takový vektor lze realizovat různými čísly v pásmu. Realizace jednou dráhou je další podmínka.

Tím je určen i práh pro souhrnnou chybu. Tvrzený odhad $\sum_i|n_i-B\mu_i|\le E$ je v rozporu se samotnou kapacitou právě při $E<2BD_{\min}$. Pro konkrétní $A$ stačí jednostranná chyba menší než $w(A)-C(A)$. Při chybě $\le e$ na třídu lze užít $|A|e$, nikde nepovažujeme malou chybu na jedné třídě za malou celkovou chybu.

## K2. Kdy selže přiblížení k H2

Pro $0<s\le\beta$ položme

$$
p=P(s)=\frac{1-2^{-s}}{1-3^{-s}},\qquad q=p(2/3)^s,\qquad 1-q=(1-p)2^s.
$$

Připomeňme konkrétní model X, H2. Budoucí paritní bity od nuly jsou nezávislé s parametrem $p$, minulé nezávislé s parametrem $q$, obě poloviny nezávislé. Prvních $h$ budoucích bitů určuje třídu modulo $2^h$. Opravdu, pro slovo $w$ délky $h$ s $r$ jedničkami platí $2^h T^h x=3^r x+B(w)$, kde $B(w)$ závisí jen na slově. Odečtení určí třídu, přičtení $2^h$ zachová slovo a přepne další bit. Tím indukčně dostaneme bijekci. Pro třídu modulo $3^k$ stačí složit od minulosti do současnosti mapy $u\mapsto(3^e u+e)/2$ pro bity $e$, počínaje nejpozději u $k$-té minulé jedničky počítané odzadu. Ta skoro jistě existuje a složenina zapomene vstup modulo $3^k$. Na zbývajících prvočíslech vezmeme nezávislé rovnoměrné souřadnice. Čínská věta o zbytcích dává jeden konzistentní zákon $\mu$.

Pro každou množinu tříd $A$ platí

$$
\mu(A)=2^s\mu(x\text{ sudé},Tx\in A)+(2/3)^s\mu(x\text{ liché},Tx\in A). \tag{3}
$$

Události vpravo čteme na dvojnásobném modulu. Převážení mění zákon bitu nula z $p$ na $q$, posun ho připojí k minulosti. Další souřadnice mimo 2 a 3 zachovávají rovnoměrnost podmíněně na bitu. Bez vah už modulo 3 nevychází správná hmotnost třídy 2. Ta je $1/(2-q)$ podle parity počtu koncových nul v minulosti, po nepřeváženém kroku je $p+(1-p)(1-q)/(2-q)$, rozdíl je $(p-q)/(2-q)$.

Předpokládejme **jen pro test profilu** $B=X^{s+o(1)}$. Plyne to např. z pravidelné variace s kladným indexem $s$ u všech stavů do $X$, protože poměr počtů do $2X$ a do $X$ jde k $2^s$ a dyadické teleskopování určí exponent. Nechť $h=\lfloor\lambda\log_2 X\rfloor$, $k=\lfloor\kappa\log_3 X\rfloor$ s $\lambda,\kappa>0$. Pro $1/2<u<p$ berme $A$ určenou alespoň $uh$ jedničkami v budoucím slově, bez omezení ternární části. Binomická váha s parametrem $u$ omezuje počet slov shora číslem $2^{hH_2(u)}$. Exponenciální Markovova nerovnost pro počet jedniček s parametrem $p$ dává $\mu(A^c)\le 2^{-hD_2(u\Vert p)}$, kde $D_2(u\Vert p)=u\log_2(u/p)+(1-u)\log_2((1-u)/(1-p))$ (dosadíme násobitel $u(1-p)/(p(1-u))<1$). Vedle součtu smíšených kapacit smíme sečíst přímo přes binární třídy. Tudíž

$$
D\ge 1-2^{-hD_2(u\Vert p)}
-\frac{2^{hH_2(u)}}{B}\min\{3^k+X/2^h,\ 1+X/2^h\}. \tag{4}
$$

Pro $\lambda\le1$ a $s>1-\lambda(1-H_2(p))$ zvolíme $u$ blízko $p$ a dostaneme $D\ge1-X^{-\xi}$ pro nějaké $\xi>0$ a všechna dost velká $X$. Lze vzít každé kladné $\xi$ ostře pod oběma čísly $\lambda D_2(u\Vert p)$ a $s-1+\lambda(1-H_2(u))$. Vyloučen je tak i přenos s chybou $D\le 1-\epsilon$ pro jakékoli pevné $\epsilon>0$. Stejně (4) platí pro projekci na menší počet bitů.

Například pro $s=9/10$, $\lambda=9/10$, $\kappa=1/10$, $u=73/100$ platí $u<P(s)$ a $H_2(u)<0.85$. Pak $1-\lambda(1-H_2(u))<0.865<0.9$. Obecně pro každé $s>H_2(P(s))$ lze volit $\lambda<1$ a $\kappa=1-\lambda$. Nejde o vyloučení indexu $s$ pro všechny zákony. Konvergence tříd pro každý **pevný** modul neomezuje $D$ na těchto rostoucích modulech.

**Která chyba se tu měří.** Označme $n_X^{(M)}$ vektor skutečných počtů v pásmu na modulu $M$, $B_X$ jeho součet. Nechť $T_{e,*}$ vybere z vektoru na $2M$ třídy parity $e$ a sečte je podle obrazu na $M$. Pro jednu neopakující se dráhu máme ve všech modulech současně

$$
\left\|n_X^{(M)}-T_{0,*}n_{2X}^{(2M)}
-T_{1,*}n_{2X/3}^{(2M)}\right\|_1\le 3.
$$

Zdroj stojí nejvýše jeden bod. Skutečné liché meze jsou $((2X-1)/3,(4X-1)/3]$, tedy každé zaokrouhlení stojí nejvýše jeden bod. U prefixu s různými vstupy stojí konec další nejvýše jeden bod podle (15) v [O1](OBALKY.md). Pro počty s opakováním použijeme skutečné liché meze, aby nedošlo k násobnému zaokrouhlovacímu příspěvku.

To je chyba **rovnice**. I její vynulování by samo nedalo odhad vzdálenosti od vybraného řešení H2. Přesněji pišme $E_e$ pro součtovou odchylku vstupního vektoru na paritě $e$ od $B_X 2^s\mu^{(2M)}$ pro sudé pásmo, resp. od $B_X(2/3)^s\mu^{(2M)}$ pro liché pásmo. Z (3) a kontrakce při sčítání souřadnic plyne

$$
2B_X D_{\min}\le 2B_X D\le 3+E_0+E_1.
$$

V situaci (4) s ostrou rezervou je tedy nutně $E_0+E_1\ge2B_X(1-X^{-\xi})-3$ pro výše popsané $\xi$. Alternativně máme-li na společném modulu $M$ pro kumulativní vektory do $X,2X$ odchylky $e_X,e_{2X}$ od jejich skutečných celkových počtů krát $\mu$, odečtením dostaneme $2B_XD\le e_X+e_{2X}$. Přenos s $e_X+e_{2X}=o(B_X)$ by rovněž selhal. Rozhoduje chyba na stejném modulu pro oba konce.

## K3. Jedna řídká množina, která zvládne i rostoucí test

**Věta o nedostatečnosti.** Pro každé $0<s<1$ (pro aplikaci stačí $s\le\beta$) a

$$
\lambda>0,\quad \kappa>0,\qquad w=\lambda+\kappa<\min(s,1-s)
$$

lze sestrojit jednu pevnou množinu $\mathcal D\subset\mathbb N$ s následujícími vlastnostmi. Pro libovolné pevné $0<l<u<\infty$ a pevné celé $d\ge1$ je současně na všech modulech $M$ dělících $d\,2^{\lfloor\lambda\log_2 X\rfloor}3^{\lfloor\kappa\log_3 X\rfloor}$

$$
\sum_{i\bmod M}\left|
\#\{x\in\mathcal D\cap(lX,uX]: x\equiv i\bmod M\}
-(u^s-l^s)X^s\mu_i
\right|=O_{l,u,d}(X^{s-\tau}) \tag{5}
$$

pro nějaké $\tau>0$. Navíc $\#(\mathcal D\cap[1,X])\sim X^s$. Tedy všechny přesné kapacity jsou dodrženy, zákony projektují konzistentně a i skutečné počty obrazů v jednotlivých třídách souhlasí s počty stavů v součtové normě až na $O(X^{s-\tau})$.

**Důkaz.** Zvolme $w<w'<\min(s,1-s)$ rozdělením na $\lambda'>\lambda$, $\kappa'>\kappa$. V pásmu $(2^j,2^{j+1}]$ užijme společný modul

$$
M_j=2^{\lfloor\lambda' j\rfloor}3^{\lfloor\kappa' j\log_3 2\rfloor}
\operatorname{lcm}(1,\ldots,\lfloor\sqrt j\rfloor)=2^{w'j+o(j)}.
$$

Poslední faktor je nejvýše $j^{\sqrt j}$. Rozdělme pásmo na $2^{\lfloor vj\rfloor}$ stejně širokých částí s $0<v<s-w'$. V části $(a,b]$ rozepišme $\lfloor b^s\rfloor-\lfloor a^s\rfloor$ míst podle $\mu$ modulo $M_j$, dolů a zbytek po jedné jednotce, s chybou nejvýše jedna na třídu. I kdyby vše připadlo jediné třídě, počet $O(2^{(s-v)j}+1)$ se pro velká $j$ vejde do každé kapacity $\ge 2^{(1-v-w')j-o(j)}-1$. V každé třídě vezměme nejmenší dostupné zástupce, konečně mnoho počátečních pásem vynechme.

Chyba z celých částí jednoho pásma je $O(2^{(v+w')j+o(j)})$ včetně zaokrouhlení celkových počtů, krajní části stojí $O(2^{(s-v)j}+1)$. Teleskopování dává celkovou asymptotiku. Okno $(lX,uX]$ potká omezeně mnoho pásem s $j=\log_2 X+O_{l,u}(1)$, pro něž požadované moduly nakonec dělí $M_j$. Projekce součtovou chybu nezvětší. Stačí libovolné $0<\tau<\min(v,s-v-w')$. Stejná konstrukce funguje pro všechny pevné $l,u,d$.

Pro počty obrazů podle $Tx$ rozlišíme sudé vstupy v $(2lX,2uX]$ a liché v $((2lX-1)/3,(2uX-1)/3]$. Přechod na liché meze bez posunu stojí nejvýše dva body. Aplikujme (5) s faktorem $2d$ a sečtěme podle obrazu. Hlavní členy se složí podle (3), čímž je tvrzení dokázáno. Zde se počítá s násobnostmi.

**Rozsah.** Testuje se rozdělení stavů i jednorázových obrazů až na mocninně malou relativní chybu. Množina nemusí být uzavřena na následníky a nemusí mít jediného předchůdce na každém místě kromě prvního. Přesná rovnost pro každý jednotlivý stav, nebo řízení dlouhého společného posunu, je silnější. (5) nevylučuje lepší test při větších $\lambda,\kappa$ ani nedokazuje existenci kladné unikající dráhy.
