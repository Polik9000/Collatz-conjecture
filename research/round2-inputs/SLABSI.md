# Kolik rychlosti míchání stačí

Toto je doplněk k důkazu s exponentem 3. Zde se z [Taovy propozice](PRENOS.md) použije podstatně méně. Čísla rovnic odkazují na hlavní text. Jde o **dostačující** podmínky, bez tvrzení o ostrosti. Nechť
$$
 u(l)=\sup_{n\ge m\ge l}3^{-n}\sum_{x\bmod 3^n}|\rho_n(x)-\rho_m(x)|.
$$
Zachováváme aritmetickou rekurzi konkrétních $\rho$. Následující výroky nejsou větami pro libovolnou posloupnost hustot.

| Jediný dodatečný odhad pro tyto hustoty | Závěr |
|---|---|
| $\sum_{j\ge0}u(2^j)<\infty$ | Obě směrnice (8), rozptýlení značky s chybou $o_M(1)$ |
| $\sum_{j\ge0}(1+j)u(2^j)<\infty$ | Navíc (12), (13) s $o_M(1)$, lokální i globální M2 a vzorec M3 (30) včetně dovoleného $A=0$ |
| $u(l)=O(l^{-a})$ s jediným $a>1/2$ | Navíc společná dolní mez (20), tedy kladnost $A$ při existenci divergentní komponenty |

Zvláště v druhém řádku stačí libovolná pevná kladná mocnina. Ve třetím stačí i **jediný celočíselný exponent 1**. (V), F a JF se nepřidávají.

## 1. Součty přes intervaly zdrojů

Při pravidle posunu se v (5), (6) platí za změnu hustoty $O(Ru(\lfloor R/10000\rfloor))$. Po vydělení délkou tedy přechod z $R$ na $2R$ stojí
$$
 e(R)=R^{-1/3}+u(\lfloor R/10000\rfloor)
$$
až na absolutní násobek. První předpoklad stačí pro sčítatelnost po zdvojnásobení a vymizení ocasu. Tím fungují (9), (10) se změněnou chybou a celá věta 1. Totéž platí pro lemma 2 s chybou $O(\sum_{j\ge0}e(4\cdot 2^j S)+e(S))=o(1)$ pro $S=s(M)\to\infty$. Jde o limsup po zdrojích, až potom se zvětšuje $M$. Stejně se změní chyba v (16).

## 2. Maximální odhad za celý rozsah hloubek

Vybírejme rovnoměrně třídu $X$ modulo $3^{3d}$, kde $d\ge2$, a vyhodnocujme kratší funkce redukcí. Potřebujeme
$$
 \mathbb E\max_{d\le m\le3d}|\rho_m(X)-\rho_d(X)|
 \ll \log(2d)\,u(d)+d^{-2}. \tag{32}
$$
Pouhé sečtení odhadů pro jednotlivá $m$ by dalo nežádoucí faktor $d$.

**Ořezání.** Pro délku $n=d,3d$ rozložme $\rho_n$ na příspěvky dobrých a ostatních slov. V [notaci (21)](KLADNOST.md) berme za dobrá slova se součtem $\le3n$, $\omega_w\le n^6$ a $\beta_w\le n^6$. Při geometrickém výběru je $\mathbb E\,2^{-G}=1/3$, tedy $\mathbb E\omega_w=1$ a $\mathbb E\beta_w=n/3$. Markovova nerovnost a exponenciální ocas pro součet dávají odmítnutou pravděpodobnost $O(n^{-5})$. To je přesně plný průměr špatného příspěvku. Podle elementárního počítání (21) s $k=0,f=1$ je dobrý příspěvek bodově $O(n^7)$. Použili jsme pouze §1 uvedeného textu, bez jakéhokoli odhadu míchání či kladnosti.

**Maximalita.** Pro $\mathcal F_m$ určenou redukcí modulo $3^m$ je
$\rho_m-\rho_d=\mathbb E[\rho_{3d}-\rho_d\mid\mathcal F_m]$ pro $d\le m\le3d$ díky přesné projekci. Rozložme koncový rozdíl na rozdíl dobrých částí $Y$ a zbytek $Z$. Pro $Z$ dává už trojúhelníková nerovnost po součtu přes $m$ cenu $O(d^{-4})$ v očekávaném maximu. Máme $|Y|\ll d^7$ a $\mathbb E|Y|\le u(d)+O(d^{-5})$. Pro $b>0$ platí
$$
 b\,\Pr\left\{\max_{d\le m\le3d}|\mathbb E[Y\mid\mathcal F_m]|>b\right\}
 \le\mathbb E|Y|.
$$
Rozdělíme událost podle prvního překročení. Každý kus patří do příslušné $\mathcal F_m$, takže na něm integrujeme majorantu $\mathbb E[|Y|\mid\mathcal F_m]$ a pak disjunktně sečteme. Integrací pravděpodobnosti od $d^{-2}$ do $O(d^7)$ a přidáním $d^{-2}$ získáme (32).

## 3. Jak maximum nahradí mocninu v důkazu pro jednu hloubku

V [důkazu (14)](HLADINY.md) užijme (7) pro každé $m$, ale s náhradou $\rho_m$ za $\rho_d$ počkejme do průměru přes $2d\le m<3d$. Na společném $J_R$ stojí náhrada nanejvýš
$$
 \frac1d \sum_{s(v)\in J_R}\frac{\max_{d\le m\le3d}|\rho_m(v)-\rho_d(v)|}{v}
 \ll (R/d)\big(\log(2d)u(d)+d^{-2}\big).
$$
Pro jedno $v$ je totiž v masce nanejvýš jedno $m$ s $U^{t-m}v=y$. Pro verzi s první návštěvou je nanejvýš jedno $m$ i v cyklu. Napravo počítáme po intervalech $[Y,2Y)$ s periodou $3^{3d}$, která je menší než nejnižší použitá výška. Odhad (32) se tak vztahuje i na tento součet. Část s $\rho_d$ rozbalíme a zprůměrujeme přesně jako v původním důkazu. Násobek $R/d$ je omezený. Chyba v (14) je tedy $O(R^{-2}+\log(2R)u(\lfloor R/1000\rfloor))$, sčítatelná na dyadických škálách za druhého předpokladu. V (17) se nově sčítá $O(e(S))$. Platí proto omezenost, (18) i (13) s vymizením bez specifikované rychlosti.

Rovněž v (19) stačí v průměru přes $m$ odhadovat součty absolutních rozdílů na $t/128\le s(v)\le22t$. Tentýž výpočet stojí $O((t/d)(\log(2d)u(d)+d^{-2}))=o(1)$ pro pevné $d/t$ v limitě kladné a dost malé. Na obou krajích zůstávají původní odhady. V periodickém rozšíření použijeme upravené konstanty a pro každé $v$ součet vah všech možných návštěv $\le G_y$ místo jedničky. Tím dostáváme bodovou konvergenci i zde. V [§6 o dvojicích](SETKANI.md) stačí $\frac1d\sum_m\|P-Q\|_1=o(1)$ místo stejnoměrnosti v (31), protože konečná nerovnost se stejně průměruje a hmotnost partnera je omezená.

Pro (23) postačí $u(l)\to0$. V prostorové lokalizaci, (27) a (29) postačí vymizení zbytků v lemmatu 2 a (13). Vzorce (25) a (30) tudíž zůstávají v platnosti. Bez třetího předpokladu jsme dosud nepoužili žádnou společnou dolní mez.

## 4. Kladnost při $a>1/2$

Změňme jen parametry v [důkazu (20)](KLADNOST.md). Fixujme $0<\eta<\min(1/2,a-1/2)$ a zvolme délky $L_j=\lceil(101/100)^j\rceil$, $d_j=\sum_{i<j}L_i$, $k_j=L_j$. Požadujme v každém bloku délky $L$ odchylku součtu od $2L$ nejvýše $\min(L/10,L^{1/2+\eta})$. Pravděpodobnost odmítnutí $r_j\ll\exp(-c L_j^{2\eta})$ plyne pro velká $L_j$ momentovou funkcí s parametrem malého konstantního násobku $L_j^{-1/2+\eta}$. Konečné výjimky nezmění kladnost nekonečného součinu, protože blok samých dvojek vždy projde.

Platí $d_j/L_j\to100$. Pro všechna dříve přijatá slova tedy zůstává $\omega_w\le e^{-c_1d_j}$ a $\beta_w\le\sum_i e^{-c_1d_i}2^{L_i}<\infty$, kde $c_1=1.9\ln2-\ln3$. Také pro $k\le L_j+k_{j+1}$ je $3^k e^{-c_1d_j}$ omezené, protože $2.01\ln 3<100c_1$. Počet možných celkových součtů předchozích bloků je
$O(1+\sum_{i<j}L_i^{1/2+\eta})=O(L_j^{1/2+\eta})$.
V kroku (21) máme právě tento faktor. Změna $g_{j+1}-g_j$ má supremum
$$
 O\big(L_j^{1/2+\eta}(L_j^{-a}+r_j)\big).
$$
Totéž bez $r_j$ stačí pro mezilehlá $n$ mezi $d_j+k_j$ a $d_{j+1}+k_{j+1}$. Obě řady konvergují geometrickým růstem $L_j$ a přísnou volbou $\eta$. Výběr jednoho válce a přenos na všechny jednotky fungují beze změny. Tím je dokázán třetí řádek tabulky. Z výpočtu neplyne selhání závěru pro slabší rychlost.
