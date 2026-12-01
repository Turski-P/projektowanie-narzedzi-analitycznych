# Wykład 8 — Metoda Momentów


## Idea metody momentów

Innym (obok MNW) sposobem znajdowania estymatorów parametrów jest metoda momentów. Niech $f(x)$ oznacza funkcję gęstości zmiennej losowej $X$. Dla dodatnich całkowitych $r$, $r$-ty moment (teoretyczny) $X$ to

$$\mathbb{E}[X^r] = \int_{-\infty}^{\infty} x^r f(x)\,dx$$

a $r$-ty moment próbkowy to

$$\frac{1}{n}\sum_{i=1}^n x_i^r$$

Niech $X_1, X_2, \ldots, X_n$ będzie próbą losową z rozkładu z $r$ nieznanymi parametrami $\theta_1, \theta_2, \ldots, \theta_r$.

*(Źródło: Chihara, Hesterberg, Mathematical Statistics with Resampling and R, str. 146.)*

## Zasada estymacji

W metodzie momentów przyrównujemy każdy moment teoretyczny z jego próbkowym odpowiednikiem:

$$\int_{-\infty}^{\infty} x f(x;\theta_1,\ldots,\theta_r)\,dx = \frac{1}{n}\sum_{i=1}^n X_i$$
$$\int_{-\infty}^{\infty} x^2 f(x;\theta_1,\ldots,\theta_r)\,dx = \frac{1}{n}\sum_{i=1}^n X_i^2$$
$$\vdots$$
$$\int_{-\infty}^{\infty} x^r f(x;\theta_1,\ldots,\theta_r)\,dx = \frac{1}{n}\sum_{i=1}^n X_i^r$$

Rozwiązaniem tego układu $r$ równań z $r$ niewiadomymi są estymatory metody momentów parametrów $\theta_1, \theta_2, \ldots, \theta_r$.

*(Źródło: tamże, str. 147.)*

## Oznaczenia momentów

$k$-ty teoretyczny moment zwykły, dla $k=1,2,\ldots$:

$$\mathbb{E}(X^k)$$

$k$-ty teoretyczny moment centralny:

$$\mathbb{E}\left[(X-\mu)^k\right]$$

$k$-ty moment zwykły z próby:

$$\mu_k = \frac{1}{n}\sum_{i=1}^n X_i^k$$

$k$-ty moment centralny z próby:

$$\mu_k^{*} = \frac{1}{n}\sum_{i=1}^n \left(X_i - \bar{X}\right)^k$$

## Przykład 1 — rozkład jednostajny

Niech $X_1, X_2, \ldots, X_n \overset{i.i.d.}{\sim} Unif[0,\beta]$.

- Pierwszy moment teoretyczny: $\mathbb{E}[X_i] = \beta/2$.
- Średnia z próby $\bar{X}$ jest pierwszym momentem próbkowym.
- Przyrównując $\beta/2 = \bar{X}$, otrzymujemy $\hat{\beta}_{MM} = 2\bar{X}$.

## Ogólny zapis metody momentów

Załóżmy, że interesuje nas wyznaczenie $k$ nieznanych parametrów $(\theta_1,\theta_2,\ldots,\theta_k)$ charakteryzujących pewien rozkład $f_W(w;\theta)$. Załóżmy, że $k$ momentów zwykłych prawdziwego rozkładu można wyrazić jako funkcje od parametrów $\theta$:

$$\mu_1 = \mathbb{E}[W] = g_1(\theta_1,\ldots,\theta_k), \quad \ldots, \quad \mu_k = \mathbb{E}[W^k] = g_k(\theta_1,\ldots,\theta_k)$$

Załóżmy, że dysponujemy $n$-elementową próbą z tego rozkładu o wartościach $w_1,\ldots,w_n$. Dla $j=1,2,\ldots,k$, $j$-ty moment próbkowy:

$$\hat{\mu}_j = \frac{1}{n}\sum_{i=1}^n w_i^j$$

Estymator metody momentów jest rozwiązaniem układu równań (o ile istnieje):

$$\hat{\mu}_1 = g_1\left(\hat{\theta}_1,\ldots,\hat{\theta}_k\right), \quad \ldots, \quad \hat{\mu}_k = g_k\left(\hat{\theta}_1,\ldots,\hat{\theta}_k\right)$$

*(Źródło: Wikipedia, „Method of moments (statistics)”.)*

## Wybrane rozkłady i ich momenty

### Rozkład ujemny dwumianowy

Niech $Z$ będzie liczbą porażek przed osiągnięciem $r$ sukcesów w ciągu niezależnych o jednakowym rozkładzie prób Bernoulliego z parametrem $p$ — wówczas $Z$ ma rozkład ujemny dwumianowy, $Z \sim nbinom(r,p)$. Niech $Y_1,\ldots,Y_r$ będą i.i.d. $geom(p)$, wtedy $Z = Y_1+\ldots+Y_r \sim nbinom(r,p)$. Wynika z tego natychmiast, że

$$\mathbb{E}[Z] = \frac{r(1-p)}{p}, \qquad Var[Z] = \frac{r(1-p)}{p^2}$$

Jeśli $r$-ty sukces przypada na próbę $x$, wówczas poprzednie $r-1$ sukcesy mogą wypaść gdziekolwiek w poprzednich $x-1$ próbach. Prawdopodobieństwo każdego takiego zdarzenia wynosi $p^r(1-p)^{x-r}$, więc podstawiając $z = x-r$, otrzymujemy dla $z=0,1,\ldots$:

$$\mathbb{P}(Z=z) = \binom{r+z-1}{r-1}p^r(1-p)^z$$

*(Źródło: Jones, Maillardet, Robinson, str. 273.)*

### Rozkład t-Studenta

$$f(x) = \frac{\Gamma\left(\frac{\nu+1}{2}\right)}{\sqrt{\nu\pi}\,\Gamma\left(\frac{\nu}{2}\right)}\left(1+\frac{x^2}{\nu}\right)^{-\frac{\nu+1}{2}}$$

gdzie $\nu$ oznacza liczbę stopni swobody. $\mathbb{E}[X]=0$, $Var[X] = \frac{\nu}{\nu+2}$.

### Rozkład Gamma

$$f(x;\alpha,\beta) = \frac{\beta^\alpha}{\Gamma(\alpha)}x^{\alpha-1}e^{-\beta x}$$

$$\mathbb{E}[X] = \frac{\alpha}{\beta}, \qquad Var[X] = \frac{\alpha}{\beta^2}, \qquad Moda[X] = \frac{\alpha-1}{\beta}, \qquad Skośność[X] = \frac{2}{\sqrt{\alpha}}$$

### Rozkład Beta

$$f(x;\alpha,\beta) = \frac{\Gamma(\alpha+\beta)}{\Gamma(\alpha)\Gamma(\beta)}x^{\alpha-1}(1-x)^{\beta-1}$$

$$\mathbb{E}[X] = \frac{\alpha}{\alpha+\beta}, \qquad Moda[X] = \frac{\alpha-1}{\alpha+\beta-2}, \qquad Var[X] = \frac{\alpha\beta}{(\alpha+\beta)^2(\alpha+\beta+1)}$$



## Literatura

1. Laura Chihara, Tim Hesterberg, *Mathematical Statistics with Resampling and R*, John Wiley & Sons, 2011.
2. Owen Jones, Robert Maillardet, Andrew Robinson, *Introduction to Scientific Programming and Simulation Using R*, CRC Press, 2009.
