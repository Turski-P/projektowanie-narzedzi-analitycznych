# Wykład 7 — MNW: własności estymatorów i testowanie hipotez


## Zastosowania MNW: przekrój a szeregi czasowe

Zastosowania MNW w ekonometrii można podzielić na te dotyczące modeli szacowanych na próbach przekrojowych oraz te dotyczące modeli szacowanych na szeregach czasowych. Na tym kursie skupiamy się wyłącznie na przypadku modeli szacowanych MNW na danych przekrojowych.

Próby przekrojowe są zazwyczaj dobierane losowo, więc można założyć, że poszczególne obserwacje są niezależne. W przypadku szeregów czasowych założenie o niezależności obserwacji nie jest zazwyczaj prawdziwe, co znacznie komplikuje wyprowadzenia — istotne stają się takie kwestie jak:

- słaba egzogeniczność,
- identyfikowalność parametrów,
- niezależność.

*(Źródło: J. Mycielski, Ekonometria (skrypt), str. 245–246.)*

## Własności estymatorów MNW

Najważniejszymi własnościami estymatorów MNW są:

- zgodność,
- asymptotyczna normalność,
- asymptotyczna efektywność.

$$\sqrt{N}\left(\hat{\theta} - \theta_0\right) \rightarrow N\left(0, I^{-1}(\theta_0)\right)$$

gdzie $I(\theta_0)$ jest macierzą informacyjną Fishera.

## Macierz wariancji-kowariancji estymatora MNW

Macierz wariancji-kowariancji estymatora MNW jest szacowana przez zastąpienie $\theta_0$ za pomocą $\hat{\theta}$ i odwrócenie macierzy informacyjnej:

$$\hat{\Sigma} = I^{-1}(\hat{\theta})$$

Błędy standardowe każdego elementu $\hat{\theta}$ są równe pierwiastkowi odpowiedniego elementu diagonali macierzy $\hat{\Sigma}$.

W większości zastosowań macierz informacyjna nie jest łatwo wyznaczalna. Bardziej powszechnym podejściem jest użycie ujemnej odwrotności hesjanu:

$$\hat{\Sigma} = -H^{-1}(\hat{\theta}) \tag{7.1}$$

Jeśli hesjan nie jest ujemnie określony dla $\hat{\theta}_{MNW}$, wyznaczenie błędów standardowych z (7.1) nie jest możliwe. Popularną alternatywą jest zastosowanie iloczynu diadycznego (*outer product*) gradientów:

$$\hat{\Sigma} = \left(G(\hat{\theta})G'(\hat{\theta})\right)^{-1}$$

*(Źródło: V.L. Martin, A.S. Hurn, D. Harris, str. 101.)*

### Podsumowanie ("the take-home message")

$$\hat{\theta} \sim N\left(\theta_0, \frac{1}{T}I^{-1}(\theta_0)\right)$$

## Testowanie hipotez w MNW

Własności estymatorów MNW pozwalają wyprowadzić rozkłady statystyk testowych, które można zastosować do testowania hipotez nieliniowych o bardzo ogólnej postaci. Trzy najczęściej stosowane statystyki służące do testowania takich hipotez:

- iloraz wiarygodności LR (*Likelihood Ratio*),
- statystyka Walda W,
- statystyka mnożników Lagrange'a LM (*Lagrange Multipliers*).

Testowana hipoteza ma postać:

$$H_0: \begin{cases} h_1(\theta) = 0 \\ \vdots \\ h_g(\theta) = 0 \end{cases}$$

gdzie $g$ jest liczbą nałożonych ograniczeń.

Zakłada się, że macierz pierwszych pochodnych $H(\theta) = \frac{\partial h(\theta)}{\partial \theta'}$ ma pełny rząd — warunek ten jest spełniony, jeśli żadnego z równań nie da się uzyskać z pozostałych równań.

### Statystyka LR

Oznaczenia: $\hat{\theta}$ — estymator MNW bez ograniczeń, $\hat{\theta}_R$ — estymator MNW z ograniczeniami.

$$LR = 2\left(\ln L(\hat{\theta}) - \ln L(\hat{\theta}_R)\right) \rightarrow \chi^2_g$$

Wzór jest prosty do policzenia. Oznacza to, że będziemy skłonni odrzucić hipotezę zerową, jeśli narzucenie jej na parametry silnie zmniejsza dopasowanie modelu mierzone wartością log-wiarygodności.

```{admonition} Wada statystyki LR
:class: warning
Statystyka LR wymaga oszacowania zarówno modelu bez ograniczeń, jak i modelu z ograniczeniami, w celu uzyskania $\ln L(\hat{\theta})$ i $\ln L(\hat{\theta}_R)$ — czyli dwukrotnej optymalizacji numerycznej.
```

*(Statystyki Walda i LM, alternatywne do LR i wymagające oszacowania tylko jednego z modeli, są omówione bardziej szczegółowo w kontekście uogólnionej metody momentów na wykładzie 10.)*

## Literatura

1. J. Mycielski, *Ekonometria* (skrypt), WNE UW.
2. V.L. Martin, A.S. Hurn, D. Harris, *Econometric Modelling with Time Series: Specification, Estimation and Testing*, Cambridge University Press, 2012.
