# 3. Jednostranné obálky, oscilace a kritická parita

Fixujme $x_0=n\ge1$ a $x_{i+1}=T(x_i)$ pro zkrácenou mapu. Předpokládejme, že všechny stavy jsou různé. To je u kladných celých čísel ekvivalentní úniku k nekonečnu. Pišme

$$
y_i=\ln x_i,\quad a=\ln2,\quad b=\ln(3/2),\quad L=a+b=\ln3,\quad
c=a/L,\quad \beta=H_2(c),\quad \sigma=\beta-1/400.
$$

Funkce $F(t),O(t),E(t)$ počítají všechny stavy s $y_i\le t$, jejich lichou a sudou část, přes **všechny** časy. Definujme $p(t)=O(t)/F(t)$ při $F(t)>0$, $p_-=\liminf p(t)$, $p_+=\limsup p(t)$. Při integraci od nuly ji na případném prázdném začátku definujme jako $c$. Položme

$$
P(s)=\frac{1-2^{-s}}{1-3^{-s}}\quad(s>0),\qquad P(0)=c.
$$

Je to podíl integrálu $e^{-sv}$ na $[0,a]$ k integrálu na $[0,L]$. Derivace je kladná (podmíněný průměr $v$ na $[0,a]$ je menší než celkový), limita v nekonečnu je 1. Inverzi značíme $\delta$ s $\delta(c)=0$, $\delta(1)=+\infty$.

## O1. Oba konce a dva druhy chyby

Dolní index $N$ znamená počítání vstupů $0\le i<N$, s posledním obrazem $x_N$ mimo seznam. Následující identity platí i při opakování, včetně $N=0$. Položme

$$
r_i=\mathbf1_{x_i\ {\rm liché}}\ln(1+1/(3x_i)),\quad
R_N(t)=\#\{i<N:x_i\ {\rm liché},\ 3x_i\le2e^t<3x_i+1\}.
$$

Z posunu seznamu přímo

$$
F_N(t)=E_N(t+a)+O_N(t-b)-R_N(t)
+\mathbf1_{y_0\le t}-\mathbf1_{y_N\le t}. \tag{15}
$$

Pro pásmo bereme **rozdíl celé rovnosti** na jeho koncích, i když neobsahuje stavy. Integrací od $-\infty$ dostáváme

$$
\int_{-b}^0 O_N(t+u)\,du-\int_0^a E_N(t+u)\,du
=(t-y_0)_+-(t-y_N)_+-\int_{-\infty}^t R_N(v)\,dv. \tag{16}
$$

Integrační délka každého příspěvku v $R_N$ je $r_i$. Na nekonečné neopakující se dráze z [věty D](DVA_BLOKY.md) plyne $F(t)\ll e^{\sigma_*t}$ s $\sigma_*<\sigma<1$ pro $t\ge0$. Pro samotnou sčítatelnost stačí i elementární argument B–V. Pro $x\le2^j$ a nejvýše $cj-3$ jedniček v dalších $j$ krocích je obraz nejvýše $2^j/27+(3/2)^j<2^{j-1}$ pro velká $j$. Zbylých slov je $O(2^{\beta j}/\sqrt j)$ podle Stirlingova vzorce a geometricky klesajících poměrů sousedních binomických koeficientů. Každé určuje jediný možný vstup. Prostota posunu na dráze a sečtení po dyadických škálách dávají $F(t)\ll e^{\beta t}/\sqrt{1+t}$. Obě cesty zaručují $C_n=\sum_i r_i\le\sum_i1/(3x_i)<\infty$.

Při pevném $t$ zmizí koncový člen nekonečného seznamu, protože $y_N\to\infty$. Označme pravou stranu limitní (16) jako $I(t)=(t-y_0)_+-\int_{-\infty}^t R(v)\,dv=t+O_n(1)$ pro velká $t$. Monotonie $O,E$ dává

$$
L(p(t)-c)F(t)=bO(t)-aE(t)\ge I(t).
\tag{17}
$$

Zejména $p_-\ge c$ a $F(t)\ge(t-O_n(1))/b$. U cyklu ani u prefixu s nízkým posledním obrazem nelze dosadit $t+O_n(1)$.

Druhou užitečnou identitu dostaneme z $\Delta y_i=L\mathbf1_{x_i\ {\rm liché}}-a+r_i$ sčítáním změn $\min(y_i,t)$. Označme

$$
D_N(t)=\sum_{i<N,\ y_i\le t<y_{i+1}}(y_{i+1}-t)
+\sum_{i<N,\ y_{i+1}\le t<y_i}(t-y_{i+1}).
$$

Pak přesně

$$
bO_N(t)-aE_N(t)+\sum_{i<N,\ y_i\le t}r_i
=\min(y_N,t)-\min(y_0,t)+D_N(t). \tag{18}
$$

Na vzestupu přes práh se připočte přesah, při návratu hloubka pod prahem. Rozdíl mezi (16) a (18) je důležitý. V (16) se opravuje vynechaná jednička v $3x+1$, v (18) sledujeme skutečné vzdálenosti od řezu.

## O2. H1 se dvěma jednostrannými mezemi

Pro $s>0$ dejme $p_0=P(s)$ a

$$
Q f(t)=p_0\int_{-b}^0 f(t+u)\,du-(1-p_0)\int_0^a f(t+u)\,du.
$$

Z (16) pro nekonečnou dráhu

$$
Q F(t)=I(t)-\int_{-b}^a (p(t+u)-p_0)F(t+u)\,du. \tag{19}
$$

Na prázdné části integrandu bereme součin jako nulu. Míry $p_0 e^{su}du$ na $[-b,0]$ a $(1-p_0)e^{su}du$ na $[0,a]$ mají stejnou kladnou hmotnost $m_s$ právě z definice $P$. Po normalizaci zvolme nezávislé $U,V$ s těmito dvěma zákony. Definujme

$$
J_f(t)=\mathbb E\int_{t+U}^{t+V}e^{-sw}f(w)\,dw,\quad
Y_s(t)=e^{st}J_F(t),\quad D_s=\mathbb E\int_U^V e^{-su}\,du.
$$

Posun obou konců integrálu a Fubiniho věta na kompaktech dávají pro lokálně omezené $f$ lokální absolutní spojitost a skoro všude $J'_f=-e^{-st}Q f/m_s$. Platí

$$
D_s F(t-b)\le Y_s(t)\le D_s F(t+a),\qquad
Y_s'=sY_s-Q F/m_s. \tag{20}
$$

**Dolní obálka.** Je-li nakonec $p(t)\ge p_0$, máme $QF(t)\le t+C$ pro velká $t$. Položme $d=Lp_0-a>0$ a $\ell(t)=t/d+B$ tak, aby $Q\ell=t+C$ (koeficient u $B$ je $d$). Pak $J_{F-\ell}$ nakonec neklesá.

* Při $\limsup F(t)/t=\infty$ je tento rozdíl někdy pozdě kladný. Použijeme (20) v $t+b$ a $e^{st}J_\ell(t)=D_s(t/d+O(1))$. Od tohoto okamžiku je zdola kladně omezený, tedy $F(t)\gg e^{st}$. Nakonec $J_{F-\ell}\ge J_F/2$. Pro $v\ge L$ porovnáme rozdíl v $t+b$ a $t+v-a$. Pro $0\le v<L$ stačí monotonie. V obou případech pro velká $t$ platí
  $$F(t+v)\ge \tfrac12 e^{s(v-L)} F(t). \tag{21}$$
* Při $F(t)=O(t)$ jde $J_{F-\ell}$ k nule, tudíž je nakonec nekladný. Z (20) vyjde $F(t-b)\le t/d+O(1)$.

**Horní obálka.** Je-li nakonec $p(t)\le p_0$, pak $QF(t)\ge I(t)>0$ pro velká $t$. Funkce $J_F$ nakonec neroste. Porovnáme $t+v+b$ a $t-a$. Pro velká $t$ a všechna $v\ge0$ platí

$$
F(t+v)\le e^{s(v+L)}F(t). \tag{22}
$$

Proto dolní odhad platí s každým $p_0\in(c,p_-)$, horní s každým $p_0\in(p_+,1)$. Při $p_+=1$ (22) nepoužíváme. V lineární větvi je $F(t)\asymp t$ a při $p_->c$ z (17) a dolní obálky

$$
\frac{1}{Lp_+-a}\le\liminf\frac{F(t)}t\le\limsup\frac{F(t)}t\le\frac{1}{Lp_--a}.
$$

Zahrnuje to $p(t)\to1$, kdy $F(t)\sim t/b$. Při $p_-=c$ není v (21) dostupný kladný exponent.

## O3. Důsledek pro C3 a H3

Předpokládejme nadále $\limsup F(t)/t=\infty$. Z (21) a (D) bez jakékoli limity parity

$$
0\le\delta(p_-)\le\liminf_{t\to\infty}\frac{\ln F(t)}t
\le\limsup_{t\to\infty}\frac{\ln F(t)}t\le\sigma_*<\sigma.
\tag{23}
$$

Pro $p_-=c$ je první dolní mez triviální. Pro $p_-=1$ by šlo použít libovolné konečné $s$, což je spor. Speciálně

$$
p_-<P(\beta-1/400)=0.7442954\ldots
$$

a pro $s=\beta$ i $s=\sigma$ platí $\limsup_{t\to\infty}t[P(s)-p(t)]=+\infty$. To dokazuje i H3 z X se silnějším závěrem. Není zapotřebí odhadovat derivaci pohyblivého jádra. Přímo pro každou jednostrannou obálku $p(t)\ge P(s)-o(1)$ by totiž $p_-\ge P(s)$ odporovalo (23). Samotná elementární mez z O1 by takový pevný odstup nedala.

Je-li $f(X)=F(\ln X)$ pravidelně proměnná s indexem $s>0$, pak $F(t+a)/F(t)\to2^s$. Sečtením logaritmů po mřížce a monotonií mezi body je $\ln F(t)/t\to s$. Celé dříve dovolené pásmo $[\beta-1/400,\beta]$ je tedy vyloučeno **pro všechny takové dráhy**, bez předpokladu společné limity na třídách. Pro srovnání s C3 plyne i $p(t)\to P(s)$. Z (15) na nekonečné dráze při $t-a$ dostáváme $O(t)=F(t)-F(t-a)+O(t-L)+e(t)$ s $|e(t)|\le 1$. Po pevných $k$ dosazeních a dělení $F(t)$ má hlavní část limitu $(1-2^{-s})\sum_{j<k}3^{-js}$ a zbytek horní limitu nejvýše $3^{-ks}$. Teprve nyní pošleme $k$ do nekonečna. Indexy pod novou mezí a oba režimy s nulovým indexem zůstávají otevřené.

## O4. Jak často musí parita klesat

Závěr o spodní limitě sám připouští libovolně vzácné poklesy. Pro každé pevné $s\ge\sigma$ dokážeme na téže větvi

$$
\limsup_{R\to\infty}\frac1R\int_0^R(P(s)-p(v))_+\,dv
\ \ge\ \frac{(1-P(s))^2a^2}{2L}(s-\sigma_*).
\tag{24}
$$

Pokud $F(t)/t\to\infty$, lze nahradit horní limitu dolní. To zahrnuje díky (21) případ $p_->c$ při neomezeném $F/t$.

**Důkaz.** Pišme $p_0=P(s)$ a $k_s=(1-p_0)a^2/2$. Integrací pouze od 0 do $V$ v definici $Y_s$ a monotonií

$$
m_sY_s(t)\ge (1-p_0)F(t)\int_0^a\frac{e^{sv}-1}{s}\,dv\ge k_s F(t).
$$

Jestliže $t-b\le v\le t+a$ a $p(v)<p_0$, máme $(1-p_0)F(v)\le E(v)\le F(t)$. Druhá nerovnost platí, protože obrazy sudých vstupů do $e^v$ leží do $e^t$ a jsou různé. Z (19)–(20), se zachováním zdroje $I(t)\le t$ pro $t\ge0$, je tedy

$$
(\ln Y_s)'(t)\ge
s-\frac{t}{k_s F(t)}
-\frac{1}{k_s(1-p_0)}\int_{t-b}^{t+a}(p_0-p(v))_+\,dv .
\tag{25}
$$

Zvolme $T_j\to\infty$ s $F(T_j)/T_j\to\infty$ a $U_j=\sqrt{T_j F(T_j)}$. Potom $T_j/U_j\to0$ a $\sup_{[T_j,U_j]}t/F(t)\le U_j/F(T_j)\to0$. Integrujme (25) na tomto intervalu. $\ln Y_s(T_j)$ je zdola omezen a $\ln Y_s(U_j)\le\sigma_* U_j+O(1)$ podle (20) a (D). V dvojitém integrálu má každý bod násobnost nejvýše $L$, kraj za $U_j$ stojí $O(1)$. Po dělení $U_j$ dostaneme (24). Jestliže $t/F(t)\to0$, začneme u pevného velkého $T$ a vezmeme každé $U\to\infty$, protože průměr $t/F(t)$ pak mizí.

**Konkrétní čtení.** Pro $s=\beta$ je pravá strana větší než $3.3\cdot10^{-5}$ již z $P(\beta)<P(1)=3/4$, $a>0.69$, $L<1.10$ a $s-\sigma_*>1/400$. Na velkých $t$ je deficit nejvýše $3/4-c<0.12$ podle (17). Při dělení intervalu podle deficitu $10^{-5}$ plyne

$$
\limsup_{R\to\infty}\frac{|\{0\le t\le R:p(t)\le P(\beta)-10^{-5}\}|}{R}
\ge \frac{0.000033-0.000010}{0.12}>\frac1{6000}.
$$

Zde $|\cdot|$ je Lebesgueova míra v logaritmické výšce. Při $F(t)/t\to\infty$ opět platí i dolní limita. Tato tvrzení se netýkají podílu časů na dráze.

## O5. Co dovoluje dotyk $p_-=c$

Nechť $t_j\to\infty$ a $p(t_j)\to c$. V této části stačí únik. Z (17) je $t_j/F(t_j)\to0$. Z (18) s koncem v nekonečnu dostáváme $D(t_j)=o(F(t_j))$, kde $D$ sčítá všechny skutečné přesahy a hloubky návratů. Dokážeme dvě omezení koncentrace.

**Fáze logaritmu.** Empirická míra bodů $y_i\bmod L$ pro $y_i\le t_j$, normalizovaná $F(t_j)$, konverguje k rovnoměrné míře na kružnici délky $L$. Uvažujme pevné celé $k\ne0$, $\omega=2\pi k/L$, $f(y)=e^{\mathrm i\omega y}$. Na vstupu platí
$|f(y_{i+1})-e^{-\mathrm i\omega a}f(y_i)|\le|\omega|r_i$.
Sečteme-li $f(y_{i+1})-f(y_i)$ na všech vstupech pod řezem včetně rovnosti, každý úsek začíná v původním startu nebo návratem a končí prvním překročením. Nahradíme oba konce hodnotou $f(t)$, což stojí nejvýše $2+|\omega|D(t)$ v součtu. Tedy

$$
|1-e^{-\mathrm i\omega a}|
\left|\sum_{y_i\le t} f(y_i)\right|
\le 2+|\omega|(D(t)+C_n).
$$

Faktor vlevo je nenulový z iracionality $\ln2/\ln3$ (jednoznačnost rozkladu na prvočísla). Po normalizaci všechny neustálené Fourierovy koeficienty mizí. Aproximace spojitých funkcí trigonometrickými polynomy dává tvrzení. Konvergence na obloucích je stejnoměrná v poloze i délce, protože oblouky lze sevřít oblouky na pevné jemné mřížce a limitní míra nemá atomy.

Pro libovolný interval délky $0\le v\le L$ pod řezem je tak podíl všech započítaných stavů nejvýše $v/L+o(1)$ stejnoměrně. Navíc počet výstupů nad řez je $o(F(t_j))$. Opravdu, výstupy s přesahem $>\epsilon$ stojí nejvýše $D(t_j)/\epsilon$, zbývající začínají na lichém stavu v okolí $t_j-b$ délky nejvýše $2\epsilon$ až na konečně mnoho příspěvků s $r_i>\epsilon$. Použijeme právě dokázanou mez a pak $\epsilon\downarrow0$. Počet návratů se liší nejvýše o jednu.

**Tvar parity těsně pod řezem.** Pro $0\le v<b$ jsou všechny liché stavy v $(t_j-v,t_j]$ výstupy s přesahem alespoň $b-v$. U $v=b$ použijeme odhad počtu všech výstupů. Proto dokonce stejnoměrně pro $0\le v\le b$

$$
\frac{O(t_j-v)}{F(t_j)}=c+o(1),\qquad
\frac{F(t_j-v)}{F(t_j)}\ge1-v/L-o(1),\qquad
p(t_j-v)=\frac{c}{F(t_j-v)/F(t_j)}+o(1).
\tag{26}
$$

Každá limitní křivka jmenovatele je nerostoucí a $1/L$-Lipschitzova z meze na libovolném podintervalu. Podposloupnost s rovnoměrnou konvergencí dostaneme diagonálně na konečných mřížkách. Podíl lichých ve směru dolů od kritického řezu tedy může v limitě pouze růst a leží nejvýše na $c/(1-v/L)$. Jestliže také $p(t_j-v)\to c$ pro nějaké pevné $0<v\le b$, pak celé toto pásmo obsahuje $o(F(t_j))$ stavů. Platí-li $p(t)\to c$, iterujeme po pevných posunech do $b$ a dostaneme $F(t+w)/F(t)\to1$ pro každý pevný reálný $w$.

Toto vylučuje soustředění kladné části hmoty do intervalů mizející logaritmické délky u kritických řezů. Neprokazuje plochost všech profilů při pouhém $p_-=c$, nevylučuje nahromadění na širším pásmu a neurčuje časovou hustotu návštěv u $-1$.

## O6. Samostatná kontrola H3 bez věty D

Tento dodatek odděluje původní tvrzení X od silnějšího (23). Postačí elementární sčítatelnost z O1, obě obálky z O2 a následující odhad. Pokračujeme v konvenci jednoho pevného unikajícího startu.

**Logaritmická úspora.** Dokážeme

$$
F(j\ln2)\ll 2^{\beta j}(1+j)^{-3/2}. \tag{33}
$$

Použijeme bariéru z X, příbuznou argumentu v [28 v3, §§2–6](https://rstation.ai/problems/collatz/papers/28). Nejprve ověřme potřebný pravděpodobnostní odhad. Pro pomocné nezávislé bity s parametrem $c$ dejme $S_i$ rovno součtu prvních $i$ bitů minus $ci$. Pro $A,B\ge0$ a $n\ge1$ platí

$$
\Pr\{S_i\ge-A-B\ln(1+i),\ 1\le i\le n\}
\ll_B (1+A)n^{-1/2},
$$

též pro $-S_i$. Skutečně $\mathbb E(S_n)_+\gg\sqrt n$ z centrování a $\mathbb E|S_n|\ge(\mathbb ES_n^2)^{3/2}/(\mathbb ES_n^4)^{1/2}$ podle Höldera. Druhý moment je $nc(1-c)$, čtvrtý $O(n^2)$, protože v rozvoji vymizí indexy s jediným výskytem. Označme $\tau$ první porušení, $E_n=\{\tau>n\}$. Událost přežití i kladná část jsou rostoucí v jednotlivých přírůstcích. Jejich kovariance je nezáporná. Pro jednu souřadnici stačí zprůměrovat součin rozdílů na dvou nezávislých kopiích, pro více podmíníme poslední souřadnicí a užijeme indukci na podmíněnou kovarianci i monotonii podmíněných průměrů. Proto

$$
\Pr(E_n)\,\mathbb E(S_n)_+\le \mathbb E[(S_n)_+\mathbf1_{E_n}].
$$

Zastavený součet v $\tau\wedge n$ má střed nula, protože přítomnost každého přírůstku závisí jen na minulosti. Při prvním porušení klesne součet pod bariéru nanejvýš o 1. Pro $B=0$ tedy $\mathbb E[S_n\mathbf1_{E_n}]\le A+1$ a záporná část na přežití je nejvýše $A$. Dostáváme konstantní verzi meze. Pro obecné $B$ nejprve použijeme konstantní bariéru s rezervou $A+B\ln(1+n)$. Odtud $\mathbb E\ln(1+\tau)\ll_B1+A$ součtem $\Pr(\tau>i)/(1+i)$ od nuly, neboť $\sum_{i\ge1}(1+\ln(1+i))i^{-3/2}<\infty$. Zastavení teď dává $\mathbb E[S_n\mathbf1_{E_n}]\le A+1+B\mathbb E\ln(1+\tau)$. Záporná část má na přežití integrál nejvýše $A+B\ln(1+n)\Pr(E_n)\ll_B 1+A$ podle hrubé meze. To uzavírá odhad. U opačného znaménka použijeme jako nezávislé přírůstky jejich zápory.

Pro $0\le i\le j$ dejme $d_i=D_0+\lceil2\log_2(1+\min(i,j-i))\rceil$. Pokud pro vstup $x\le2^j$ nastane $T^ix\le2^{j-d_i}$, jeho skupina stojí nejvýše $F((j-d_i)\ln2)$ podle prostoty posunu. Pro pevné dost velké celé $D_0$ a pak velká $j$ je $d_i\le j/2$. Ve srovnání s pravou stranou (33) spotřebuje tento součet při silné indukci nanejvýš podíl

$$
2^{3/2}\cdot 2\cdot2^{-\beta D_0}\sum_{l\ge1}l^{-2\beta}<1/2
$$

volbou $D_0$, protože $2\beta>1$. Zbývající vstupy mají v prvních $j$ krocích stav nad $2^{j/2}$ a součet logaritmických oprav nejvýše $j/(3\cdot2^{j/2})$. Jelikož $\ln x\le j\ln2$, pro jejich paritní slova proto

$$
S_i\ge -A-B\ln(1+\min(i,j-i))
$$

s pevnými $A,B$ (lze vzít $A=c(D_0+1)+1$ a $B=2c/\ln2$). Rozdělme podle $-A+h\le S_j<-A+h+1$, celé $h\ge0$. První třetina slova stojí v pomocné pravděpodobnosti $O(j^{-1/2})$. V obrácené poslední třetině musí $S_{j-i}-S_j\ge-h-1-B\ln(1+i)$, cena je $O((h+2)j^{-1/2})$. Oba bloky délky $\lfloor j/3\rfloor$ jsou nezávislé. Po jejich fixaci musí zbývající střed trefit interval délky jedna, což má pravděpodobnost $O(j^{-1/2})$ podle maxima binomických pravděpodobností ze Stirlingova vzorce. Převrácená pravděpodobnost slova je $2^{\beta j}((1-c)/c)^{S_j}$. Sečteme geometricky vážené $(h+2)$ a užijeme nejvýše jeden kladný vstup na slovo do $2^j$. Tím získáme $O(2^{\beta j}j^{-3/2})$ pro zbytek, což uzavře indukci zvětšením konstanty. Zaokrouhlení dává $F(t)\ll e^{\beta t}t^{-3/2}$.

**Pohyblivá jednostranná mez.** Uvažujme diferencovatelný parametr $s(t)$ se spojitou derivací a hodnotami v pevném kompaktním podintervalu $(0,\infty)$. Při dolní obálce předpokládejme $\limsup F/t=\infty$ a pro velká $t$ nerovnosti $p(t+u)\ge P(s(t))$ na celém $-b\le u\le a$. Z O2 s pevným parametrem plyne alespoň exponenciální dolní růst. Vezměme $f(w)=F(w)-B_0w$, kde $B_0$ volíme tak velké, že $B_0(LP(s)-a)>1$ s jednotnou rezervou na daném kompaktu. Pak nakonec $f>0$ a $Qf(t)\le0$ pro aktuální $s=s(t)$ podle (19) a $Q(w\mapsto w)(t)=(LP(s)-a)t+O(1)$. Při horní obálce $p(t+u)\le P(s(t))$ stačí $f=F$, takže $Qf(t)\ge0$.

Položme $Y_{s,f}=e^{st}J_f$. V integrálu $\mathbb E\int_U^V e^{-sw}f(t+w)\,dw$ jsou logaritmické derivace hustot a exponenciály podle $s$ omezené, všechny intervaly pevně omezené. Tedy $|\partial_sY_{s,f}|\le C Y_{s,f}$ pro velká $t$. Při pevném $s$ je $\partial_tY_{s,f}=sY_{s,f}-Q f/m_s$ jako v (20), s pravou stranou spojitou i pro schodovité počty díky integraci. Obě derivace jsou společně spojité (u parametru lze integrovat přes posunuté spojité jádro nulové na krajích). Dostaneme

$$
\frac{d}{dt}\ln Y_{s(t),f}(t)
\begin{cases}
\ge s(t)-C|s'(t)| &\text{při dolní obálce},\\
\le s(t)+C|s'(t)| &\text{při horní obálce}.
\end{cases}
$$

Kdyby $\limsup t[P(\beta)-p(t)]<\tfrac32P'(\beta)$, vybereme $0<r<3/2$ tak, aby levá strana byla ostře pod $rP'(\beta)$. Taylorův vzorec s touto rezervou dá nakonec dolní obálku pro $s(t)=\beta-r/t$ i na celém okně, protože $1/(t+u)=1/t+O(t^{-2})$ stejnoměrně. Integrace s konečným $\int|s'|$ dává $Y_{s(t),f}(t)\gg e^{\beta t}t^{-r}$. To odporuje $Y_{s(t),f}(t)\ll F(t+a)\ll e^{\beta t}t^{-3/2}$. Původní H3 je tím znovu dokázána bez D. Ostrá konstantní mez (23) naopak používá D.
