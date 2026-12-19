# S | Okna bez menšího návštěvníka

Posuzuji [X, SURVIVAL](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/SURVIVAL.md) včetně [E1, lemmat 1–3](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/SURVIVAL.md). Všechna $L,J$ jsou celá, $X=2^L$, $r=J+1$, $j=L-3r$, $\lambda=9/8$, $c=\log_3 2$, $\beta=H_2(c)$. Množina $P$ obsahuje kladná lichá $p$ s $a(p)=v_2(3p+1)\in\{2,3\}$. Okno od $y=U(p)$ zahrnuje i výsledek $J$-tého odchodu s $a\ge2$. Zakázaný návštěvník je $m\in P$, $m<p$, v kterémkoli čase $U$ včetně nuly.

## Oba okraje a volba nejmenšího zdroje

Vezměme $X\le y<2X$, $y\equiv1\bmod3$, $y=8^rv-5$. Potom $p=(4y-1)/3$ je pro velká $L$ liché v $(X,4X)$ s $a(p)=2$. Při $0\le i<r$ platí $y_i=\lambda^i(y+5)-5\equiv3\bmod8$. Následují bity 110 a $T^3 y_i=y_{i+1}$. Odchod z $y_i$ má exponent 1, vrchol $(3y_i+1)/2$ má exponent aspoň 2, pro $i<J$ přesně 2 z lichosti $y_{i+1}$. Poslední bod okna je $y_J$, stále s exponentem 1. Pomocný $z=y_r=9^rv-5$ už smí být sudý. V čase nula není návštěva možná, protože všechny vrcholy převyšují $p$ a ostatní body okna nejsou v $P$. **Bez bloku navíc** selže přesně tento krok. Pro $p=57$, $y=43=8\cdot6-5$, $J=1$ končí okno v $U^2(43)=49\in P$, tedy menší $m=49$ jej zasahuje v čase 0.

Každý pozdější zásah by z $U(m)\le(3m+1)/4<y$ vedl až do $z$ na hodinách $T$. Stačí vyloučit všechny kladné zdroje $s<y$ dosahující $z$. Pokud existují, zvolíme nejmenší takový $s$ a jeho první zásah v čase $k$. Protože $s<y<z$, je $k>0$, $s$ liché a do zásahu žádný stav neklesne pod $s$. Tento výběr se provádí **před** dělením cest podle délky.

## Krátký příchod a společný modul

Pro $L/100\le r\le0.017L$ položme $K=L-10$, pro $r<L/100$ vezměme místo toho $K=L-\lceil3\log_2 L\rceil$ jako v E1. Při $k\le K$ pišme $G=3^q/2^k$, kde $q$ počítá liché kroky. Kdyby $G<\lambda^r$, z $z\le Gs+(3/2)^k$ plyne $s>y-(3/2)^K\ge X/2$ pro velká $L$. Ze součinu poměrů a minimality plyne $\lambda^r<z/s\le G\exp(K/(3s))$. Kladná mezera $1-G/\lambda^r$ by byla $O(L/X)$. Přitom

- pro $q\ge2r$ nutně $k>3r$ a mezera je alespoň $2^{3r-K}$,
- pro $q<2r$ a $k\ge3r$ je alespoň $2/3$,
- jinak alespoň $3^{-2r}$.

V prvním případě je mezera při velkém $r$ exponenciálně větší než $L/X$, při malém aspoň $L^3/X$. Ve třetím stačí $2r\log_2 3<0.055L$. Proto $G\ge\lambda^r$.

Čtěme od $z$ a zároveň od $-5$ inverze $E(w)=2w$, $O(w)=(2w-1)/3$. Vstupy souhlasí modulo $3^{2r}$, každé $O$ spotřebuje jednu číslici a $E$ žádnou. Po $\min(q,2r)$ lichých inverzích zastavme, při $q\le2r$ na začátku slova, protože $s$ je liché. Záporný stav je $-b$ pro liché $b>0$. Na absolutních hodnotách záporné větve je lichý krok $(3v-1)/2$. Do prvního dosažení 5 nechť cesta z $b$ měří $t$ a obsahuje $a$ lichých. Pak pokračuje celými oběhy $5,7,10,5$. Liché vstupy před prvním zásahem jsou aspoň 7 (1 a 3 do 5 nevedou). Pro $b\ne5$ tedy

$$3^a/2^t=(5/b)\prod_{\rm liché}3v/(3v-1)\le (5/b)(21/20)^a\le(5/b)\lambda^{a/2}.$$

Při $q\le2r$ to vylučuje $b\ne5$, při $b=5$ dovoluje pouze $r$ celých oběhů. Stejné slovo s koncem $z$ však má jediný vstup $y$. Při $q>2r$ je $a$ sudé, $d=t-3a/2\ge0$, $2^{-d}\le5/b$ a délka přečtené části je $t+3(r-a/2)=3r+d$. Pro $b=5$ je $d=0$. Odečtení obrazů s týmž slovem dává v řezu
$u=2^d(y+5)-b\equiv-b\bmod3$.
Zbývající část má sklon aspoň $2^d$, rovnost by při aspoň jednom lichém kroku odporovala rozkladu na prvočinitele.

Čtěme zbytek od $u$ zpět až k **prvnímu ostrému** překročení $2^d$. Před ním je sklon nejvýše $2^d$, poslední faktor je $3/2$. Po $h$ krocích s $a'$ lichými tedy

$$3^{a'}\le(3/2)2^{h+d}\le(3/2)2^{K-3r}.$$

Po $l$ inverzích s $i$ lichými má aktuální číslo tvar $(2^l u-C)/3^i$. Další lichá inverze určí právě jeden ze tří zdvihů modulo $3^{i+1}$, protože $2^{l+1}$ je jednotka. Zdvojení nepřidá podmínku. Pro celé zastavené slovo je tedy nutná i postačující jediná třída modulo $3^{a'}$ pro celočíselnost. Pro reálný kladný lichý inverzní krok zde stačí kladný celočíselný vstup ve třídě 2 modulo 3, tehdy je výstup kladný lichý. **Přesnost o jednu číslici menší obecně nestačí**, neboť $u+3^{a'-1}$ ve stejné hrubé třídě poslední test poruší.

Pro všechny řezy lze vzít jedinou největší mocninu tří $Q\le(3/2)2^{K-3r}$. Pro pevné $b$ je konec jednoznačný, počet celých oběhů je určen $r$ a $a$. V rovnoměrné ternární třídě je relativní četnost legality $3^{-a'}$ před podmíněním první číslicí. Pro slova prvního překročení $A=2^d$ platí

$$\sum 3^{-a'}=\sum(3/4)^{a'}(1/4)^{h-a'}(3^{a'}/2^h)^{-2}\le A^{-2}.$$

Binární válce jsou disjunktní, u ternárních tříd stačí horní odhad sjednocení. Pod podmínkou $u\bmod3=l$ se přidá faktor $w_l=(0,3/4,3)_l$. V nule lze jen zdvojovat, v jedničce je první inverze nutně zdvojení, zbývající práh je $2A$ a podmínění stojí nejvýše faktor 3. Ve dvojce přímo stačí 3. Při $y\equiv1\bmod3$ zachovává $u=2^d(y+5)-b$ rovnoměrnost uvnitř této třídy.

Případ $b=5$ stojí nejvýše $3/4$. Vlastní konečné lemma v [controls.py](controls.py) sčítá $w_{-b\bmod3}4^{-d}$ pro lichá $7\le b<2001$ se zásahem 5 a sudým $a$. Přeskakuje celé úseky půlení, protože první 5 je lichá. Opakování lichého stavu bez zásahu vylučuje i každý pozdější zásah. Všech 997 startů skončilo, 157 vyhovělo a součet je $894465/4194304$. Zbytek je nejvýše $75\sum_{b\ge2001,\ b\ {\rm liché}} b^{-2}\le75/4000$ integrací přes intervaly šířky 2 se středy v $b$ z konvexity. Zůstává aspoň $377339/20971520>1/64$ uvnitř požadované třídy.

Interval pro $v$ je polootevřený délky $2^j$. Každých $Q$ po sobě jdoucích hodnot projde všemi třídami $y\bmod Q$ díky invertibilitě $8^r$. Zaokrouhlení ztrácí jen poslední neúplný blok. Zůstane aspoň $(2^j-Q)/192$. Pro velké $r$ je $Q/2^j\le3/2048$, pro malé $O(L^{-3})$.

## S1 | Dlouhé příchody

Pro $k>K$ je nejmenší $s<2X$ alespoň sám sebou na všech prvních $K$ krocích. Malé $s\le\sqrt X$ lze počítat přímo. Pro ostatní ze součinu korekcí plyne $S_i=q_i-ci\ge-K/(3s\ln3)\ge-1$ pro všechny prefixy $i\le K$.

Při $r\ge L/100$ použijme [důkaz tří částí](VYSKY.md) s $A=1,B=0$ pro délku $K$. Každé slovo určuje jediný zbytek modulo $2^K$, tedy nejvýše $2^{11}$ zdrojů. Je jich celkem $O(2^{\beta L}L^{-3/2})$. Při $r<L/100$ stačí $q_K>0.6309K$ pro velká $L$, protože $3^{6309}<2^{10000}$. Entropie $H_2(0.6309)<0.95$ plyne z $10000^{10000}<2^{9500}6309^{6309}3691^{3691}$. S násobností $O(L^3)$ je i po zaplacení $j$ krajů na zdroj cena $o(2^j)$, protože $j>0.97L$.

Pro velké $r$ potřebujeme přesnější počet konců. Při dvou cílech $z'=T^d z$, $1\le d\le r$, z $z,z'\equiv-5\bmod3^{2r}$ máme

$$3^{2r}\mid 5\cdot2^d-5\cdot3^q+R_d.$$

Absolutní hodnota je nejvýše $11\cdot3^d<3^{2r}$, tedy nula. Stejné slovo vede z $-5$ do $-5$. Celočíselnost konce vynutí po jednom všechny parity, protože čitatel dalšího složení modulo 2 testuje první krok s lichým násobitelem. Skutečný cyklus $-5,-7,-10$ vynutí $d=3l$ a $(z'+5)/(z+5)=(9/8)^l<2$, takže $l\le5$. V každých $r$ po sobě jdoucích stavech jsou všechny cíle do 15 kroků od prvního. Jelikož $j/r\le100$, stojí každých posledních $j$ stavů nejvýše absolutní konstantu cílů.

Uspořádejme konečně mnoho příslušných zdrojů, z každé jejich dráhy přidejme jen dosud nezařazené stavy do prvního opakování vlastního či dřívějšího, bez opakovaného bodu. Prázdné části nevadí, konečný počet cest může zahrnovat i nekonečné. Zbytek po setkání leží v dosavadní množině z determinismu. Z každé konečné části odeberme posledních nejvýše $j$ stavů. **Posun o $j$ je prostý na zbývajících vstupech**, jeho obrazy leží ještě na téže původní disjunktní jednoduché cestě. Tím je pokryta i poslední hrana před cyklem.

Každé paritní slovo délky $j$ z cíle určuje $z\bmod 2^j$ a tím $v\bmod2^j$, tedy právě nejvýše jedno $v$ v daném intervalu. Nad $0.57j$ lichými je počet nejvýše $2^{jH_2(0.57)}=o(2^j)$. Ostatní mají obraz nejvýše $O(2^{L+r/5-0.088j}+(3/2)^j)=o(2^j)$ z $(9/8)^5<2$, $3^5<2^8$, $j\ge0.949L$ a $1+0.017/5<1.088\cdot0.949$. Prostota dává stejnou mez pro počet.

Za $j\ge\beta L-\tfrac32\log_2 L+C$ je pro velká $L$ skutečně $j\ge0.949L$. Cena odstraněných cílů je pro dost velké absolutní $C$ nejvýše $2^j/1024$ plus $o(2^j)$ stejnoměrně. Protože $(1-3/2048)/192-1/1024>1/384$, zbývá aspoň $2^j/384$ různých $p$ pro každou takovou volbu $L,J$. Tento důkaz nepoužívá mocninný výsledek 28.

## S2 | Podmíněné zlepšení a krátká mezera

Přijměme původní (R) pouze pro $s<2^{L+1}$, tedy nejvýše $O(2^{(\beta-\gamma)L})$ zdrojů s $q_T\ge cT-2$ při $T=L+\lfloor\delta L\rfloor$, nějakém $0<\delta<10^{-3}$ a $\gamma>0$. Zvolme

$$0<\epsilon<\min(\beta-0.949,\gamma,\beta-H_2(c+0.0005)).$$

Při $j\ge(\beta-\epsilon)L$ řešíme jen $r\ge L/100$, neboť menší již řeší S1. Předpokládat neklesnutí až do $T$ při $K<k\le T$ by byla chyba. Místo toho z $z\ge X(9/8)^r$, $s<2X$ a $(3/2)^k=o(X)$ plyne $q_k\ge ck+c\,r\log_2(9/8)-O(1)$. Z $q_k-q_K\le k-K$ dostaneme

$$q_K-cK\ge c\,r\log_2(9/8)-(1-c)(k-K)-O(1)\ge0.0005L.$$

Stačí $c>0.63$, $\log_2(9/8)>0.16$, protože $0.63\cdot0.01\cdot0.16-0.37\cdot0.001>0.0005$ a $k-K\le0.001L+10$. Slova délky $K$ stojí nejvýše $2^{KH_2(c+0.0005)}$, zdrojů na slovo je nejvýše $2^{11}$, cílů na zdroj do $T$ nejvýše $T+1$. Celkem $o(2^j)$. Pro $k>T$ je buď $s\le\sqrt X$, nebo jako v S1 $q_T\ge cT-1$. Teprve tady lze použít (R). Cena krajů i bez lemmatu o rozestupech je $O(j(2^{L/2}+2^{(\beta-\gamma)L}))=o(2^j)$. Zbytek pokryje prostota jako v S1.

### Která část práce 28 je nutná

[Weaver 28 v3, §§7.11 a 8.3](https://rstation.ai/problems/collatz/papers/28) má v (R17) interval délky $2^L$ libovolných po sobě jdoucích nezáporných čísel. Vezmeme dva takové intervaly od 0 a $2^L$, toleranci 2, nejprve $\beta<d<1$, potom pevné dost malé $\delta$ splňující (R16) i mez výše. Faktor $O(L)$ a zaokrouhlení pohltí například $\gamma=(d-\beta)\delta/2$. Jiná věta (24) kontroluje počet označených obrazů, z ní tento počet původních zdrojů neplyne.

Ověřil jsem i převod ze **zdrojové** verze (R4), při $h=0$ bez podmínění na celkový součet. Rozdělme interval podle podílu při dělení $2^T$ do nejvýše dvou částí. Pro zbytek $b$ s $l$ počátečními nulami a $m=q_T>0$ lichými zapíšeme zbylé slovo do kladných délek od lichého bitu po další lichý bit nebo po konec. Poslední délka může být zkrácená. Jejich součet je $S=T-l$. Kanonický lichý reprezentant modulo $2^S$ je $b/2^l$ z paritní bijekce, takže normalizovaný zdroj je přesně $b/2^T$. Při daném podílu, $l,m$ je kód prostý. Interval v reálné souřadnici má délku nejvýše $2^{-p}$ pro $p=T-L$, s polootevřeným krajem. Poměr $p/m$ je nakonec v pevném pásu uvnitř $(0,c_d)$ z (R16). Každé slovo má při geometrickém parametru $c$ stejnou váhu $w=c^m(1-c)^{T-l-m}$. Z (R4) tedy počet nepřesáhne $Cm2^{-dp}/w$ a

$$w^{-1}=(1-c)^l2^{\beta T}\left(\frac c{1-c}\right)^{-(m-cT)}.$$

Součet přes $l$ stojí $1/c$ a přes $m\ge cT-2$ i s faktorem $m$ stojí $O(T)$. Výsledkem je (R17). Tím je zkontrolován krok spotřebovávající (R4). Úplný důkaz samotné (R4) včetně dřívějších entropických vstupů a podmíněných prostředí zůstává mimo tento verdikt. S2 tedy ponechávám podmíněné.

[Práce 178, věty 2 a 5](https://rstation.ai/problems/collatz/papers/178) již dává konečné počty pro obecné časy $T$ a dolní hustotu v předepsaném válci $(110)^m$ při pevném $m$. První tvrzení nepředepisuje zároveň tento válec a třídu modulo 3, druhé samo neposkytuje stejnoměrnou konečnou chybu při $m$ rostoucím s $L$. E1 dovolovalo $J\le\lceil(L+2)/60\rceil$. S1 posune hranici k $(1-\beta)L/3+\frac12\log_2 L-O(1)$, S2 za (R) přes lineární koeficient. Pro žádný z těchto výsledků není dán jeden a týž přežívající $p$ při všech horizontech. Prioritu těchto přesných rozsahů neurčuji.
