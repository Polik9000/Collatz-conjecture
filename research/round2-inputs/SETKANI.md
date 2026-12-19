# Od pevného cíle ke společnému rozdělení M2 a M3

Číslování navazuje na [normalizaci](NORMALIZACE.md), [přenos](PRENOS.md) a [hladiny](HLADINY.md). V celém důkazu kromě posledního výroku o kladnosti můžeme vynechat [odhad (20)](KLADNOST.md).

Na kladných lichých číslech nechť
$$
 F_K=\{y<3^K:\ U^j y\ne y\ \text{pro }1\le j\le K\}.
$$
Míra $\nu_K$ přidělí uspořádané dvojici $(q,r)$ váhu $W_K(q)W_K(r)/(qr)$, pokud $U^Kq=U^Kr\in F_K$, a nulu jinak. Čas první synchronní rovnosti je $\tau$ včetně nuly a bod první rovnosti je $Z$. Položme $a_i(q)=a(U^i q)$,
$$
 D_k(q,r)=\sum_{i<k}{\bf1}_{a_i(q)\ne a_i(r)},\qquad
 L_k(q,r)=\sum_{i<k}|a_i(q)-a_i(r)|.
$$
Dvojicové $D_k(q,r)$ a $L_k(q,r)$ mají dva argumenty. Jednoargumentové $L_M(q)$ v odhadu (13) je značka prvního průchodu, $D_z$ bez argumentů je vážená hustota. Po setkání se oba dvojicové součty nemění. Odlišné časy dosažení stejné hodnoty nejsou synchronním setkáním.

## 1. Lokální M2

**Tvrzení.** Pro pevný cíl $z$ bez návratu sečtěme přes $\eta K\le t\le K$, $0<\eta\le1$, míry $W_t(q)W_t(r)/(qr)$ na $U^tq=U^tr=z$. Pro každé pevné $\epsilon>0$ má výjimka z
$$
 \max_{l\le t}\left|\sum_{i<l}\big(f(a_i(q),a_i(r))-\mathbb E f(G,G')\big)\right|
 \le\epsilon t \tag{22}
$$
hmotnost $o(K)$ pro každé pevné omezené $f$ i pro $f(a,b)=|a-b|$. Exponenty $G,G'$ jsou nezávislé geometrické s hmotnostmi $2^{-a}$ pro $a\ge1$. Lze omezit na podmnožinu, zejména na $\tau=t$.

**Důkaz a kontrola M4 z X.** Vedle uniformní integrovatelnosti uvedené níže stačí pro tento přenos $\sup_t h_t(z)<\infty$ a $\limsup (B-H)/N\le0$. Máme je z vět 1 a 2. Uvádím argument, abych vyznačil, kde přesně se platí za partnera.

Z (3) plyne
$$
 \omega(B)=\sup_m 3^{-m}\!\sum_{v\bmod3^m}\rho_m(v){\bf1}_{\rho_m(v)>B}\to0 .
$$
Pro $B>2\cdot3^l$ je totiž na těžkých třídách $\rho_m\le2|\rho_m-\rho_l|$ při $m\ge l$, při $m<l$ nejsou žádné. Pro $e^{dK}\le v\le e^{CK}$, $d>0$, $3^m\le e^{dK}$, dává počítání po dyadických vrstvách
$$
 \sum_v\frac{\rho_m(v)}v{\bf1}_{\rho_m(v)>B}\ll_C(K+1)\omega(B). \tag{23}
$$

Nejprve za cenu $o(1)$ v součtu přes $t\le K$ v jedné souřadnici omezíme $\ln q\le 6K$ geometrickým ocasem. Potom $\ln U^i q\le8K$ pro $i\le K$ podle $U(x)\le2x$. Pro $0<d<1$ volme blok $m=\lfloor\kappa K\rfloor$ s $4\kappa\ln2<d$. Na hranicích bloků, kde všechny dosavadní hraniční stavy ležely v $[e^{dK},e^{8K}]$, je po odstranění těžkých tříd k dispozici majoranta $C_j/v$ na začátku $j$-tého bloku. Začínáme $C_0=1$. Přenos váhy přes blok dává nejvýše $C_j\rho_m(v)/v$ podle (1). Při ponechání jen $\rho_m\le B_j$ na nové hranici máme $C_{j+1}=C_j B_j$, cena je podle (23) nejvýše $C' C_j(K+1)\omega(B_j)$. Pro libovolné $\xi>0$ lze vybrat konečně mnoho pevných $B_j$ po řadě tak, aby celková cena byla pod $\xi K$ pro velká $K$. Každý zdroj se do součtu přes časy zásahu dostane nejvýše jednou. Zbývající produkt je nejvýše jedna. Pro dvojice se jednostranné ceny násobí nejvýše $2\sup_t h_t(z)$.

Při této majorantě má v každém bloku výjimka z
$\max_{l\le m}|A_l-2l|\le \zeta' m$ cenu $o(1)$ pro každé pevné $\zeta'>0$. Použijeme liché třídy modulo $2^{3m+1}$, počítání jako v lemmatu 1 a exponenciální momenty včetně doplňku $A_m>3m$. I poslední neúplný blok lze testovat celý od jeho začátku. Proto pro všechna $l\le t$ až po první výstup spodem **včetně kroku výstupu**, mimo souhrnnou hmotnost $o(K)$,
$$
 |\ln U^l q-\ln q+\lambda l|\le\zeta K \tag{24}
$$
pro libovolné pevné $\zeta>0$. Stačí vzít $\zeta'$ dost malé, sečíst chyby úplných bloků a jednoho prefixu a použít $-\ln W_l\le K e^{-dK}/3$ před výstupem. Nakonec $\xi\downarrow0$.

Pro $\ln q>\lambda t+\theta K$, $\theta>0$, by při $d,\zeta<\min(1,\theta/3)$ nebyl možný výstup ani zásah pevného $z$. Takové rychlé příchody tedy stojí $o(K)$. Při $K=N$ se přidáním pruhu $\lambda N<\ln q\le(\lambda+\theta)N$ s cenou nejvýše $\theta N+O(1)$ a odesláním $\theta$ k nule dostane
$$
 \sigma\{t\le N,\ \ln q>\lambda N\}=o(N).
$$
Odečtení průniku v $B-H$ a podmínka (T) dávají také $\sigma\{t>N,\ \ln q\le\lambda N\}=o(N)$. Pro $t\le K$ a $t-\ln q/\lambda>\theta K/\lambda$ leží mezi oběma časy bod $\lfloor jK/J\rfloor$ pevné sítě s $J>2+2\lambda/\theta$. Sjednocením konečně mnoha výjimek vyjde $|\ln q-\lambda t|\le\theta K$ mimo $o(K)$. Tento krok vyžaduje stejnou míru na obou řezech. Kladnost hustoty nepotřebuje.

Zvolme $0<\gamma<\eta/2$ a $d,\theta,\zeta<\lambda\gamma/4$. Z (24) nemůže před $t-\gamma K$ dojít k výstupu. Dráha do této doby má chybu proti $\ln z+\lambda(t-l)$ nejvýše $(\theta+\zeta)K+\ln z$. Na konci stačí nezápornost logaritmu a růst nejvýše $\ln2$ na krok. Volbou nejprve $\gamma$ a pak chyb dost malých tedy pro $\eta K\le t\le K$ dostáváme maximální hodiny s libovolnou pevnou tolerancí krát $t$ mimo souhrnnou hmotnost $o(K)$.

Pro omezenou $f$ ponecháme úplné bloky končící do $t-\gamma K$. Zbývá méně než $(\gamma+\kappa)K+1$ kroků. Po předchozích řezech je na začátku bloku společná majoranta $C_j^2/(vw)$. Zapomenutí cíle a součet přes $O(K^2)$ dyadických obdélníků tedy umožňují odhadovat výjimku ve dvou nezávislých rovnoměrných lichých třídách. Pro geometrické exponenty má centrovaný omezený součet odchylku v libovolném prefixu nad $\epsilon' m$ s pravděpodobností $O(m e^{-c_{\epsilon',f}m})$ podle stejného momentového důkazu jako v lemmatu 1. I po přičtení obou doplňků $A_m>3m$ je cena $o(1)$. Malá $\gamma,\kappa,\epsilon'$ a nakonec $\xi\downarrow0$ dokazují (22).

Pro $|a-b|$ nahradíme oba argumenty minimem s $B$. Celkovou chybu každého prefixu omezují součty obou oříznutých zbytků přes celý čas. Pro každou souřadnici $A_t/t$ směřuje k 2 mimo hmotnost $o(K)$ v každé pevné toleranci. Použijeme identitu z lemmatu 1, odhad zdrojové výšky a $-\ln W_t\le(1+\ln t)/3$ z různosti odchodů. Na oříznuté součty platí omezená verze (22). Nyní $2-\mathbb E\min(G,B)\to0$ kontroluje zbytky i rozdíl středních hodnot. Tím je lokální přenos úplný.

## 2. Globální prostorová lokalizace bez přirozených hustot

**Tvrzení.**
$$
 \lim_{B\to\infty}\limsup_{K\to\infty}K^{-1}\nu_K\{Z>B\}=0. \tag{25}
$$

Nejprve
$$
 \sum_{y\le3^K,\ y\ {\rm liché}}h_K(y)\le5(K+1).
$$
Pro $A_K<6K$ máme $q\le2^{6K}$, každé $q$ určuje jediný cíl a váží nejvýše $1/q$. Zbytek je nejvýše $(64/81)^K\sum_{y\le3^K}1/y$. Odhad lichého harmonického součtu $2+3K$ a $\sum_{y\le3^K}1/y\le1+2K$ stačí. To je rozpočet [B], lem:ct-cylinder-head-mass. S větou 2 dává $\|\nu_K\|=O(K)$. Diagonála stojí nejvýše $\sum_{q\ {\rm liché}}q^{-2}$. Dvojice s alespoň jedním $s(q)<R_0$ či $s(r)<R_0$ stojí $O(1+R_0)$ díky jednotné mezi na partnera a jednoznačnému konci každého zdroje.

Fixujme $M$. Sjednocení všech drah lichých bodů do $M$ je až na konečně mnoho stavů disjunktním sjednocením konečně mnoha divergentních ocasů. Skutečně, opakování znamená konečnou množinu hodnot. Ze zbylých drah v jedné komponentě vyberme jednu a na ní bod, kterým nakonec projdou všechny, až za poslední návštěvou $[1,M]$. Komponenta zde dovoluje nesynchronní průsečík. Zvolme $B_M\ge M$ pokrývající všechny konečné části včetně těchto vybraných bodů.

Je-li $Z>B_M$, nastává aspoň jedna z těchto možností.

* Ani jedna dráha neprošla do setkání bodem $\le M$. Pak $L_M(q)=L_M(r)$, protože další pokračování je společné, včetně případného selhání.
* Jedna dráha již takovým bodem prošla. Tehdy $Z$ leží na vybraném divergentním ocase. Kdyby již obě prošly nějakým malým bodem, obě by před $Z$ prošly stejným vybraným bodem. Vzdálenost od něho k $Z$ je jedinečná, takže by se setkaly dříve. Druhá dráha tedy dosud malým bodem neprošla a už jím ani neprojde. Její značka je 1.

Na vysokých zdrojích při daném $y\in F_K$ je cena první možnosti nejvýše $\sum_b(h_K^{b,R_0}(y))^2$, druhé nejvýše $2h_K(y) h_K^{1,R_0}(y)$. Jejich součet je nejvýše $3 h_K(y)\sup_b h_K^{b,R_0}(y)$. Po součtu užijeme nejdříve $K\to\infty$, pak $R_0\to\infty$ a (13). Výsledek po dělení $K$ je $O((\ln M)^{-1/3})$. To dokazuje (25) pro $M\to\infty$. Na velikost $B_M$ nezískáváme rychlost.

**Samostatný řez na cílech.** Nemá-li $y$ žádného předka $\le M$, pak každý jeho návštěvník nese značku $L_M(y)$. Pro lichý cíl lze sudé předky nahradit lichými částmi. Tentýž odhad tedy dává
$$
 \limsup_K K^{-1}\sum_{y\in F_K:\,\mathcal B_y\cap[1,M]=\varnothing}h_K(y)^2
 \ll (\ln M)^{-1/3}.
$$
Je to asymptotická verze prop:ct-masked-energy-cut. Řez na koncích sám o sobě (25) nedokazuje. Bez podmínky na první rovnost by druhá možnost v důkazu nebyla platná.

**Globální M2.** Po omezení na konečně mnoho $Z=z$ v (25) platí lokální M2 pro každý neperiodický $z$. Periodický $z$ po dostatečně velkém $K$ vypadne, protože jeho návrat se přenese na koncový stav. Společná cesta po setkání násobí váhu faktorem nejvýše jedna. Po konečném součtu zvětšíme mez pro $Z$. Mimo výjimky hmotnosti $o(K)$ na $\tau\ge\eta K$ tak v každé pevné toleranci platí
$$
 D_\tau/\tau\to 2/3,\qquad L_\tau/\tau\to 4/3.
$$
Použili jsme $1-\sum_{a\ge1}4^{-a}=2/3$ a $4-2\mathbb E\min(G,G')=4-2\sum_{j\ge0}4^{-j}=4/3$.

## 3. Nekonečné větvení a čas setkání

Pro $t\ge1$ má první rovnost v $z$ váhu před společným pokračováním
$$
 \Phi_t(z)= h_t(z)^2-\sum_{Uv=z}c(v)^2h_{t-1}(v)^2. \tag{26}
$$
Jde o odečtení stejných předposledních stavů. Platí pro uspořádané dvojice, včetně násobků tří mezi rodiči pro $t=1$. Všechny rozklady nezáporných řad se získají monotónním vyčerpáním.

Pro pevný neperiodický $z$ máme
$$
 D_z=\sum_{Uv=z}c(v)D_v . \tag{27}
$$
Pro konečně mnoho rodičů se limity sčítají, neboť se jejich návštěvníci nepřekrývají a váhy se násobí. Zdroj $z$ má nulovou hustotu. Zvolme $M\ge z$. Každý lichý start do $M$ zasáhne $z$ nejvýše jednou. Ponechme všechny rodiče, přes které tyto dráhy přijdou do $z$. Je jich konečně mnoho. Pokud by některý návštěvník zbývajícího rodiče prošel před jeho návštěvou bodem $\le M$, pak by cesta z tohoto malého bodu k $z$ musela projít tímto rodičem. Totéž platí, je-li malý sám rodič. Proto **všichni** návštěvníci všech zbývajících rodičů mají značku $L_M=z$. Součet přes **celý** zbytek stojí v relativní horní logaritmické hustotě $O((\ln M)^{-1/3})$ podle (11). Tím je (27) dokázáno. Samotné malé jednotlivé členy by nestačily.

Vektor $(c(v)h_{t-1}(v))_{Uv=z}$ konverguje po složkách podle (12) a jeho součet $h_t(z)$ konverguje podle (12), (27) k součtu limit. Pro nezáporné vektory to dává konvergenci v $\ell^1$ výběrem konečné hlavy a odhadem obou ocasů. Zejména
$$
 \Phi_t(z)\to\delta^2\left(D_z^2-\sum_{Uv=z}c(v)^2D_v^2\right). \tag{28}
$$
Při každém pevném divergentním $z$ jsou všechny jeho konce $U^s z$, $0\le s\le K$, pro dost velká $K$ v masce. Jsou bez návratu a $U^s z+1\le(3/2)^s(z+1)$. Pro striktně předperiodický $z$ přežije pouze omezený počet časů $K-t$ před vstupem do cyklu. Jejich cena je $O_z(1)$ díky větě 2. U periodického $z$ nezůstane žádný čas, jakmile $K$ dosáhne periody.

## 4. Součet v komponentě

Na divergentní dráze je $W_\infty(q)=\lim_j W_j(q)>0$. Pro úplnost je zde krátká verze argumentu z 5.15 a [B], lem:ct-packing. Počítejme na celé neopakující se dráze $T$ počet $F(2^k)$ jejích stavů do $2^k$. Pro $1/2<r<\log_3 2$ má nejvýše $2^{H_2(r)k}$ paritních slov délky $k$ více než $rk$ jedniček, podle binomické meze s binární entropií $H_2(r)<1$. Každé slovo určí jedinou třídu modulo $2^k$, tedy nejvýše jeden takový stav. Ostatní mají obraz po $k$ krocích nejvýše $3^{rk}+(3/2)^k\le2^{k-1}$ pro velká $k$ podle afinního rozvoje. Obrazy jsou různé. Tedy $F(2^k)\le2^{H_2(r)k}+F(2^{k-1})$. Geometrické sečtení a dyadické vrstvy dávají $\sum 1/x<\infty$ po dráze, což stačí pro součin. Na postupujícím ocase $W_\infty(x_i)\to1$.

Položme na divergentních lichých stavech
$$
 m(z)=W_\infty(z)D_z,\qquad b(z)=m(z)^2-\sum_{Uv=z}m(v)^2.
$$
Potom $\sum_{Uv=z}m(v)=m(z)$ podle (27), a $b(z)\ge0$. Na každém zvoleném divergentním ocase $x_i$ v komponentě $C$ roste $m(x_i)$ neklesajícím způsobem k $b_C=\lim_i D_{x_i}$. Společný ocas zajišťuje nezávislost výběru. Konečný výběr bodů z různých komponent má disjunktní množiny návštěvníků. Přechod po ocasech a potom supremum přes konečné výběry dávají $\sum_C b_C\le1$.

Na stromě předků pevného divergentního $y$ se při součtu $b$ do zpětné hloubky $d-1$ odečte od $m(y)^2$ právě $\sum_{U^d v=y}m(v)^2$. Součet prvních mocnin je $m(y)$ iterací (27). Pro pevné $M$ a dost velké $d$ nemá žádný takový $v$ předka do $M$, protože každý z konečně mnoha malých startů může dosáhnout $y$ jen v jediném pevném čase. Z (11) proto $\sup_{U^dv=y}D_v\to0$, a tedy i zbytek čtverců mizí. Stromy postupujících $x_i$ se zvětšují a vyčerpají komponentu. Dostáváme
$$
 \sum_{z\in C,\ z\ {\rm liché}} b(z)=b_C^2 . \tag{29}
$$

## 5. M3 bez předpokladu (V)

Pro pevný divergentní $z$ je příspěvek při $\tau=t$ pro dost velké $K$ přesně $W_{K-t}(z)^2\Phi_t(z)$. Na $\epsilon K\le t\le(1-\epsilon)K$ konverguje stejnoměrně k $\delta^2 b(z)$ podle (28). Krajní části po dělení $K$ stojí $O_z(\epsilon)+o(1)$. Pro omezenou spojitou funkci času použijeme Riemannovy součty, pošleme $\epsilon\downarrow0$, vyčerpáme konečné množiny $z$ pomocí (25) a použijeme (29). Diagonála zmizí. Pro
$$
 A=\delta^2\sum_{C\ {\rm divergentní}}b_C^2
$$
tedy časová míra dělená $K$ konverguje slabě k $A\,du$ na $[0,1]$. Konvergence jejích distribučních funkcí je stejnoměrná díky monotónnosti a konečné síti v intervalu se spojitou limitou.

Na $\tau/K\ge\eta$ platí globální M2, zbytek má po normalizaci hmotnost nejvýše $A\eta+o(1)$. Pro omezené spojité testy využijeme stejnoměrnou spojitost v kompaktním okolí limitního úseku a pošleme $\eta\downarrow0$. Dostáváme jako konečné míry
$$
 \frac1K(\tau/K,D_K/K,L_K/K)_*\nu_K
 \Longrightarrow A\int_0^1\delta_{(u,\,2u/3,\,4u/3)}\,du . \tag{30}
$$
Zvláště pro $E_K=\|\nu_K\|$ platí $E_K/K\to A$. Pro tuto identitu jsme neimportovali (V), zákon pokračující inverzní cesty, přirozené hustoty ani JF. Alternativní cesta přes D–B3 vyžaduje navíc jeho hypotézy. Normalizovat na pravděpodobnost tímto výpočtem smíme při $A>0$. Díky (20) a kladnému součinu je tomu tak právě tehdy, existuje-li divergentní komponenta. Z (30) neplyne $A=0$, a i nulovost by ještě nevyloučila další cykly.

## 6. Zesílení lokálního závěru na jednotlivé hloubky

Tento dodatek není vstupem do §§1–5. Dokazuje pro **pevný neperiodický lichý** $z$ zákon (C) z 5.30 §2 i (22) s výjimečnou hmotností $o_z(1)$ v každém $t\to\infty$. U (22) jsou obě hloubky vždy stejné. Výsledek platí i po omezení na $\tau=t$ v absolutní míře. Relativní závěr na podmnožině by vyžadoval kontrolu její hmotnosti zdola.

Položme $\mu_n=\sum_{U^n q=z}W_n(q)\delta_q/q$. Zvolme pevné $0<\alpha\le 1/50000$, $d=\lfloor\alpha t\rfloor$, $2d\le m<3d$ a $n=t-m+d$. Na společný zbytek délky $t-m$ se pošlou dvě míry
$$
 P=(U^m)_*\mu_t,\qquad Q=(U^d)_*\mu_n .
$$
Důkaz [rovnice (19)](HLADINY.md) ve skutečnosti odhaduje
$$
 \|P-Q\|_1=
 \sum_{U^{t-m}v=z}\frac{W_{t-m}(v)}v|\rho_m(v)-\rho_d(v)|=o_z(1) \tag{31}
$$
stejnoměrně v $m$ pro každou takto pevnou $\alpha$. Uprostřed se sčítaly absolutní rozdíly, na obou koncích se odhadovaly obě kladné části zvlášť. Zmenšení pevného podílu $d/t$ zachovává všechny potřebné nerovnosti a $t d^{-3}\to0$. Z omezenosti hmotností také
$\|P\otimes P-Q\otimes Q\|_1\le(\|P\|_1+\|Q\|_1)\|P-Q\|_1=o_z(1)$.
Nejde o přenos závislý na nepozorované historii. Událost musí být měřitelná na zbylé dráze z $v$, popřípadě ze dvou takových stavů.

**Výšky.** Označme
$$
 E_n(q)=\max_{0\le i\le n}|\ln U^i q-\ln z-\lambda(n-i)|.
$$
Mimo $\mu_t$-hmotnost $o_z(1)$ je $s(q)\in[t/64,20t]$ podle (18) a geometrického ocasu. Na tomto rozsahu užijeme (4) na konečně mnoha intervalech $[R,2R)$ od $R=t/64$ výše, neboť $3d\le t/6400$. Výjimka z (4) má i v $\mu_t$ hmotnost $o(1)$. Na dobré části se každá z podepsaných odchylek do $m$ liší od odchylky v $m$ nejvýše o $O(t^{2/3})$. Je-li $E_t(q)>\epsilon t$, pak $E_{t-m}(U^m q)>\epsilon t/2$ pro velká $t$. To je test na zbylé dráze. Pro každý vzor $q'$ při přenosu z $Q$ platí $E_n(q')\ge E_{t-m}(U^d q')$. Tudíž
$$
 \mu_t\{E_t>\epsilon t\}\le\mu_n\{E_n>\epsilon n/2\}+o_z(1).
$$
Průměr přes $m$ na pravé straně je $o_z(1)$ podle zprůměrovaných hodin v §1, protože $d\asymp_\alpha t$ a $n$ probíhá různé časy v $[t/2,t]$. Tím je (C) dokázáno. Přesná logaritmická identita a $-\ln W_t\le(1+\ln t)/3$ dávají i maximální odchylku součtů exponentů od dvojnásobku délky jak ve zpětném, tak v dopředném pořadí, s výjimkou $o_z(1)$ při každé pevné relativní toleranci.

**Dvojice.** Nechť $F_n$ je maximum absolutních centrovaných součtů vlevo v (22) a $B=\sup|f-\mathbb E f|<\infty$. Volme navíc $4B\alpha<\epsilon/2$. Odstranění prvních $m$ členů sníží maximum nejvýše o $Bm$. Přidáním libovolných $d$ členů před zbylou posloupnost se maximum sníží nejvýše o dalších $Bd$. Použijeme proto na zbytku test $F_{t-m}>\epsilon t-Bm$ a (31) pro součinové míry. Dostáváme
$$
 \mu_t^{\otimes2}\{F_t>\epsilon t\}
 \le\mu_n^{\otimes2}\{F_n>\epsilon n/2\}+o_z(1).
$$
Stejný průměr přes $m$ a (22) dávají $o_z(1)$. Pro neomezené $|a-b|$ funguje ořezání z konce §1 nyní pro jednotlivé hladiny, díky právě dokázaným hodinám a omezenosti partnerské hmotnosti. Tím se obejde předpoklad individuálního inverzního zákona i při tomto zesílení. Pro cíl měnící se s $t$ není k dispozici krok (18).
