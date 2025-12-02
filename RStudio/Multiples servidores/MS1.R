if(!require(ggplot2)) install.packages("ggplot2")
library(ggplot2)

lambda <- 20
mu <- 12
s <- 3

a <- lambda/mu
rho <- lambda/(s*mu)

# ==== Erlang C ====
sum_term <- sum((a^(0:(s-1))) / factorial(0:(s-1)))

Pwait <- ((a^s) / (factorial(s) * (1 - rho))) /
  (sum_term + (a^s)/(factorial(s)*(1-rho)))

Lq <- Pwait * (rho/(1-rho))
Wq <- Lq/lambda
W  <- Wq + 1/mu

cat("P(wait) =", Pwait, "\nLq =", Lq, "\nWq =", Wq, "\nW=", W, "\n")

df <- data.frame(Metrica="Wq", Valor=Wq)

p <- ggplot(df, aes(Metrica, Valor)) +
  geom_col(fill="orange") +
  labs(title="Tiempo de espera Wq – M/M/3")

print(p)
