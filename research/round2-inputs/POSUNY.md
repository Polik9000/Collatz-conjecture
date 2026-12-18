# Společná maska pro libovolně velký posun

Přesné porovnání s [D–B1 a B2](https://github.com/Polik9000/Collatz-conjecture/blob/b83b6fcdb2755c768a96d250d1077d2b7e6c7b19/research/astra-review/04-literature/ORBIT-RESULTS.md). Tam je $0\le s\le RK$ při pevném $R$. Zde dovolíme **všechny** celé posuny $s\ge0$. V [přenosu](PRENOS.md) se také vyskytuje funkce $s(q)=\ln q/\lambda$, u níž argument vždy vypisujeme.

**Věta.** Zachovejme $A=\delta^2\sum_C b_C^2$ ze [§5 o setkáních](SETKANI.md). Položme
$$
 E_{K,s}=\sum_{\substack{y>0\ {\rm liché},\ y<3^K\\
                     U^j y\ne y\ (1\le j\le K+s)}}h_K(y)h_{K+s}(y).
$$
Potom
$$
 \lim_{K\to\infty}\ \sup_{s\in\mathbb Z_{\ge0}}
 \left|\frac{E_{K,s}}K-A\right|=0. \tag{36}
$$
Stačí druhá podmínka z [oslabení vstupů](SLABSI.md), zejména T14. Nepoužíváme kladnost, F ani JF. Na obě hloubky se vztahuje **tentýž** řez $y<3^K$ a zákaz návratu až do delší hloubky. V důkazu musí všechen rozpočet řádu $K$ pocházet z kratší hloubky.

## 1. Dvě stejnoměrné meze

V [§2 o setkáních](SETKANI.md) máme $\sum_{y\le3^K}h_K(y)\le5(K+1)$ přes liché cíle. Z [vět 2 a 3](HLADINY.md) máme společnou horní mez $C_0$ na každé kladné hloubce bez návratu do této hloubky, a navíc
$$
 \lim_{M_0\to\infty}\limsup_{k\to\infty}
 \sup_{\substack{y>0\ {\rm liché},\ \mathcal B_y\cap[1,M_0]=\varnothing\\
                      U^j y\ne y\ (1\le j\le k)}} h_k(y)=0. \tag{37}
$$
Supremum prázdné rodiny nezáporných hodnot zde bereme jako nulu. Nejprve zvolme velké $M$, poté dost velké $R_0$ v (13), poté $M_0\ge\max(M,e^{\lambda R_0})$. Každý zdroj počítaný do levé strany musí mít $s(q)\ge R_0$ a před dosažením $y$ nemohl projít hodnotou $\le M$. Všechny tedy mají stejnou značku $L_M(y)$ včetně případu neúspěchu. Platí $h_k(y)=h_k^{L_M(y),R_0}(y)$. Odhad (13) a nakonec $M\to\infty$ dokazují (37). Zvláště nelze ztotožnit $M$ a $M_0$ bez kontroly prahu pro vysoké zdroje.

## 2. Profil jednoho divergentního ocasu

Fixujme divergentní lichou dráhu $x_i=U^ix_0$ v komponentě $C$. Pro $l\in\mathbb Z$ nechť
$$
 G_i(l)=
 \begin{cases}
 h_{i+l+1}(x_i)&i+l\ge0,\\
 0&i+l<0.
 \end{cases}
$$
Tvrdíme, že $G_i$ konvergují stejnoměrně na $\mathbb Z$ k $G_C$ a
$$
 G_C(l)\longrightarrow0\quad(l\to-\infty),\qquad
 G_C(l)\longrightarrow\delta b_C\quad(l\to+\infty). \tag{38}
$$
Profil závisí na volbě počátku až na posun. Obě krajní hodnoty jsou nezávislé na této volbě.

Nechť $\epsilon>0$. Zvolme $M,R_0$ tak, aby (13) dávalo pro všechny velké $k$ příspěvek zdrojů $s(q)\ge R_0$ se značkou 1 nejvýše $\epsilon$. Zvolme $M_0$ jako výše. Pro všechna dost velká $r$ leží $x_r$ až za vstupem každého ze zdrojů $\le M_0$ v této komponentě na společnou dráhu, navíc $x_i>M_0$ pro $i\ge r$. Jde o konečně mnoho vstupů a neopakující se dráhu. Každý z těchto zdrojů tedy projde $x_r$ po kladném počtu kroků.

Pro $i>r$ odečteme od $G_i(l)$ zděděný příspěvek $W_{i-r}(x_r)G_r(l)$. Rozdíl je nezáporný, protože každá cesta do $x_r$ kladné délky se prodlouží do $x_i$. Je-li $k=i+l+1\le0$, jsou oba členy nulové. Pro $k>0$ zůstávají jen cesty, které nenavštívily $x_r$ v čase **alespoň jedna** před dosažením $x_i$. Vskutku při návštěvě je čas nutně $k-(i-r)$ díky absenci návratu. Žádná zbývající cesta nemohla před $x_i$ projít hodnotou $\le M_0$, protože od ní by prošla $x_r$ v kladném čase. Po $x_i$ taková hodnota také nenastane. To zahrnuje i příspěvek z $q=x_r$ při $k=i-r$, pro který je $G_r(l)=0$.

Rozdíl je tudíž pro velká $k$ nejvýše $\epsilon$ podle volby značky. Pro konečně mnoho malých kladných $k$ je nejvýše $3^k/x_i$, tedy stejnoměrně malý pro velká $i$. Navíc $G_r\le C_0$ a $1-W_{i-r}(x_r)\le1-W_\infty(x_r)\to0$ podle balicího argumentu v [§4](SETKANI.md). Máme stejnoměrnou Cauchyovu podmínku. Pro pevné $i$ je vlevo profil nakonec nula a vpravo má podle (12) limitu $\delta D_{x_i}$. Stejnoměrná aproximace a $D_{x_i}\to b_C$ dokazují (38). To zesiluje průměr absolutních odchylek profilu v D–B1. Nikde se nepoužila konvergence (12) stejnoměrná v cíli.

## 3. Proč libovolný posun nezesílí zbytek

Pro $i<K$ leží všechna $x_i$ pod $3^K$ pro velká $K$, neboť $x_i+1\le(3/2)^i(x_0+1)$. Na této části je součin roven $G_i(l)G_i(l+s)$ pro $l=K-1-i$. Pro velká $i$ i $l$ jsou oba činitelé libovolně blízko $\delta b_C$, stejnoměrně v $s\ge0$, podle (38). Při vynechání pevného počtu krajních indexů je ztráta po dělení $K$ zanedbatelná. Tato část tedy dává $\delta^2 b_C^2$ v limitě.

Pro $i\ge K$ nestačí malost jednotlivých hodnot $G_i(K-1-i)$, protože počet ponechaných stavů nemusí být $O(K)$. Dokážeme
$$
 \frac1K\sum_{\substack{i\ge K\\x_i<3^K}} h_K(x_i)\longrightarrow0. \tag{39}
$$
Fixujme $M$ a vezměme $r$ až za všemi vstupy zdrojů $\le M$ v komponentě a po poslední návštěvě $[1,M]$. Pruh $K\le i<K+r+1$ stojí nejvýše $(r+1)C_0$. Je-li $i\ge K+r+1$ a $U^Kq=x_i$, pak $q$ nikdy neprojde hodnotou $\le M$. Jinak by musel projít $x_r$ a poté urazit $i-r>K$ kroků, případně navštívit malou hodnotu na již zvoleném vysokém ocase. Tedy $L_M(q)=1$. Každý $q$ se započítá nejvýše jednou. Zdroje $s(q)>20K$ mají souhrnnou cenu nejvýše $(64/81)^K\sum_{y\le3^K}1/y=o(1)$ podle ocasu v důkazu věty 2. Na ostatních stačí $W_K\le1$ a (11) při $X=e^{20\lambda K}$. Po dělení $K$ a horní limitě v $K$ dostáváme $O((\ln M)^{-1/3})$, případně $o_M(1)$ při slabším vstupu. Tím je (39) dokázáno. Násobení $h_{K+s}(x_i)\le C_0$ tuto mez zachovává beze změny v $s$.

## 4. Přechod ke všem komponentám

Pro pevné $M_0$ je sjednocení drah zdrojů do $M_0$ až na konečně mnoho stavů disjunktním sjednocením konečně mnoha takových ocasů. Konečné části přispějí $O_{M_0}(1)$ podle masky a obou horních mezí. Zbytek mimo celé sjednocení nemá předka do $M_0$. Součet součinů na něm je nejvýše $5(K+1)$ krát supremum z (37) přes všechny $k\ge K$. Tento horní obal má tentýž limsup jako původní posloupnost. Po $K\to\infty$ a potom $M_0\to\infty$ tento zbytek dělený $K$ mizí. Konečné součty $\delta^2 b_C^2$ rostou k $A$, protože každá komponenta má kladného celočíselného zástupce a $\sum_C b_C\le1$. To dokazuje (36).

Ani posun volený podle $K$ tudíž nedává odlišný hlavní člen na této masce. Nejde o výrok o záporných posunech při nezměněném řezu ani o nerovnost $A>0$ bez předpokladu divergence.
