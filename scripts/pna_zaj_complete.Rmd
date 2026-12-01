
---
title: "Programowanie Narzędzi Analitycznych (PNA) — Kompendium z zajęć 1–7"
output: 
  html_document:
    toc: true
    toc_float: true
    theme: united
date: "2026-11-19"
---

```{r setup, include=FALSE}
knitr::opts_chunk$set(echo = TRUE, warning = FALSE, message = FALSE)
```

# Pakiety i skróty klawiszowe

```{r pakiety}
# Skróty RStudio:
# Nowy chunk (blok kodu): CMD + ALT + I (Windows: CTRL + ALT + I)
# Uruchomienie linii/bloku: CMD + SHIFT + ENTER (Windows: CTRL + SHIFT + ENTER)

library(tidyverse) # zawiera m.in. tidyr, readr, dplyr, ggplot2
library(readxl)
library(maxLik)
```

---

# Zajęcia 1 (08.10.2026): Wektory, macierze i indeksowanie

## Operacje na wektorach i macierzach

```{r zaj1_wektory_macierze}
a_b <- c(log(10), log(10), log(10), log(10))
a_2 <- rep(log(10), times = 5)
a_2

b <- c(1/3, 1/2, 1/6, 1/7)
t(t(b)) # podwójna transpozycja tworzy macierz kolumnową

b_tekst <- c('1/3', 1/2, '1/6', 1/7) # wymuszenie typu tekstowego (character)
t(t(b_tekst))

c_vec <- c(pi, pi/3, pi/5, pi/7)
t(t(c_vec))

# Tworzenie macierzy
A <- matrix(data = 0, nrow = 3, ncol = 3)
A

B <- matrix(data = 1, nrow = 4, ncol = 4)
B

s <- c(2, 4, 6)
d_kol <- t(t(s))
s
d_kol
```

## Zadania z zajęć 1

```{r zaj1_zadania}
# Zadanie 4: Suma kwadratów i iloczyn elementów
a <- seq(from = 1, to = 300)
sum(a^2)

N <- 30
a_30 <- 1:N
sum(a_30^2)
prod(s)

# Indeksowanie
z <- 5:15
z
z[1]
which(z > 10)

# Zadanie 5: Filtrowanie i zastępowanie elementów wektora
d <- c(7, 10, 9, -5, 6, -14, 8, -19, -9, -19, -17, 12)
which(d == 0)            # a) indeksy zer
which(d > 0)             # b) indeksy dodatnich
d_ujemne <- which(d < 0) # c) indeksy ujemnych
length(which(d <= 0))    # d) liczba elementów niedodatnich

# e) pierwszy ujemny indeks
d_ujemne[1]

# g) zastąpienie wartości ujemnych liczbą 999
d4 <- replace(d, d_ujemne, 999)
d4

# Alternatywnie:
d4_alt <- d
d4_alt[d4_alt < 0] <- 999
d4_alt

# Zadanie 6: Podstawowe statystyki i warunki logiczne na wektorze
a <- c(1, 1, -1, 1, 1, 0, 2)
sum(a)                 # a) suma
prod(a)                # b) iloczyn
which(a == 2)          # c) indeks elementu 2
which(a == -1)         # d) indeks elementu -1
(a == abs(a)) > 0      # g) czy element jest nieujemny
is.na(a)               # i) czy występują braki danych (NA)

# Zadanie z wykładu: Macierz blokowa
C <- matrix(1, nrow = 2, ncol = 2)
A <- matrix(0, nrow = 2, ncol = 2)
B <- matrix(c(1, 3, 2, 4), nrow = 2, ncol = 2)
D <- matrix(c(5, -5, -5, 10), nrow = 2, ncol = 2)

K <- rbind(
  cbind(C, A, A),
  cbind(A, B, A),
  cbind(D, A, C)
)
K

# Zadanie 7: Macierz jednostkowa 11x11
A_diag <- diag(11)
A_diag

# Zadanie 8: Iloczyn macierzowy wektora kolumnowego i wierszowego
t(t(1:10)) %*% (1:10)
```

---

# Zajęcia 2 (15.10.2026): Podstawowe statystyki opisowe

```{r zaj2_statystyki}
k <- c(2.0, 2.3, 2.7, 2.8, 2.9, 2.7, 2.6, 2.6, 2.5, 2.6, 2.7, 2.8, 2.8, 
       2.7, 2.7, 2.6, 2.6, 2.6, 2.6, 2.6, 2.7, 2.6, 2.6, 2.5, 2.4, 2.4, 2.3)

mean(k)   # średnia arytmetyczna
median(k) # mediana
sd(k)     # odchylenie standardowe z próby
```

---

# Zajęcia 3 (22.10.2026): Przedziały ufności i weryfikacja hipotez

## Przedziały ufności

```{r zaj3_przedzialy}
# Zadanie 3.1: Przedział ufności dla średniej (czas rozmów)
n <- 20
sr <- 14.5
sd_val <- 5.6
alpha <- 0.05

# Poziom ufności 95% (alpha = 0.05)
L <- sr - qnorm(1 - alpha/2) * sd_val / sqrt(n)
P <- sr + qnorm(1 - alpha/2) * sd_val / sqrt(n)
c(L, P)

# Poziom ufności 90% (alpha = 0.10) — mniejszy poziom ufności zawęża przedział
alpha_90 <- 0.10
L_90 <- sr - qnorm(1 - alpha_90/2) * sd_val / sqrt(n)
P_90 <- sr + qnorm(1 - alpha_90/2) * sd_val / sqrt(n)
c(L_90, P_90)

# Zadanie 3.4: 95% przedział ufności dla frakcji (udział IBM w rynku)
n <- 590
r <- 500
alpha <- 0.05
phat <- r / n

L_ibm <- phat - qnorm(1 - alpha/2) * sqrt(phat * (1 - phat)) / sqrt(n)
P_ibm <- phat + qnorm(1 - alpha/2) * sqrt(phat * (1 - phat)) / sqrt(n)
c(L_ibm, P_ibm)
```

## Testy parametryczne (średnia i wariancja)

```{r zaj3_testy}
# Zadanie 4.2: Test t-Studenta dla średniej (plony owsa)
x <- c(23.3, 22.1, 21.8, 19.9, 23.7, 22.3, 22.6, 21.5, 21.9, 22.8, 23.0, 22.2)
n <- length(x)
alpha <- 0.05
miu <- 22.6

# H0: miu = 22.6 vs H1: miu > 22.6
TT <- (mean(x) - miu) / sd(x) * sqrt(n)
TT
wart_kryt <- qt(1 - alpha, df = n - 1)
wart_kryt

# Zadanie 5.1: Test F-Snedecora dla równości wariancji (skok w dal)
s1 <- c(7.60, 7.81, 8.01, 7.95, 7.15, 8.06, 7.90, 7.91, 7.56, 7.62, 7.85, 8.02)
s2 <- c(7.50, 7.90, 8.00, 7.17, 7.28, 7.35, 7.73, 7.20, 7.98)

var1 <- var(s1)
var2 <- var(s2)
FF <- var1 / var2
FF

wart_kryt_F <- qf(1 - alpha, df1 = length(s1) - 1, df2 = length(s2) - 1)
wart_kryt_F
p_v <- pf(FF, df1 = length(s1) - 1, df2 = length(s2) - 1)
p_v

# Przygotowanie zmiennych pod test Bartletta
k <- 2
n1 <- length(s1)
n2 <- length(s2)
```

---

# Zajęcia 4 (29.10.2026): Wykresy, wczytywanie danych i wykresy kwantylowe (Q-Q)

```{r zaj4_wykresy_funkcji}
# Zadanie 1: Nakładanie wykresów krzywych
curve(sin((10 * pi / 3) * x), from = 0, to = 1, n = 25, col = 'cyan', 
      ylab = 'value', xlab = "π", xlim = c(-5, 5), ylim = c(-5, 5), 
      lwd = 15, main = 'wykresik :)')

curve(sin((10 * pi / 3) * x), from = 0, to = 1, n = 25, col = 'deeppink3', 
      lwd = 5, add = TRUE)
```

```{r zaj4_dane_zewnetrzne, eval=FALSE}
# Zadanie 2 i 3: Analiza wyników Anglia - Szkocja (wymaga pliku EngScoResults.csv)
data <- read.csv('EngScoResults.csv', sep = ";", header = TRUE)
data$Rok <- as.numeric(data$Rok)
head(data)

sum(data$Goals.England)
mecze_szkocja <- which(data$Host == 'Scotland')
filtr_wygrane_ang <- which(data$Goals.England > data$Goals.Scotland)
plot(data$Goals.England, main = "Gole Anglii", ylab = "Liczba goli")

# Wykresy kwantylowe z pliku PNA_Z03.csv
data2 <- read.csv("PNA_Z03.csv")
x <- data2$x
qqnorm(x, main = "Normal Q-Q Plot")
abline(0, 1)

probs <- seq(0.01, 0.99, by = 0.01)
kw_teoretyczne <- qnorm(probs)
kw_empiryczne <- quantile(x, probs = probs)
plot(kw_teoretyczne, kw_empiryczne)
```

```{r zaj4_qq_tstudent}
# Zadanie 4: Wykres kwantylowy rozkładu t-Studenta (df = 3) względem N(0,1)
tSt <- rt(n = 1000, df = 3)
probs <- seq(0.01, 0.99, by = 0.01)

q_n <- qnorm(probs)
q_ts <- quantile(tSt, probs = probs)

plot(q_n, q_ts, main = "Q-Q Plot: N(0,1) vs t-Student(df=3)", 
     xlab = "Kwantyle teoretyczne N(0,1)", ylab = "Kwantyle empiryczne t(3)")
kw_df <- data.frame(norm = q_n, tstudent = q_ts)
head(kw_df)
```

---

# Zajęcia 5 (05.11.2026): Dystrybuanty empiryczne, estymatory jądrowe i test Jarque-Bera

```{r zaj5_estymacja_gestosci}
# Porównanie dystrybuanty empirycznej (ecdf) z teoretyczną
tst <- rt(10^5, df = 3)
x_grid <- seq(-4, 5, by = 0.01)

dystrybuanta_empiryczna <- ecdf(tst)
plot(x_grid, dystrybuanta_empiryczna(x_grid), col = 'red', lwd = 4, type = 'l',
     main = "Dystrybuanta empiryczna vs teoretyczna t(3)", ylab = "F(x)")
lines(x_grid, pt(x_grid, df = 3), lwd = 2)

# Jądrowy estymator gęstości vs gęstość teoretyczna dt()
gestosc_emp <- density(tst, bw = 'SJ-dpi', adjust = 1, 
                       kernel = 'gaussian', from = -5, to = 5)
plot(gestosc_emp$x, gestosc_emp$y, col = 'red', lwd = 4, type = 'l',
     main = "Gęstość empiryczna vs teoretyczna t(3)", ylab = "f(x)") 
lines(gestosc_emp$x, dt(gestosc_emp$x, df = 3), col = 'blue', lwd = 2)
```

```{r zaj5_funkcje_jb}
# Zadanie 7: Funkcja obliczająca udział zer w macierzy
ProcentZer <- function(x) {
  suma <- 0
  for (a in x) {
    if (a == 0) suma <- suma + 1
  }
  return(suma / length(x))
}

macierz_bin <- matrix(rbinom(100, size = 1, prob = 1/2), ncol = 10)
ProcentZer(macierz_bin)

# Zadanie 10: Własna implementacja testu normalności Jarque-Bera
JarqueBera <- function(a, alpha = 0.05) {
  n <- length(a)
  a_mean <- mean(a)
  
  # Skośność (S) i kurtoza (C)
  S <- (mean((a - a_mean)^3)) / (mean((a - a_mean)^2)^(3/2))
  C <- (mean((a - a_mean)^4)) / (mean((a - a_mean)^2)^2)
  
  JB <- (n / 6) * (S^2 + (1/4) * (C - 3)^2)
  pv <- 1 - pchisq(JB, df = 2)
  odrzucenie_H0 <- ifelse(pv <= alpha, 1, 0)
  
  return(list(statystyka = JB, p_value = pv, odrzucenie_H0 = odrzucenie_H0))
}

set.seed(123)
JarqueBera(rnorm(1000))

# Zadanie 11: Symulacja Monte Carlo mocy testu JB dla rozkładu t(12)
set.seed(123)
wyniki_jb <- replicate(10000, {
  proba <- rt(100, df = 12)
  JarqueBera(proba)$odrzucenie_H0
})
mean(wyniki_jb) # odsetek prawidłowych odrzuceń H0 (moc testu)
```

---

# Zajęcia 6 (12.11.2026): Test niezależności Chi-kwadrat i regresja liniowa (OLS)

```{r zaj6_chi2}
# Test niezależności Chi-kwadrat dla tablicy kontyngencji
k <- c(20, 60, 40)
m <- c(45, 15, 20)

tablica <- matrix(c(k, m), nrow = 3, ncol = 2,
                  dimnames = list(c('wole A', 'wole B', 'nie widze różnicy'),
                                  c('kobiety', 'mezczyzni')))
tablica

chi <- chisq.test(tablica, correct = FALSE)
chi$residuals
chi$p.value
chi
```

```{r zaj6_ols}
# Macierzowy zapis KMNK (OLS) na prostym przykładzie
jedynki <- c(1, 1, 1)
lpg <- c(0, 1, 0)
x_mat <- cbind(jedynki, lpg)
y_vec <- cbind(1, 2, 3)
x_mat
y_vec
```

```{r zaj6_dane_zewnetrzne, eval=FALSE}
# Zadanie 1: Wczytanie wektorów i test normalności Shapiro-Wilka
vec1 <- read_csv("data/vec1.csv")
vec2 <- read_csv("data/vec2.csv")
vec3 <- read_csv("data/vec3.csv")
vec4 <- read_csv("data/vec4.csv")
shapiro.test(vec1$x)

# Zadanie 6 i 7: Estymacja macierzowa OLS vs funkcja lm() na zbiorze vacation
# dane <- read.csv('vacation.csv')
dane <- vacation

x <- cbind(1, dane$income, dane$age, dane$kids)
y <- dane$miles
beta_hat <- solve(t(x) %*% x) %*% t(x) %*% y

model <- lm(miles ~ income + age + kids, data = dane)
model$coefficients
summary(model)

resid <- x %*% beta_hat - y
var_res <- var(resid) * (nrow(dane) - 1) / (nrow(dane) - 4)
sqrt(var_res)

# Model z ograniczeniem liniowym (Zadanie 7)
dane$miles_ogr <- dane$miles - 10 * dane$age
model_ogr <- lm(miles_ogr ~ income + age + kids, data = dane)
summary(model_ogr)
```

---

# Zajęcia 7 (19.11.2026): Metoda Największej Wiarygodności (MNW)

```{r zaj7_mnw_moneta}
# Zadanie 1: Asymetryczna moneta (5 orłów, 3 reszki w 8 rzutach)
p_grid <- seq(0, 1, by = 0.01)
pmf <- p_grid^5 * (1 - p_grid)^3 # funkcja wiarygodności L(p)

plot(p_grid, pmf, type = 'l', main = "Funkcja wiarygodności L(p)",
     xlab = "p", ylab = "L(p)")

# Log-wiarygodność, gradient i hesjan do optymalizacji numerycznej Newtona-Raphsona
logpmf <- function(p) {
  return(5 * log(p) + 3 * log(1 - p))
}

grad_logpmf <- function(p) {
  return(5 / p - 3 / (1 - p))
}

hess_logpmf <- function(p) {
  return(-5 / (p^2) - 3 / (1 - p)^2)
}

wynik_mnw <- maxNR(logpmf, grad = grad_logpmf, hess = hess_logpmf, start = 0.1)
wynik_mnw$estimate # estymator MNW (teoretycznie 5/8 = 0.625)
```

```{r zaj7_mnw_poisson_geom}
# Zadanie 2: Log-wiarygodność dla rozkładu Poissona
x_pois <- c(3, 4, 3, 7)

log_L_pois <- function(lambda) {
  return(sum(log(((lambda^x_pois) * exp(-lambda)) / factorial(x_pois))))
}
log_L_pois(mean(x_pois))

# Zadanie 7: Log-wiarygodność dla rozkładu geometrycznego (pętla for)
x_geom <- c(3, 4, 3, 2, 7)

logK <- function(p) {
  suma <- 0
  for (k in x_geom) {
    suma <- suma + log((1 - p)^(k - 1) * p)
  }
  return(suma)
}
logK(0.9)
```

```{r zaj7_purse, eval=FALSE}
# Zadanie 9: Log-wiarygodność na danych z pliku Purse_Snatch.csv
purse <- read_csv("Purse_Snatch.csv", col_names = FALSE)
torbki <- purse$X1

log_L_purse <- function(lambda) {
  return(sum(log(((lambda^torbki) * exp(-lambda)) / factorial(torbki))))
}
log_L_purse(mean(torbki))
```