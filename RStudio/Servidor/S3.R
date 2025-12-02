if(!require(ggplot2)) install.packages("ggplot2")
library(ggplot2)

lambda <- 6
mu <- 9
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
  geom_col(fill="purple") +
  labs(title="Distribución Pn – M/M/1 (6, 9)")

print(p)
