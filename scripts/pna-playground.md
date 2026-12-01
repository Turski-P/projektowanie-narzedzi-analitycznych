#PNA zadania

---
title: "pna_zad"
output: html_document
date: "2026-11-03"
---
```{r}
library(tidyr)
```
zadania:
https://coin.wne.uw.edu.pl/jgajda/SemZima2026/PNA/html_c/tydzien_01/zadania.html
wyk:
https://coin.wne.uw.edu.pl/jgajda/SemZima2026/PNA/html_w/tydzien_01/wyklad.html


Zadanie 2

Wprowadź wektory i macierze:
```{r}

a <- c() 
for (i in 1:6) {
  a <- append(a, c(log(10)))
}
```
```{r}
x <- log(10)
b <- rep(x,6)
b
```
zadanie 3
```{r}
s <- c(1,2,3,4,5)
s <- s + 100
s
```
zadanie 4
Policz sume 
\sum\limits_{i=1}^300 i^2
```{r}
a <- 0
for (i in 1:300) {
  a = a + i^2
  
}
a
```
Zadanie 5
dla wektora d 
d = c(7,10,9,-5,6,-14,8,-19,-9,-17,12)
```{r}
d <- c(7,10,9,-5,6,-14,8,-19,-9,-17,12)

which(d == 0)
which(d>0)
which(d<0)
d2 <- which(d>0)
d2
d4 <- replace(d, which(d<0), 999)
d4
```
zadanie 6
dla wetkroa g = (1,1,-1,1,1,0,2)
a) sumę elementów,

b) iloczyn elementów,

c) znajdź indeks elementu równego 2,

d) znajdź indeks elementu równego -1,

e) znajdź indeksy elementów niedodatnich,

f) znajdź liczbę elementów niedodatnich,

g) sprawdź czy wszystkie elementy są dodatnie,

h) sprawdź czy wszystkie elementy są mniejsze niż 100,

i) sprawdź czy wektor zawiera braki danych.
```{r}
g = c(1,1,-1,1,1,0,2)
sum(g)
prod(g)
which(g == 2)
which(g==-1)
which(g<=0)
length(which(g<=0))
length(which(g<=0)) == 0 
length(which(g<100)) == length(g)
```
zadanie 7
```{r}
n=9
m1 <- diag(9)
m1
```
```{r}
n <- 4
I <- matrix(nrow = 0, ncol = n)  # Start with an empty matrix of n columns

for (i in 1:n) {
  row_vec <- rep(0, n)
  row_vec[i] <- 1
  I <- rbind(I, row_vec)         # Bind each new row
}
I
```


 
 
 
 zadanie 8
```{r}
m1 <- matrix(seq(1,10), nrow=10, ncol=1)
for (i in 2:10){
  m1 <- cbind(m1, c(i*1,i*2,i*3,i*4,i*5,i*6,i*7,i*8,i*9,i*10))
}
m1
```
 ##Temat 2 Statystya Opisowa
 
 Zadanie 1.1

Sprawdzić, którą wariancję wylicza się w R poleceniem var.
```{r}
x= c(5,2,4,5,3,6,6,4,5,2,4)
a_x = mean(x)
war1_sum = 0
war1 = for (i in x){
  wi = (i - a_x)^2
  war1_sum = war1_sum + wi
  
}

var(x)
#wariancja obciazona
(1/length(x))*war1_sum
#wariancja nieobciazona
(1/(length(x)-1))*war1_sum
#wari
```
 
 
```{r}
x <- c(7,3,1,6,1,2,4,6,2,8,4,2,8,4)
x_m <- mean(x)
x_m
S2 <- (1/(length(x)-1))*(sum((x-x_m)^2))
S2
s <- sqrt(S2)
s
var(x) #nieobciazaone

```
zadanie 1.2
```{r}
k <- c(2.0, 2.3, 2.7, 2.8, 2.9, 2.7, 2.6, 2.6, 2.5, 2.6, 2.7, 2.8, 2.8, 2.7, 2.7, 2.6, 2.6, 2.6, 2.6, 2.6, 2.7, 2.6, 2.6, 2.5, 2.4, 2.4, 2.3)

sk <- var(k)
avg_k <- mean(k)
avg_k
sdk <- sd(k)
sdk
wzk <- sdk/avg_k
wzk

```


#2.1 Przedzialy ufnosci
σ^2 - wariancja populacji
S^2 - wariancja proby
μ - srendia populacji
X^ - srednia rpoby

MODEL 1
X1,...Xn, dla rozkładu N(μ,σ^2 )
nieznane μ (srednia populacji), znane σ (odcyhelei standardwoe)
przdzial ufnosci na poziome 1 - alpha

u_(1-alpha/2) - kwantyl rzedzu 1 - alpha
[X^ - u_(1-alpha/2) * (σ/sqrt(n)); X^ + u_(1-alpha/2) * (σ/sqrt(n))]

u_(1-alpha/2) - kwantyl 1-alpha/2 rozkladu normalnego N(0,1)
```
qnorm(1-alpha/2)
```

MODEL 2

X1,...Xn, dla rozkładu N(μ,σ^2 )
μ nieznane, σ>0 nieznane
przedzial ufnosci 1-alpha dla μ
[X^ - t_(1-alpha/2)* (S/sqrt(n)); X^ + t_(1-alpha/2) * (S/sqrt(n))]

t_(1-alpha/2) - rozklad t-studenta, kwantyl w miejscu 1-alpha/2
```
qt(1-alpha/2, df=n-1)
```


MODEL 3
X1,...Xn, dla rozkładu N(μ,σ^2 )
σ>0 nieznane. Przedzial ufnosci 1-alpha dla wariancji (S^2)

[((S^2(n-1)) / chi-2(1-alpha/2,n-1) );((S^2(n-1)) / chi-2(alpha/2,n-1) )]

chi-2(1-alpha/2,n-1) - kwantyl rzedu 1-alpha/2 rozkladu chi-2 o n-1 stopnach swobody

```
qchisq(1-alpha/2, df=n-1)
```

MODEL 4
X1,...Xn, dla owolnego rozkladu o skonczonej wartosci oczekiwanej i wariancji,
n duze (n>50), σ nieznane. przedzial ufnosci 1-alpha dla μ

[X^ - u_1(1-alpha/2) * S/√n; X^ + u_1(1-alpha/2) * S/√n]

MODEL 5
N niezaleznych doswiadczen binarnych typu sukces-porażka, n duze
X~ rozklad dwupunktowy, P(X=1) = p,pc(0,1) prawdopodibenstwo sukcesu
przyblizony przedzial ufnosci 1 - alpha dla p
p^ - p z proby

[p^ - u_1(1-alpha/2) * (sqrt(p^(1-p^)) / √n); p^ + u_1(1-alpha/2) * (sqrt(p^(1-p^)) /√n) ]


MOODEL 6
Dwie niezalezne probki 
X1, ...,Xk ~N(μx,σ^2 x), Y1, ...,Yk ~N(μY,σ^2 Y)
P(f1(S^2_Y / S^2_X) =< (σ^2_X / σ^2_Y) =< f2(S^2_Y / S^2_X)) = 1-alpha
f1,f2 - kwantyle rzedu alhpa/2 i 1-alpha/2 z rozkaldu F-Snedecora
z (k-1) i (m-1) stopdni swobody
przedzial ufnosci na poziomie 1-alpha dla waraicji
[f1 (S^2_Y / S^2_X); f2 (S^2_Y / S^2_X)


CO CHCESZ OSZACOWAĆ Z ZADANIA?
│
├── 1. PROPORCJĘ / PROCENT / FRAKCJĘ (np. "odsetek osób, które...")
│      └──> Użyj MODELU V (qnorm, duża próba, dane typu tak/nie)
│
├── 2. WARIANCJĘ (lub odchylenie standardowe) JEDNEJ POPULACJI
│      └──> Użyj MODELU III (qchisq, założenie rozkładu normalnego)[cite: 3]
│
├── 3. PORÓWNANIE (ILORAZ) WARIANCJI DWÓCH POPULACJI
│      └──> Użyj MODELU VI (qf, dwie niezależne próby z rozkładów normalnych)
│
└── 4. ŚREDNIĄ (wartość oczekiwaną μ)
       │
       ├── Czy w treści podano ZNANE odchylenie/wariancję POPULACJI (σ)?
       │    ├── TAK ──> Użyj MODELU I (qnorm)[cite: 1]
       │    └── NIE (znamy tylko S z próby) ──┐
       │                                      │
       │    Czy próba jest DUŻA (n > 50)? ────┤
       │    ├── TAK ──> Użyj MODELU IV (qnorm, działa dla dowolnego rozkładu!)[cite: 4, 5]
       │    └── NIE ──> Użyj MODELU II (qt, wymaga rozkładu normalnego w populacji)[cite: 2]
       
       
Zadanie 3.1 (zadanie 6.1 z [2])

Firma telekomunikacyjna chce oszacować średnią długość rozmów zamiejscowych w soboty i niedziele na podstawie 20-elementowej próby losowej, dla której średnia wynosi 14,5 i odchylenie standardowe 5,6. Zakładając, że czas rozmowy ma rozkład normalny, wyznaczyć realizację przedziału ufności dla wartości oczekiwanej czasu rozmowy na poziomie ufności 95%. Jak zmieni się długość przedziału ufności, gdy poziom ufności wzrośnie?

```{r}
n=20

ex = 14.5
es = 5.6
#przedzial ufnosci 95%
a = 0.05
a2 = 0.025
#chemy oszacowac srednia populacji

x1 = ex - qt(1-a/2, df=n-1)*(es/sqrt(n))
x2 = ex + qt(1-a/2, df=n-1)*(es/sqrt(n))
x12 = ex - qt(1-a2/2, df=n-1)*(es/sqrt(n))
x22 = ex + qt(1-a2/2, df=n-1)*(es/sqrt(n))

x1
x2
x1
x2
```
Zadanie 3.2 (zadanie 6.3 z [2])

Właściciel kantoru wymiany walut na lotnisku chce wyestymować średnią wielkość gotówki potrzebną do wymiany nocą franków na dolary. Z doświadczenia właściciel wie, że wielkość popytu na dolary ma rozkład normalny. Obserwując popyt przez 10 dni właściciel otrzymał wyniki: X^=24.4, S=3.5. Podać realizację przedziału ufności dla wartości oczekiwanej popytu na poziomie ufności 0,9.
```{r}
n=10
ex = 24.4
es = 3.5
a = 1-0.975
blad = qt(1-a/2,df=n-1)*(es/sqrt(n))

x1 = ex - blad
x2 = ex + blad
x1
x2
```
Zadanie 3.3 (zadanie 6.6 z [2])

Procent gospodarstw rolnych, których właściciele przekroczyli 60 lat, oznaczmy przez 100 theta% . W celu oszacowania parametru theta pobrano spośród gospodarstw 400-elementową próbkę losową i okazało się, że 144 właścicieli przekroczyło 60 lat. Zbudować przedział ufności dla parametru theta na poziomie ufności 0,95.

```{r}
ep = 144/400
n=400
a = 1-0.95

blad = qnorm(1-a/2)*((sqrt((ep)*(1-ep)))/sqrt(n))

p1 = ep - blad
p2 = ep + blad
p1
p2

```

Zadanie 3.4 (zadanie 6.7 z [2])

Analityk chce oszacować procent rynku mikrokomputerów opanowany przez IBM. Próba losowa złożona z 590 spółek używających mikrokomputery dała rezultat, że 500 spółek miało komputery IBM. Podać 95% przedział ufności dla procentu rynku opanowanego przez IBM.
```{r}
n=590
ep = 500/590

a = 1 - 0.95
blad = qnorm(1-a/2)*((sqrt((ep)*(1-ep)))/sqrt(n))
p1 = ep - blad
p2 = ep + blad
p1
p2

```


# 2.2 Testowanie hipotez statystycznych — porównanie z normą

μ0 - wartość postulowana średniej (norma z hipotezy H0)
σ0^2 - wartość postulowana wariancji (norma z hipotezy H0)
p0 - wartość postulowana frakcji/proporcji (norma z hipotezy H0)
α - poziom istotności (ryzyko błędu I rodzaju)

MODEL 1
X1, ..., Xn — próba z rozkładu N(μ, σ^2)
σ znane, hipoteza H0: μ = μ0

Statystyka testowa:
U = ((X^ - μ0) / σ) * sqrt(n)  ~ N(0, 1) przy prawdziwej H0

Obszary krytyczne K (gdy U wpadnie do K -> odrzucamy H0):
- H1: μ != μ0  =>  K1 = (-inf, -u_(1-alpha/2)) U (u_(1-alpha/2), +inf)
- H2: μ > μ0   =>  K2 = (u_(1-alpha), +inf)
- H3: μ < μ0   =>  K3 = (-inf, -u_(1-alpha))

```r
# Kwantyle w R:
qnorm(1 - alpha/2) # dla H1 (dwustronna)
qnorm(1 - alpha)   # dla H2 i H3 (jednostronne)
```

MODEL 2
X1, ..., Xn — próba z rozkładu N(μ, σ^2)
σ nieznane (używamy S z próby), hipoteza H0: μ = μ0
Statystyka testowa:
T = ((X^ - μ0) / S) * sqrt(n)  ~ t-Studenta(n - 1) przy prawdziwej H0
Obszary krytyczne K (analogicznie do Modelu 1, ale t zamiast u):
H1: μ != μ0  =>  K1 = (-inf, -t_(1-alpha/2, n-1)) U (t_(1-alpha/2, n-1), +inf)
H2: μ > μ0   =>  K2 = (t_(1-alpha, n-1), +inf)
H3: μ < μ0   =>  K3 = (-inf, -t_(1-alpha, n-1))

```
# Kwantyle w R:
qt(1 - alpha/2, df = n - 1) # dla H1 (dwustronna)
qt(1 - alpha, df = n - 1)   # dla H2 i H3 (jednostronne)
```

MODEL 3
X1, ..., Xn — próba z rozkładu N(μ, σ^2)
Testowanie wariancji, hipoteza H0: σ^2 = σ0^2
Statystyka testowa:
chi2 = ((n - 1) * S^2) / σ0^2  ~ chi-kwadrat(n - 1) przy prawdziwej H0
Obszary krytyczne K (asymetria — brak wartości ujemnych!):
H1: σ^2 != σ0^2  =>  K1 = (0, chi2_(alpha/2, n-1)) U (chi2_(1-alpha/2, n-1), +inf)
H2: σ^2 > σ0^2   =>  K2 = (chi2_(1-alpha, n-1), +inf)
H3: σ^2 < σ0^2   =>  K3 = (0, chi2_(alpha, n-1))

```
# Kwantyle w R:
qchisq(alpha/2, df = n - 1)     # lewy ogon dla H1
qchisq(1 - alpha/2, df = n - 1) # prawy ogon dla H1
qchisq(1 - alpha, df = n - 1)   # dla H2 (>)
qchisq(alpha, df = n - 1)       # dla H3 (<)
```

MODEL 4
Dowolny rozkład o nieznanej μ i skończonej, nieznanej wariancji
n duże (n >= 100), hipoteza H0: μ = μ0
Statystyka testowa:
U = ((X^ - μ0) / S) * sqrt(n)  ~ asymptotycznie N(0, 1)
Obszary krytyczne K: identyczne jak w Modelu 1 (używamy qnorm).

MODEL 5
n niezależnych doświadczeń sukces-porażka (rozkład dwupunktowy), n duże
X - liczba sukcesów, p^ = X / n (frakcja z próby)
Hipoteza H0: p = p0
Statystyka testowa:
U* = ((p^ - p0) / sqrt(p0 * (1 - p0))) * sqrt(n)  ~ asymptotycznie N(0, 1)
Obszary krytyczne K: identyczne jak w Modelu 1 (używamy qnorm).

### Schemat decyzyjny: Który model wybrać?

```text
JAKI PARAMETR PORÓWNUJESZ Z NORMĄ W H0?
│
├── 1. PROPORCJĘ / PROCENT / FRAKCJĘ (H0: p = p0)
│      └──> MODEL 5 (statystyka U*, rozkład N(0,1) -> qnorm)
│
├── 2. WARIANCJĘ LUB ODCHYLENIE STANDARDOWE (H0: σ^2 = σ0^2)
│      └──> MODEL 3 (statystyka chi2, rozkład chi-kwadrat -> qchisq)
│
└── 3. ŚREDNIĄ (H0: μ = μ0)
       │
       ├── Czy w zadaniu podano ZNANE odchylenie POPULACJI (σ)?
       │    ├── TAK ──> MODEL 1 (statystyka U, rozkład N(0,1) -> qnorm)
       │    └── NIE (znamy tylko S z próby) ──┐
       │                                      │
       │    Czy próba jest DUŻA (n >= 100)? ──┤
       │    ├── TAK ──> MODEL 4 (statystyka U, dowolny rozkład -> qnorm)[cite: 6]
       │    └── NIE ──> MODEL 2 (statystyka T, rozkład t-Studenta -> qt)[cite: 6]


H1: u=/=u0, dwa ogony; alpha na pol 1 - alpha/2
H1 u>u0, jeden prawy ogon, kwantym(1-alpha) do nieskoczonsci
H1 u<u0, jeden lewy ogon, -nieskoczonsci do kwantym(1-alpha)
```

Zadanie 4.1 (zadanie 9.1 z [2])

Dzienne zużycie wody w pewnej fabryce podlega wahaniom losowym o rozkładzie normalnym z odchyleniem standardowym równym 50. Na podstawie 25 dni roku stwierdzono, że średnie dzienne zużycie wody wynosi 1025. Zweryfikować hipotezę, że wartość oczekiwana \mu dziennego zużycia wody wynosi 1000, przy alternatywie, że \mu >1000, na poziomie istotności 0,02. Podać postać obszaru krytycznego dla odpowiedniego testu.

```{r}
ps = 50
n=25
u0 = 1000
ex = 1025
a = 0.02

U = ((ex-u0)/ps)*sqrt(n)
k= c(qnorm(1-a), Inf)
U
k
#U w k, odrzucamy H0
pval = 1 - pnorm(U)
pval
```

Zadanie 4.2 (zadanie 3.46 z [2])

Wylosowano niezależnie 12 indywidualnych gospodarstw rolnych w pewnej wsi i otrzymano dla nich następujące wielkości uzyskanych plonów owsa (w q/ha): 23.3, 22.1, 21.8, 19.9, 23.7, 22.3, 22.6, 21.5, 21.9, 22.8, 23.0, 22.2. Na poziomie istotności a = 0.05 zweryfikować hipotezę, że wartość przeciętna plonu owsa w całej wsi wynosi 22.6 q/ha, jeśli alternatywną jest hipoteza, że wartość przeciętna plonu owsa jest wyższa niż w roku ubiegłym, w którym wynosiła 22.6 q/ha.


```{r}
#H1: u>u0
n=12
x = c(23.3, 22.1, 21.8, 19.9, 23.7, 22.3, 22.6, 21.5, 21.9, 22.8, 23.0, 22.2)
ex = mean(x)
sx = sd(x)
a = 0.05
u0 = 22.6


U = ((ex-22.6)/sx)*sqrt(n)
k= qt(1-a, df=n-1)
U
c(k, Inf)
#H1: u > u0
```
#2.3 Zadanie symulacyjne
```{r}
set.seed(123)
R = 10000 #liczba powotrzen Monte Carlo
blad_mc = function(p_hat){
  return(sqrt((p_hat*(1-p_hat))/10000))
}
```

MODEL 5
N niezaleznych doswiadczen binarnych typu sukces-porażka, n duze
X~ rozklad dwupunktowy, P(X=1) = p,pc(0,1) prawdopodibenstwo sukcesu
przyblizony przedzial ufnosci 1 - alpha dla p
p^ - p z proby

[p^ - u_1(1-alpha/2) * (sqrt(p^(1-p^)) / √n); p^ + u_1(1-alpha/2) * (sqrt(p^(1-p^)) /√n) ]

Zadanie 6.1 (rzeczywisty poziom ufności przedziału dla frakcji)

1. Przedział z Modelu V (przedział Walda) ma nominalny poziom ufności 1-a=0.95.
Dla n=30 i p {0.01, 0.02, ... 0.99} wyznacz symulacyjnie rzeczywiste prawdopodobieństwo pokrycia 
 P_p (p ~[p^ +- u_0.975 * (sqrt((p^ *(1-p^))/n) i przedstaw je na wykresie w funkcji p.
 
```{r}
set.seed(5)
a = 0.05
n=30
pp = seq(from=0.01, to=0.99, by=0.01)

rozklad_p = function(p){
  n=30
  ep= (rbinom(10000, n, p))/n
  
  blad_p= qnorm(1-a/2)*(sqrt(ep*(1-ep))/sqrt(n))
  p_lewo = ep - blad_p
  p_prawo = ep + blad_p
  
  x = ifelse((p >p_lewo) & (p<p_prawo), 1,0)
  
  return(mean(x))
}rozk
rozklad_p(pp[50])

p_dist = c()
for (i in pp){
  d <- rozklad_p(i)
  p_dist <- c(p_dist, d)
}
plot(pp, p_dist)

```
6.1.2 Oblicz to samo prawdopodobieństwo dokładnie, sumując prawdopodobieństwa rozkładu Bin(n,p) po tych wartościach X, dla których przedział zawiera p. Porównaj z wynikiem z punktu 1. Wyjaśnij, skąd się bierze nieregularny („piłokształtny”) przebieg wykresu.

Odwrotnie polcziyc prawdopodobienstwo.
Jakie jest prob wyniku 1/30, 2/30 itp
```{r}
pp = seq(from=0.01, to=0.99, by=0.01)
k = seq(0,30, by=1)
p_w_x = function(k){
  p_x = c()
  ek = k/30
  for (p in pp){
    blad_p = qnorm(1-0.05/2)*(sqrt((ek)*(1-ek))/sqrt(30))
      p_lewo = ek - blad_p
      p_prawo = ek + blad_p
      if((p >p_lewo) & (p<p_prawo)){
        p_x=c(p_x, p)}
  }
  return(p_x)
}

p_k = c()
for (i in k){
  p_k = c(p_k, sum(p_w_x(i)))

}
p_k

```

```{r}
pp = seq(from=0.01, to=0.99, by=0.01)
k = seq(0,30, by=1)
p_w_x = function(p){
  p_x = c()
  for (i in k){
    blad_p = qnorm(1-0.05/2)*(sqrt((i/30)*(1-(i/30)))/sqrt(30))
      p_lewo = i/30 - blad_p
      p_prawo = i/30 + blad_p
      if((p >p_lewo) & (p<p_prawo)){
        p_x=c(p_x, p)}
  }
  return(p_x)
}



```
p_k = c()
for (i in k){
  p_k = c(p_k, sum(p_w_x(i)))

}
p_k

```


```{r}
k = seq(0,30, by=1)
x =c()
for (p in pp){
  xp = c()
  for (i in k){
    xp= c(xp, dbinom(i,30,p))}
  x = c(x, sum(xp))}
x

```

