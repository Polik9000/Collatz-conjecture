# V · Které analytické předpoklady jsou opravdu nutné

Pracuj česky jako nezávislý matematik a přísný recenzent v projektu [Polik9000/Collatz-conjecture](https://github.com/Polik9000/Collatz-conjecture). Zadání pokrývá směry 23. Výchozí otázka zní **Lze pro každý pevný neperiodický lichý cíl $z$ doložit omezenost $h_t(z)$ a $\limsup(B(N)-H(N))/N\le0$ bez individuální věty o hodinách? Které další věty jsou nutné pro kladnou hmotnost divergentní komponenty a prostorovou lokalizaci?**

## Co přesně číst

Základ M je [výchozí commit](https://github.com/Polik9000/Collatz-conjecture/commit/3a95b0bc17deb45e6588c5090c756ea249f16805) `3a95b0bc17deb45e6588c5090c756ea249f16805`. Znění oponentury E je [#57](https://github.com/Polik9000/Collatz-conjecture/commit/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784) `95ce15c3412a0d4ea2d479e3e66aba1f0beb6784`. Nové důkazy X jsou ve [zmrazeném stavu](https://github.com/Polik9000/Collatz-conjecture/tree/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis) `f4b26d01663b07e8b0d1300859fa0c939275557b`. Každý odkaz míří na samostatný objekt Git. Zkontroluj skutečné SHA, případnou novější main popiš odděleně. Není nutné slučovat otevřené větve.

- [M · docs/research-roadmap.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/research-roadmap.md) · [M · docs/phase5.27-literature-audit.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/phase5.27-literature-audit.md) · [M · docs/phase5.28-report.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/phase5.28-report.md) · [M · docs/phase5.29-report.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/phase5.29-report.md) · [M · docs/phase5.30-literature-audit.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/phase5.30-literature-audit.md)
- [E · CLAIMS.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/CLAIMS.md) · [E · DIRECTIONS.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/DIRECTIONS.md) · [E · LITERATURE.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/LITERATURE.md)
- [A · REPORT.md](https://github.com/Polik9000/Collatz-conjecture/blob/8bc78db5a7c8fd97c0fdb083c0a48c6ca99e0ddc/research/astra-review/01-audit/REPORT.md)
- [D · ORBIT-RESULTS.md](https://github.com/Polik9000/Collatz-conjecture/blob/b83b6fcdb2755c768a96d250d1077d2b7e6c7b19/research/astra-review/04-literature/ORBIT-RESULTS.md)
- [X · MEETINGS.md](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/MEETINGS.md)

Doplňující primární zdroje najdeš zde. [tao-basin-densities](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/tao-basin-densities.tex) · [positive-stationary-envelope](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/positive-stationary-envelope.tex) · [Tao, propozice 1.14](https://arxiv.org/pdf/1909.03562)

## Konvence a překážka

Používej kladné celé vstupy, zkrácenou mapu $T(x)=x/2$ pro sudé a $(3x+1)/2$ pro liché. Na lichých je $a(x)=v_2(3x+1)$ a $U(x)=(3x+1)/2^{a(x)}$. Čas $U$ odpovídá $a(x)$ krokům $T$. Zachovej pevný start před každou limitou, pokud znění výslovně nepracuje s rodinou. Výsledek pro téměř všechna čísla sám o sobě neřeší žádnou pevnou výjimku.

Při prvním zásahu v čase $t$ polož $W_t(q)=\prod_{i<t}3U^i q/(3U^i q+1)$, $\sigma(q)=W_t(q)/q$. Potom $h_t(z)=\sum_{U^t q=z}\sigma(q)$, $H(N)=\sum_{t\le N}h_t(z)$, $B(N)=\sigma\{\ln q\le N\ln(4/3)\}$. M4 omezuje rychlé příchody, chybí opačný směr. Vážená hustota lichých návštěvníků $D_z$ má normalizaci $2/\ln X$. Obě očekávané směrnice jsou $D_z\ln(4/3)/2$. F je jednotná dolní mez v kořeni, JF se vztahuje i na konkrétní celkový exponent. (V) je Cesàrova konvergence absolutní odchylky. Tyto vstupy nepřijímat předem.

## První úkol

Při pevném z, nejprve 5, rekonstruuj z primárního zdroje každou rovnost pro B a H. Sestav seznam použitých vět s předpoklady. Zjisti, zda některá z nich sama vyžaduje závěr, který se snažíme vypustit.

## Další postup

1. Přepočítat normování úplných zbytků, jednotek, lichých i všech zdrojů a návratový faktor v cyklu.
2. Prověřit omezení vrstvy, absolutní dolní mez, nekonečné větvení, odříznutí malých předků a globální masku. Oddělit vstupy potřebné pouze pro kladnost.
3. Vyčlenit minimální balík pro M2, jiný pro M3. Pokud jsou dostupné příslušné formální věty, ověřit typy, sestavení a vazbu na použité definice.

## Jak rozhodnout

**Skutečný úspěch.** Uzavřený řetězec s přesnými větami a normalizacemi, prokázané oslabení vstupů nebo konkrétní neopravená mezera s dopadem na závěr.

**Kdy změnit směr.** Při nedostupném či neúplném důkazu zaznamenat přesnou podmíněnou větu a pokračovat na nezávislých krocích. Shoda názvů není doklad identity měr.

**Kontroly.** Na 5, 13, 53 a periodickém 1 srovnat konečné hladiny, úplnou ternární rekurzi a hodiny. Vyzkoušet syntetickou posloupnost se správným prvním a chybným druhým momentem.

**Rozsah a závislosti.** Vysoká náročnost čtení, střední výpočetní, velká při formálním sestavení. Lze zahájit zároveň s Q. Výsledek řídí globální část M.

## Co odevzdat

Odevzdej samostatný matematický text s úplným důkazem nebo prvním přesně označeným neplatným krokem, přehled závislostí s verzemi, reprodukovatelný kód a záporné kontroly, pokud používáš výpočet. U každého výsledku odděl logický důkaz, předpoklady, konečné ověření, empirii a otevřenou otázku. Porovnej nejbližší existující výrok a nepřisuzuj prvenství bez podkladu. Na závěr stručně vysvětli středoškolákovi, co se změnilo. Pracuj bez zásahů do main a předchozích PR, nic nemerguj.
