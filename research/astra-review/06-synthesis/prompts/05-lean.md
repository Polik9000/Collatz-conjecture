# K · Formální důkaz pro 117 minim

Pracuj česky jako nezávislý matematik a přísný recenzent v projektu [Polik9000/Collatz-conjecture](https://github.com/Polik9000/Collatz-conjecture). Zadání pokrývá směry 01–03, 05. Výchozí otázka zní **Lze s existujícími důkazy G a Gelfond100 odvodit v Leanu vyloučení nejvýše 117 minim se stejnou jedinou věcnou hypotézou jako u 114?**

## Co přesně číst

Základ M je [výchozí commit](https://github.com/Polik9000/Collatz-conjecture/commit/3a95b0bc17deb45e6588c5090c756ea249f16805) `3a95b0bc17deb45e6588c5090c756ea249f16805`. Znění oponentury E je [#57](https://github.com/Polik9000/Collatz-conjecture/commit/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784) `95ce15c3412a0d4ea2d479e3e66aba1f0beb6784`. Nové důkazy X jsou ve [zmrazeném stavu](https://github.com/Polik9000/Collatz-conjecture/tree/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis) `f4b26d01663b07e8b0d1300859fa0c939275557b`. Každý odkaz míří na samostatný objekt Git. Zkontroluj skutečné SHA, případnou novější main popiš odděleně. Není nutné slučovat otevřené větve.

- [M · docs/research-roadmap.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/research-roadmap.md) · [M · docs/phase5.44-report.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/phase5.44-report.md) · [M · lean/lake-manifest.json](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/lean/lake-manifest.json) · [M · lean/MCycles/NoRhin114.lean](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/lean/MCycles/NoRhin114.lean) · [M · lean/MCycles/Gelfond100.lean](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/lean/MCycles/Gelfond100.lean) · [M · lean/MCycles/Grid3_114.lean](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/lean/MCycles/Grid3_114.lean)
- [E · CLAIMS.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/CLAIMS.md) · [E · DIRECTIONS.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/DIRECTIONS.md) · [E · CYCLES.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/CYCLES.md)
- [B · cycles/README.md](https://github.com/Polik9000/Collatz-conjecture/blob/14e1d9ef31a07bca58053071023b9fa5926fb99a/research/astra-review/02-continuation/cycles/README.md) · [B · cycles/FILTERS.md](https://github.com/Polik9000/Collatz-conjecture/blob/14e1d9ef31a07bca58053071023b9fa5926fb99a/research/astra-review/02-continuation/cycles/FILTERS.md)
- [D · APPLICATION.md](https://github.com/Polik9000/Collatz-conjecture/blob/b83b6fcdb2755c768a96d250d1077d2b7e6c7b19/research/astra-review/04-literature/APPLICATION.md)
- [X · E-CHECK.md](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/E-CHECK.md) · [X · grids.json](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/grids.json) · [X · cycles.py](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/cycles.py)

## Konvence a překážka

Používej kladné celé vstupy, zkrácenou mapu $T(x)=x/2$ pro sudé a $(3x+1)/2$ pro liché. Na lichých je $a(x)=v_2(3x+1)$ a $U(x)=(3x+1)/2^{a(x)}$. Čas $U$ odpovídá $a(x)$ krokům $T$. Zachovej pevný start před každou limitou, pokud znění výslovně nepracuje s rodinou. Výsledek pro téměř všechna čísla sám o sobě neřeší žádnou pevnou výjimku.

hX je $\forall n\in\mathbb N,\ 0<n\le2^{71}\Rightarrow n$ dosáhne 1. Minimum je lichý stav se sudým cyklickým předchůdcem. Věta má připouštět i násobné periody. Pro $K$ lichých kroků a délku $p$ je $0<p\ln2-K\ln3<\sum_i1/n_i$. Vícenásobný řez z B a E omezuje pořadí minim. K1 má počáteční výšky 74, 75, 112 a poslední dělení v $10^{30}$. Mřížka G má 21 vstupů. Zkontroluj, zda je lze přímo získat s přesně použitou konvencí z deklarací M.

## První úkol

Při správném manifestu zjisti typy zákonů pro 114 včetně všech G. Zapiš a ověř v malém souboru abstraktní lemma o nejdelším oblouku a ostatních obloucích pro t označených pozic. Nespouštěj drahou sestavu, dokud není ověřeno napojení a dostupný rozpočet.

## Další postup

1. Dokázat výškovou rekurzi, determinant bez předpokladu nesoudělnosti, šesticí intervalů pokrýt všechna K. Porovnat K1 s původní rekurzí.
2. Zapojit skutečná lemmata mřížky, uzavřít velký rozsah a vypsat typ i axiomy. Teprve poté test úplného čistého sestavení včetně historické věty 114.
3. Po 117 porovnat cenu nového H s trojicí J pro 118. Odděleně auditovat filtr 325 a 845, před 119 vyžadovat formální důkaz potřebné koncové meze.

## Jak rozhodnout

**Skutečný úspěch.** Věta typu no_117_cycle_barina_only s jediným hX, bez dalších neprokázaných vstupů, přijatá jádrem, reprodukovatelná na čistém manifestu. Dílčí dokončená lemmata vykázat samostatně.

**Kdy změnit směr.** Před nákladným během zastavit při chybějících certifikátech, nekompatibilním rozhraní nebo nedostupném výpočetním rozpočtu. Neoznačovat podmíněné pomocné lemma za konečný výsledek.

**Kontroly.** Kontrolovat případy t=1, rovnost na prahu, shodná minima, násobnou periodu, sníženou mez, odstraněné či duplicitní záznamy. Vykázat #print axioms, absenci sorry, obsah pomocných předpokladů a celkový čas jádra.

**Rozsah a závislosti.** Velká technická a potenciálně velmi velká výpočetní. Historická 5.44 uvádí 27,3 h běhu Leanu a špičku 12 GB pro starší sestavu. To není odhad 117. Levný první krok nezávisí na jiných programech.

## Co odevzdat

Odevzdej samostatný matematický text s úplným důkazem nebo prvním přesně označeným neplatným krokem, přehled závislostí s verzemi, reprodukovatelný kód a záporné kontroly, pokud používáš výpočet. U každého výsledku odděl logický důkaz, předpoklady, konečné ověření, empirii a otevřenou otázku. Porovnej nejbližší existující výrok a nepřisuzuj prvenství bez podkladu. Na závěr stručně vysvětli středoškolákovi, co se změnilo. Pracuj bez zásahů do main a předchozích PR, nic nemerguj.
