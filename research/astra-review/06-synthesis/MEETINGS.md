# M1–M4 · Co se děje před prvním synchronním setkáním

Základem jsou [5.28 §4](../../../docs/phase5.28-report.md), [5.29 §§1–4](../../../docs/phase5.29-report.md), [5.30 §§1–2](../../../docs/phase5.30-report.md), [5.32](../../../docs/phase5.32-report.md), [D–B3](https://github.com/Polik9000/Collatz-conjecture/blob/b83b6fcdb2755c768a96d250d1077d2b7e6c7b19/research/astra-review/04-literature/ORBIT-RESULTS.md) a [E3](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/SEPARATION.md). M1 je elementární. V M2 je oddělen lokální výrok od globálního použití. M3 závisí také na normalizaci z D. V §5 se podařilo nahradit (C) slabší podmínkou (T).

## 1. Stejná veličina na obou stranách

Na kladných lichých číslech nechť $a(x)=v_2(3x+1)$, $U(x)=(3x+1)/2^{a(x)}$, $c(x)=3x/(3x+1)$ a $W_k(q)=\prod_{i<k}c(U^i q)$. Definujme
$$h_k(y)=\sum_{U^k q=y}W_k(q)/q,\qquad h_0(y)=1/y.$$
Uspořádaná dvojice $q,r$ má váhu $W_K(q)W_K(r)/(qr)$, jestliže $y=U^Kq=U^Kr<3^K$ a $U^j y\ne y$ pro $1\le j\le K$. Jinak váží nulu. Tuto konečnou míru na spočetném prostoru označíme $\nu_K$, její hmotnost $E_K$. Jde přesně o součet čtverců $h_K$ na masce. Nechť $\tau$ je první synchronní rovnost, včetně času nula. Položme
$$D_t=\sum_{i<t}{\bf1}_{a(U^i q)\ne a(U^i r)},\qquad
L_t=\sum_{i<t}|a(U^i q)-a(U^i r)|.$$
Na $\tau=t$ je $D_K=D_t,L_K=L_t$. Přenos na jiný typ dvojic by vyžadoval nový důkaz.

## 2. M1 · Řídké změny mají sčítatelnou hmotnost bez analytických hypotéz

Pro každé $0<\epsilon<1$, $\alpha=\log_2 3$ a velká $t$ platí dokonce bez koncového řezu
$$
\sum_{\tau=t,\ D_t\le (1-\epsilon)\log_\alpha t}\frac1{qr}
\le \exp(-c_\epsilon t^\epsilon).
\tag{M1}
$$
Při pevném limitu počtu změn je mez exponenciální v $t$. Proto je na každém intervalu $\eta K\le\tau\le K$, $\eta>0$, v dané třídě i součet přes všechny tyto časy $o(1)$.

**Důkaz.** Pišme $H=\log_2(\max(q,r)+1)$. Na úseku shody délky $l$ začínajícím v $i<t$ mají vstupy nenulový rozdíl dělitelný $2^l$. Jejich velikost plus jedna je nejvýše $2^H(3/2)^i$. Tudíž $i+l+1\le\alpha i+H+1$. Poslední krok před rovností musí být změna, jinak je afinní větev prostá. Po $d=D_t$ změnách máme $t\le(H+1)\sum_{j<d}\alpha^j$. Pro uvedené $d$ tedy $H\gg t^\epsilon$.

Ve vrstvě $2^k\le\max(q,r)<2^{k+1}$ zvolme orientaci s větším $r$. Při daném $q$ má slovo $r$ součet exponentů nejvýše $k+1+2t$, protože $3x+1\le4x$. Pro přesně $d$ změn dá výběr pozic a kladných náhrad nejvýše $\binom td\binom{k+1+2t}d$ slov. Pevný cíl $U^t q$ a slovo určují zpětně nejvýše jediné $r$. Po součtu $1/q$ je příspěvek vrstvy nejvýše
$$2(1+(k+1)\ln2)2^{-k}\sum_{d\le (1-\epsilon)\log_\alpha t}\binom td\binom{k+1+2t}d.$$
Logaritmus faktoru před $2^{-k}$ včetně součtu je $O(\log t\log(k+2t))=o(k)$ stejnoměrně pro $k\gg t^\epsilon$. Geometrický ocas dává tvrzení. Při pevném $d$ nahraďme dolní řez $k\gg t^\epsilon$ řezem $k\gg_d t$. Vztah k E3 je přesný. Před poslední změnou lze na $t-1$ použít E3 při jeho výškových předpokladech, ale pro sčítatelnost zde stačí slabší geometrická separace i pro vysoké dvojice. Použít E3 přímo na $t$ by bylo chybné.

## 3. M2 · Zákon dvojic na celé části před setkáním

**Lokální vstupy.** Pro jeden pevný kladný lichý cíl $z$ bez návratu předpokládejme

- $\sup_{t\ge1}h_t(z)<\infty$,
- pro každé $\epsilon>0$ má v míře $W_t(q)/q$ na $U^t q=z$ výjimka z
  $$\max_{0\le i\le t}\big|\ln U^i q-\ln z-\lambda(t-i)\big|\le\epsilon t,\qquad\lambda=\ln(4/3) \tag{C}$$
  hmotnost $o(1)$.

Jsou to důsledky podmíněných vstupů 5.28 a 5.30 pro pevný cíl. Není zapotřebí jejich rychlost ani JF. Dále používáme publikovanou [Taovu propozici 1.14, (1.26)–(1.27), v této verzi PDF](https://arxiv.org/pdf/1909.03562). Vlastní přenos následuje níže.

**Lokální závěr.** Pro pevné $\eta>0$ sečteme přes $\eta K\le t\le K$ součinové míry $W_t(q)W_t(r)/(qr)$ na $U^tq=U^tr=z$. Pro libovolnou pevnou omezenou funkci $f$ dvou kladných celých čísel a každé $\epsilon>0$ má výjimka z
$$
\max_{0\le l\le t}
\left|\sum_{i<l}\big[f(a(U^i q),a(U^i r))-\mathbb E f(G,G')\big]\right|\le\epsilon t \tag{M2}
$$
hmotnost $o(K)$. Zde $G,G'$ jsou nezávislé s pravděpodobnostmi $2^{-j}$ pro $j\ge1$. Týž závěr platí pro $f(a,b)=|a-b|$. Stačí podmnožina dvojic, tedy i ty s prvním setkáním právě v $t$. Netvrdíme konvergenci v každém jednotlivém čase.

### 3.1. Dvě přesné bilance

Označme $\rho_m(v)=3^m\Pr(B_m\equiv v\bmod 3^m)$, kde $B_m=\sum_{j=1}^m3^{j-1}2^{-(G_1+\cdots+G_j)}$ a $G_j$ jsou nezávislé geometrické exponenty. Vzorec se čte v ternárních zbytcích. Pro každé kladné liché $v$ platí
$$
\sum_{U^m x=v}W_m(x)/x=\rho_m(v)/v. \tag{1}
$$
Postupné inverze $(2^a v-1)/3$ jsou kladné liché, právě když je příslušné slovo legální. Jediná kongruence modulo $3^m$ je vynutí dělením od prvního písmene. Každé takové slovo dává příspěvek $3^m2^{-\sum a}/v$. Tím je (1) dokázáno.

Pod rovnoměrnou pravděpodobností na **všech** zbytcích modulo $3^m$ jsou $\rho_m$ stejnoměrně integrovatelné. Skutečně pro $l\le m$ má projekce $B_m$ zákon $B_l$ modulo $3^l$. Taova oscilace je proto přímo $\mathbb E_{\rm unif}|\rho_m-\rho_l|\ll_A l^{-A}$ po vytažení funkce $\rho_l$ na jemnější úroveň. Pro $R>2\cdot3^l$ je $\rho_m{\bf1}_{\rho_m>R}\le2|\rho_m-\rho_l|$ na výjimečné množině. Menší $m$ nemají ocas. Dostáváme
$$
\omega(R)=\sup_m 3^{-m}\sum_{v\bmod3^m}\rho_m(v){\bf1}_{\rho_m(v)>R}\to0. \tag{2}
$$
Po dyadických vrstvách při $A_0\ge3^m$ a $B_0\le e^{CK}$ tedy
$$\sum_{A_0\le v\le B_0}\rho_m(v){\bf1}_{\rho_m(v)>R}/v\ll_C (K+1)\omega(R). \tag{3}$$
Každá třída má v intervalu $[Y,2Y)$ nejvýše $Y/3^m+1$ zástupců. To vysvětluje omezení zdola.

### 3.2. Přenos po konečně mnoha úsecích

Stačí $\eta\le1$. Zvolme $0<\gamma<\eta/2$ velmi malé vzhledem k toleranci a $\|f\|_\infty$. Na každé dráze ponecháme úplné bloky délky $m=\lfloor\kappa K\rfloor$ počínající v $0,m,2m,\dots$ a končící nejpozději v $t-\gamma K$. Volíme $0<\kappa<\gamma$ tak malé, aby $4\kappa\ln2<\lambda\gamma/2$. Zbývá méně než $(\gamma+\kappa)K+1$ kroků, což je pro omezené $f$ zanedbatelné v dané toleranci. Počet bloků je omezen nezávisle na $K$. Z (C) s chybou nejvýše $\lambda\gamma/2$ jsou mimo souhrnnou hmotnost $o(K)$ všechny hraniční stavy těchto bloků v
$$I_K=[\exp(\lambda\gamma K/2),\exp(CK)]$$
pro pevné dost velké $C$. Přechod z jedné souřadnice na dvojice zde násobí chybu nejvýše $2\sup_t h_t(z)$.

Nyní na jedné souřadnici uvažujme **všechny** liché zdroje, jejichž prvních $j$ bloků má hranice v $I_K$. Přenášíme váhu $W_{jm}(q)/q$, případně vyhazujeme stavy. Na začátku je majoranta $C_0/v=1/v$. Pokud na hranici $j$ máme $C_j/v$, na další dostaneme podle (1) nejvýše $C_j\rho_m(v)/v$. Odstraňme na ní hodnoty $\rho_m(v)>R_j$. Cena v dosud přenesené váze je podle (3) nejvýše $C' C_j(K+1)\omega(R_j)$ a nová majoranta $C_{j+1}/v$ s $C_{j+1}=C_jR_j$. Pro libovolnou předem danou $\xi>0$ lze zvolit konečně mnoho pevných $R_j$ **postupně**, aby součet cen měl limsup po dělení $K$ pod $\xi$. Jediný společný řez by bez rychlosti v (2) nestačil.

Proč se cena v součtu přes $t$ neznásobí číslem $K$? Pevný zdroj dosáhne pevného $z$ nejvýše v jednom čase, neboť $z$ nemá návrat. Pozdější faktory $W$ jsou nejvýše jedna. Pro dvojici se násobí pouze omezenou hmotností partnera ve stejném čase. Tady nelze dosadit periodický cíl ani měnit $z$ s $K$.

### 3.3. Odchylky ve zbývajících dvojicích

Na začátku každého bloku $j$ je společná váha po zapomenutí cíle nejvýše $C_j^2/(vw)$ pro $v,w\in I_K$. Počítáme každý zdrojový pár nejvýše jednou ze stejného důvodu jako výše. Rozdělme na $O(K^2)$ dyadických obdélníků. V každém z nich, i při částečném okraji po rozšíření na celý obdélník, jsou hmotnosti tříd dvou lichých vstupů modulo $2^{3m+1}$ shora omezeny absolutní konstantou krát rovnoměrná lichá součinová pravděpodobnost krát $C_j^2$. Důvodem je dolní mez výšek v $I_K$ a volba $\kappa$.

Na lichých třídách má každé slovo součtu $A\le3m$ přesně pravděpodobnost $2^{-A}$, díky afinní bijekci. Doplněk má pravděpodobnost $\Pr(\sum G_i>3m)$, exponenciálně malou (např. moment v $4/3$ dává $[2(3/4)^3]^m$). Pro dvě nezávislé kopie je odchylka součtu omezeného $f$ v libovolném prefixu bloku nad $\epsilon' m$ exponenciálně vzácná podle Hoeffdingovy nerovnosti a součtu přes $m$ prefixů. Po sečtení obdélníků a konečně mnoha bloků dostáváme $o(1)$ při pevných řezech. Volbou $\epsilon'$ dostatečně malé proti $\epsilon\eta$ a zahrnutím krátkého konce dostáváme (M2) až na cenu $O_z(\xi K)+o(K)$. Teprve nyní necháme $\xi\downarrow0$.

Pro neomezené $|a-b|$ nejprve oba exponenty ořízneme na $B$. Součet každé souřadnice dělený $t$ konverguje mimo výjimky hmotnosti $o(K)$ ke 2 podle (C) a
$$\ln(z/q)=t\ln3-\ln2\sum_{i<t}a(U^i q)-\ln W_t(q).$$
Před zásahem nejsou opakování, tedy $-\ln W_t(q)\le(1+\ln t)/3$. Pro oříznuté součty platí právě dokázaná verze. Rozdíl mezi oběma průměry se proto kontroluje přes $2-\mathbb E\min(G,B)\to0$. Celková chyba kontroluje všechny prefixy současně. Necháme $B$ růst až nakonec.

### 3.4. Globální přenos

Přijměme i prostorovou lokalizaci 5.29 §3, tedy $\lim_{B\to\infty}\limsup_K\nu_K(z_{\rm první}>B)/K=0$. Na každém konečném souboru cílů lze použít M2 pro každý zvlášť. Periodický bod se pro dost velké $K$ do masky nepromítne, následná společná cesta ostatních pouze násobí váhu faktorem nejvýše jedna. Po konečném součtu pošleme $B\to\infty$. Pro $\eta K\le \tau\le K$ tedy až na $o(K)$ hmotnosti při každé pevné toleranci
$$
D_\tau/\tau\ \longrightarrow\ 2/3,\qquad
L_\tau/\tau\ \longrightarrow\ 4/3.
$$
První konstanta je $1-\sum 4^{-j}$, druhá $4-2\mathbb E\min(G,G')=4-2(4/3)$. Jde o výrok o hmotnosti výjimek. Není to tvrzení o nezávislosti celé dvojice posloupností, ani o náhodnosti jedné zvolené unikající dráhy.

## 4. M3 · Rozhodnutí testu horní proti dolní mezi

Přidejme předpoklady D–B3 včetně absolutní Cesàrovy konvergence (V) a označme $A=\lambda^2\sum_C b_C^2/4$, s $\lambda=\ln(4/3)$ a $b_C$ jako v 5.28. Pak jako konečné míry

$$
\frac1K(\tau/K,D_K/K,L_K/K)_*\nu_K
\ \Longrightarrow\ A\int_0^1\delta_{(u,\,2u/3,\,4u/3)}\,du.
$$

První souřadnici dává D–B3. Na $[\eta,1]$ platí M2, zbývající hmotnost dělená $K$ je nejvýše $A\eta+o(1)$. Použijeme omezené spojité testy a poté $\eta\downarrow0$. Při $A>0$ je tedy $D_K/K$ ve vážené pravděpodobnosti limitně rovnoměrné na $[0,2/3]$ a $L_K/K$ na $[0,4/3]$. Při $A=0$ pravděpodobnostní závěr nepoužíváme.

**Rozhodující srovnání.** Pro $0<a<b\le1$ je celá váha na $aK<\tau\le bK$ rovna $A(b-a)K+o(K)$. Omezení na $D_\tau\le\tau/2$ ji sníží na $o(K)$, ale *také dolní předpověď na této podmnožině je nula v měřítku $K$*. Na $|D_\tau/\tau-2/3|<0.01$ zůstává původní hlavní člen. Přímý spor by dal nezávislý odhad $o(K)$ právě tam, třeba ještě s omezením na typické profily a návratovou masku. E3 se svým pevným počtem změn tuto část nezasahuje. Nelze tudíž zaměnit širokou dolní mez za mez na blízkých dvojicích. Nejperspektivnější doplněk musí využít společné pokračování za setkáním. Vlastní přenos M2 lze falšovat už na jediném neperiodickém kořeni, i když později vstoupí do cyklu.

## 5. M4 · Odstranění individuálního zákona (C) z průměrovaného výsledku

Pro pevný neperiodický lichý cíl $z$ označme $T_z(q)$ první čas zásahu na hodinách $U$ (pouze v tomto oddílu). Na množině návštěvníků použijme míru $\sigma(q)=W_{T_z(q)}(q)/q$. Položme
$$
B(N)=\sigma\{\ln q\le\lambda N\},\qquad H(N)=\sigma\{T_z(q)\le N\}=\sum_{0\le t\le N} h_t(z).
$$
Pro průměrovaný závěr M2 stačí vedle $\sup_t h_t(z)<\infty$ **jediná jednostranná podmínka**
$$
\limsup_{N\to\infty}(B(N)-H(N))/N\le0. \tag{T}
$$
Klasická normalizace z 5.28 má oba členy po dělení $N$ konvergentní k $\lambda D_z/2$. Lze tedy v globálním použití M2–M3 úplně vynechat samostatné převzetí 5.30 o hodinách v každé jednotlivé hloubce. Samotné (T) zde nedokazuji bez vstupů a neodstraňuji prostorovou lokalizaci.

### 5.1. Rychlé příchody jsou vzácné bez (T) i bez meze na $h$

Pro každé pevné $\delta>0$ platí
$$
\sigma\{t=T_z(q)\le K,\ \ln q>\lambda t+\delta K\}=o(K). \tag{4}
$$
Nejprve lze omezit na $\ln q\le 6K$. Pro $t\le K$ platí $q\le z\,2^{A_t}3^{-t}$, kde $A_t$ je součet prvních $t$ exponentů. Hmota vyšších zdrojů je v každé vrstvě nejvýše
$$
3^t z^{-1}\Pr\left\{\textstyle\sum_{i=1}^t G_i>(6K-\ln z)/\ln2\right\}\le z^{-1}6^K(4/3)^{-(6K-\ln z)/\ln2}
$$
podle (1) bez kongruence. Pravá strana klesá exponenciálně.

Užitečný pomocný fakt pro libovolné $0<d<1$ a $\zeta>0$ zní takto. Položme $v_i=U^iq$ a $I=[e^{dK},e^{8K}]$. Až na $\sigma$-hmotnost $o(K)$ mezi návštěvníky s $t\le K,\ln q\le6K$ platí
$$
\left|\ln v_l-\ln q+\lambda l\right|\le\zeta K \tag{5}
$$
současně pro $0\le l\le t$, dokud $v_0,\dots,v_{l-1}\in I$, **včetně kroku opuštění**. Horní kraj nelze překročit z růstové meze. Pro důkaz použijme §§3.1–3.3 v jedné souřadnici, s $m=\lfloor\kappa K\rfloor$ a $4\kappa\ln2<d$. V každém bloku zařazeném na základě už prošlých hranic požadujme
$$
\max_{l\le m}|A_l(v_{jm})-2l|\le \zeta' m.
$$
Geometrický zákon má momenty v okolí nuly, takže pevná kladná tolerance dává exponenciálně malý doplněk. Explicitně pro centrovaný přírůstek je logaritmus momentové funkce $O(s^2)$ pro $s$ blízko nuly. Použijeme obě znaménka se $s$ dost malým proti $\zeta'$ a sečteme $m$ odhadů. Opět připojíme výjimku $A_m>3m$. Lze otestovat celý následující blok, i když k zásahu či výstupu dojde uvnitř něj. Majoranta na začátku bloku používá jen předchozí váhu. Každý zdroj se počítá pro daný blok jednou, v součtu přes časy se cena nenásobí. Odstraňování těžkých tříd probíhá jen u dokončených bloků s hranicí v $I$, stejně jako v §3.2. Po sečtení odchylek je chyba v součtu exponentů nejvýše $2\zeta'K$ pro $\kappa<1$ a velká $K$. Korekce logaritmu je před výstupem nejvýše $K e^{-dK}/3$. To dává (5) při dost malé $\zeta'$, po odeslání ceny řezů k nule. Jestliže $\ln q>\lambda t+\delta K$, zvolme $d,\zeta<\min(1,\delta/3)$. Podle (5) nelze odejít spodem ani skončit v pevném $z$. To dokazuje (4).

### 5.2. Porovnání dvou řezů téže míry

Z (4) a elementární meze
$$
\sigma\{\lambda N<\ln q\le(\lambda+\delta)N\}\le\delta N+O(1)
$$
dostáváme $\sigma\{t\le N,\ln q>\lambda N\}=o(N)$, když nakonec pošleme $\delta$ k nule. To samo dává $\liminf (B-H)/N\ge0$. Podmínka (T) po odečtení průniku dává přesně chybějící opačnou část
$$
\sigma\{\ln q\le\lambda N,\ t>N\}=o(N).
$$
Pro pevné $\delta>0$ vložme mezi $\ln q/\lambda$ a $t$ při rozdílu větším než $\delta K/\lambda$ některý z konečně mnoha bodů mřížky $N=\lfloor i K/J\rfloor$, $1\le i\le J$, kde $J>2\lambda/\delta+2$. Proto
$$
\sigma\{t\le K,\ |\ln q-\lambda t|>\delta K\}=o(K). \tag{6}
$$
Tento krok nepřenáší chybu z jedné vrstvy na všechny časy bez kontroly.

### 5.3. Z výšky zdroje na maximální hodiny v průměru

Na $t\ge\eta K$ zvolme malé $0<\gamma<\eta/2$. Uplatníme (6) a (5) s $d,\delta,\zeta<\lambda\gamma/4$. Do času $\lfloor t-\gamma K\rfloor$ nemůže nastat výstup spodem, protože i při prvním výstupu by logaritmus byl nad $dK$. Dostáváme proto správný profil do této chvíle s chybou nejvýše $(\delta+\zeta)K+\ln z$. Na zbytku je logaritmus nezáporný a roste na krok nejvýše o $\ln2$. Je tedy nejvýše $(\lambda\gamma+\delta+\zeta+\gamma\ln2)K+O_z(1)$. Zvolíme nejprve $\gamma$ dost malou vzhledem k $\epsilon\eta$. Tím je (C) prokázáno **v součtu přes vrstvy s výjimkou $o(K)$**, což je přesně forma použitá v §3. Mezi jednotlivými vrstvami ještě může být řídká výjimečná podposloupnost. Meze na partnerskou hmotnost používáme až při přechodu na dvojice. Pro směr 23 tak stačí auditovat méně externích vstupů.
