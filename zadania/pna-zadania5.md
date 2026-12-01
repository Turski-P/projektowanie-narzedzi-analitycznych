# Zadania 5 — Metoda Największej Wiarygodności (wprowadzenie)



## Metoda Największej Wiarygodności

**Zadanie 1** (Asymetryczna moneta)

Załóżmy, że kupiliśmy monetę w sklepie z magicznymi rekwizytami. Moneta wygląda na symetryczną, ale niekoniecznie taka jest. Rzuciliśmy monetą 8 razy i otrzymaliśmy (O — orzeł, R — reszka):

~~~
O, O, O, R, O, R, O, R
~~~

Niech $p$ oznacza prawdopodobieństwo wyrzucenia orła. Przy założeniu niezależności rzutów:

$$L(p)=P(X_1=1,X_2=1,X_3=1,X_4=0,X_5=1,X_6=0,X_7=1,X_8=0)=\prod_{i=1}^{8}P(X_i=x_i)=p^{5}(1-p)^{3}$$

1. Sporządzić wykres funkcji wiarygodności $L(p)$ dla $p\in(0,1)$.
2. Wskazać, jaka wartość jest dobrym oszacowaniem parametru $p$.

**Zadanie 2** (Przykład 6.1 z [3])

Rozkład Poissona ma funkcję prawdopodobieństwa zadaną wzorem:

$$f(x;\lambda)=\frac{\lambda^{x}e^{-\lambda}}{x!}, \qquad x=0,1,2,\ldots$$

Załóżmy, że

~~~
3, 4, 3, 7
~~~

jest próbą losową z rozkładu Poissona z nieznanym parametrem $\lambda$.

1. Sporządzić wykres funkcji wiarygodności w zależności od $\lambda$.

**Zadanie 3**

Rozkład wykładniczy ma funkcję gęstości zadaną wzorem:

$$f(x;\lambda)=\lambda e^{-\lambda x}, \qquad x\geq 0$$

Załóżmy, że

~~~
1.46, 0.81, 0.88, 0.53, 0.46
~~~

jest próbą losową z rozkładu wykładniczego z nieznanym parametrem $\lambda$.

1. Sporządzić wykres funkcji wiarygodności w zależności od $\lambda$.

**Zadanie 4** (Przykład 6.4 z [3])

Niech $X_1,X_2,\ldots,X_n\sim\mathrm{Unif}(0,\theta)$, z funkcją gęstości:

$$f(x;\theta)=\frac{1}{\theta}, \qquad 0\leq x\leq\theta$$

Zaobserwowano próbę:

~~~
2.13, 1.24, 2.00, 1.27, 0.04, 2.83
~~~

1. Narysować funkcję wiarygodności w zależności od $\theta$.
2. Znaleźć estymator MNW parametru $\theta$.

**Zadanie 5** (Przykład 6.7 z [3])

Rozkład Cauchy'ego ma funkcję gęstości zadaną wzorem:

$$f(x;\mu)=\frac{1}{\pi\left(1+(x-\mu)^{2}\right)}, \qquad -\infty<x<\infty,\ -\infty<\mu<\infty$$

Załóżmy, że

~~~
1, 2, 2, 3, 4
~~~

jest próbą losową z rozkładu Cauchy'ego z nieznanym parametrem $\mu$.

1. Narysować funkcję wiarygodności w zależności od $\mu$.
2. Znaleźć $\hat{\mu}_{MNW}$.

**Zadanie 6** (Zadanie 2.34 z [1])

W celu oszacowania wartości przeciętnej czasu bezawaryjnej pracy maszyny pewnego typu z partii tych maszyn wylosowano 7 egzemplarzy i obserwowano czas pracy do awarii. Uszkodzenia wystąpiły w chwilach (w godzinach):

~~~
51, 115, 150, 190, 217, 228, 350
~~~

Czas bezawaryjnej pracy ma rozkład wykładniczy o funkcji gęstości:

$$f(x;\lambda)=\lambda e^{-\lambda x}, \qquad x\geq 0$$

1. Znaleźć ocenę wartości przeciętnej czasu bezawaryjnej pracy maszyny.

**Zadanie 7** (Zadanie 2.35 z [1])

Pięciu strzelców strzelało do celu do momentu pierwszego trafienia. Pierwszy trafił za trzecim strzałem, drugi za czwartym, trzeci za trzecim, czwarty za drugim, piąty za siódmym strzałem:

~~~
3, 4, 3, 2, 7
~~~

Przyjmujemy, że prawdopodobieństwo trafienia jednym strzałem jest jednakowe i równe $p$. Liczba strzałów do pierwszego trafienia ma rozkład geometryczny o funkcji prawdopodobieństwa:

$$P(X=k)=(1-p)^{k-1}p, \qquad k=1,2,3,\ldots$$

1. Zapisać funkcję wiarygodności dla próby $(3,4,3,2,7)$.
2. Znaleźć estymator największej wiarygodności $\hat{p}$.
3. Sporządzić wykres funkcji wiarygodności w zależności od $p\in(0,1)$.

**Zadanie 8**

Zbiór danych z pliku {download}`Auld_Enemy.txt <dane/Auld_Enemy.txt>` zawiera wyniki meczów piłki nożnej między Anglią i Szkocją. Załóżmy, że liczba bramek strzelonych przez Anglików jest zmienną losową o rozkładzie Poissona z parametrem $\lambda$:

$$f(x;\lambda)=\frac{\lambda^{x}e^{-\lambda}}{x!}, \qquad x=0,1,2,\ldots$$

Fragment danych:

| Host | Year | SCO | ENG |
|------|------|-----|-----|
| Scotland | 1872 | 0 | 0 |
| England  | 1873 | 4 | 2 |
| Scotland | 1874 | 2 | 1 |
| ... | ... | ... | ... |
| Scotland | 2014 | 1 | 3 |
| England  | 2016 | 3 | 0 |
| Scotland | 2017 | 2 | 2 |

1. Wczytać dane z pliku {download}`Auld_Enemy.txt <dane/Auld_Enemy.txt>`.
2. Oszacować parametr $\lambda$ dla liczby bramek Anglików metodą największej wiarygodności, przy założeniu niezależności obserwacji.
3. Sporządzić wykres funkcji wiarygodności w zależności od $\lambda$.
4. Porównać średnią empiryczną z wartością $\hat{\lambda}$.

**Zadanie 9**

Zbiór danych z pliku {download}`Purse_Snatch.txt <dane/Purse_Snatch.txt>` zawiera dzienne dane (od 28 stycznia 1968 r.) o liczbie skradzionych torebek w Hyde Parku w Chicago (źródło: A.C. Harvey, *Forecasting, Structural Time Series Models and the Kalman Filter*, Cambridge University Press, 1989). Załóżmy, że liczba skradzionych torebek $X_t$ ma rozkład Poissona z parametrem $\lambda$ oraz że obserwacje są niezależne.

1. Oszacować parametr $\lambda$ metodą największej wiarygodności.
2. Sporządzić wykres kwantylowy (Q-Q plot) porównujący dane empiryczne z kwantylami rozkładu Poissona z parametrem $\hat{\lambda}$.
3. Zinterpretować wyniki.

## Bibliografia

[1] Krysicki W., Bartos J., Dyczka W., Królikowska K., Wasilewski M., *Rachunek prawdopodobieństwa i statystyka matematyczna w zadaniach*, tom I i II, Wydawnictwo Naukowe PWN, Warszawa 2010.

[2] Boratyńska A., *Zadania na ćwiczenia ze statystyki matematycznej*.

[3] Laura Chihara, Tim Hesterberg, *Mathematical Statistics with Resampling and R*, John Wiley & Sons, 2011.