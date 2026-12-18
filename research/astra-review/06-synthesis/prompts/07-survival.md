# S · Pozdní zásahy z neomezené hloubky

Pracuj česky jako nezávislý matematik a přísný recenzent v projektu [Polik9000/Collatz-conjecture](https://github.com/Polik9000/Collatz-conjecture). Zadání pokrývá směry 29. Výchozí otázka zní **Lze bez dodatečného rukopisného vstupu posunout počet chráněných odchodů $J$ nad $(1-H_2(\log_3 2))L/3$ o pevný kladný násobek $L$?**

## Co přesně číst

Základ M je [výchozí commit](https://github.com/Polik9000/Collatz-conjecture/commit/3a95b0bc17deb45e6588c5090c756ea249f16805) `3a95b0bc17deb45e6588c5090c756ea249f16805`. Znění oponentury E je [#57](https://github.com/Polik9000/Collatz-conjecture/commit/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784) `95ce15c3412a0d4ea2d479e3e66aba1f0beb6784`. Nové důkazy X jsou ve [zmrazeném stavu](https://github.com/Polik9000/Collatz-conjecture/tree/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis) `f4b26d01663b07e8b0d1300859fa0c939275557b`. Každý odkaz míří na samostatný objekt Git. Zkontroluj skutečné SHA, případnou novější main popiš odděleně. Není nutné slučovat otevřené větve.

- [M · docs/research-roadmap.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/research-roadmap.md) · [M · docs/phase5.38-report.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/phase5.38-report.md) · [M · docs/phase5.39-report.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/phase5.39-report.md)
- [E · CLAIMS.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/CLAIMS.md) · [E · DIRECTIONS.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/DIRECTIONS.md) · [E · CORRECTIONS.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/CORRECTIONS.md) · [E · SURVIVAL.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/SURVIVAL.md)
- [A · LAG.md](https://github.com/Polik9000/Collatz-conjecture/blob/8bc78db5a7c8fd97c0fdb083c0a48c6ca99e0ddc/research/astra-review/01-audit/LAG.md)
- [B · windows/README.md](https://github.com/Polik9000/Collatz-conjecture/blob/14e1d9ef31a07bca58053071023b9fa5926fb99a/research/astra-review/02-continuation/windows/README.md)
- [D · SURVIVAL.md](https://github.com/Polik9000/Collatz-conjecture/blob/b83b6fcdb2755c768a96d250d1077d2b7e6c7b19/research/astra-review/04-literature/SURVIVAL.md)
- [X · E-CHECK.md](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/E-CHECK.md) · [X · SURVIVAL.md](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/SURVIVAL.md) · [X · checks.py](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/checks.py)

Doplňující primární zdroje najdeš zde. [rStation 28](https://rstation.ai/problems/collatz/papers/28)

## Konvence a překážka

Používej kladné celé vstupy, zkrácenou mapu $T(x)=x/2$ pro sudé a $(3x+1)/2$ pro liché. Na lichých je $a(x)=v_2(3x+1)$ a $U(x)=(3x+1)/2^{a(x)}$. Čas $U$ odpovídá $a(x)$ krokům $T$. Zachovej pevný start před každou limitou, pokud znění výslovně nepracuje s rodinou. Výsledek pro téměř všechna čísla sám o sobě neřeší žádnou pevnou výjimku.

Nechť $P$ jsou lichá čísla s $a(x)\in\{2,3\}$. Od $U(p)$ počítej odchody s $a\ge2$ včetně výsledku J-tého. Do okna nesmí přijít žádné menší $m\in P$ ani v čase nula. Pro $X=2^L$, $r=J+1$, $j=L-3r$ dává E1 ochranu do $\lceil(L+2)/60\rceil$ a S1 alespoň $2^j/384$ startů při $j\ge\beta L-\tfrac32\log_2 L+C$, $\beta=H_2(\log_3 2)$. Cíle jsou $z=9^r v-5$ pro $v=(y+5)/8^r$. S2 předpokládá (R), které odlišuj od (R) ve výškové analýze.

## První úkol

Odděl zdroje, které zůstávají nad vlastním minimem do $K=L-10$, od těch, které navíc skutečně mohou zasáhnout třídu $-5\bmod3^{2r}$. Odvoď nezávisle mezeru mezi $K$ a $L+\lfloor\delta L\rfloor$ ze S2. Poté prověř primární odhad (R17) přesně v potřebném pásmu.

## Další postup

1. Bez použití původního programu potvrdit společnou ternární přesnost v E1 a chyby zaokrouhlení v S1.
2. Omezit pozdní cíle přes disjunktní cesty a rozestupy. Zkusit dokázat potřebnou speciální formu (R) nebo použít jen omezený soubor cílů.
3. Připravit samostatný text s E1 a S1. Podmíněnou S2 oddělit, dokud není její externí vstup zkontrolován.

## Jak rozhodnout

**Skutečný úspěch.** Nezávisle zajištěná věta pro neomezenou příchozí hloubku s novou rezervou nebo prověřený samostatný článek vymezující překážku rychlé indukce.

**Kdy změnit směr.** Jakmile nedoložený krok vyžaduje nekonečnou konvergenci všech pomocných stavů, vrátit se k počítání. Nikdy z prodlužování oken pro různé starty neusuzovat na jeden trvale přežívající start.

**Kontroly.** Přímá enumerace prvních překročení, váhy tříd modulo 3, záporný cyklus, okraj posledního odchodu, nulový čas, první průchod, opakování i poslední část každé konečné cesty.

**Rozsah a závislosti.** Vysoká důkazní, malá až střední výpočetní. Po posudku Q, nezávisle na V. S H sdílí počítání slov s bariérou.

## Co odevzdat

Odevzdej samostatný matematický text s úplným důkazem nebo prvním přesně označeným neplatným krokem, přehled závislostí s verzemi, reprodukovatelný kód a záporné kontroly, pokud používáš výpočet. U každého výsledku odděl logický důkaz, předpoklady, konečné ověření, empirii a otevřenou otázku. Porovnej nejbližší existující výrok a nepřisuzuj prvenství bez podkladu. Na závěr stručně vysvětli středoškolákovi, co se změnilo. Pracuj bez zásahů do main a předchozích PR, nic nemerguj.
