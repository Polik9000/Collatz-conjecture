# E5. Rostoucí množiny prvočísel u obou konců vlny

**VERIFIED při publikované větě Yu 1.** Odpověď na první test D, REPORT §4 III. Důkaz používá argumenty M [5.4](../../../docs/phase5.4-report.md), [5.12](../../../docs/phase5.12-report.md) a [5.14](../../../docs/phase5.14-report.md). Novým krokem vůči nim je volba horního řezu výšek v závislosti na $N$, která současně pohltí růst konstanty v diofantickém odhadu a ještě dovolí počítat všechny možné hladké části. Prioritu mimo projekt neznám.

## Věta

Fixujme kladný zdroj $n$ a reálné $C>0$. Uvažujme libovolné prefixy $x_0=n,\ldots,x_{N-1}$ zkrácené mapy $T$ s navzájem různými vstupy. Pišme $z=\ln N$, $N\to\infty$. Pro každý horizont smíme zvolit jednu společnou množinu $S_N$ lichých prvočísel, klidně až po prohlédnutí prefixu. Vyžadujeme

$$
s=|S_N|=o\left(\sqrt{z/\ln z}\right),\qquad \ln p\le z^C\quad(p\in S_N).
\tag{1}
$$

Přesněji lze zadat libovolnou obálku $s\le s_0(N)$ splňující (1). Prahy pak platí současně pro všechna taková $S_N$. Vstupem vlny je liché $\mu=x_a$ v čase $a<N$ na počátku dráhy nebo po sudém vstupu, s $k_a=v_2(\mu+1)\ge2$. Po všech $k_a$ lichých a $g_a\ge1$ následujících sudých krocích označme první další lichou hodnotu $\nu_a$. Může ležet za horizontem. Pro liché $w>1$ pišme

$$u=[w]_{S_N}=\prod_{p\in S_N}p^{v_p(w)},\quad b=w/u,\quad r(w)=\ln b/\sqrt{\ln w},\qquad r(1)=0.$$

Pro všechna reálná $t\ge1$ platí stejnoměrně

$$
\boxed{\sum_{a<N} k_a\,{\bf1}\{\min(r(x_a),r(\nu_a))\le t\}
\ \ll_{n,C}\ (s+1)^2t^2\,N/z.} \tag{2}
$$

Sčítá se pouze přes uvedené začátky a vždy plná původní délka $k_a$. Pro $t=1$ je to $o(N)$ na předepsaném rozsahu. Například lze vzít všechna lichá prvočísla nejvýše $(\ln N)^{1/3}$, nebo až $\lfloor(\ln N)^{1/3}\rfloor$ libovolných lichých prvočísel do $N^{10}$ pro dost velké $N$. Nepovoluje se různý seznam pro každý sčítanec.

## Důkaz

**Čas a vzdálenost.** Z $\mu+1=2^k w_0$ máme $2^g\nu+1=3^kw_0$. Všechny potřebné časy jsou do $H=4(N+\lceil\log_2(n+1)\rceil+1)$, protože $x_a\le2^a n$, $k\le a+\log_2(n+1)$ a $g\le\log_2 x_{a+k}$. Liché běhy jsou disjunktní, totéž platí pro mezery, tedy $\sum k,\sum g\le H$. Začátky mají násobnost hodnot nejvýše jedna, cíle nejvýše dvě, protože nejvýše poslední cíl má čas alespoň $N$. Oba konce odhadneme zvlášť.

Pro jeden druh konců položme $L=\ln w$. U $w>1$, $u\ge w^{1/2}$ přiřaďme vždy jeden z $s$ prvočinitelů s mocninou alespoň $w^{1/(2s)}$. Pro $s=0$ je tento výběr prázdný. Při dvou sousedních návštěvách téže barvy ve vzdálenosti $d$ dělí společná mocnina nenulový zbytek $R_d<3^d$, jelikož první vstup je lichý. Předchozí stav je alespoň $w2^{-d}$. Proto $L\le d(\ln2+2s\ln3)$. Za první výskyt zaplatíme nanejvýš $\ln n+H\ln2$ v každé barvě, takže

$$\sum_{w>1,\ u\ge w^{1/2}} L\ll_n (s+1)^2 N. \tag{3}$$

**Stejnoměrná konstanta.** Použijeme [Yu, Acta Arithmetica 89 (1999), věta 1, s. 337–339](https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf#page=3), [DOI](https://doi.org/10.4064/aa-89-4-337-378). V (1.10) při pevném tělese a prvoideálu a $h$ bázích je logaritmus konstanty nejvýše $O(h\ln(h+2))$. Skutečně $\omega_q(h)\le h!/2^{h-1}$ podle poznámky před větou 1. Po dosazení zbývá nejvýše exponenciální faktor v $h$, faktor $(h+1)^{h+2}h$ a logaritmický faktor. Nepoužívám zmenšení podle (1.11).

Pro začátek použijeme valuaci $\mu^2-1$ nad 2 v $\mathbb Q(\zeta_3)$, pro konec valuaci $(2^g\nu)^2-1$ nad 3 v $\mathbb Q(i)$. Obě prvočísla jsou v příslušném tělese nerozvětvená, reziduální stupeň 2 plyne z ireducibility $X^2+X+1$ modulo 2 a $X^2+1$ modulo 3. Tělesa splňují (1.2). První valuace dominuje $v_2(\mu+1)$, druhá dominuje $v_3(2^g\nu+1)\ge k$. Všechny aktivní báze jsou jednotky v příslušném místě, neboť $\mu$ je liché a $3\nmid\nu$. Bereme jen aktivní prvočísla, $b$ jako jedinou bázi při $b>1$ a u cíle ještě 2. I při $\nu=1$ je součin před odečtením větší než jedna. Exponenty jsou nejvýše $O_n(N)$ podle časové meze, takže faktor $\ln B$ v (1.8) stojí $O_n(z)$. Každá výška prvočísla v (1.5) je $O(1+z^C)$, výška pohyblivého $b$ je $O(1+\ln b)$. Máme nejvýše $s+2$ bází. Dostáváme pro oba konce

$$
 k\le M_N(1+\ln b),\qquad
 \ln M_N=O_{n,C}((s+1)\ln z)=o(W),\qquad W=\sqrt{z\ln z}.
 \tag{4}
$$

Zde jsme použili $\ln(s+2)=O(\ln z)$ a (1). Právě závěrečná rovnost je podmínkou na růst. Žádné dřívější $O_S$ se nepřenáší na proměnné $S_N$.

**Tři oblasti.** Pro $t\ge\sqrt z/2$ stačí celková hmotnost $H$. Jinak položme $A=z^2/(4t^2)>4t^2$, $B_*=\exp(W)$ a uvažujme jen $r(w)\le t$. Pro $L>A$ platí $\ln b\le t\sqrt L<L/2$ a tedy (3).

1. Při $L\le A$ je $b\le\sqrt N$. Hladkou část lze vybrat nejvýše $(1+A/\ln2)^s$ způsoby. Včetně násobnosti a (4) je plná cena nejvýše $2\sqrt N(1+A/\ln2)^sM_N(1+z)=N^{1/2+o(1)}$. Zahrnuje to i 1.
2. Je-li $A<L\le B_*$, začátkům přiřaďme $\ell=2$, cílům $\ell=3$. Pro $k\ln\ell\le t\sqrt L$ máme $k/L\le 2t^2/(z\ln\ell)$, a použijeme (3). Ze zbývajících cílů vyřídíme $g>zk$ za součet nejvýše $H/z$. U ostatních členů platí $b<\ell^k$. Na začátku $ub\equiv-1\bmod2^k$, na konci $2^gub\equiv-1\bmod3^k$. Pro dané $(u,k)$, případně $(u,k,g)$, je proto nejvýše jedno možné $b$. Z (4) máme $k\le M_N(1+\sqrt z\,e^{W/2})\le e^W$ pro dost velké $N$, dále $g\le ze^W$ tam, kde je ho třeba počítat. Počet možností $u$ nepřekročí $(1+e^W/\ln2)^s$. Včetně váhy a násobnosti je cena nejvýše $\exp(O((s+1)W+\ln z))=\exp(o(z))$, protože $sW=o(z)$. Je nezbytné zahrnout délku mezery u cíle.
3. Pro $L>B_*$ dává (4) $k/L\le M_N(e^{-W}+t e^{-W/2})=o(1/z)$ stejnoměrně ve zbylém rozsahu $t$. Použijeme (3).

Po sečtení horních mezí pro oba konce je dokázáno (2). Všechny absorpce jsou stejnoměrné při zadané obálce, od jakého $N$ platí závisí i na ní. Žádná efektivní rychlost konvergence libovolného malého $o$ se nepředpokládá.

## Důsledek pro jednu hypotetickou unikající dráhu

Na takové dráze mají plné vlny celkovou váhu nejméně $c'N$ pro každé pevné $0<c'<2\log_3 2-1$ a velká $N$. Vskutku ze součinu poměrů a různých stavů je počet lichých $q_N\ge N\log_3 2-O_n(\ln N)$. Nejvýše $N-q_N+1$ běhů může odebrat po jednom singletonu. Volba $t=\epsilon\sqrt z/(s+1)$ s dost malým pevným $\epsilon>0$ v (2) zaručí alespoň polovinu váhy s oběma poměry většími než $t$, přičemž $t\to\infty$. Množina může být vybrána po pozorování i adversárně v rozsahu (1), protože důkaz sečítá jen přes jednu zvolenou množinu a konstanty i práh fungují pro každou takovou volbu.

Tím se zužuje možnost vynutit lineární zachycení rozšířením seznamu prvočísel. Stále chybí opačná dolní mez. Výsledek nebrání tomu, aby oba konce většiny váhy postupně nabývaly velké vnější části.

**Kontrola pro dalšího recenzenta.** Odděleně ověřit růst (1.10) u Yua, obě lokální pole, případ $\nu=1$ a přechod mezi $s\ln z=o(W)$ a $sW=o(z)$. Užitečný test ostrosti je hledat jiný způsob účtování barev v (3), případně překročit řád $\sqrt{z/\ln z}$ bez spoléhání na pouhé zvětšení $B_*$. Článek [Verger-Gaugry](https://doi.org/10.66833/UDT-2026-0001) poskytuje příbuzný kontext pro pevné množiny a lokální minima, nikoliv zde použitou stejnoměrnou konstantu.

[junctions.py](junctions.py) zkouší aritmetiku, přetečení za horizont, opakování koncové hodnoty a obě jednoznačnosti na 94 292 výskytech včetně 573 s cílem 1. V 33 402 případech je ternární valuace ostře větší než přicházející délka. [Výstup](junctions.txt) neodhaduje asymptotický práh.
