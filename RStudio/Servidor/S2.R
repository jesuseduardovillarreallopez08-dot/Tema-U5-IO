if(!require(ggplot2)) install.packages("ggplot2")
library(ggplot2)

lambda <- 5
mu <- 8
rho <- lambda/mu

L  <- rho/(1-rho)
Lq <- rho^2/(1-rho)
W  <- L/lambda
Wq <- Lq/lambda

cat("RESULTADOS:\nL =", L, "\nLq =", Lq, "\nW =", W, "\nWq =", Wq, "\n")

n <- 0:20
Pn <- (1 - rho) * rho^n
df <- data.frame(n, Pn)

p <- ggplot(df, aes(n, Pn)) +
  geom_col(fill="darkgreen") +
  labs(title="Distribución Pn – M/M/1 (5, 8)")

print(p)
