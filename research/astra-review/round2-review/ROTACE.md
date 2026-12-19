# R | Co se počítá na lichých hodinách

Posuzuji [X, ROTATIONS](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/ROTATIONS.md). Značky verzí jsou v [protokolu](PLAN.md). Na kladných číslech $T(x)=(3^b x+b)/2$, kde $b=x\bmod2$. Na kladných lichých $a_i=v_2(3X_i+1)$, $X_{i+1}=(3X_i+1)2^{-a_i}$. Píšu $\alpha=\log_2 3$. Jedno písmeno $a_i$ dává bity $10^{a_i-1}$. Posun v písmenech nemusí mít konstantní délku v bitech.

## Vstup E3(1) a nebezpečí vynulování

Pro pevný počet nenulových celých členů $w_i$ o $O(L)$ bitech předpokládejme nenulovost každého neprázdného počátečního součtu, poslední označme $F$. Pro $i>0$ nechť $2^{d_i}$ dělí člen i součet před ním, $d_0=0$ a $d_i\ge0$. Pak pro $c_i=\log_2(|w_i|/3^{v_3(w_i)})-d_i\ge0$ platí

$$v_2(F)\le\sum_i c_i+o(L).$$

Ověření indukcí podle počtu členů. Pro jeden je to faktorizace. Kdyby přebytek byl aspoň $\epsilon L$, zvolme na nekonečné podposloupnosti vyjádření $F=\sum_{i\in I}\lambda_iw_i$ s pevnými nenulovými racionálními koeficienty a minimálním počtem členů. Pro $j=\min I$ máme indukcí na původním prefixu $d_j\le\sum_{i<j}c_i+o(L)$, v případě $j=0$ přímo. V místech $\infty,3$ vezměme souřadnice z $I$, ve 2 nahraďme souřadnici $j$ touto lineární kombinací. Determinant je $\lambda_j\ne0$. Dvojkový logaritmus součinu norem forem na vektoru členů je

$$-v_2(F)+c_j+d_j+\sum_{i\in I\setminus\{j\}}(c_i+d_i-v_2(w_i))\le-\epsilon L+o(L).$$

V dimenzi jedna je součin aspoň $|\lambda_j|_2$. Jinak při normě do $2^{CL}$ použijeme [Evertse, věta 1.1, s. 1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf) s počtem forem rovným dimenzi a exponentem $\epsilon/(2C)$. Ve vysázené větě je $r\ge n\ge2$. Dělení společným dělitelem $g$ zmenší součin faktorem $(g|g|_2|g|_3)^{|I|}\ge1$ a zvětší povolenou mez. Jeden vlastní racionální podprostor tedy obsahuje nekonečně mnoho vektorů. Pevnou relací eliminujeme souřadnici s nenulovým koeficientem a dostaneme spor s minimalitou. Nulové vnitřní podsoučty jsou dovoleny. Příklad $(1,-1,2^L)$ s $d=(0,0,L)$ ukazuje přesně, proč se nesmí ztratit podmínka na prefix.

## R1 obstálo, koeficient u počtu jedniček lze ještě zmenšit

Při $O(1)$ dílech, periodách délky $o(L)$ a bez zásahu pevného bodu na vstupu vychází pro volnou délku $D$ s $q$ jedničkami dokonce

$$L-D\le\log_2(x+1)+(\alpha-1)q+o(L). \tag{Q1}$$

Pro spor stačí $\log_2(x+1)\le L$, takže předpoklad $O(L)$ bitů u této slabší výškové formulace lze vypustit. Periodu $v$ délky $p$ čtěme od skutečné fáze vstupu. Její afinní větev má čitatel $3^{|v|_1}x+R_v$ a jmenovatel $2^p$. Její pevný bod je $r=R_v/(2^p-3^{|v|_1})$. Jmenovatel je lichý a nenulový. Po jednom bitu je obraz pevným bodem rotovaného slova, protože složení cyklicky zamění pořadí a pevný bod je jediný. Z $2r'=3^b r+b$ modulo 2 je to i předepsaná parita. Funguje též pro úsek kratší než perioda. Všechny fáze mají obě části zlomku o $O(p)$ bitech.

Na hranicích $t_i$ položme $r_i$ rovno tomuto bodu pro pravidelný díl, jinak nule, na konci také nule. Skutečné stavy jsou $x_i$, délky $l_i$, počty jedniček $q_i$, větve $F_i$. Nechť $P$ je součin kladných jmenovatelů všech použitých referencí a jejich koncových fází u pravidelných dílů. Je lichý o $o(L)$ bitech. Položme $C_i=2^{l_i}(F_i(r_i)-r_{i+1})$. Pro $Q=\sum q_i$ máme

$$2^L P x_{\rm end}=3^QP(x-r_0)+\sum_i 3^{Q_{>i}}2^{t_i}PC_i.$$

Prefix před příspěvkem $i$ je přesně $3^{Q_{\ge i}}2^{t_i}P(x_i-r_i)$, po něm je to týž výraz pro $i+1$. Oba jsou nenulové buď z kladnosti, nebo z výluky. Pro $C_i=0$ jsou totožné, vynechání i celého řetězu nul nic nemění. První člen zůstává, poslední součet je nenulový i při vynechání všech oprav. Dělitelnost před nulovým členem se nepřenáší jako povinnost na jiný člen.

U pravidelného dílu dělí člen $2^{t_i+l_i}$ díky vyčištěné koncové fázi. Dělí i následující prefix, a tedy rozdílem také předchozí prefix. S tímto $d_i$ je cena $o(L)$. U volného dílu stačí $d_i=t_i$. Pro pozice jedniček $0\le b_1<\cdots<b_{q_i}<l_i$ je

$$R_i=\sum_{j=1}^{q_i}2^{b_j}3^{q_i-j}\le 2^{l_i-q_i}(3^{q_i}-2^{q_i}),$$

protože $b_j\le l_i-q_i+j-1$. Platí to i pro nulový počet jedniček. Z $C_i=R_i-2^{l_i}r_{i+1}$ plyne cena nejvýše $l_i+(\alpha-1)q_i+o(L)$. Všechny členy mají $O(L)$ bitů. První stojí nejvýše $\log_2(x+1)+o(L)$. Na případné porušující podposloupnosti fixujeme počet nenulových členů a použijeme E3(1). Levá strana identity má valuaci aspoň $L$, což dokazuje (Q1) i R1. Vypuštění výluky selže na $x=1$ s periodou 10. C2 pro $D=0$ navíc odstraňuje trojky v počátečním rozdílu, zde přibyl jiný druh dílu.

## R2 obstálo pro všechny uvedené posloupnosti

Nechť $d_N(h)=\#\{0\le i<N:a_i\ne a_{i+h}\}$ a $B=1+h+\log_2(X_0+1)$. Stačí v použitých oknech $X_i\ne X_{i+h}$. To plyne z neopakování nebo z primitivity cyklu o $u$ lichých vstupech při $1\le h<u$. Počítáme i přes šev cyklu. Z $N/B\to\infty$ vyberme celá disjunktní okna $[j,2j)$, $j=2^k\lceil\sqrt{NB}\rceil$, $2j\le N$. Je jich $\frac12\log_2(N/B)+O(1)$, přičemž $B/j=o(1)$ stejnoměrně. Máme

$$\log_2(X_j+1)\le(\alpha-1)j+o(j),\qquad j\le L=\sum_{i=j}^{2j-1}a_i\le2j+\log_2 X_j.$$

První mez plyne z $U(x)+1\le3(x+1)/2$, druhá vynásobením $2^{a_i}X_{i+1}\le4X_i$.

Zvolme okno s nejmenším počtem neshod. Kdyby byl podél podposloupnosti omezený, vyčleňme jednotlivé neshody a běhy shod. Po fixaci počtu dílů a limit jejich délek dělených $j$ prohlásíme všechny díly s nulovou limitou za volné. V bitech mohou zabrat řádově $j$, ale mají dohromady $o(j)$ jedniček. Každý jiný běh má délku alespoň $\eta j$ v písmenech pro společné $\eta>0$. Shody zajišťují periodu $h$ uvnitř tohoto běhu. Součet prvních $h$ exponentů je délka bitové periody $P$ a $\lfloor\eta j/h\rfloor P\le L$, tedy $P=O(h)=o(j)$. Zásah pevného bodu by vrátil počáteční stav běhu po $h$ skutečných lichých krocích. R1 dá

$$j-o(j)\le L-D\le(\alpha-1)j+o(j),$$

spor. Minimum tedy roste k nekonečnu. Po vynásobení počtem oken dostáváme $d_N(h)/\log_2(N/B)\to\infty$. Nikde se věta o podprostorech nepoužila v rostoucí dimenzi.

## R3 a R4

U primitivního cyklu buď $n=\sum a_i$, $m=\min X_i$, $D=\max_i|a_i-a_{i+h}|$, $d=d_u(h)$, $0<h<u$. Píšeme $\Delta=n\ln2-u\ln3=\sum\ln(1+1/(3X_i))$. Pak $u\le n\le2u$, $0<\Delta\le(1+\ln u)/3$ z různosti a $\Delta\le u/(3m)$. Stačí standardní polynomiální dolní mez na nenulovou lineární formu v $\ln2,\ln3$ k $\log m=O(\log u)$, například [Simons–de Weger, lemma 12 a důsledek 13](https://math.deweger.net/papers/%5B35a%5DSidW-3n%2B1-v1.44%5B2010%5D.pdf) pro dlouhé netriviální cykly. Pro samotnou konečnou R3 tuto větu nepotřebujeme.

Rozdíly $Y_i=\log_2(X_{i+h}/X_i)$ mají střed nula. Odečtením dvou růstových rovnic je cyklická variace nejvýše $dD+2\Delta/\ln2$. Dvě cesty od minima k maximu dávají dvojnásobek rozpětí jako dolní mez variace. Při startu v minimu jsou proto obě hodnoty zvětšené o jedna nejvýše $2^H$, $H=\log_2(m+1)+dD/2+\Delta/\ln2$. Na shodném úseku délky $l$ od času $t$ dělí $2^{\sum a_i}$ nenulový rozdíl vstupů, protože konečný rozdíl je celočíselný a 3 lichá. Odtud $l\le H+(\alpha-1)t$. Posuňme se o $l+1$, včetně prázdného běhu a nakonec fiktivního kroku. Po $d+1$ aplikacích $t'\le\alpha t+H+1$ vyjde

$$u+1\le(H+1)\sum_{j=0}^d\alpha^j.$$

Při $d\le d_*$ tedy $D=\Omega_{d_*}(u)$ pro $u\to\infty$. **Upřesnění slovního závěru X za (R3)** je nutné. Elementární je nerovnost, pro uvedené odvození lineární změny stačí $\log m=o(u)$, použité polynomiální omezení minima už je externí vstup. Nejde o důkaz jedinečnosti velkého skoku. Vždy $\sum_i(a_i-a_{i+h})=0$, takže při omezeném $d$ musí být i opačná změna velikosti aspoň $D/(d-1)$.

V R2 na celém oběhu z minima lze vzít kratší orientaci $\ell=\min(h,u-h)$ a $B=O(\ell+\log u)$. Při $\ell\le u^{1-\epsilon}$ tedy rovnoměrně $d_u(h)/\log u\to\infty$. Stačí i $\log_2(m+1)=u^{o(1)}$. Pro pevný násobek použijeme $d_u(kh)\le |k|d_u(h)$ pouze při nenulovém zbytku. Pro R4 stačí trojúhelníková nerovnost $d_u(h-h')\le d_u(h)+d_u(h')$. V množině s $d_u\le C\log_2u$ jsou dva různé posuny nakonec vzdáleny přes $u^{1-\epsilon}$ pro každé pevné $\epsilon\in(0,1)$, jinak dostaneme porušující posloupnost pro R2. Součet mezer po obvodu dává nejvýše $u^\epsilon$ prvků, i při zahrnutí nuly. Pro jediný prvek je to okamžité. Tím platí $u^{o(1)}$. Obecný půlobrat zůstává mimo dosah.

## Co už bylo známo

- [stgoa, důsledky 2, 3, 5](https://github.com/stgoa/collatz/blob/07a0b5f833b023ce847e7eae05e54e1b0eabada7/areas/cycles/results/short-rotation-mismatch-growth/README.md) pro $\ell\le u^{1-\theta}$ uvádí $\theta\log_\kappa u-O(\log\log u)$ s $\kappa\to\alpha$ a balení rozdílů. To nedává pro každé pevné $C$ libovolně malou mocninu v R4. [Důsledek 6](https://github.com/stgoa/collatz/blob/07a0b5f833b023ce847e7eae05e54e1b0eabada7/areas/cycles/results/largest-letter-rho-reduction.md) už vynucuje lineární rozdíl přes variaci a výšku. R3 má jiný konečný vzorec. Číselné tabulky s jejich externím gap_all zde nepoužívám.
- [Weaver 15 v2, věta 9, (A1)](https://rstation.ai/problems/collatz/papers/15/v2) účtuje celkový součet exponentů slovníku $\mathcal B$ a $k$ dílů, jednotlivé exponenty $\ge2$ mohou stát jeden díl, jedničky jsou zdarma. Je-li pro shodné běhy dostupný přípustný slovník s $\log H+\mathcal B+1\le N^{1-\delta}$ a $k=O(d_N+1)$, dává přímo $d_N\gg_\delta\log N\log\log N$. Přesnější porovnání pro libovolně pomalý růst poměru je níže.
- [218 v3, věta 1 a důsledek 3](https://rstation.ai/problems/collatz/papers/218/v3) a C2 §3 počítají neshody binárních parit při pevném bitovém posunu. [276, věty 1 a 3](https://rstation.ai/problems/collatz/papers/276) porovnává synchronizované ostrovy se stejnou váhou. V 218 je u obecné rotace navíc podmínka na řád posunu $M\ge s+1$ pro $s$ bitových neshod. V 276 v2, (3.2) a důkazu věty 3, už je cena šířka plus $(\alpha-1)$ krát váha. Lokální odhad čitatele v (Q1) proto nepovažuji za původní. Zde se aplikuje na jedinou cestu mezi různými periodickými referencemi, bez druhého slova stejné váhy. Změna jediného exponentu posune všechny další bitové hranice. Tyto věty tedy nelze bez převodu dosadit za R2. Priorita konkrétního rozsahu zůstává otevřená.

## Dvě zpřesnění v tomto posudku

**Které volné bity opravdu stojí navíc.** Pro volný díl dejme

$$E_i=\max_{v\text{ koncový úsek dílu }i}\big(\alpha |v|_1-|v|\big),$$

včetně prázdného úseku. Člen $2^{b_j}3^{q_i-j}$ v $R_i$ má dvojkový logaritmus nejvýše $l_i+E_i$, jak vidíme na úseku od pozice $b_j$ včetně. Proto $R_i\le L2^{l_i+E_i}$ a v důkazu (Q1) lze $(\alpha-1)q$ nahradit $\sum E_i$. Vždy $E_i\le(\alpha-1)q_i$. Například na volném dílu $(10)^m$ je $E_i=0$ pro každé $m$, i když počet jedniček může růst lineárně s $L$. Volba nulové reference zde nevyžaduje výluku pevného bodu na tomto dílu.

**Důsledek Q2 pro polohu neshod.** Za předpokladů R2 pokryjme všechny pozice neshod v $[0,N)$ nejvýše $k$ intervaly lichých indexů, $k$ pevné. Pro délku jejich sjednocení $w$ platí

$$\liminf w/N\ \ge\ 1/\alpha=\log_3 2.$$

Překryvy nejprve sloučíme. Na případné porušující podposloupnosti fixujeme počet intervalů a limity relativních délek všech mezer. Binární délka celého okna je $N\le L\le 2N+\log_2 X_0=O(N)$. Mezery nulové relativní délky i pokrytí označíme za volné, dohromady s $q=w+o(N)$ jedničkami. Každá zbývající mezera je pravidelná s periodou o $O(h)=o(N)$ bitech jako v R2. Výluka platí ze stejného důvodu. Nepokryté pravidelné díly mají aspoň $N-q$ bitů. Proto

$$N-q\le L-D\le\log_2(X_0+1)+(\alpha-1)q+o(N).$$

Odtud závěr, neboť $\log_2(X_0+1)=o(N)$. Jde o délku pokrytí, **nikoli** o kladnou hustotu neshod. U cyklu s $N=u$ můžeme začít v minimu, přičemž jeden kruhový interval se případně rozpadne na dva. Důsledek nevyžaduje synchronizaci součtů exponentů na vybraných intervalech. Podobná číselná konstanta v 276 se týká jiných hodin a jiného předpokladu.

## Přesný překryv se slovníkovou větou 15

Položme $\rho=N/B\to\infty$ ve značení R2. Nechť $A_h$ je největší součet exponentů na podslově délky nejvýše $h$ v prvních $N$ písmenech. Za dodatečné podmínky $A_h\le C B\rho^{1-\delta}$ s pevnými $C>0$, $0<\delta\le1$ dává už (A1) z 15 v2

$$d_N(h)\gg_{\delta,C} \ln\rho\ \ln\ln\rho.$$

Skutečně pro každou neprázdnou souvislou část shod vložíme do slovníku prvních $h$ písmen nebo kratší část celou. Zbytek je předepsán periodicitou. Slova samých jedniček vynecháme, jedničky jsou zdarma. Je-li slovník prázdný, přidáme (2). Neshodná písmena aspoň 2 účtujeme jednotlivě jako dovolené samostatné kroky. V primitivním cyklu mají vzory délku nejvýše $h<u$ a nemohou jeho stavy reprezentovat, na neopakující se dráze je výluka automatická. Při $d=d_N(h)$ tak $k\le2d+1$ a $\mathcal B\le 2+(d+1)A_h$. Výchozí racionální výška je $X_0$. Je-li $d>\ln\rho\ln\ln\rho$, máme hotovo. Jinak $\ln X_0+\mathcal B+1\le N\rho^{-\delta/2}$ pro dost velké $\rho$. Z (A1) vyjde $(k+1)/\ln(k+2)\gg_\delta\ln\rho$, což nejdřív dává $k\gg_\delta\ln\rho$ a po dosazení zpět tvrzený řád.

Pokrývá to i stejnoměrně omezené exponenty při libovolně pomalém růstu $\rho$. Prosté násobení počtu písmen $h$ pevnou konstantou bez jejich omezení není oprávněné. Na jediném kroku například $x=(2^{2l}-1)/3$ dává $a(x)=2l$. To ilustruje problém s převodem délky, není to protipříklad k R2. Pro obecný rozsah jsem z (A1) odstranění předpokladu na $A_h$ neodvodil. Důkazy R1–R4 v tomto posudku na (A1) nezávisí.
