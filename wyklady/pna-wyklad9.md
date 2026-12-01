# Wykład 9 — Uogólniona Metoda Momentów (GMM)


## Motywacja

Klasyczna metoda momentów (wykład 8) wymaga tylu momentów, ile jest parametrów do oszacowania — układ jest wtedy *dokładnie zidentyfikowany*. Jeśli mamy więcej warunków momentowych niż parametrów (układ *przeidentyfikowany*), nie można w ogólności wyznaczyć estymatora spełniającego wszystkie warunki jednocześnie — trzeba wtedy wybrać estymator minimalizujący pewną formę kwadratową odchyleń od tych warunków. Rozwiązaniem jest **uogólniona metoda momentów (GMM)**.

## Zapis formalny GMM

Niech $\theta = (\theta_1,\ldots,\theta_K)'$ będzie wektorem parametrów, a $m_t(y_t;\theta)$ będzie $N\times 1$ wektorem momentów:

$$m_t(y_t;\theta) = \left[\begin{array}{cccc} m_{1,t}(y_t;\theta) & m_{2,t}(y_t;\theta) & \ldots & m_{N,t}(y_t;\theta)\end{array}\right]'$$

Prawdziwa wartość $\theta_{true}$ spełnia:

$$\mathbb{E}[m_t(y_t;\theta_{true})] = 0$$

Próbkową średnią tych momentów jest:

$$M_T(\theta) = \frac{1}{T}\sum_{t=1}^T m_t(y_t;\theta)$$

ale w przeidentyfikowanym przypadku nie można wyznaczyć estymatora $\hat{\theta}$ spełniającego $M_T(\hat{\theta})=0$ — jest to spełnione tylko dla dokładnie zidentyfikowanych modeli. Estymator GMM jest zdefiniowany jako

$$\hat{\theta}_{GMM} = \underset{\theta}{\text{argmin}}\ \frac{1}{2}M_T'(\theta)W_T^{-1}M_T(\theta)$$

gdzie $W_T$ jest macierzą wag.

*(Źródło: Jones, Maillardet, Robinson, str. 363.)*

## Przykład — rozkład Poissona

Dysponujemy niezależną próbą losową z rozkładu Poissona. Chcemy oszacować parametr $\lambda$ metodą momentów, korzystając z dwóch momentów:

$$\mathbb{E}(Y) = \lambda, \qquad Var(Y) = \lambda$$

Taki układ 2 równań z jedną niewiadomą będzie przeidentyfikowany, wobec czego stosujemy GMM. Momenty próbkowe przyrównane z momentami teoretycznymi:

$$\mathbb{E}(Y) = \frac{1}{T}\sum_{t=1}^T y_t = \lambda, \qquad Var(Y) = \frac{1}{T}\sum_{t=1}^T (y_t - \mathbb{E}(Y))^2 = \frac{1}{T}\sum_{t=1}^T (y_t-\lambda)^2 = \lambda$$

$$m_t(y_t;\theta) = \left[\begin{array}{c} y_t - \lambda \\ (y_t-\lambda)^2 - \lambda \end{array}\right], \qquad
M_T(\theta) = \left[\begin{array}{c} \frac{1}{T}\sum_{t=1}^T y_t - \lambda \\ \frac{1}{T}\sum_{t=1}^T (y_t-\lambda)^2 - \lambda \end{array}\right]$$

## Rozkład asymptotyczny momentów próbkowych

Zakładamy, że

$$\sqrt{T}M_T(\theta_{true}) = \frac{1}{\sqrt{T}}\sum_{t=1}^T m_t(y_t;\theta_{true}) \rightarrow N(0,J)$$

dla pewnej macierzy wariancji $J$. Jeśli momenty $m_t(y_t;\theta_{true})$ spełniają kilka założeń regularności, to

$$J = \mathbb{E}\left[m_t'(y_t;\theta_{true})\, m_t(y_t;\theta_{true})\right]$$

Tylko że nie znamy $\theta_{true}$, musimy je oszacować.

## Strategie estymacji

Naturalnym estymatorem macierzy wag jest

$$W_T(\theta) = \frac{1}{T}\sum_{t=1}^T m_t(y_t;\theta)\, m_t'(y_t;\theta)$$

**Strategia 1** — dwuetapowa (macierz wag liczona przy poprzednim oszacowaniu parametrów):

$$\hat{\theta}_{n+1} = \underset{\theta}{\text{argmin}}\ \frac{1}{2}M_T'(\theta)W_T^{-1}(\hat{\theta}_n)M_T(\theta)$$

**Strategia 2** — *continuous updating estimator* (macierz wag jest funkcją tych samych parametrów, które są optymalizowane):

$$\hat{\theta} = \underset{\theta}{\text{argmin}}\ \frac{1}{2}M_T'(\theta)W_T^{-1}(\theta)M_T(\theta)$$

*(Źródło: Jones, Maillardet, Robinson, str. 367.)*

## Kontynuacja przykładu z rozkładem Poissona

$$m_t'(y_t;\theta)\,m_t(y_t;\theta) = \left[\begin{array}{c} y_t-\lambda \\ (y_t-\lambda)^2-\lambda \end{array}\right]
\left[\begin{array}{cc} y_t-\lambda & (y_t-\lambda)^2-\lambda \end{array}\right]
= \left[\begin{array}{cc}
(y_t-\lambda)^2 & (y_t-\lambda)\left[(y_t-\lambda)^2-\lambda\right] \\
(y_t-\lambda)\left[(y_t-\lambda)^2-\lambda\right] & \left[(y_t-\lambda)^2-\lambda\right]^2
\end{array}\right]$$

Uogólniając na przypadek trzech momentów, macierz $W_T(\theta)$ (będąca sumą po $t$ iloczynów dwóch macierzy momentów) ma postać:

$$\left[\begin{array}{cccc}
m_{1,t=1}(\theta) & m_{1,t=2}(\theta) & \ldots & m_{1,t=T}(\theta) \\
m_{2,t=1}(\theta) & m_{2,t=2}(\theta) & \ldots & m_{2,t=T}(\theta) \\
m_{3,t=1}(\theta) & m_{3,t=2}(\theta) & \ldots & m_{3,t=T}(\theta)
\end{array}\right]
\left[\begin{array}{ccc}
m_{1,t=1}(\theta) & m_{2,t=1}(\theta) & m_{3,t=1}(\theta) \\
m_{1,t=2}(\theta) & m_{2,t=2}(\theta) & m_{3,t=2}(\theta) \\
\vdots & \vdots & \vdots \\
m_{1,t=T}(\theta) & m_{2,t=T}(\theta) & m_{3,t=T}(\theta)
\end{array}\right]
= \left[\begin{array}{lll}
\sum_t m_{1,t}^2(\theta) & \sum_t m_{1,t}(\theta)m_{2,t}(\theta) & \sum_t m_{1,t}(\theta)m_{3,t}(\theta)\\
\sum_t m_{1,t}(\theta)m_{2,t}(\theta) & \sum_t m_{2,t}^2(\theta) & \sum_t m_{2,t}(\theta)m_{3,t}(\theta)\\
\sum_t m_{1,t}(\theta)m_{3,t}(\theta) & \sum_t m_{2,t}(\theta)m_{3,t}(\theta) & \sum_t m_{3,t}^2(\theta)
\end{array}\right]$$

```{admonition} W R
:class: tip
Do numerycznej minimalizacji formy kwadratowej $M_T'(\theta)W_T^{-1}M_T(\theta)$ można użyć np. funkcji `optim()` (algorytm Neldera-Meada lub BFGS) albo `maxNR`/`maxLik` z pakietu `maxLik` (traktując minus formę kwadratową jako funkcję do zmaksymalizowania).
```

## Literatura

[1] Owen Jones, Robert Maillardet, Andrew Robinson, *Introduction to Scientific Programming and Simulation using R*, CRC Press, 2009.
