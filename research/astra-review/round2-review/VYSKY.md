# H | Výškové řezy na jedné pevné dráze

Porovnání [X, HEIGHTS](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/HEIGHTS.md) a [C3](https://github.com/Polik9000/Collatz-conjecture/blob/a10bc884d7d59b132990e15f12fbc605c3e20e1c/research/astra-review/03-alternatives/HEIGHTS.md). H1 a H3 jsou implikace pro pevný kladný start $x_0$ s navzájem různými $x_i=T^i x_0$. Jejich existence se nepředpokládá jako dokázaný fakt. H2 je samostatná konstrukce měr.

## H1 | Obě znaménka i při oscilacích

Přes **všechny** časy počítejme $F(t),O(t),E(t)$ pro stavy do $e^t$ celkem, liché a sudé. Položme $p(t)=O(t)/F(t)$, $p_-,p_+$ jeho dolní a horní limitu, $a=\ln2$, $b=\ln(3/2)$, $c=a/(a+b)$, $\beta=H_2(c)$ pro binární entropii v bitech. $P(s)=(1-2^{-s})/(1-3^{-s})$ je pravděpodobnost $V\le a$ při hustotě úměrné $e^{-sv}$ na $[0,a+b]$. Derivace je $-\mathrm{Cov}({\bf1}_{V\le a},V)>0$ a $P$ roste z $c$ do 1. Inverzi značíme $\delta$.

Pro $j$ bitů a $q$ jedniček platí $2^j T^j(x)=3^q x+R$, $0\le R\le3^j-2^j$ indukcí. Dva vstupy se stejnými bity jsou shodné modulo $2^j$ odečtením identit. Pro $x\le2^j$, $q\le cj-3$ je obraz nejvýše $2^j/27+(3/2)^j<2^{j-1}$ pro velká $j$. Nad tímto prahem je počet slov $O(2^{\beta j}/\sqrt j)$ ze Stirlinga v prvním členu a poměru dalších členů omezeného konstantou pod 1. Posun o $j$ je prostý na celé dráze. Iterací po škálách a geometrickým součtem máme $F(t)\ll e^{\beta t}/\sqrt t$ a dyadicky $\sum_i1/x_i<\infty$.

Přesně platí
$F(t)=E(t+a)+O(t-b)+{\bf1}_{x_0\le e^t}-R(t)$,
kde teď $R(t)$ počítá liché stavy s $3x\le2e^t<3x+1$. Celkový integrál chyby je součet $\ln(1+1/(3x))$ přes tyto liché stavy, tedy konečný. Převedením obou počtů následníků doleva a integrací od $-\infty$ vyjde

$$\int_{-b}^0 O(t+u)\,du-\int_0^a E(t+u)\,du=t+O_{x_0}(1). \tag{1}$$

U lichých zbyl minulý interval s kladným znaménkem, u sudých budoucí se záporným. Na konečné cestě by se musela odečíst také indikátorová funkce posledního bodu. Monotonie dává pro levou stranu horní mez $[p(t)(a+b)-a]F(t)$. Tudíž $p_-\ge c$, $F(t)\ge(t-O(1))/b$. Při $F(t)=O(t)$ dokonce nutně $p_->c$, neboť při $F(t)\le Mt$ máme $p_-\ge c+1/(M(a+b))$.

Pro pevné $p\in(c,1)$ definujme
$$Q_p f(t)=p\int_{-b}^0 f(t+u)\,du-(1-p)\int_0^a f(t+u)\,du,\qquad d=p(a+b)-a.$$
Rozdíl levé strany (1) a $Q_pF$ je $\int_{-b}^a(p(t+u)-p)F(t+u)\,du$. Při eventualitě $p(t)\ge p$ tedy $Q_pF\le t+C_0$, při opačné $Q_pF\ge t-C_0$. V prvním případě zvolme $\ell(t)=t/d+B$ tak, že $Q_p\ell=t+C_0$, možné z $Q_p1=d>0$.

Pro $s=\delta(p)$ jsou hmotnosti $p e^{su}du$ na $[-b,0]$ a $(1-p)e^{su}du$ na $[0,a]$ rovny stejnému $m_s>0$, neboť $(1-p)e^{sa}+pe^{-sb}=1$. Zvolme $U,V$ nezávislé s těmito normalizovanými zákony a pišme

$$J_{s,f}(t)=\mathbb E_s\int_{t+U}^{t+V}e^{-sw}f(w)\,dw,\qquad D_s=\mathbb E_s\int_U^V e^{-su}\,du>0.$$

Derivace horní meze po zprůměrování dává $(1-p)e^{-st}\int_0^a f(t+u)\,du/m_s$, dolní se odečte s koeficientem $p$. Proto $J'_{s,f}=-e^{-st}Q_pf/m_s$. Pro lokálně omezené $f$ stačí nejprve absolutní spojitost a Fubini, pravá strana je spojitá díky integrálům přes posouvané intervaly. Navíc

$$D_s e^{-st}F(t-b)\le J_{s,F}(t)\le D_s e^{-st}F(t+a).$$

- **Neomezený poměr.** Při $\limsup F(t)/t=\infty$ a $c<p<p_-$ je $J_{s,F-\ell}$ nakonec neklesající. Na libovolně pozdním výstřelu $F(t)/t$ stačí vyhodnotit průměr v $t+b$, kde $F(t)$ převažuje nad celou přímkou v okně. Jedna kladná hodnota tak zůstane kladnou dolní mezí pro všechny pozdější časy. Odtud $F(t)\gg e^{st}$, a tedy nakonec $J_{s,F-\ell}\ge J_{s,F}/2$. Porovnání v $t+b$ a $t+v-a$ pro $v\ge a+b$ dává $F(t+v)\ge e^{s(v-a-b)}F(t)/2$. Menší $v\ge0$ pokrývá monotonie. Dlouhá plató tedy odporují znaménku průměru. Při $p_->c$ dostáváme $\liminf\ln F(t)/t\ge\delta(p_-)$ limitou přes pevná $p$. Horní odhad na $F$ dává $p_-\le P(\beta)$ a vyloučí i eventualitu $p(t)\ge P(\beta)$ použitím přímo $s=\beta$. Samotnou rovnost dolní limity to nevylučuje. Při $p_-=c$ není k dispozici kladný exponent.
- **Opačná nerovnost.** Pro $p_+<p<1$ je $J_{s,F}$ nakonec nerostoucí, takže z časů $t-a,t+v+b$ plyne $F(t+v)\le e^{s(v+a+b)}F(t)$ pro $v\ge0$. Na $p_+=1$ se tento krok nevztahuje.
- **Lineární větev.** Je-li $F=O(t)$, je $F\asymp t$. Pro $c<p<p_-$ je $J_{s,F-\ell}$ neklesající k nule, tudíž nekladný. Potom $F(t-b)\le e^{st}J_{s,\ell}(t)/D_s=t/d+O(1)$. Z (1) a přechodu $p\uparrow p_-$ máme

$$\frac1{p_+(a+b)-a}\le\liminf F(t)/t\le\limsup F(t)/t\le\frac1{p_-(a+b)-a}.$$

To zahrnuje i kraj 1. Při existenci limity poskytuje C3 navíc klasifikaci lokálních poměrů. Slovo „ostrá“ u koeficientu zde znamená souhlas obou mezí při společné limitě. Existence dráhy dosahující rovnosti nebyla ukázána.

## H2 | Kontrola jediné společné míry

Pro $0<s\le\beta$ položme $p=P(s)$, $q=p(2/3)^s$. Platí $1-q=(1-p)2^s$. Na nezávislých bitech $b_i$, $i\in\mathbb Z$, dejme parametr $p$ pro $i\ge0$ a $q$ pro $i<0$. Rozdíl parametrů je důležitý.

1. Budoucnost určuje $x_2\in\mathbb Z_2$. Každý prefix délky $k$ odpovídá jedné třídě modulo $2^k$, neboť kód je na třídách dobře definován indukcí dělením dvěma a je prostý mezi dvěma množinami o $2^k$ prvcích. Projekce jsou konzistentní. Aplikace $T$ odhodí první bit.
2. Minulost určuje $x_3\in\mathbb Z_3$. Skládáme $L_i(x)=(3^{b_i}x+b_i)/2$ od nejstaršího po $-1$. Po alespoň $k$ jedničkách zmizí závislost na vstupu modulo $3^k$. To nastane skoro jistě současně pro všechna $k$. Následující krok připojí zleva ve složení mapu $L_0$. Poslední jednička dává 2 modulo 3, každá následná nula zamění 1 a 2. Hmotnost 2 je $\sum_{j\ge0}q(1-q)^{2j}=1/(2-q)$.
3. Pro každé jiné prvočíslo vezměme nezávislý Haarův prvek. Obě větve jsou na něm afinní bijekce i modulo každou mocninu. Po podmínění všemi bity zůstává týž součinový zákon. To řeší i závislost danou použitím téhož bitu ve všech souřadnicích.

Čínská věta o zbytcích dává jediný takto zkonstruovaný společný zákon $\mu$ a všechny jeho konečné projekce. Převážení bitu 0 faktorem $2^s$ na nule a $(2/3)^s$ na jedničce má střed jedna a změní jeho parametr na $q$. Po posunu je tento bit nejnovější minulostí a zbytek budoucnosti má stále parametr $p$. Tím pro každou válcovou množinu $A$ platí

$$\mu(A)=2^s\mu(x\ {\rm sudé},Tx\in A)+(2/3)^s\mu(x\ {\rm liché},Tx\in A).$$

Toto jsou právě homogenní rovnice při společném výškovém profilu s poměry $F(t+u)/F(t)\to e^{su}$ a limitami podílů tříd. Aditivní oprava zasáhne nejvýše jeden lichý vstup v řezu. Zdroj i oprava zmizí po dělení $F(t)\to\infty$. Při $s=\beta$ se nesmí předpokládat doslovné $F(t)\sim C e^{\beta t}$ s $C>0$, které už odporuje počítání v H1. Konstrukce řeší pouze rovnice pro limitní poměry. Nevyrábí kladný celočíselný start, nevynucuje současnou četnost při rostoucím modulu a neslibuje jedinečnost řešení těchto rovnic.

## H3 | Nezávislé odvození logaritmické úspory

Pro centrované součty $S_i=\sum_{l\le i}(B_l-c)$ nezávislých bitů parametru $c$ a pro opačná znaménka platí

$$\Pr(S_i\ge-A-B\ln(1+i),\ 1\le i\le m)\ll_B (A+1)/\sqrt m\qquad (A,B\ge0). \tag{2}$$

Pro $B=0$ zastavme při prvním poklesu pod $-A$, dosažení $\sqrt m$ nebo v čase $m$. Z nulového očekávání je šance horního výstupu nejvýše $(A+1)/(\sqrt m+A+1)$. Pro zastavenou veličinu $Y\in[-A-1,\sqrt m+1]$ použijme $\mathbb E[(Y+A+1)(\sqrt m+1-Y)]\ge0$. Tedy $c(1-c)\mathbb E\tau=\mathbb E Y^2\le(A+1)(\sqrt m+1)$. Pravděpodobnost $\tau=m$ je také požadovaného řádu. Použita jen dvě martingalová zastavení v omezeném čase.

Pro pohyblivou bariéru nechť $\tau$ je první dolní porušení. Hrubá mez s konstantou $A+B\ln(1+i)$ do času $i$ dává $\mathbb E\ln(1+\tau)\ll_B A+1$ součtem ocasů s přírůstky $\le1/(1+i)$. Při $n=\lfloor m/2\rfloor$ dostaneme zastavením v $\tau\wedge n$ odhad $\mathbb E[S_n{\bf1}_{\tau>n}]\le A+1+B\mathbb E\ln(1+\tau)$. Na přeživších použijeme pro dalších $m-n$ kroků konstantní rezervu $S_n+A+B\ln(1+m)\ge0$. Člen s logaritmem krát $\Pr(\tau>n)$ je $O_B(A+1)$ z hrubé meze. Tím platí (2), malé délky pokryje konstanta.

Pro symetrickou podmínku $S_i\ge-A-B\ln(1+\min(i,j-i))$ rozdělme slovo na tři téměř stejné části. Při $S_j\in[-A+h,-A+h+1)$, $h\ge0$ celé, první část stojí $O_{A,B}(j^{-1/2})$, poslední s obráceným pořadím a znaménkem má nutnou rezervu $h+1$ a stojí $O_B((h+2)j^{-1/2})$. Tyto **nutné** podmínky závisejí jen na příslušných krajích. Po fixaci obou výběr středu stojí $O(j^{-1/2})$ z maximální binomické atomové hmotnosti na intervalu délky jedna. Pravděpodobnost konkrétního slova je $2^{-\beta j}(c/(1-c))^{S_j}$. Vydělením dolní mezí této váhy a součtem geometrické řady s faktorem $h+2$ vyjde počet $O_{A,B}(2^{\beta j}j^{-3/2})$. Jde o výčet slov. Nezávislost skutečných parit se nevyžaduje.

Dokažme silnou indukcí $F(j\ln2)\le M2^{\beta j}(j+1)^{-3/2}$. Pro celé $D$ položme $d_i=D+\lceil2\log_2(1+\min(i,j-i))\rceil$. U vstupů s některým $T^i x\le2^{j-d_i}$ sečtěme indukční meze pro každý posun zvlášť. Pro velké $j$ je $d_i\le j/2$ a poměr k cíli nepřesahuje $2^{5/2}2^{-\beta D}\sum_{l\ge1}l^{-2\beta}$. Už $D=8$ stačí z $\beta>0.9$ a integrální majoranty $1+1/(2\beta-1)$. Nejprve fixujeme $D$, potom spodní práh pro $j$, až nakonec $M$. Zbývající vstupy mají každý mezistav nad $2^{j/2}$. Z $\ln(T^i x/x)=S_i\ln3+O(j2^{-j/2})$ tedy $S_i\ge-cd_i-1$. Použijeme předchozí počet s pevnými $A,B$ a jediného zástupce slova do $2^j$. Konstanta této části je nezávislá na $M$, takže se vejde do druhé poloviny po zvětšení $M$ včetně konečného začátku. Zaokrouhlení nahoru dává $F(t)\ll e^{\beta t}t^{-3/2}$.

## H3 | Pohyb parametru

Při $\limsup F(t)/t=\infty$ předpokládejme sporem $\limsup t[P(\beta)-p(t)]<\frac32P'(\beta)$. Zvolme $0<r<3/2$ tak, že $rP'(\beta)$ je ostře nad touto horní limitou. Pro $s(t)=\beta-r/t$ dostáváme $p(t+u)\ge P(s(t))$ na celém $[-b,a]$ pro velká $t$, protože nahrazení $1/(t+u)$ číslem $1/t$ a Taylorův zbytek stojí jen $O(t^{-2})$. H1 s pevným parametrem dává exponenciální dolní růst. Pro $f(w)=F(w)-Lw$ a pevné dost velké $L$ je tedy $f$ nakonec kladná a $Q_{P(s(t))}f(t)\le0$ díky $L[P(s(t))(a+b)-a]>1$ s pevnou rezervou.

Pro $Y_s(t)=e^{st}J_{s,f}(t)$ při pevném $s$ máme
$$\partial_tY_s=sY_s-Q_{P(s)}f/m_s.$$
Ve vyjádření přes $U<w<V$ je integrand $e^{-sw}f(t+w)$ krát obě hustoty. Jeho logaritmická derivace v $s$ v kladné části je $U-\mathbb E_s U+V-\mathbb E_s V-w$, stejnoměrně omezená na pevných intervalech. Proto $|\partial_sY_s|\le C Y_s$. Posuny lokálně integrovatelné funkce jsou spojité v lokální normě $L^1$, což dává spojitost obou parciálních derivací i při skocích počtů. Řetězové pravidlo tedy dává

$$\frac{d}{dt}\ln Y_{s(t)}(t)\ge\beta-r/t-Cr/t^2.$$

Integrací vyjde $Y_{s(t)}(t)\gg e^{\beta t}t^{-r}$, kdežto $Y_{s(t)}(t)\ll F(t+a)\ll e^{\beta t}t^{-3/2}$. Spor dokazuje H3. Orientačně $P(\beta)\simeq0.74456848$, $\frac32P'(\beta)\simeq0.16377482$. K důkazu nejsou potřeba desetinná čísla.

Dokonce pro každé pevné $0<r<3/2$ je eventualita $p(t)\ge P(\beta)-rP'(\beta)/t$ v této větvi nemožná. To ještě nezajišťuje pevný odstup. [Weaver 28 v3, věta 1 a (24)](https://rstation.ai/problems/collatz/papers/28) dává úsporu $3/2$ v obecnější intervalové situaci díky prostotě posunu na jedné dráze. Při převzetí i věty A, (S32), dostaneme takto $F(t)\ll e^{(\beta-\gamma)t}$ a z H1 $p_-\le P(\beta-\gamma)$ (lze zmenšit $\gamma$). Pak je horní limita v H3 dokonce nekonečná. Tato silnější podmíněná cesta se ve vlastním důkazu nikde nepoužila.
