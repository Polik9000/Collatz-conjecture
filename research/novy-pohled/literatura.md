# Nový pohled na Collatzovu hypotézu: kritická mapa literatury

Datum: 25. prosince 2026. Rešerše pro projekt, který dosud stál na vylučování cyklů v Leanu, 2-adických a diofantických argumentech (2^n proti 3^u, Baker, Rhin), hustotních výsledcích typu Tao a iracionalitě konkrétních paritních slov. Cílem je zjistit, jestli existuje opravdu jiný úhel pohledu (geometrie, automaty, logika, analýza), a poctivě říct, co z toho má šanci.

Značení: neformální nebo nerecenzované zdroje (arXiv bez časopisecké verze, Zenodo, GitHub) jsou označené **[nerecenzováno]**. Kde jsme plný text nečetli a vycházíme ze shrnutí, je to napsáno.

---

## 0. Filtr, kterým projde každý přístup

Označme T_d(n) = n/2 pro sudé n a (3n+d)/2 pro liché n.

- d = +1 je Collatz. Jediný známý cyklus na kladných číslech je {1, 2}.
- d = -1 je totéž co 3n+1 na záporných číslech (zobrazení n ↦ -n převádí jedno na druhé). Má navíc cykly přes 5 (5, 7, 10) a přes 17 (17, 25, 37, 55, 82, 41, 61, 91, 136, 68, 34).
- d = 5 má cykly přes 1, 5, 19, 23, 187, 347.
- 5n+1 má orbity, o kterých se věří, že utíkají do nekonečna.

Hypotéza má dvě poloviny a každá má svůj "test":

1. **Žádný jiný cyklus.** Důkaz musí selhat pro 3n-1 (a pro 3n+5). Pokud argument nikde nepoužívá znaménko +1, kladnost nebo konkrétní konstantu, pak by "dokázal" i něco, co je pro 3n-1 nepravda. Takový argument je jen přeformulování.
2. **Žádná divergentní orbita.** Důkaz musí selhat pro 5n+1. Tady obvykle stačí, že argument používá 3 < 4 (průměrný drift log 3 - 2 log 2 < 0). Jenže pozor: divergenci neumíme vyloučit ani pro 3n-1, takže 3n-1 tuto polovinu nerozliší.

Tobiasův projekt se dosud věnoval hlavně polovině 1. Proto je filtr 3n-1 hlavní měřítko celé zprávy. U každého přístupu odpovídáme na otázku: **Co v něm "ví", že je tam +1 a ne -1?**

Navíc platí meta-výsledek z logiky (sekce 5): pro obecná "Collatzova" zobrazení je otázka nerozhodnutelná. Žádná metoda, která funguje stejně pro všechna taková zobrazení, tedy nemůže fungovat. Filtr 3n-1 je praktická verze téhož varování.

Hodnocení "slibnosti" 0 až 3: 0 = jen přeformulování nebo slepá ulička, 1 = zajímavé, ale bez reálné cesty k důkazu, 2 = filtr v principu projde nebo dává skutečné nové výsledky na podproblémech, 3 = rozumná cesta k plnému důkazu (nic takového jsme nenašli).

---

## 1. Komplexní dynamika: celé funkce, Fatouovy a Juliovy množiny

**Shrnutí.** Collatzovo zobrazení lze rozšířit na celou (holomorfní na celé rovině) funkci, například f(z) = z + 1/4 - (2z+1)/4 · cos(πz). Pro sudé celé z dává z/2, pro liché (3z+1)/2. Pak lze použít teorii iterace celých funkcí: rovina se dělí na Fatouovu množinu (stabilní chování) a Juliovu množinu (chaos). Letherman, Schleicher a Wood studovali právě tuto funkci. Podle souhrnů v literatuře (plný text jsme nečetli) ukázali, že celá čísla leží ve Fatouově množině a že případná divergentní celočíselná orbita by musela ležet v takzvané putující (wandering) doméně. Vyloučit takovou doménu neumí. Chamberland studoval reálné spojité rozšíření na přímce. Celočíselné cykly jsou v něm přitahující, ale reálná dynamika mezi celými čísly je bohatá a otázku nezjednodušuje.

**Co je dokázáno.** Strukturní výsledky o rozšíření (kde leží celá čísla, jaké typy Fatouových komponent přicházejí v úvahu). Nic o Collatzovi samotném.

**Filtr 3n-1.** Neprojde. Stejná konstrukce s -1 místo +1 dá celou funkci, ve které cykly přes 5 a 17 mají vlastní přitahující pánve. Teorie Fatouových komponent nevidí, jestli celočíselný cyklus "má" nebo "nemá" existovat. Otázka "existuje putující doména obsahující celé číslo?" je jen přeložená otázka o divergenci.

**Slibnost: 0.** Krásné obrázky, nulový tah. Těžké nástroje (Bakerovy domény, Eremenkova teorie) navíc znamenají roky studia bez jasného cíle.

Zdroje:
- [The 3n+1-problem and holomorphic dynamics (Letherman, Schleicher, Wood, Experimental Math. 8, 1999)](https://eudml.org/doc/230853)
- [The Real 3x+1 Problem (arXiv math/0410481)](https://arxiv.org/abs/math/0410481v3) [nerecenzováno jako preprint; reálné rozšíření]
- Chamberland, A continuous extension of the 3x+1 problem to the real line (Dynam. Contin. Discrete Impuls. Systems 2, 1996), citováno v [The 3x+1 Problem: An Overview (Lagarias, arXiv 2111.02635)](https://arxiv.org/pdf/2111.02635)

---

## 2. Geometrie, dlaždice, buněčné automaty

**Shrnutí.** Pokud zapíšeme číslo ve dvojkové soustavě a postupně ho iterujeme, vznikne dvourozměrný obrázek (řádky = kroky, sloupce = bity). Ten se chová jako buněčný automat: nová číslice závisí jen na pár sousedech, protože 3n+1 = n + 2n + 1 a přenos je nejvýš 1 nebo 2. Cloney, Goles a Vichniac (1987) to popsali jako "kvazi-buněčný automat". Kari (2012) sestrojil reverzibilní buněčný automat v šestkové soustavě, který násobí 3/2 a propojil ho s Mahlerovým problémem o mocninách 3/2. Stérin a Woods ukázali, že ve stejném automatu sloupce iterují zobrazení v trojkové soustavě, takže Collatzův proces v sobě "obsahuje" algoritmus převodu z trojkové do dvojkové soustavy. Dokázali i složitostní výsledky: předpovědět zhruba polovinu bitů iterací T^i(x) pro i = O(log x) je v třídě NC¹, ale ne v AC⁰. Ve 2-adickém rozšíření přepsali otázku cyklů na otázku dosažitelnosti v automatu.

**Co je dokázáno.** Přesné strukturní a složitostní věty o tom, jak se bity šíří. Nic o konvergenci.

**Filtr 3n-1.** Neprojde. Automat pro 3n-1 má stejná lokální pravidla, jen s jinou "vstupní" jedničkou na kraji. Lokální geometrie přenosu nerozlišuje znaménko. Rozdíl by se musel projevit na globální úrovni (dosažitelnost), a tam je problém přesně tak těžký jako originál. Obecně platí, že dosažitelnost v buněčných automatech je nerozhodnutelná.

**Slibnost: 1.** Je to nejlepší "geometrický" pohled, protože je přesný a dobře se kreslí. Hodí se pro vizualizaci a pro pochopení, proč jsou bity Collatze pseudonáhodné. Na důkaz nemá mechanismus.

Zdroje:
- [The Collatz process embeds a base conversion algorithm (Stérin, Woods, arXiv 2007.06979)](https://arxiv.org/abs/2007.06979v4) (konferenční verze RP 2020; disertace Stérina na [MURAL](https://mural.maynoothuniversity.ie/id/eprint/19476/1/Tristan%20Sterin%20thesis.pdf))
- [Cellular Automata, the Collatz Conjecture and Powers of 3/2 (Kari, DLT 2012)](https://research.utu.fi/converis/portal/detail/Publication/21792693?lang=en_US)
- Cloney, Goles, Vichniac, The 3x+1 problem: a quasi cellular automaton (Complex Systems 1, 1987)

---

## 3. Automatické důkazy ukončení: přepisovací systémy, maticové interpretace, SAT

**Shrnutí.** Yolcu, Aaronson a Heule zapsali čísla jako řetězce symbolů (smíšená dvojková a trojková soustava) a Collatzův krok jako pravidla přepisování řetězců. Collatzova hypotéza je pak **přesně ekvivalentní** tomu, že přepisovací systém T (11 pravidel) vždy skončí. Ukončení se dokazuje hledáním "váhy" řetězce: každému symbolu se přiřadí matice s přirozenými čísly (nebo s arktickými čísly, kde se sčítání nahradí maximem) a ověří se, že každé pravidlo váhu ostře sníží. Hledání matic se zakóduje do SAT a vyřeší SAT solverem.

**Co dokázali.**
- Ukončení všech 11 podsystémů, ve kterých chybí jedno pravidlo (matice dimenze 1 až 5).
- Ukončení Farkasovy varianty, kterou Heule označuje za "možná nejtěžší variantu, pro kterou je důkaz znám".
- Pro starší unární kódování dokázali **negativní** výsledek: přirozené maticové interpretace tam nemohou odstranit žádné pravidlo.
- Plný systém T nedokázali. Sami tomu říkají "moonshot".

**Následné práce.** Do roku 2026 nevyšel žádný recenzovaný pokrok na plném systému. Heule v roce 2024 uvádí Collatze mezi problémy "možná dostupnými pro automatické metody", bez nových výsledků. Na Zenodu se v roce 2026 objevila série preprintů (H. Nashida) s formalizací v Leanu, která tvrdí **bariéru**: přirozené maticové interpretace v obvyklých "rohových" tvarech a arktické interpretace s konečným levým horním prvkem samy o sobě neodstraní ze systému T žádné pravidlo, v žádné dimenzi. Autor výslovně píše, že práci nikdo z lidí neoponoval. **[nerecenzováno]** Pokud platí, znamená to, že stačit nebude "jen větší matice", ale je potřeba jiná třída interpretací nebo kombinace technik (dependency pairs, transformace systému).

**Filtr 3n-1.** **Projde, a to jako jediný přístup v tomto přehledu přirozeně.** Důkaz ukončení je certifikát pro konkrétní systém pravidel. Systém pro 3n-1 na kladných číslech skutečně neskončí (cyklus 5 → 7 → 10 → 5), takže pro něj žádný certifikát existovat nemůže. Každý nalezený certifikát pro T tedy nutně "ví" o znaménku. Je to vidět i na úrovni podsystémů: dá se přímo otestovat, které oslabení pro 3n-1 projdou a které ne.

**Slibnost: 2.** Je to jediná oblast, kde (a) filtr prochází strukturálně, (b) existují dokázané netriviální mezivýsledky, (c) na práci stačí notebook, SAT solver a Lean. Slabina: bariérové výsledky ukazují, že nejjednodušší třídy interpretací nestačí, a nikdo neví, jaká třída by stačit mohla. Realisticky lze čekat nové dokázané oslabení, ne celou hypotézu.

Zdroje:
- [An Automated Approach to the Collatz Conjecture (Yolcu, Aaronson, Heule, arXiv 2105.14697; CADE 2021; J. Automated Reasoning 2023)](https://arxiv.org/abs/2105.14697), [plný text JAR](https://link.springer.com/content/pdf/10.1007/s10817-022-09658-8.pdf)
- [Mixed Base Rewriting for the Collatz Conjecture (Yolcu, Aaronson, Heule, WST 2021)](https://www.cs.cmu.edu/~mheule/publications/WST21.pdf)
- [Kód: emreyolcu/rewriting-collatz](https://github.com/emreyolcu/rewriting-collatz)
- [Marijn Heule, Research Statement (listopad 2024)](https://www.cs.cmu.edu/~mheule/research-Heule.pdf)
- [collatz-arctic-interpretation-barriers (Nashida, Zenodo/GitHub 2026)](https://github.com/harappa/collatz-arctic-interpretation-barriers) [nerecenzováno]

---

## 4. Funkcionální rovnice a operátory

**Shrnutí.** Berg a Meinardus přepsali hypotézu na tvrzení o funkcionální rovnici pro holomorfní funkce na jednotkovém kruhu: hypotéza platí právě tehdy, když má jistá rovnice (spojující g(z²), g(z³) a podobné výrazy) jen "triviální" řešení. Opfer (2011) ohlásil důkaz touto cestou. V důkazu se našla mezera a autor ji uznal, důkaz neplatí. Příbuzný směr jsou přechodové (transfer) operátory a spektrální metody: Collatz se zakóduje jako lineární operátor na prostoru funkcí a hledá se jeho spektrum. Wirsching zkoumal, kolik předchůdců má číslo a, a formuloval program, jak dokázat kladnou hustotu předchůdců přes funkcionální rovnice. V srpnu 2026 vyšel preprint, který dokazuje dvě ze tří Wirschingových hypotéz pomocí intervalové aritmetiky. Klíčový krok (⋆3) ale zůstává otevřený, takže výsledek je podmíněný. **[nerecenzováno]**

**Co je dokázáno.** Ekvivalence s funkcionální rovnicí (Berg, Meinardus). Analytické vlastnosti pomocných funkcí (Berg, Krüppel; Wirsching). Žádný bezpodmínečný výsledek o Collatzovi.

**Filtr 3n-1.** Neprojde, a je to poučné. Pro 3n-1 lze napsat úplně stejnou rovnici a ta má netriviální řešení, protože cykly přes 5 a 17 skutečně existují. Opferův "důkaz" tedy musel někde použít +1 podstatným způsobem, a pokud to nebylo vidět, byl to varovný signál. Právě takhle se dá filtr 3n-1 použít jako rychlá kontrola cizích důkazů: vezmi důkaz, nahraď +1 za -1, a najdi řádek, který přestane platit. Když žádný takový řádek není, důkaz je chybný.

**Slibnost: 0 až 1.** Přepis do analýzy přesune těžkost, ale neodstraní ji.

Zdroje:
- Berg, Meinardus, Functional equations connected with the Collatz problem (Results in Math. 1994) a The 3n+1 Collatz problem and functional equations (Rostock Math. Kolloq. 1995), citováno v [Lagarias, The 3x+1 Problem: An Annotated Bibliography II (arXiv math/0608208)](https://arxiv.org/pdf/math/0608208)
- Opfer, An analytic approach to the Collatz 3n+1 problem (Hamburger Beiträge zur Angewandten Mathematik, 2011; důkaz obsahuje mezeru)
- Wirsching, The Dynamical System Generated by the 3n+1 Function (Springer LNM 1681, 1998)
- [Wirsching's Positive-Predecessor-Density Program: Proofs of Conjectures 1 and 3 (Tavares, arXiv 2608.27617)](https://arxiv.org/pdf/2608.27617) [nerecenzováno]

---

## 5. Logika: nerozhodnutelnost a nezávislost

**Shrnutí.** Conway (1972) ukázal, že pro "zobecněná Collatzova zobrazení" (po částech lineární podle zbytku mod m) lze zakódovat libovolný počítač. Otázka, jestli daná orbita někdy dojde do mocniny dvojky, je proto obecně nerozhodnutelná. Kurtz a Simon (2007) zesílili výsledek: otázka "zastaví se dané zobecněné Collatzovo zobrazení pro všechny vstupy?" je Π⁰₂-úplná, tedy tak těžká, jak jen tvrzení tohoto tvaru mohou být. Pro konkrétní 3n+1 se neví nic: není známo, že by byla nerozhodnutelná, ani nezávislá na Peanově aritmetice nebo ZFC. Navazuje komunita Busy Beaver: malé Turingovy stroje, takzvané "kryptidy" (například Antihydra), se chovají jako Collatzova zobrazení a jejich zastavení je otevřené. V říjnu 2026 popsal tým Google DeepMind systém s Gemini, který pro 11 nevyřešených strojů BB(6) odvodil a v Leanu 4 formálně dokázal redukci na Collatzovské aritmetické otázky. **[nerecenzováno]**

**Co je dokázáno.** Nerozhodnutelnost a Π⁰₂-úplnost **obecné** třídy. Pro 3n+1 nic.

**Co z toho plyne pro metody.** Je to přesně teoretická verze filtru. Žádný postup, který funguje pro všechna zobecněná Collatzova zobrazení stejně, nemůže dokázat Collatze. Důkaz musí použít něco, co je pravdivé pro 3n+1 a nepravdivé pro "skoro stejná" zobrazení. Každý obecný nástroj (hustoty, ergodická teorie, automaty) je proto sám o sobě nedostatečný. Neříká to ale, že Collatz je nedokazatelný.

**Filtr 3n-1.** Nepoužije se, jde o meta-výsledek. Říká, proč filtr existuje.

**Slibnost: 0 pro důkaz, 2 jako alternativní projekt.** Kryptidy z Busy Beaver jsou menší sourozenci Collatze. Tam malý tým s Leanem a SAT solverem skutečně může něco nového dokázat (a komunita bbchallenge to od 2024 dělá). Pokud Tobias chce "jiný pohled" s reálnou šancí na nový výsledek, toto je nejrealističtější odbočka.

Zdroje:
- Conway, Unpredictable iterations (Proc. 1972 Number Theory Conf., Boulder)
- [The Undecidability of the Generalized Collatz Problem (Kurtz, Simon, TAMC 2007)](https://researchr.org/publication/KurtzS07)
- [Generalized Collatz Problem, bbchallenge wiki](https://wiki.bbchallenge.org/wiki/Generalized_Collatz_Problem)
- [At the Limits of Computability: Steps Towards Autonomous AI Discovery on the Busy Beaver Frontier (Dos Santos a kol., arXiv 2610.22603)](https://arxiv.org/html/2610.22603v1) [nerecenzováno]

---

## 6. Ergodická teorie, míra, hustoty

**Shrnutí.** Tao (2019, publikováno ve Forum of Mathematics Pi 2022) dokázal, že pro libovolnou funkci f, která roste do nekonečna (třeba log log log n), má "skoro každé" n (v logaritmické hustotě) orbitu, která klesne pod f(n). Je to nejsilnější výsledek typu "skoro všechna čísla". Technika: ukázat, že 3-adické rozdělení iterací se rychle "promíchá", a pak použít dynamiku náhodné procházky. Pozdější práce ho rozšířily na obecnější Collatzovská zobrazení (arXiv 2111.06170).

Krasikov a Lagarias šli opačnou cestou: počítají, kolik čísel pod x dojde do 1. Sestavili soustavy nerovnic mezi počty předchůdců v jednotlivých zbytkových třídách mod 3^k a řešili je lineárním (přesněji nelineárním) programováním. Výsledek: aspoň x^0,84 čísel pod x dojde do 1 (2003). Zlepšit exponent na 1 - ε je uznávaný otevřený problém.

**Co je dokázáno.** Tao: téměř všechny orbity jsou téměř omezené. Krasikov-Lagarias: dolní mez x^0,84 pro velikost stromu jedničky.

**Filtr 3n-1.**
- Tao neprojde. Jeho tvrzení platí i pro 3n-1 (tam orbity skončí v jednom ze tří cyklů, takže jsou omezené). Navíc z "skoro všech" na "všechna" principiálně nevede: výjimečná množina míry nula je přesně místo, kde by se schovávalo protipříklad.
- Krasikov-Lagarias používá konkrétní konstanty 2 a 3 (struktura stromu předchůdců mod 3^k je specifická pro 3), ale **nepoužívá znaménko**. Nerovnice platí pro strom předchůdců libovolného čísla a, které není dělitelné 3. Strom 3n-1 má stejnou modulární strukturu (zrcadlově), takže metoda dává stejné meze i pro každý ze tří stromů 3n-1. Je to tedy poctivá kvantitativní metoda, ale na plnou hypotézu nestačí ani v principu: dává hustotu, ne pokrytí všech čísel.
- Pro polovinu "divergence" (filtr 5n+1) obě metody projdou: používají 3 < 4. To je jejich skutečný obsah.

**Slibnost: 1 (Tao), 2 (Krasikov-Lagarias jako konkrétní otevřené číslo).** Taova technika je mimo dosah malého týmu. Krasikov-Lagarias je naopak přímo počítačová úloha: zvýšit exponent 0,84 je uznávaný otevřený problém a na lineární programy stačí notebook. Není to ale cesta k důkazu Collatze.

Zdroje:
- [Almost all orbits of the Collatz map attain almost bounded values (Tao, arXiv 1909.03562; Forum Math. Pi 2022)](https://arxiv.org/abs/1909.03562v5)
- [Generalized Collatz Maps with Almost Bounded Orbits (arXiv 2111.06170)](https://arxiv.org/pdf/2111.06170)
- [Bounds for the 3x+1 Problem using Difference Inequalities (Krasikov, Lagarias, arXiv math/0205002; Acta Arith. 2003)](https://arxiv.org/abs/math/0205002)
- [Density bounds for the 3x+1 problem I. Tree-search method (Applegate, Lagarias, Math. Comp. 1995)](https://www.ams.org/mcom/1995-64-209/S0025-5718-1995-1270612-0/)
- [Density bounds for the 3x+1 problem II. Krasikov inequalities (Applegate, Lagarias, Math. Comp. 1995)](https://www.ams.org/mcom/1995-64-209/S0025-5718-1995-1270613-2/)

---

## 7. Algebra a topologie: 2-adická konjugace, profinitní pohled, grafy, persistentní homologie

**Shrnutí.** Collatzovo zobrazení se jednoznačně spojitě rozšíří na 2-adická čísla Z₂. Lagarias (1985) ukázal, že tam je konjugované s posunem (shift) na nekonečných posloupnostech nul a jedniček: existuje bijekce Φ: Z₂ → Z₂, která převede T na "zapomeň první bit". Bernstein (1994) dal pro inverzi Φ explicitní neiterativní vzorec. Hypotéza je pak tvrzení o tom, kam Φ posílá kladná celá čísla. Monks (2025) přidal q-analogy v F₂[[q]], které jsou také 2-adicky konjugované s T. **[nerecenzováno]** Celá čísla ale tvoří v Z₂ množinu míry nula, takže měřitelné vlastnosti o nich nic neříkají.

"Collatzův graf" (strom předchůdců) se zkoumá grafovými metodami, například binárními vzory předků. Persistentní homologie nebo topologická analýza dat aplikovaná na Collatze se v recenzované literatuře prakticky nevyskytuje. Co jsme našli, jsou neformální preprinty bez skutečných vět. **[nerecenzováno]** Stejně tak "termodynamický slovník" (Santana, 2026) a "téměř konjugace s rotací kružnice" (Honarvar Shakibaei Asli, 2026). Druhý autor výslovně píše, že nejde o důkaz a že klíčové lemma je jen empiricky podložené. **[nerecenzováno]**

**Co je dokázáno.** Existence a vlastnosti Φ, ergodicita T na Z₂. Kombinatorické vlastnosti grafu.

**Filtr 3n-1.** Neprojde. Konjugaci Φ lze sestrojit stejně pro 3n-1. Na úrovni Z₂ jsou 3n+1 a 3n-1 dokonce sdružené zobrazením n ↦ -n. Cykly 3n-1 jsou prostě racionální body se specifickými periodickými paritními slovy, a 2-adický pohled nevidí, proč by se u 3n+1 neměly objevit. (Tohle Tobias zná z vlastní práce s paritními slovy.)

**Slibnost: 0** (persistentní homologie, "slovníky"), **1** (2-adická konjugace jako jazyk).

Zdroje:
- Lagarias, The 3x+1 problem and its generalizations (Amer. Math. Monthly 1985)
- Bernstein, A non-iterative 2-adic statement of the 3N+1 conjecture (Proc. AMS 1994); Bernstein, Lagarias, The 3x+1 conjugacy map (Canad. J. Math. 1996)
- [On q-Analogs of the 3x+1 Dynamical System (Monks, arXiv 2508.10153)](https://arxiv.org/pdf/2508.10153) [nerecenzováno]
- [Binary expression of ancestors in the Collatz graph (arXiv 1907.00775)](https://arxiv.org/pdf/1907.00775)
- [Thermodynamic Dictionary for Partitioned Dynamical Systems (Santana, arXiv 2601.03297)](https://arxiv.org/abs/2601.03297v3) [nerecenzováno]
- [An Explicit Near-Conjugacy Between the Collatz Map and a Circle Rotation (arXiv 2601.04289)](https://arxiv.org/pdf/2601.04289) [nerecenzováno]

---

## 8. Strojové učení a invarianty nalezené AI

**Shrnutí.** Charton a Narayanan (2025) trénovali transformery na "dlouhý Collatzův krok" (liché číslo na další liché). Přesnost silně závisí na soustavě: v soustavách 24 a 32 kolem 99,7 %, v soustavě 3 kolem 25 %. Modely se učí po třídách zbytků mod 2^k, tedy přesně tu 2-adickou strukturu, kterou známe. Chyby jsou skoro vždy ve správné aritmetice se špatně odhadnutou délkou smyčky. Neobjevily žádný nový invariant. Hledání Lyapunovových funkcí pomocí strojového učení (kde funguje pro polynomiální systémy) na Collatze nemá žádný publikovaný úspěch. Kolem roku 2026 vzniklo hodně repozitářů a "AI-agentních" pokusů o důkaz. Žádný jsme nenašli recenzovaný a typicky jde o přeformulování. Seriózní komunitní projekt je [Collatz Conjecture Challenge](https://ccchallenge.org/): formalizace literatury v Leanu, článek po článku (Taova práce je tam "připravená k auditu").

**Co je dokázáno.** Nic o Collatzovi. Empiricky: neuronové sítě znovu objevují 2-adickou strukturu.

**Filtr 3n-1.** Neprojde. Statistický prediktor naučený na datech nerozliší tvrzení "neexistuje cyklus" od "existuje vzácný cyklus". Na 3n-1 by se naučil prakticky totéž, protože cykly jsou vzácné.

**Slibnost: 1.** Užitečné jako generátor hypotéz (například navrhnout kandidátní váhovou funkci, kterou pak ověří SAT nebo Lean), ne jako důkaz.

Zdroje:
- [Transformers know more than they can tell: Learning the Collatz sequence (Charton, Narayanan, arXiv 2511.10811)](https://arxiv.org/abs/2511.10811) [nerecenzováno]
- [The Collatz Conjecture Challenge](https://ccchallenge.org/)

---

## 9. Polynomiální analog nad F₂[x]: případ, kde je hypotéza DOKÁZANÁ

**Shrnutí.** Nahraďme celá čísla polynomy nad F₂ (koeficienty 0 a 1, počítá se mod 2). Roli "2" hraje t, roli "3" hraje t + 1 (protože 3 = 2 + 1). Zobrazení: T(f) = f/t, pokud t dělí f; jinak T(f) = ((t+1)f + 1)/t. Hicks, Mullen, Yucas a Zavislak dokázali, že **každý** polynom nakonec dojde do 1. Později se zkoumaly obecné "mx+1" analogy (Nichols, Experimental Mathematics) a průměrné doby zastavení (2024). Gallardo a Rahavandrainy (2025) dokázali konečnost i pro variantu s x(x+1) místo "2" a x² + x + 1 místo "3". **[nerecenzováno]**

**Proč to tam funguje.** V F₂[t] se nepřenáší (žádné "carry"). Stupeň se proto chová přesně aditivně: deg T^N(f) = deg f - N + d · (počet lichých kroků), kde d = deg m. Pro m = t + 1 je d = 1, takže lichý krok stupeň nezvětší a sudý ho zmenší o 1. Je to deterministický argument s potenciálem (stupeň), který nikdy neroste. Pro obecné m je paritní posloupnost náhodného polynomu rovnoměrná (bijekce) a stupeň je **přesná** náhodná procházka. Pro deg m ≤ 2 má procházka záporný nebo nulový drift a hazardní hráč zkrachuje s pravděpodobností 1. Pro deg m > 3 existují trajektorie s nekonečnou dobou zastavení. Pro m = t² + t + 1 existuje cyklus délky 8.

**Proč to nad Z selhává.** U celých čísel 3n zvětší "délku" o log₂3 ≈ 1,585 bitu, ne o celé číslo, a přenosy míchají bity. Velikost čísla tedy není přesná funkce paritní posloupnosti, jen přibližná. Přesně ta nepřesnost je místo, kde se mohou schovat cykly (u 3n-1 se tam schovávají). V F₂[t] žádná taková mezera není.

**Filtr 3n-1.** Neprojde, a to dramaticky. V charakteristice 2 platí -1 = +1, takže "3n-1" a "3n+1" jsou v F₂[t] **totéž zobrazení**. Dokázaný analog tedy znaménko vůbec nevidí. To je nejčistší ukázka, proč jednoduché důkazy nemohou fungovat: kde neexistuje rozdíl mezi +1 a -1, tam je hypotéza snadná. Monks navíc ukazuje, že přirozené zobrazení "polynom → hodnota v t = 2" není konjugace (polynomiální orbity končí v pevném bodě 1, celočíselné v cyklu {1, 2}).

**Slibnost: 1 jako cesta k důkazu, 2 jako laboratoř.** Dává přesné místo, kde se analogie láme (přenosy), a měřitelnou otázku: kolik přenosu stačí, aby se objevily cykly?

Zdroje:
- Hicks, Mullen, Yucas, Zavislak, A polynomial analogue of the 3n+1 problem (Amer. Math. Monthly 115, 2008)
- [Analogues of the 3x+1 Problem in Polynomial Rings of Characteristic 2 (Nichols, arXiv 1610.02545; Experimental Mathematics)](https://arxiv.org/pdf/1610.02545)
- [On the average stopping time of the Collatz map in F₂[x] (arXiv 2401.12781)](https://arxiv.org/pdf/2401.12781)
- [On the stopping time of the Collatz map in F₂[x] (arXiv 2401.03210)](https://ar5iv.labs.arxiv.org/html/2401.03210)
- [A variant of Collatz's Conjecture over Binary Polynomials (Gallardo, Rahavandrainy, arXiv 2510.07530)](https://arxiv.org/pdf/2510.07530) [nerecenzováno]
- [On q-Analogs of the 3x+1 Dynamical System (Monks, arXiv 2508.10153)](https://arxiv.org/pdf/2508.10153) [nerecenzováno]

---

## 10. Souhrnná tabulka

| Přístup | Co je dokázáno | Používá +1 / znaménko? | Filtr 3n-1 | Slibnost |
|---|---|---|---|---|
| Komplexní dynamika | struktura Fatouovy množiny rozšíření | ne | neprojde | 0 |
| Buněčné automaty, dlaždice | přesné kódování, NC¹ vs AC⁰ | ne (jen lokálně) | neprojde | 1 |
| Přepisování a SAT | ekvivalence, 11 podsystémů, Farkasova varianta | **ano, nutně** | **projde** | 2 |
| Funkcionální rovnice | ekvivalence; Opferův důkaz chybný | ne | neprojde | 0 až 1 |
| Logika | obecná třída je Π⁰₂-úplná | meta | (vysvětluje filtr) | 0 (2 pro kryptidy) |
| Tao | téměř všechny orbity téměř omezené | ne (jen 3 < 4) | neprojde | 1 |
| Krasikov-Lagarias | x^0,84 čísel dojde do 1 | konstanty 2, 3 ano, znaménko ne | neprojde | 2 (jako podúloha) |
| 2-adická konjugace, grafy, TDA | konjugace se shiftem | ne | neprojde | 0 až 1 |
| Strojové učení | nic, jen empirie | ne | neprojde | 1 |
| F₂[x] analog | analog je dokázaný | ne, -1 = +1 | neprojde (zásadně) | 1 až 2 (laboratoř) |

Hlavní poučení: **jediný přístup, který filtr strukturálně splňuje, jsou certifikáty ukončení pro konkrétní přepisovací systém.** Všechny "geometrické" a "analytické" přepisy jsou buď ekvivalentní přeformulování, nebo dokazují věci pravdivé i pro 3n-1. To neznamená, že jsou bezcenné, ale "úplně jiný pohled" sám o sobě nepomůže, pokud neobsahuje mechanismus, který vidí znaménko.

---

## 11. Doporučené pořadí pro malý tým (notebook, Lean, SAT solver)

### 1. Certifikáty ukončení přes SAT a test "co vidí znaménko" (slibnost 2)

**Proč.** Jediný směr, kde nalezený certifikát nutně používá +1. Existuje hotový kód, dokázané mezivýsledky a jasná hranice (bariéra pro jednoduché maticové interpretace).

**První experiment (pár hodin).**
1. Naklonovat `emreyolcu/rewriting-collatz` a zreprodukovat jeden z 11 důkazů "bez jednoho pravidla" (stačí matice dimenze do 3, SAT solver kissat nebo cadical).
2. Sestavit stejný smíšený dvojkovo-trojkový systém pro 3n-1 (pravidla se liší jen tam, kde se přičítá jednička).
3. Pro všech 11 podsystémů zjistit, které ukončení se dokáže pro 3n+1 **a zároveň** pro 3n-1, a které jen pro 3n+1. Podsystém, který skončí pro 3n+1 a ne pro 3n-1, je přesně místo, kde certifikát "vidí znaménko". To je nový, malý, ale skutečný výsledek a dobře se popisuje.
4. Pokud zbude čas: zkusit třídu interpretací mimo Nashidovu bariéru (levý horní prvek 0, nebo lexikografické dvojice matic) na plném T s dependency pairs.

Výstup lze rovnou formalizovat: ověřit maticový certifikát v Leanu je mechanická práce (násobení malých matic).

### 2. Zlepšit exponent Krasikov-Lagarias 0,84 (slibnost 2 jako podúloha)

**Proč.** Je to oficiálně otevřený kvantitativní problém, metoda je čistě výpočetní (lineární programy nad zbytky mod 3^k) a výsledky se dají ověřit nezávisle. Neprojde filtrem 3n-1, takže to **není cesta k důkazu Collatze**. Je to ale cesta k publikovatelnému číslu a cvičení v přesném počítání.

**První experiment (pár hodin).** Implementovat Krasikovovy nerovnice pro k = 2, 3, 4 v Pythonu (scipy.optimize.linprog nebo HiGHS) a zreprodukovat exponenty z Applegate-Lagarias II (tabulka exponent proti k). Pak změřit, jak roste čas a exponent s k, a odhadnout, jestli moderní LP solver na notebooku dosáhne většího k než v roce 2003. Kontrolní krok: stejný program spustit pro strom předchůdců 5 u 3n-1 a ověřit, že dává stejné meze (tím se filtr potvrdí experimentálně).

### 3. Laboratoř "kolik přenosu stačí na cykly" (F₂[x] proti Z) (slibnost 1 až 2)

**Proč.** Je to jediné místo, kde je analog opravdu dokázaný, a známe přesný důvod (chybějící přenos). Odpovídá na Tobiasovu touhu po "jiném pohledu" a v Leanu je to zvládnutelné.

**První experiment (pár hodin).**
1. Formalizovat v Leanu větu Hicks-Mullen-Yucas-Zavislak pro m = t + 1 (argument se stupněm je krátký; Mathlib má `Polynomial (ZMod 2)`).
2. V Pythonu definovat rodinu zobrazení na dvojkových řetězcích, kde se přenos při výpočtu 3n + 1 = n + 2n + 1 ořízne po c pozicích (c = 0 je F₂[x], c = ∞ jsou celá čísla). Pro c = 0, 1, 2, 3, ... a pro obě znaménka (+1 a -1) najít všechny cykly do délky 40 bitů.
3. Otázka: při jakém c se poprvé objeví netriviální cykly pro "-1" a ne pro "+1"? Pokud existuje práh, je to první místo, kde se znaménko stává viditelným, a možná první nová, přesná, dokázatelná věta tohoto typu.

### Čestná zmínka

Collatzovské Turingovy stroje z projektu Busy Beaver (kryptidy). Pokud cílem je nový **dokázaný** výsledek v Leanu v příbuzné oblasti, je to realističtější než cokoli o Collatzovi samotném. Komunita bbchallenge je otevřená a úlohy jsou konkrétní.

---

## 12. Upřímný závěr

Neexistuje "geometrický" ani jiný úhel pohledu, o kterém by se v literatuře do konce roku 2026 vědělo, že vede k důkazu. Většina přepisů (komplexní dynamika, 2-adika, funkcionální rovnice, topologie, strojové učení) projde stejně pro 3n-1, a proto sama nestačí. Jediný přístup, ve kterém je znaménko vidět nutně, jsou automatické důkazy ukončení. I tam jsou ale známé bariéry. Pro gymnaziální projekt je nejcennější kombinace: (1) SAT a přepisování jako "nový pohled" s měřitelným malým výsledkem, (2) filtr 3n-1 jako nástroj, kterým lze rychle prověřit každý cizí "důkaz", včetně těch od AI.
