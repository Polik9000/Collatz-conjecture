# Přenos mezi intervaly logaritmů zdrojů

Zde a v [důkazu pro jednotlivé hladiny](HLADINY.md) odvozujeme výsledky z jediného specializovaného analytického vstupu. Čtenář může začít [definicemi a normalizací](NORMALIZACE.md). Index $t$ vždy počítá liché odchody, $q$ i obrazy $U$ jsou kladné liché. Píšeme
$$
s(q)=\ln q/\lambda,\qquad \lambda=\ln(4/3),\quad \delta=\lambda/2,\qquad
\mu_I=\sum_{s(q)\in I}\frac{\delta_q}{q}
$$
pro polouzavřený interval $I$. Zde $\delta_q$ značí bodovou míru. Pro $I=[a,b)$, $a\ge0$, je $\|\mu_I\|_1=\delta(b-a)+O(e^{-\lambda a})$. Všude užíváme součet absolutních hodnot, včetně odhadů rozdílů měr.

## 1. Vstup a krátká dráha

**Vstup T14.** V [Tao, arXiv:1909.03562v7](https://arxiv.org/pdf/1909.03562v7), propozice 1.14, (1.26), (1.27), (1.29), je pro $1\le l\le m$ a libovolné pevné $A>0$
$$
 3^{-m}\sum_{v\bmod 3^m}|\rho_m(v)-\rho_l(v)|\ll_A l^{-A}. \tag{3}
$$
Skutečně redukce náhodné řady modulo $3^l$ zahodí všechny další členy. V Taově oscilaci se tedy odečítá $3^{l-m}$ násobek hrubé pravděpodobnosti. Po převodu na hustoty je to právě (3). Nepodmiňujeme na součet exponentů. Pro argumenty níže stačí v (3) například $A=3$.

**Lemma 1.** Nechť $R$ je dostatečně velké reálné číslo, $I\subset[R/2,10R]$ a $1\le m\le R/100$ celé. Mimo $\mu_I$-hmotnost $O_A(R^{-A})$ platí současně
$$
 |s(U^j q)-s(q)+j|\le R^{2/3}\quad (0\le j\le m),\qquad
 1-W_m(q)\ll R e^{-\lambda R/3}. \tag{4}
$$
Chybu $O_A(R^{-A})$ v tomto lemmatu máme pro každé pevné $A$ bez (3).

**Důkaz.** Při rovnoměrném výběru liché třídy modulo $2^{L+1}$ má slovo kladných exponentů o součtu $B\le L$ pravděpodobnost $2^{-B}$. Jeden krok s exponentem $a$ předepíše jednu lichou třídu modulo $2^{a+1}$ a volné vyšší bity přenese na lichý obraz bijektivně, protože násobí lichým číslem. Indukce dává tvrzení i pravděpodobnost doplňku. Volme $L=\lceil 3R/100\rceil$. Pro nezávislé geometrické exponenty $G_i$ se středem 2 má výjimka z
$$
 \max_{j\le m}\left|\sum_{i=1}^j(G_i-2)\right|
 \le \frac{\lambda}{2\ln2}R^{2/3}
$$
pravděpodobnost $O(R e^{-cR^{1/3}})$. Použijeme pro obě znaménka $\ln\mathbb E e^{u(G-2)}=O(u^2)$ pro malé $u$, $|u|=c'R^{-1/3}$ s dost malým $c'>0$ a součet přes $j$. Dobrá slova se vejdou pod $L$. Ve vrstvě $[Y,2Y)$ od $Y=e^{\lambda R/2}$ výše je počet reprezentantů každé třídy nejvýše $Y/2^{L+1}+1$. Po násobení $1/Y$ a sečtení $O(R)$ vrstev zůstává chyba menší než každá pevná záporná mocnina.

Na dobrých slovech je
$$
 s(U^j q)=s(q)-j-\frac{\ln2}{\lambda}(A_j-2j)-\frac{\ln W_j(q)}{\lambda}.
$$
Poslední člen je nezáporný, takže všechny stavy mají $s\ge R/3$. Nyní $-\ln W_j\le j e^{-\lambda R/3}/3$. To uzavírá (4) bez předpokladu o chování malé části dráhy po čase $m$.

## 2. Společný obraz dvou intervalů

Pro funkci či míru na lichých číslech nechť omezení na $s(v)\in J$ nese index $J$. Definujme
$$
 P_m(I)=(U^m)_*(W_m\mu_I),\qquad
 Q_m(J)=\sum_{s(v)\in J}\frac{\rho_m(v)}v\delta_v.
$$
Pro všechna $v$ je $P_m(I)(v)\le\rho_m(v)/v$ podle (1) v [normalizaci](NORMALIZACE.md). Pro $J\subset [R/3,11R]$ platí
$$
 \|Q_m(J)\|_1=\delta |J|+O(e^{-cR}),\qquad
 \|Q_m(J)-Q_l(J)\|_1\ll_A R l^{-A}\quad(1\le l\le m\le R/100). \tag{5}
$$
V první rovnici má každá ternární třída liché zástupce v kroku $2\cdot3^m$. Součet $1/v$ v jedné třídě má chybu $O(e^{-\lambda R/3})$ proti integrálu dělenému tímto krokem, i na krátkém intervalu. Součet hustot je $3^m$, přičemž $(\ln3)/100<\lambda/3$. Druhý odhad plyne z (3) po vrstvách $[Y,2Y)$ jako v lemmatu 1, nyní s periodou $3^m$.

Lemma 1 dává mimo $I-m$ cenu $O(R^{2/3})$ díky dvěma krajním pruhům v původním intervalu. Uvnitř máme bodovou dominanci a celkové hmotnosti se podle (4), (5) liší o $o(1)$. Tudíž
$$
 \|P_m(I)-Q_m(I-m)\|_1\ll R^{2/3}. \tag{6}
$$
Stejný odhad platí s neopravenou vahou $1/q$. **Pro jednu hladinu** budeme místo (6) potřebovat přesnější jednostranný fakt. Na rozšíření $J\supset (I-m)+[-R^{2/3},R^{2/3}]$ platí
$$
 P_m(I)\le Q_m(J)+e,\qquad e\ge0,\quad\|e\|_1\ll_A R^{-A}. \tag{7}
$$
Zde se platí pouze za skutečně špatná slova, nikoli za pruhy na krajích.

**Pravidlo posunu.** Pro celé $0\le j\le R/1000$ vezmeme $l=\lfloor R/10000\rfloor$. Zdroje z $I+j$ po $l+j$ krocích a z $I$ po $l$ krocích míří na stejný interval $I-l$. Za podmínek lemmatu 1 na oba intervaly se obrazové míry liší v normě o $O(R^{2/3})$ podle (5), (6). Tato cena se nezvětší při přechodu na libovolnou společnou funkci koncového stavu s hodnotami v mírách normy nejvýše jedna. Konkrétně můžeme přenášet následující údaje.

* U pevného cíle $z$ přenášíme váhu $w_z$ a čas prvního zásahu $t_z$ se započtením všech již provedených kroků. Při neúspěchu je příspěvek nulový. Je-li $s(z)<R/3$, (4) vyloučí předčasný zásah s uvedenou výjimkou. Zbývající váhu $w_z(v)$ násobíme jen jednou, protože oprava prefixu už je v $P_m$.
* Pro celé časy $[a,b]$ přenášíme událost, že je v některém z nich zasažen libovolný cíl $y$. Na horním intervalu se testuje $[a,b]$, na dolním $[a-j,b-j]$. Je-li $a\ge j+l$, na společném obraze jde přesně o $[a-j-l,b-j-l]$. Cíl může být velký. Není zapotřebí předpoklad prvního zásahu.
* Lze zároveň nést značku $L_M(q)$, první lichou hodnotu $\le M$ včetně času nula, s výchozí hodnotou 1 při neúspěchu. Pro $s(M)<R/3$ je zachována na dobrých prefixech. Značka má libovolně mnoho hodnot, chyba je společná v normě $\ell^1$. Stejně lze použít zvláštní značku pro neúspěch.

V posledních dvou případech se používá neopravená míra. Přenos o celé $j\le 8R$ se provede po částech nejvýše $\lfloor R/1000\rfloor$. Je jich absolutně omezený počet. Všechny mezilehlé intervaly musí zůstat v $[R/2,10R]$. Pro test návštěvy stačí $a\ge j+l$ pro celkový posun, při každém dílčím kroku snižujeme oba konce testu. Pro samotné značky a hmotnosti můžeme zaokrouhlit necelý posun na celé číslo za cenu $O(1)$ v krajích s případným nepatrným rozšířením výchozího rozsahu. U časových testů dále používáme výhradně celé posuny.

## 3. Oba průměry bez individuální věty o hodinách

**Věta 1.** Pro každý předem zvolený lichý cíl $z$ existuje $D_z\in[0,1]$ v logaritmickém smyslu a
$$
 B(N)/N\longrightarrow\delta D_z,\qquad H^*(N)/N\longrightarrow\delta D_z. \tag{8}
$$
Při absenci návratu je $H^*=H$, což dokazuje i požadovanou jednostrannou mez (T). Důkaz používá T14 a elementární počítání. Nepoužívá inverzní zákon, (V), dolní mez ani předem známou limitu hustot.

**Důkaz.** Pro dyadická celá $R=2^i$ položme
$$
 p_R=\frac{1}{\delta R}\sum_{R\le s(q)<2R,\ t_z(q)<\infty}
                \frac{w_z(q)}q\delta_{t_z(q)},\qquad d_R=\|p_R\|_1 .
$$
Označme $\theta_j$ posun časového indexu o $+j$. Rozdělme $[2R,4R)$ na dva intervaly délky $R$. Jsou to posuny $[R,2R)$ o $R$ a $2R$. Pravidlo posunu proto dává pro dost velká $R$ vzhledem k $z$
$$
 \left\|p_{2R}-\tfrac12\big((\theta_R)_*p_R+(\theta_{2R})_*p_R\big)\right\|_1
 \ll R^{-1/3}. \tag{9}
$$
Zejména $d_R$ má na dyadické škále limitu $D\in[0,1]$ se zbytkem $O(R^{-1/3})$. Na každém z $J$ stejných dílů $[R,2R)$ pro pevné dyadické $J$ je po dělení $\delta R$ hmotnost $d_R/J+O_J(R^{-1/3})$ opět posunem. Monotónnost a pak $J\to\infty$ dávají
$$
 \sup_{0\le u\le1}\left|\frac{\sigma\{R\le s(q)<R+uR\}}{\delta R}-uD\right|\to0.
$$
Sečtením úplných dyadických intervalů a posledního dílu vyjde první limita. Případná rovnost v pravém kraji stojí nejvýše jeden člen. Dyadické doplnění sudých zdrojů podle [normalizace](NORMALIZACE.md) identifikuje $D=D_z$.

Totéž pro časový řez plyne přímo z (9). Pro pevné dyadické $R_0$ a $R=2^n R_0$ se chyba po iteraci sečte na $O(R_0^{-1/3})$, protože průměr dvou posunů je kontrakce v $\ell^1$. Ideální míra je průměr $2^n$ kopií $p_{R_0}$ posunutých o
$$
 R-R_0+jR_0,\qquad 0\le j<2^n.
$$
To je binární rozvoj posloupnosti voleb. Pro každý bod konečné podpory $p_{R_0}$ mají takto posunuté časy dělené $R$ distribuční funkci konvergující stejnoměrně k distribuční funkci rovnoměrného zákona na $[1,2]$. Žádná mez na největší čas společná všem $R_0$ není nutná. Nejprve $n\to\infty$, pak $R_0\to\infty$ tedy dávají
$$
 \sup_{u\in\mathbb R}|p_R((-\infty,uR])-D_z\min(1,\max(0,u-1))|\to0. \tag{10}
$$
Do $s(q)\le 20N$ nyní součet chyb krát $\delta R$ činí $o(N)$, vezmeme-li celé dyadické intervaly až k první hranici nad $20N$. Hlavní členy odpovídají délkám průniků s $[0,N]$. Nad hranicí je při prvním zásahu v čase nejvýše $N$ cena $o(1)$, neboť $20\lambda>6\ln2$ a pro pevné $z$ stačí řez $z2^{6N}$ z [normalizace](NORMALIZACE.md). Počáteční konečná část stojí $O_z(1)$ pro pevný počáteční řez. Tím je dokázána druhá limita. Toto srovnání rozdělení neodvozuje shodu dvou veličin na jedné cestě ze shody jejich marginálních zákonů.

## 4. Rozptýlení první malé hodnoty

**Lemma 2.** Pro $M\to\infty$ platí
$$
 \limsup_{X\to\infty}\ \max_b\frac{2}{\ln X}
 \sum_{\substack{q\le X\ {\rm liché}\\L_M(q)=b}}\frac1q
 \ll (\ln M)^{-1/3}. \tag{11}
$$
Stejná mez platí pro limsup maximální hmotnosti značky na intervalech $[R,2R)$ po dělení $\delta R$. Stačí dyadická $R$. Výchozí hodnota 1 zahrnuje i selhání.

**Důkaz.** Položme $S=s(M)$ a začněme v intervalu $[1.001S,1.002S)$. Na dobré části (4) pro $m=\lceil0.003S\rceil$ je překročení hranice dolů zaručeno do $m$ kroků. Pro danou hodnotu $b$ a krok $j\le m$ je počet zdrojů na této části nejvýše $2^{\lceil 3S/100\rceil}$, protože tolik stačí na všechna slova kladných exponentů s příslušnou mezí na jejich součet, včetně prázdného. Slovo a $b$ určují nanejvýš jeden zdroj. Po násobení $e^{-1.001\lambda S}$ a součtu přes $j$ jde o exponenciálně malou hmotnost. Špatná část má cenu $O_A(S^{-A})$.

Rozdělme $[4S,8S)$ na 4000 intervalů stejné délky $0.001S$. Každý je posunem výchozího intervalu. Při přenosu s parametrem $R=S$ musíme ověřit zachování značky zvlášť, protože hranice má souřadnici $S$. Při každém dílčím posunu je dolní interval alespoň na $1.001S-O(1)$, horní je o dílčí posun výše. Oba dobré prefixy končí a po celou dobu zůstávají nad $1.001S-\lfloor S/10000\rfloor-S^{2/3}-O(1)>S$. Posun tedy funguje i zde. Celková hmotnost každé značky na $[4S,8S)$ je $O(S^{2/3})$.

Pro $R=4S,8S,\ldots$ přejdeme opět ze spodního intervalu na dva horní jako v (9), nyní bez posunu hodnot značky. Na normalizovaných mírách stojí každý přechod $O(R^{-1/3})$. Zaokrouhlení obou posunů mění normalizované míry nejvýše o $O(1/R)$. Součet je $O(S^{-1/3})$. Zahrnutí posledního neúplného intervalu do celého a vynechání konečného začátku v limitě dokazuje (11). Libovolný vysoký $[R,2R)$ se pokryje nejvýše dvěma z použitých intervalů srovnatelné délky. Žádné tvrzení o průchodu každého jednotlivého zdroje se nepoužilo.
