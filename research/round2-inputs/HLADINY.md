# Omezenost a bodová limita v hloubce

Navazujeme na [rovnost (1)](NORMALIZACE.md) a [odhady (3)–(11)](PRENOS.md). Níže jsou všechny časy v krocích $U$. Vstupem je Taova propozice 1.14 (T14), nikde se nepoužívá F, JF, (V), dolní mez na válce ani individuální zákon inverzní cesty.

**Věta 2.** Existuje absolutní $C<\infty$ takové, že pro $t\ge1$ a kladné liché $y$ bez návratu v časech $1,\ldots,t$ platí $h_t(y)\le C$. Navíc pro každý pevný neperiodický lichý cíl $z$
$$
 \lim_{t\to\infty} h_t(z)=\delta D_z . \tag{12}
$$
Neperiodický zde znamená bez návratu do sebe, i kdyby dráha později vstoupila do cyklu. Tvrzení (12) je silnější než potřebná konvergence v průměru absolutních odchylek. Nedává společný počátek platnosti aproximace pro měnící se $z$.

**Věta 3.** Pro značku $L_M$ z lemmatu 2 a $R_0>0$ položme
$$
 h_t^{b,R_0}(y)=\sum_{\substack{U^t q=y,\ s(q)\ge R_0\\ L_M(q)=b}}\frac{W_t(q)}q.
$$
Při téže konečné podmínce bez návratu na $y$ platí
$$
 \lim_{R_0\to\infty}\limsup_{t\to\infty}
 \sup_{y,b} h_t^{b,R_0}(y)\ll (\ln M)^{-1/3}\qquad(M\ \text{velké}). \tag{13}
$$
Odříznutí konečných zdrojů je důležité. Například samotný člen z pevného počátku hypotetické unikající dráhy může přetrvávat při všech hloubkách na měnícím se cíli.

## 1. Cena jedné vrstvy zdrojů

Píšeme $I_R=[R,2R)$ pro dyadické celé $R$ a připouštíme buď všechny zdroje, nebo jednu značku $L_M=b$. Značku v této části fixujeme a při porovnání dvou měřítek ji neměníme. Pro množinu celočíselných časů $J\subset[0,t]$ označme
$$
 p_S(J)=\frac{1}{\delta S}\sum_{\substack{s(q)\in I_S,\ \text{požadovaná značka}\\
    \exists n\in J:\ U^nq=y}}\frac1q .
$$
Ve vzorci není váha $W$. Dvě návštěvy téhož $y$ ve zkoumaném rozsahu by vynutily zakázaný návrat, takže jde o míru na časech. Tato skutečnost bude nutná také při sčítání přes měřítka. V dalším nechť $R$ je dost velké absolutně, v označeném případě také $R>100(s(M)+1)$.

Nechť $g_R$ je část $h_t(y)$ z $I_R$ s požadovanou značkou. Pro $R\le20t$ platí
$$
 g_R\ll \sum_{S\in\{R/2,R,2R\}}p_S([t-S/50,t])+O(R^{-2}). \tag{14}
$$
Důležité je, že zde vpravo stojí pravděpodobnost časového okna až na normalizaci, nikoli délka tohoto okna.

**Důkaz.** Položme $d=\lfloor R/1000\rfloor$ a postupně použijme každý celý prefix délky $2d\le m<3d$. Máme $m\le t$. Pro dobré prefixy (4) leží $v=U^m q$ v oblasti $s(v)\in J_R=[R-5d,2R)$, protože $R^{2/3}<d$ pro dost velká $R$. Značka se nezměnila. Ze (7) po násobení zbývající vahou a z (5) s $A=3$ dostáváme
$$
 g_R\le
 \sum_{\substack{s(v)\in J_R,\ \text{značka}\\U^{t-m}v=y}}
 W_{t-m}(v)\frac{\rho_d(v)}v+O(R^{-2}). \tag{15}
$$
Přechod z $\rho_m$ na $\rho_d$ proběhl až na dostatečně velkých $v$. Chyba je stejnoměrná v masce, čase i cíli.

Rozbalme $\rho_d(v)/v$ podle (1) na všechny $q'$ s $U^d q'=v$. Nejde o tvrzení, že $q'=q$. Každý člen má nyní váhu $W_n(q')/q'$ při $n=t-m+d\in[t-2d+1,t-d]$. Z $U(x)\le 2x$ plyne $s(q')\ge R-5d-d\ln2/\lambda>R/2$, a totéž pro mezilehlé body. Tím je zajištěna i značka pro $q'$. Pro $s(q')\ge4R$ by bylo $q'>v2^{6d}$. Celá taková část stojí nejvýše
$$
 (64/81)^d\sum_{s(v)\in J_R}1/v\ll R(64/81)^d
$$
podle geometrického ocasu při jedné hloubce. Teď zprůměrujeme (15) přes $d$ voleb $m$. Každý $q'$ se započítá nejvýše jednou, protože výsledné časy $n$ jsou různé a všechny patří do $[0,t]$. Zbývající váhu shora nahradíme $1/q'$. Pro tři uvedené intervaly platí $2d<S/50$ a $S/d=O(1)$. Dostáváme (14). Záměna (7) za oboustranný odhad (6) by zde přinesla nepoužitelnou chybu $O(R^{2/3})$.

## 2. Proč se při sčítání neztratí faktor $\ln t$

Pro $S\le t/10$ definujme
$$
 P_S=p_S([t/2+4S,t]),\qquad P_{2S}=p_{2S}([t/2+8S,t])
$$
s prázdným intervalem při obrácených koncích. Všechny reálné intervaly časů bereme v průniku s celými čísly. Rozdělme $I_{2S}$ na dvě poloviny a posuňme je na $I_S$ pravidlem z §2 [přenosu](PRENOS.md). U návštěv odečteme $S$, respektive $2S$. Počáteční čas testu je větší než každý posun i s rezervou pro společný prefix. Obě výsledná okna tedy leží v $[t/2+6S,t-S]$. Odtud
$$
 P_{2S}\le p_S([t/2+6S,t-S])+O(S^{-1/3}).
$$
Poslední interval a $[t-S/50,t]$ jsou disjunktní a leží v $[t/2+4S,t]$. Aditivita časové míry dává
$$
 p_S([t-S/50,t])\le P_S-P_{2S}+O(S^{-1/3}). \tag{16}
$$
Proto pro každé dost velké dyadické $S_0$ v uvedeném rozsahu
$$
 \sum_{S_0\le S\le t/10,\ S\ {\rm dyadické}}
 p_S([t-S/50,t])\le P_{S_0}+O(S_0^{-1/3}). \tag{17}
$$
Člen na horním konci se odečítá, takže jej lze zahodit. Při pevném neperiodickém $y=z$ je $P_{S_0}=0$ pro všechna dost velká $t$ závislá na $S_0,z$. Každý z konečně mnoha zdrojů tohoto intervalu totiž zasáhne $z$ nejvýše jednou a okno začíná nejdříve v $t/2$. Použití $[0,t]$ namísto pohyblivého okna by tento poslední závěr neumožnilo.

**Důsledky.**

1. Je-li $y>3^t$, pak $h_t(y)\le3^t/y\le1$. Pro $y\le3^t$ stojí zdroje $s(q)>20t$ nejvýše $(64/81)^t/y$, protože $20\lambda>\ln3+6\ln2$. Zbývající intervaly s $R\le20t$ pokryje (14). Každé $S$ se objeví nejvýše třikrát. Pro $S\le t/10$ použijeme (17), pro $t/10<S\le40t$ je jen absolutně omezený počet dyadických $S$. Stačí $p_S\le O(1)$ a konečné malé zdroje přispějí omezeným harmonickým součtem. To dokazuje absolutní mez z věty 2.
2. Pro pevné $z$ bez návratu dostáváme
   $$
   \sum_{\substack{U^t q=z\\s(q)\le t/64}}W_t(q)/q=o_z(1). \tag{18}
   $$
   Všechny potřebné $R$ mají $2R\le t/32$. Po zafixování spodní dyadické meze $2S_0$ malé zdroje nakonec nepřispívají vůbec. Zbytek má limsup $O(S_0^{-1/3})$ podle (14), (17). Teprve poté zvětšujeme $S_0$.
3. Pro pevné velké $M$ zvolíme $R_0=2S_0$. Každé $p_S$ i $P_{S_0}$ se shora odhadne celou normalizovanou hmotností dané značky. Pro všechna dost velká $S\ge S_0$ stojí tato hmotnost $O((\ln M)^{-1/3})$ podle lemmatu 2, současně pro všechny značky. Tím získáme (13) pro $y\le3^t$. Při $y>3^t$ je třeba navíc získat malost místo pouhé omezenosti. Až do $y\le4^t$ funguje tentýž argument, neboť $20\lambda>\ln4+6\ln2$. Nad $4^t$ je $3^t/y\le(3/4)^t$. Mez pro libovolné $R_0\to\infty$ plyne monotónností.

## 3. Od Cesàrova průměru k jednotlivé hloubce

Fixujme $z$ bez návratu. Položme $d=\lfloor t/10000\rfloor$, $2d\le m<3d$, $j=m-d$. Porovnáme dvě úplné hladiny při stejném zbývajícím čase $t-m$ pomocí (1)
$$
 h_t(z)-h_{t-j}(z)
 =\sum_{U^{t-m}v=z}\frac{W_{t-m}(v)}v(\rho_m(v)-\rho_d(v)). \tag{19}
$$
Stačí ověřit, že levá strana je $o_z(1)$ stejnoměrně pro tyto $m$.

* Na $t/128\le s(v)\le 22t$ je cena absolutních rozdílů $O(t d^{-3})=o(1)$ podle (3) a dyadického počítání z (5). Zde výslovně $3^{3d}<\exp(\lambda t/128)$.
* Nad $22t$ by zdroj obou hladin měl $s(q)>20t$, protože $U(x)\le2x$ a prefix má délku nejvýše $3d$. Pro obě hloubky použijeme geometrický ocas a pevné $z$.
* Pod $t/128$ rozbalíme každou nezápornou část zvlášť. Pro délku prefixu $p=m$ či $d$ stojí všechny případy $q>v2^{6p}$ nejvýše $O((1+t)(64/81)^p)$ po součtu $1/v$. V ostatních případech
  $$
    s(q)\le t/128+18d\ln2/\lambda < (t-2d)/64.
  $$
  V obou hloubkách $t,t-j$ tedy stačí (18). Stejnoměrnost plyne z toho, že menší hloubka též roste alespoň jako $t-2d$.

V (19) nyní provedeme průměr přes $m$. Získáme
$$
 h_t(z)=\frac{H(t-d)-H(t-2d)}{d}+o_z(1)
 \ \longrightarrow\ \delta D_z
$$
podle (8), neboť $d/t\to1/10000$. To dokazuje (12). Násobení a umocňování omezených konvergentních posloupností je zde oprávněné. Na obecnou posloupnost se správnou střední hodnotou se argument nevztahuje.

**Rozsah.** Důkaz používá masku přesně v časovém součtu (14) a v disjunktnosti (16). Při periodickém cíli s krátkou periodou nelze tento postup přímo přenést na $h_t$. V (18) a (19) zůstává cíl pevný. Prohlásit (12) za stejnoměrnou v cíli by vyžadovalo nový odhad na dobu, po které zmizí malé zdroje.

## 4. Kontrola periodického kořene

**Důsledek pro každý pevný kladný lichý cíl.** S návratovým faktorem z [§3 normalizace](NORMALIZACE.md) platí
$$
 h_t(y)\longrightarrow G_y\delta D_y,\qquad
 h_t^*(y)\longrightarrow\delta D_y,
$$
kde hvězda započítává jen první zásahy. U periodického $y$ nechť $r$ je nejmenší perioda v čase $U$ a $\beta=W_r(y)<1$. Následující argument má konstanty a prahy závislé na $y$.

Nejdříve v (14) až (18) testujeme **první** zásah v každém výskytu časového indexu. V (15) se testuje první zásah z $v$ ve zbývajícím čase, což původní první zásah nutně splňuje. Při rozbalení do $q'$ mají všechny stavy až do $v$ souřadnici $s>R/2>s(y)$ pro velká $R$. Proto se u $q'$ skutečně počítá první zásah. V (16) přeneseme test prvního zásahu s vahou $1/q$. Na obou dobrých prefixech je $s\ge S/3>s(y)$, takže nejde o pouhý test pozdější návštěvy. Cena výjimek je již v chybě posunu. Aditivita a únik konečných zdrojů z časového okna nyní platí díky jednoznačnosti prvního času. Máme tedy $\sup_t h_t^*(y)<\infty$ a (18) pro první zásahy.

Identita
$$
 h_t(y)=\sum_{0\le j\le t/r}\beta^j h_{t-rj}^*(y)
$$
platí i po omezení na libovolnou společnou množinu zdrojů. Dává omezenost a analogii (18) pro úplné $h_t(y)$ s řezem $s(q)\le t/128$. Pro $t-rj\ge t/2$ použijeme odhad pro první zásahy a sečteme geometrické váhy, pro $t-rj<t/2$ použijeme geometrický ocas a omezenost.

Nakonec zopakujeme (19) pro úplné hladiny s $d=\lfloor t/20000\rfloor$ a spodní hranicí střední oblasti $t/256$. Platí $3^{3d}<\exp(\lambda t/256)$ a $t/256+18d\ln2/\lambda<(t-2d)/128$. Průměr úplných hladin má podle (8) a součtu přes návraty limitu $G_y\delta D_y$. To dává první tvrzení, druhé plyne odečtením $\beta h_{t-r}(y)$. Zvláště u 1 má plná hladina čtyřnásobnou limitu proti prvnímu zásahu. Hodnotu $D_1$ tento výpočet neurčuje.
