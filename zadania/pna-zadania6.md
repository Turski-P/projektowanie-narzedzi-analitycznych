# Zadania 6 — Wykresy 3D i Metoda Największej Wiarygodności

## Wykresy 3D

**Zadanie 1** (Na podstawie [2])

Narysować wykres funkcji określonej wzorem:

$$f(x,y)=\sin\left(\frac{x^{2}}{2}-\frac{y^{2}}{4}\right)\cos\left(2x-e^{y}\right)$$

**Zadanie 2**

Funkcja Rosenbrocka jest funkcją niewypukłą, używaną w optymalizacji jako test dla algorytmów optymalizacyjnych. Ze względu na swój kształt nazywana jest także „Doliną Rosenbrocka” lub „Funkcją Bananową Rosenbrocka” ([Wikipedia](https://pl.wikipedia.org/wiki/Funkcja_Rosenbrocka)). Funkcja określona jest wzorem:

$$f(x,y)=(1-x)^{2}+100\left(y-x^{2}\right)^{2}$$

Sporządzić wykres tej funkcji.

**Zadanie 3** (Na podstawie [3])

Na obszarze $[-2,2]\times[-2,2]$ sporządzić wykres funkcji:

$$f(x,y)=\frac{\sin(5x)\cos(5y)}{5}$$

**Zadanie 4** (Na podstawie [3])

Na obszarze $[-1,1]\times[-1,1]$ sporządzić wykres funkcji:

$$f(x,y)=\frac{\sin\left(10\left(x^{2}+y^{2}\right)\right)}{10}$$

Wskazówka: w zadaniach 1–4 można wykorzystać funkcję `numpy.meshgrid` oraz metody `plot_surface` i `contour` z biblioteki `matplotlib` (osie utworzone przez `subplot_kw={"projection": "3d"}`).

## Metoda Największej Wiarygodności

**Zadanie 5**

Wygenerowano 20 obserwacji z rozkładu $N(\mu,\sigma^{2})$:

~~~
4.76, 0.35, 0.04, -1.26, 3.30, 3.79, 0.82, -1.18, -0.77, 2.47,
1.50, 2.62, 1.62, 3.27, 1.89, 1.45, 1.61, 2.78, -0.98, 2.41
~~~

1. Sporządzić wykres logarytmu funkcji wiarygodności w zależności od $\mu$ oraz $\sigma$.
2. Wyznaczyć oszacowania parametrów $\mu$ oraz $\sigma$ metodą największej wiarygodności (np. za pomocą `scipy.optimize.minimize`).
3. Porównać uzyskane oszacowania ze średnią i wariancją z próby, w tym z obciążonym estymatorem wariancji (`numpy.var` z argumentem `ddof=0` oraz `ddof=1`).

**Zadanie 6**

Wykorzystując dane z pliku {download}`vacation.csv <dane/vacation.csv>` dla modelu liniowego postaci:

$$MILES_{i}=\beta_{0}+\beta_{1}INCOME_{i}+\varepsilon_{i}, \qquad \varepsilon_{i}\sim N(0,\sigma^{2})$$

oszacować parametry $\beta_{0}$, $\beta_{1}$ oraz $\sigma^{2}$ metodą największej wiarygodności.

**Zadanie 7** (Na podstawie [1], str. 144)

Rozkład Weibulla jest często używany do modelowania siły wiatru. Jest funkcją dwóch parametrów: $k>0$ oraz $\lambda>0$:

$$f(x;k,\lambda)=\frac{k}{\lambda^{k}}x^{k-1}e^{-(x/\lambda)^{k}}, \qquad x\geq 0$$

Wykorzystując dane z pliku {download}`Turbine.csv <dane/Turbine.csv>` (zmienna `AveSpeed`):

1. Sporządzić wykres funkcji wiarygodności w zależności od parametrów $k$ oraz $\lambda$.
2. Wyznaczyć estymatory MNW parametrów $k$ oraz $\lambda$.
3. Porównać wynik z oszacowaniem uzyskanym za pomocą `scipy.stats.weibull_min.fit` (z argumentem `floc=0`).

**Zadanie 8**

Wykorzystując algorytm Berndta–Halla–Halla–Hausmana (BHHH), oszacować parametry modelu z zadania 6.

## Bibliografia

[1] Laura Chihara, Tim Hesterberg, *Mathematical Statistics with Resampling and R*, John Wiley & Sons, 2011.

[2] Owen Jones, Robert Maillardet, Andrew Robinson, *Introduction to Scientific Programming and Simulation Using R*, CRC Press, 2009.

[3] [https://www.benjoffe.com/code/tools/functions3d/examples](https://www.benjoffe.com/code/tools/functions3d/examples)