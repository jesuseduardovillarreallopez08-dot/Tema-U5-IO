# ==== Paquetes ====
if(!require(ggplot2)) install.packages("ggplot2")
library(ggplot2)

# ==== Parámetros ====
lambda <- 10
mu <- 15
rho <- lambda/mu

# ==== Métricas M/M/1 ====
L  <- rho/(1-rho)
Lq <- rho^2/(1-rho)
W  <- L/lambda
Wq <- Lq/lambda

cat("RESULTADOS:\nL =", L, "\nLq =", Lq, "\nW =", W, "\nWq =", Wq, "\n")

# ==== Distribución Pn ====
n <- 0:20
Pn <- (1 - rho) * rho^n
df <- data.frame(n, Pn)

# ==== Gráfica ====
p <- ggplot(df, aes(n, Pn)) +
  geom_col(fill="steelblue") +
  labs(title="Distribución Pn – M/M/1 (10,15)",
       x="n", y="P(n)")

print(p)
