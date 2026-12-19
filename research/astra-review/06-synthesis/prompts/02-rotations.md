# R · Rotace a částečně periodická slova

Pracuj česky jako nezávislý matematik a přísný recenzent v projektu [Polik9000/Collatz-conjecture](https://github.com/Polik9000/Collatz-conjecture). Zadání pokrývá směry 07, 08, 12. Výchozí otázka zní **Musí počet odlišných exponentů při přesném půlobratu primitivního kladného cyklu s $u$ lichými vstupy jít do nekonečna? Co lze efektivně dokázat pro rostoucí řád binární rotace?**

## Co přesně číst

Základ M je [výchozí commit](https://github.com/Polik9000/Collatz-conjecture/commit/3a95b0bc17deb45e6588c5090c756ea249f16805) `3a95b0bc17deb45e6588c5090c756ea249f16805`. Znění oponentury E je [#57](https://github.com/Polik9000/Collatz-conjecture/commit/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784) `95ce15c3412a0d4ea2d479e3e66aba1f0beb6784`. Nové důkazy X jsou ve [zmrazeném stavu](https://github.com/Polik9000/Collatz-conjecture/tree/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis) `f4b26d01663b07e8b0d1300859fa0c939275557b`. Každý odkaz míří na samostatný objekt Git. Zkontroluj skutečné SHA, případnou novější main popiš odděleně. Není nutné slučovat otevřené větve.

- [M · docs/research-roadmap.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/research-roadmap.md) · [M · docs/phase3-report.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/phase3-report.md)
- [E · CLAIMS.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/CLAIMS.md) · [E · DIRECTIONS.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/DIRECTIONS.md) · [E · SEPARATION.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/SEPARATION.md) · [E · PROOFS.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/PROOFS.md)
- [B · defects/README.md](https://github.com/Polik9000/Collatz-conjecture/blob/14e1d9ef31a07bca58053071023b9fa5926fb99a/research/astra-review/02-continuation/defects/README.md)
- [C · CYCLES.md](https://github.com/Polik9000/Collatz-conjecture/blob/a10bc884d7d59b132990e15f12fbc605c3e20e1c/research/astra-review/03-alternatives/CYCLES.md) · [C · PIECES.md](https://github.com/Polik9000/Collatz-conjecture/blob/a10bc884d7d59b132990e15f12fbc605c3e20e1c/research/astra-review/03-alternatives/PIECES.md)
- [X · ROTATIONS.md](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/ROTATIONS.md) · [X · E-CHECK.md](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/E-CHECK.md)

Doplňující primární zdroje najdeš zde. [stgoa, krátké rotace](https://github.com/stgoa/collatz/blob/07a0b5f833b023ce847e7eae05e54e1b0eabada7/areas/cycles/results/short-rotation-mismatch-growth/README.md) · [rStation 15](https://rstation.ai/problems/collatz/papers/15/v2) · [rStation 218](https://rstation.ai/problems/collatz/papers/218/v3) · [rStation 276](https://rstation.ai/problems/collatz/papers/276) · [Věta o podprostorech, 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf)

## Konvence a překážka

Používej kladné celé vstupy, zkrácenou mapu $T(x)=x/2$ pro sudé a $(3x+1)/2$ pro liché. Na lichých je $a(x)=v_2(3x+1)$ a $U(x)=(3x+1)/2^{a(x)}$. Čas $U$ odpovídá $a(x)$ krokům $T$. Zachovej pevný start před každou limitou, pokud znění výslovně nepracuje s rodinou. Výsledek pro téměř všechna čísla sám o sobě neřeší žádnou pevnou výjimku.

Srovnávej $a_i=v_2(3X_i+1)$ na hodinách $U$ s $a_{i+h}$. Cena $d_N(h)$ počítá neshody, veličina $\sum|a_i-a_{i+h}|$ váží jejich velikost. C1 kontroluje druhou. R1 pro pevně mnoho periodických a volných kusů dává $L-D\le\log_2(x+1)+(\log_2 3)q+o(L)$, kde $D,q$ jsou délka a počet jedniček volných kusů. R2 pro $B=1+h+\log_2(X_0+1)$ dává $d_N(h)/\log_2(N/B)\to\infty$ při $N/B\to\infty$. R4 připouští řídkou výjimku. Půlobrat do R2 nespadá. E3 vyžaduje pevnou dimenzi a nenulové prefixy.

## První úkol

Pro $u=2v$ a posun $v$ vyjádři obě poloviny jako soustavy afinních úseků shody mezi neshodami. Použij $X_{2v}=X_0$ a změnu znaménka rozdílu po $v$ krocích. Zjisti, zda s pevně mnoha neshodami může jediná změna řádu $u$ splnit obě soustavy současně.

## Další postup

1. Znovu ověřit R1 a R2 při neomezených jednotlivých exponentech. Srovnat přesné kvantifikátory s předchůdcem stgoa a slovníky 15 v2.
2. Vyřešit nejprve případ dvou výjimečných párů v polovině, potom pevného počtu. Paralelně rozlišit efektivní cenu při rostoucím řádu binární rotace.
3. Až s novým uniformním lemmatem testovat počet dílů do $\log\log L$ a periody do $\sqrt L$. Pro spojení s neexistencí cyklů by navíc musel nějaký levný posun být vynucen.

## Jak rozhodnout

**Skutečný úspěch.** Vyloučený nový rozsah dlouhých posunů, účinná mez pro cenu nebo samostatně přezkoumaná superlogaritmická věta s vyjasněným přínosem. Uvést, co výsledek říká pro všechny posuny.

**Kdy změnit směr.** Pokud výsledek jen opakuje váženou cenu či předpokládá subexponenciální maximum, přejít ke klasifikaci možných velkých písmen. Racionální protipříklad k relaxaci nepoužívat jako kladný celočíselný cyklus.

**Kontroly.** Enumerovat krátká primitivní slova, zlomkem obnovit periodický bod, zkontrolovat oba směry posunu, hranici minimu, trojúhelník a případy zakázané diagonály. Oddělit integrální a racionální případy.

**Rozsah a závislosti.** Vysoká důkazní, malá výpočetní. Navazuje na kladný posudek R1 od Q. Nevyžaduje výpočetní hranici hX pro asymptotiku.

## Co odevzdat

Odevzdej samostatný matematický text s úplným důkazem nebo prvním přesně označeným neplatným krokem, přehled závislostí s verzemi, reprodukovatelný kód a záporné kontroly, pokud používáš výpočet. U každého výsledku odděl logický důkaz, předpoklady, konečné ověření, empirii a otevřenou otázku. Porovnej nejbližší existující výrok a nepřisuzuj prvenství bez podkladu. Na závěr stručně vysvětli středoškolákovi, co se změnilo. Pracuj bez zásahů do main a předchozích PR, nic nemerguj.
