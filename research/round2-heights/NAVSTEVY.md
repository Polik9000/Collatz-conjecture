# 4. Délka lichých běhů po návštěvě výškových intervalů

**Hlavní výsledek pro 5.22.** Na jedné pevné unikající kladné dráze zvolme pro každý horizont až $\lfloor N^{1/10000}\rfloor$ intervalů šířky nejvýše $N^{1.06001}$, kdekoli a třeba až podle pozorované dráhy. Sledujme časy $t<N$, jimž nejvýše $\lfloor\lceil1.06001\log_2N\rceil/10\rfloor$ kroků zpět předcházela návštěva jejich sjednocení, včetně času $t$ samotného. Horní hustota časů z této skupiny, které leží v lichém běhu plné délky alespoň $d_N$, je **menší než $0.0151$**. Platí to tedy i pro označené vstupy v této skupině. Požadovaný práh $(2\log_3 2-1)/16$ je větší než $0.01636$.

Mimo popsanou skupinu odhad všech označených časů chybí. Níže je obecnější nerovnost, její důkaz, převod na $W,Q$ a konkrétní překážka.

## N1. Přesná hloubka a hodiny

Fixujme $n\ge1$, konečnou množinu prvočísel $S$ (i prázdnou) a celé $r\ge2$ před limitou v $N$. Čas $t$ je čas zkrácené mapy $T$, $x_0=n$. Bod je označen, pokud $2^D\mid x_t+1$. Píšeme $H_D(N)$ pro počet těchto časů v $[0,N)$. Podle [5.22 §1](../../docs/phase5.22-report.md) přesně, s přejmenováním kolidujících konstant, je

$$
\begin{gathered}
c=\log_3 2,\quad c_w=2c-1,\quad \lambda=\log_2 3,\quad
\beta=H_2(c),\quad \sigma=\beta-1/400,\quad \alpha=H_2(3/5),\\
z=\ln(3N),\quad m=|S\setminus\{2\}|,\quad
u_0=(1/\alpha-1)/4,\quad \delta_0=\frac{c_wu_0}{64(1+m^2)\ln3},\\
\epsilon=\min(u_0,\delta_0\ln2/2),\quad b_0=4m^2\ln3+2\ln2,\quad
\eta=\min\left(\frac{\epsilon}{4\ln2},\frac{c_w\epsilon}{32b_0}\right),\\
h=\lfloor\eta z\rfloor,\quad
K=\left\lfloor\frac{c_w(h+1)}{8r^2}\right\rfloor,\quad
D=d_N=\left\lfloor\frac{K+1}{2}\right\rfloor .
\end{gathered}
$$

Hloubka nula značí všechny vstupy a vyskytuje se jen přechodně. Z podlah plyne $D=c_w\eta z/(16r^2)+O(1)\to\infty$. Máme $\alpha>0.96$ (umocni $2^{5\alpha}=3125/108$ na pátou), tedy $\epsilon<1/64$. Proto

$$
\lim \frac{D\ln2}{\ln N}=\frac{c_w\eta\ln2}{16r^2}
\le\frac{c_w^2\epsilon}{64\cdot16r^2}<10^{-5}. \tag{27}
$$

Pro $D\ge1$ značí $R_D(N)$ počet vstupů do času $N$ bez konce ve všech maximálních lichých bězích plné délky alespoň $D$. Délka běhu od $x$ je přesně $k=v_2(x+1)$, neboť při lichém kroku $Tx+1=3(x+1)/2$. Při pozorovaných $\ell\le k$ místech od začátku je označeno $\min(\ell,(k-D+1)_+)$, tedy $H_D\le R_D$. Plnou délku čteme i přes okraj. Na periodickém ocasu jsou délky omezené a nakonec $H_D=R_D=0$. Dále předpokládáme neopakující se dráhu.

## N2. Věta o době strávené v dlouhých bězích po zásahu

Zvolme pevné $A>0$, $0\le\tau<1$, $0\le\theta<1$ a $\xi$ tak, aby

$$
A\log_2(3/2)<\xi\le A,\qquad \tau+\sigma\xi<1.
$$

Položme $J=\lceil A\log_2 N\rceil$, $l=\lfloor\theta J\rfloor$. Pro každé $N$ může $\mathcal I_N$ být libovolné sjednocení nejvýše $N^\tau$ intervalů šířky nejvýše $N^A$. Definujme

$$
\mathcal C_N=\{0\le t<N:\ \exists i\in[\max(0,t-l),t]\cap\mathbb Z,\ x_i\in\mathcal I_N\}.
$$

Značme $R_D(N;\mathcal C_N)$ omezení $R_D(N)$ na tyto časy. Pro libovolné $D=D(N)\to\infty$ platí stejnoměrně v poloze intervalů

$$
\limsup_{N\to\infty}\frac{R_D(N;\mathcal C_N)}{N}
\le
\frac{\left[\beta-(1-\tau)/A+\frac{L_2}{\lambda}(1-\xi/A)\right]_+}
{(1-\theta) B_2},\qquad
L_2=\log_2\frac{c}{1-c},\quad B_2=\log_2\frac1c.
\tag{28}
$$

**Důkaz, krok 1. Obrazy s malým počtem jedniček.** Pro každý čas $i<N$ se stavem v $\mathcal I_N$ uvažujme následujících $J$ vstupů včetně tohoto, bez ohledu na pravý okraj. Nechť $q$ z nich je lichých. Za výjimečné označme začátky s

$$
\lambda q-J<-(A-\xi)\log_2 N.
\tag{29}
$$

Pro jeden vstupní interval a pevné $q$ leží koncové obrazy v intervalu šířky nejvýše

$$
3^q2^{-J}N^A+(3/2)^J=O(N^\xi),
$$

podle afinní identity a předpokladu na $\xi$. Při společném posunu $J$ jsou obrazy na dráze různé. [Věta D](DVA_BLOKY.md) tedy omezuje počet výjimečných začátků i po součtu přes intervaly a přes $q$ na $O((J+1)N^{\tau+\sigma\xi})=o(N/J)$. Pro ostatní

$$
q/J\ge c-\frac{1-\xi/A}{\lambda}. \tag{30}
$$

**Krok 2. Cena zakrytých jedniček.** V délce $J$ vyznačme maskou všechna místa v lichých bězích plné délky alespoň $D$. Mohou zasahovat oba kraje. Každý vnitřní takový běh má délku alespoň $D$, takže maska má nejvýše $\lfloor J/D\rfloor+2$ souvislých kusů. Jejích možných tvarů je $2^{o(J)}$, protože vybereme nejvýše $2\lfloor J/D\rfloor+4=o(J)$ okrajů z $J+1$. To plyne z binomické meze $\sum_{i\le p n}\binom ni\le 2^{nH_2(p)}$ pro $p\le1/2$ použitím vah $p^i(1-p)^{n-i}$. Není třeba znát pokračování z krátkého slova, stačí sjednocení přes všechny tyto masky.

Pro danou masku s $j$ zakrytými místy musí na všech být jednička. Ostatním bitům přiřaďme pomocnou součinovou váhu s parametrem $c$. Slovo má záporný dvojkový logaritmus váhy

$$
-(q-j)\log_2 c-(J-q)\log_2(1-c)
=J\beta-L_2(q-cJ)-j B_2. \tag{31}
$$

Součet vah pro danou masku je nejvýše jedna. Mimo (29) může být pro $j\ge u J$ dohromady nejvýše

$$
2^{J[\beta+(L_2/\lambda)(1-\xi/A)-u B_2]+o(J)}
$$

slov, i s volbou masky. Jediné slovo určí vstup modulo $2^J$, tedy nejvýše dva zástupce v každém vstupním intervalu včetně možných obou konců. Stavy jsou různé. Zvolíme-li $u$ ostře nad kladnou částí čitatele (28) dělenou $B_2$, vyjde i po násobení $2N^\tau$ počet $O(N^{1-\delta})$ pro nějaké $\delta>0$. Celkem tedy až na $o(N/J)$ začátků v $\mathcal I_N$ má každé takové okno méně než $uJ$ vstupů z dlouhých běhů. Vahou jsme pouze počítali slova.

**Krok 3. Pokrytí časů.** Vyberme první zásah $\mathcal I_N$ před $N$, potom vždy první zásah nejméně $J-l$ kroků po předchozím vybraném. Je jich nejvýše $1+N/(J-l)$. Nevybraný zásah je nejvýše $J-l-1$ kroků za vybraným, takže i všech $l$ dalších pozic leží v jeho okně délky $J$. Tato okna tedy pokryjí $\mathcal C_N$. Překryvy mohou horní mez jen zvětšit. Výjimečná okna stojí dohromady $o(N)$, ostatní nejvýše $uJ(1+N/(J-l))$. Po dělení $N$ a limitě necháme $u$ klesnout k uvedenému prahu. Tím je (28) dokázáno. I poslední useknuté okno má započítány jen časy před $N$, v důkazu jsme ho shora odhadli pomocí celé délky.

**Konečný dosah.** Dokonce stačí libovolná rodina s různými prvními $N$ vstupy v každém řádku, při $N\to\infty$. Na konci prvního kroku vynechme posledních $J$ začátků, aby i $J$-té obrazy ležely mezi prvními $N$ stavy. Použijme konečný důsledek (D') z D6 na intervaly šířky $O(N^\xi)$. Celkový přídavek je $O(J+(J+1)N^\tau\log N)=o(N/J)$, protože $\tau<1$. Krok 2 potřebuje pouze různé vstupy, přes okraj se maska může doplnit z libovolného skutečného pokračování. Pro cílovou nerovnost na jedné dráze zůstávají $n,S,r$ pevné.

**Konkrétní čísla.** Bereme $A=1.06001$, $\tau=0.0001$, $\xi=1.0552$, $\theta=0.1$. Pak $\tau+0.9475\xi=0.999902<1$. Použijeme $\beta<0.95$, $L_2<0.78$, $1/\lambda<0.631$, $B_2>0.66$ z $c<0.631$ umocněním. Pravá strana (28) je nejvýše

$$
\frac{0.95-(1-0.0001)/1.06001+0.78\cdot0.631(1-1.0552/1.06001)}
{0.9\cdot0.66}<0.0151. \tag{32}
$$

Tento odhad je na trvání celých běhů uvnitř výběru, včetně jejich neoznačených konců. Samotná (D) by při této šířce nestačila, protože $\sigma\cdot1.06001>1$.

## N3. Co zůstává nad prahem 5.22

Použijme již přesné $D=d_N$. Z (27) se vejdou například všechna pásma

$$
u<(x+1)/2^D\le u+N^{1.06}
$$

pro libovolná $u\ge0$, až $N^{1/10000}$ takových pásem současně. Výběr je jednotný pro daný horizont. Bezprostřední důsledky jsou následující.

1. Pro $x_t+1\le 2^D N^{1.055}$ je počet dokonce $O(N^{0.9997})$ ze samotné (D), neboť $0.9475\cdot1.05501<0.9997$. Totéž platí pro jedno posunuté pásmo stejné šířky kdekoli. Pro srovnání M 5.24 dosáhla $25/24$ s exponentem $0.999$ a B–V s E §1 dosáhly $21/20$ s exponentem $0.999$.
2. Při větší šířce $N^{1.06}$ v kofaktoru dostáváme (32), nikoli tvrzení o nulové hustotě. Pokud $\limsup H_D(N)/N\ge c_w/16$, vyberme posloupnost realizující tuto horní limitu. Pro **jakoukoli** uvedenou volbu intervalů má na této posloupnosti podíl označených časů mimo $\mathcal C_N$ dolní limitu alespoň
   $$c_w/16-0.0151>1/800.$$
   Platí to i po výběru intervalů s největším pokrytím. Vezmeme-li mezi nimi $(0,N^{1.06001}]$, byl každý z těchto vstupů po celé předchozí okno délky $l+1$ včetně sebe nad $N^{1.06001}$, až na počátečních $l=o(N)$ časů. Navíc v dalších $D$ krocích probíhá přesný vzestup $x_{t+j}+1=(3/2)^j(x_t+1)$ pro $0\le j\le D$.
3. Pro upravenou výšku z 5.22 pišme $L_t=\ln n+q_t\ln3-t\ln2$ s $q_t$ počítaným před časem $t$, $s_t=\sum_{p\in S}v_p(x_t)\ln p$, $A_t=L_t-s_t$. Z O1 v [obálkách](OBALKY.md) platí $\ln x_t\le L_t+C_n$. Pro liché vstupy s $s_t>v$ při $m>0$ vyberme liché prvočíslo přispívající více než $v/m$. U dvou po sobě vybraných vstupů stejné barvy ve vzdálenosti $j$ dělí menší mocnina prvočísla kladný zbytek $R$ přechodového slova, protože první bit je lichý. Tedy $v/m<\ln R<j\ln3$. Součet vzdáleností za každou barvu je nejvýše $N$, takže výjimek je nejvýše $m+m^2N\ln3/v$. Při $m=0$ nejsou žádné. Pro $v=\ln z$ tím u všech až na $o(N)$ z uvedených vysokých značek dostáváme
   $$A_t>1.06001\ln N-\ln z-C_n.$$
   Tato poslední nerovnost platí v označeném čase. V předchozím okně jsme prokázali mez pro skutečnou výšku, bez odečtení prvočísel.

## N4. Přechody mezi běhy jsou samostatná otázka

Číslujme maximální liché běhy od $t_0=v_2(n)$, délky $k_i$, vlna znamená $k_i\ge2$. Položme $J_i=\min(A_{t_i},A_{t_{i+1}})$ s příštím skutečným začátkem i za horizontem a i u jednoprvkového následníka. $G_N$ obsahuje časy $0\le t<N-h$ ve vlně s $J_i>(1+\epsilon)z$ a $A_v>(1+\epsilon/2)z$ pro celé $v$ od $t$ do $t+h$. Počet pozdějších začátků **vln** v $(t,t+h]$ označme $B(t)$. V $G_N$ počítejme jako $Q$ případy $B(t)\ge r$ a jako $W$ případy $B(t)<r$ s $k_i>K$.

Z [M 5.22, §§1–3](../../docs/phase5.22-report.md) používáme jako zvláštní vstup $\liminf |G_N|/N\ge5c_w/8$ a mez $|G_N|-Q-W\le c_wN/8$ pro velká $N$. Jejich důkaz se opírá o 5.18–5.20. Pro samotné (28) nejsou potřeba. Z $2D\le K+1$ a přesného ořezu z N1 plyne v každé vlně přispívající do $W$ alespoň polovina pozorované délky označená. Proto $W\le2H_D(N)$, aniž bychom museli za značky považovat přímo dobré počátky.

* Na každé posloupnosti koncentrace $W\ge c_w N/8$ zůstává v týchž vlnách mimo $\mathcal C_N$ alespoň $(c_w/16-0.0151-o(1))N$ označených vstupů a mimo $\mathcal C_N$ také alespoň $(c_w/8-0.0151-o(1))N$ samotných počátků započtených ve $W$. Druhý závěr užívá (28) pro **celé** dlouhé běhy.
* Označme $U_N$ počet časů z $R_D(N)$ mimo $\mathcal C_N$. Protože $W$ je podmnožinou časů v takových dlouhých bězích před rozdělením, máme
  $$\liminf Q/N\ \ge\ c_w/2-0.0151-\limsup U_N/N.$$
  Alternativně přímo $\liminf Q/N\ge c_w/2-2\limsup H_D(N)/N$. Z úplného přísného cíle by tedy plynulo zejména $Q\ge c_wN/4$ nakonec.
* V každém okně započteném v $Q$ má prvních $r-1$ pozdějších vln svůj bezprostřední další **běh** rovněž v okně, protože ještě následuje další vlna. Oba konce leží nad $(1+\epsilon/2)z$. Jeden pozdější začátek vidí nejvýše $h$ počátků. Při $h\ge1$ je tedy alespoň $(r-1)Q/h$ různých takto zajištěných přechodů. U poslední pozdější vlny druhý konec zaručen není. Ani tento počet přechodů nedává potřebnou horní mez na přebytek z 5.18.

## N5. První chybějící krok a záporná kontrola

K přísnému cíli by nyní stačilo pro každou takovou pevnou dráhu najít pokrytí z N2 s horní hustotou **označených** časů mimo $\mathcal C_N$ nejvýše $1/800$. To zůstává otevřené. Záměna libovolného umístění malého počtu intervalů za pokrytí všech výšek je neplatná. Při oknech rozšířených na délku $\log_2 x_t\gg\log N$ už (31) samo nezaplatí vyloučení lineárně mnoha návštěv. Množina může být rozptýlená vysoko nad všemi polynomiálními prahy. Kritická fáze v O5 se týká všech časů do výšky, nikoli výšek prvních $N$ časů.

**Rodina konečných cest.** Tuto překážku lze ilustrovat i po ustálení binárního reprezentanta, s cenou počátečního úseku. Upravíme [M 5.24, větu 2](../../docs/phase5.24-report.md). Pro liché $k\to\infty$ zvolme $y=2^k-1$, jednotku modulo 3, a $q=\lceil(k+\lfloor\sqrt k\rfloor)c\rceil$. Od $y$ proveďme $q$ inverzních kroků na lichých číslech. Pro aktuální $v$ existuje $1\le e\le4$ s $2^e v\equiv4$ nebo $7\bmod9$. První vhodná parita exponentu dá $1\bmod3$ v kroku 1 nebo 2 a přidání dvou násobí čtyřmi, takže obě možnosti nemohou dát $1\bmod9$. Předchůdce $(2^e v-1)/3$ je kladná lichá jednotka a v $e$ krocích $T$ s jediným lichým vstupem dojde do $v$.

Výsledný start $n_k$ dojde do $y$ v čase $t=\sum e\le4q$, s $n_k<2^t y/3^q\le2^{t-\lfloor\sqrt k\rfloor}$. Nejmenší kladný reprezentant zdroje modulo $2^j$ je tedy trvale $n_k$ už od $j=t-\lfloor\sqrt k\rfloor$. Od kotvy vezměme jen $j_k=\lfloor k/4\rfloor$ dalších vstupů a $N=t+j_k$. Až do času $N$ jsou stavy různé pro všechna velká $k$. Opakování do $t$ by přineslo dřívější výskyt $y$, ale návrat do $y$ potřebuje alespoň $k$ lichých kroků díky přísnému vzestupu a $q<k$. Kdyby se stav v čase $t+j$ s $0<j\le j_k$ vyskytl už před kotvou, musel by od tohoto dřívějšího výskytu před dosažením menšího $y$ proběhnout celý zbývající vzestup délky $k-j>q$. V předehře je však pouze $q$ lichých vstupů. Uvnitř vzestupu je různost přímá.

Všech $j_k$ pozic je nakonec označených, protože $d_N=O(\log k)$. Sousední stavy na vzestupu jsou vzdáleny alespoň $2^{k-1}$, takže každý interval z N2 zasáhne nanejvýš jeden. Prvních $l$ míst může vidět nízký čas z předehry, ostatní kryté pozice stojí nejvýše $(l+1)N^{1/10000}=o(k)$. Mimo pokrytí tedy zbývá podíl značek s dolní limitou alespoň $1/(16c+1)>c_w/16$. Přitom $n_k+1\ge(2/3)^q2^k\to\infty$ podle inverzních kroků. Tento příklad vyvrací příslušnou uniformní konečnou náhradu založenou na různých stavech a ustálení. Start se mění, proto nejde o protipříklad pro jednu dráhu ani o zjištění její asymptotické hustoty.

## N6. Která část atomu u −1 může pocházet z pokrytých časů

Vrátíme se k **jednomu pevnému** unikajícímu startu. V [M 5.23](../../docs/phase5.23-report.md) se sledují slabé limity pravděpodobností $\nu_N=N^{-1}\sum_{t<N}\delta_{x_t}$ na $\mathbb Z_2$. Pro libovolné výběry z N2 dejme

$$
\gamma_N=\frac1N\sum_{t\in\mathcal C_N}\delta_{x_t},
\qquad \zeta_N=\nu_N-\gamma_N.
$$

Normalizace je stále celým $N$. Podposloupnost se společnými limitami $\nu,\gamma,\zeta$ získáme diagonálně na třídách modulo $2^j$. Konzistentní váhy těchto tříd určují míry na kompaktní $\mathbb Z_2$ a spojité funkce se stejnoměrně aproximují funkcemi na konečných rozkladech.

**Pevné hloubky.** Označme pravou stranu (28) jako $b_{\rm cov}$. Potom dokonce

$$
\lim_{D\to\infty}\limsup_{N\to\infty}
\sup_{\mathcal I_N}\frac{R_D(N;\mathcal C_N)}N
\le b_{\rm cov}. \tag{34}
$$

Levá strana existuje z monotonie. Kdyby byla větší, pro $D=j\to\infty$ bychom našli rostoucí $N_j$ a povolené výběry s porušením o pevnou rezervu. V (28) vezměme hloubku $j$ na $[N_j,N_{j+1})$, na ostatních horizontech doplňme výběry libovolně. To dává spor. Tato úvaha používá důkaz pro **každou** rostoucí hloubku. Ze samotné meze pro $d_N$ by (34) neplynulo.

Pro pevné $D\ge1$ je $-1+2^D\mathbb Z_2$ současně otevřená i uzavřená množina. Její $\gamma_N$-hmotnost je nejvýše $R_D(N;\mathcal C_N)/N$. Nejprve pošleme $N$ do nekonečna na podposloupnosti a pak $D\to\infty$. Z (34)

$$
\gamma(\{-1\})\le b_{\rm cov},
\qquad
\zeta(\{-1\})\ge \nu(\{-1\})-b_{\rm cov}. \tag{35}
$$

Při $\theta>0$ jsou obě části invariantní vůči $T$. Množina $\mathcal C_N$ je totiž sjednocení časových intervalů délky $l+1$ oříznutých na pravém kraji. Po spojení je jich nejvýše $1+N/(l+1)$. Na každý z nich stojí posun součtu spojité funkce nejvýše dvojnásobek její normy. Po dělení $N$ chyba mizí a $T$ je na $\mathbb Z_2$ spojitá. Pro celou $\nu_N$ je jen jeden interval. Totéž tedy platí i pro rozdíl v limitě.

V konkrétní volbě (32) existuje pevné $D_0$ takové, že pro všechna dost velká $N$ je i $R_{D_0}(N;\mathcal C_N)/N<0.0151$, jednotně ve výběru. Pokud nějaká $\nu$ má v $-1$ atom alespoň $c_w/16$, přes $1/800$ hmotnosti celé pravděpodobnosti zůstává přímo v atomu invariantní části $\zeta$. Z toho pro předepsanou rostoucí hloubku dolní mez neodvozujeme. Pro ni má N3 samostatný předpoklad.

## N7. Logaritmická výška a nulová střední změna na rozšířeném pokrytí

Následující omezení nepotřebuje D a dovoluje větší rozsah. Zvolme pro každé $N$ sjednocení $B_N$ nejvýše $k_N=o(N)$ omezených intervalů **na ose logaritmů** o celkové délce $o(N)$. Můžeme počítat libovolnou množinu časů $C_N\subset\{t<N:\ln x_t\in B_N\}$. Nahradíme v definici $\gamma_N$ množinu $\mathcal C_N$ tímto $C_N$. Pro každou společnou limitu $\gamma,\nu$ existuje konečná nezáporná invariantní míra $\omega$ taková, že

$$
\gamma\le\omega\le\nu,\qquad
\int\varphi\,d\omega=0,\qquad
\varphi(x)=\ln3\cdot\mathbf1_{x\ {\rm liché}}-\ln2. \tag{36}
$$

Konkrétně lze pokrýt zásahy až $o(N/\ln N)$ libovolně posunutých intervalů šířky nejvýše $N^A$ pro libovolné pevné $A>0$ a všechny časy do vzdálenosti $O(\ln N)$ před nimi i po nich. Po protnutí s $[1,\infty)$ má logaritmický obraz každého intervalu délku nejvýše $\ln(1+N^A)$, každý krok změní logaritmus nejvýše o $\ln2$. Stačí rozšířit každý obraz na obě strany o příslušný počet kroků krát $\ln2$. To zahrnuje i všechny výběry N2.

**Důkaz.** Pišme $y_t=\ln x_t$. Zvolme $w_N\to\infty$ s $k_Nw_N=o(N)$, například $\sqrt{N/(k_N+1)}$. Dejme

$$
f_N(y)=\left(1-\operatorname{dist}(y,B_N)/w_N\right)_+,\qquad
G_N^*(y)=\int_{-\infty}^y f_N(v)\,dv
$$

s $f_N=0$ pro prázdnou množinu. Funkce $f_N$ je mezi nulou a jednou, je rovna jedné na $B_N$ a má Lipschitzovu konstantu nejvýše $1/w_N$. Tedy $0\le G_N^*\le |B_N|+2k_Nw_N=o(N)$. Protože $|y_{t+1}-y_t|\le\ln2$,

$$
\left|G_N^*(y_{t+1})-G_N^*(y_t)-f_N(y_t)(y_{t+1}-y_t)\right|
\le\frac{(\ln2)^2}{2w_N}.
$$

Sečtením a dělením $N$ získáme nulovou limitu vážené změny. Podle O1 je $y_{t+1}-y_t=\varphi(x_t)+r_t$ s $\sum r_t<\infty$. Stačila by i mez $O(\ln N)$ pro prvních $N$ různých kladných vstupů. Zvažme míry $\omega_N=N^{-1}\sum_{t<N} f_N(y_t)\delta_{x_t}$. Máme $\gamma_N\le\omega_N\le\nu_N$ a $\int\varphi\,d\omega_N\to0$. Při testu invariance spojitou funkcí $g$ stojí oba konce a změny vah dohromady nejvýše

$$
\|g\|_\infty(2/N+\ln2/w_N).
$$

Libovolná další podposloupnost s limitou $\omega$ tak dává (36), neboť $\varphi$ je spojitá. Nulový průměr je pro rozšířené váhy. Na samotné $\gamma$ jej bez dalšího požadovat nelze.

**Důsledky.** Označme $p_\nu=\nu(1+2\mathbb Z_2)$, tedy časovou hodnotu v podposloupnosti. Podle (36) má $\omega$ lichou část $c\|\omega\|$ a sudou část $(1-c)\|\omega\|$, kde norma značí celkovou hmotnost. Odtud

$$
\|\gamma\|\le\frac{1-p_\nu}{1-c},\qquad
\gamma(\{-1\})\le\frac{c(1-p_\nu)}{1-c}.
$$

Pokud je $\nu$ ergodická a $p_\nu>c$, je dokonce $\gamma=0$. Skutečně ergodická pravděpodobnost je extrémní mezi invariantními pravděpodobnostmi. Zde to lze vidět přímo. Pro $h=d\omega/d\nu$ je $0\le h\le1$. Invariance dává $\int h(h\circ T)\,d\nu=\int h^2\,d\nu=\int (h\circ T)^2\,d\nu$, tedy $h=h\circ T$ skoro všude. Ergodicita činí $h$ konstantní a (36) ji pak nutí k nule. Na celé posloupnosti s touto limitou je tedy $|C_N|=o(N)$ jednotně ve výběrech s danými mezemi rozsahu, jinak bychom vybrali nenulovou limitu $\gamma$.

To je omezení polohy hmoty, slučitelné i s $\nu=\delta_{-1}$. Ergodicita ani kladná střední změna se pro obecnou limitu nepředpokládají. M 5.23, věta 5, dává pro celou limitu jen nezápornost střední změny. Dokud zůstává možnost úniku hmoty mimo pokrytí, není tím rozhodnuta velikost celého atomu.
