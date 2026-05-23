
set.seed(123)
n <- 100
true_signal <- cumsum(rnorm(n, mean = 0, sd = 1))
noise <- rnorm(n, mean = 0, sd = 2)
measurements <- true_signal + noise


x_est <- 0
P_est <- 1
Q <- 0.1
R <- 4

x_filtered <- numeric(n)

for (t in 1:n) {
  x_pred <- x_est
  P_pred <- P_est + Q
  K <- P_pred / (P_pred + R)
  x_est <- x_pred + K * (measurements[t] - x_pred)
  P_est <- (1 - K) * P_pred
  x_filtered[t] <- x_est
}


png("kalman_filter_result.png", width = 800, height = 600)
plot(measurements, type = "l", col = "gray", lwd = 1,
     main = "Kalman Filter: Noisy Measurements vs Filtered Estimate",
     xlab = "Time", ylab = "Value")
lines(true_signal, col = "green", lwd = 2)
lines(x_filtered, col = "red", lwd = 2)
legend("topright", legend = c("Measurements", "True signal", "Kalman filtered"),
       col = c("gray", "green", "red"), lty = 1, lwd = 2)
dev.off()

cat("Plot saved as kalman_filter_result.png in", getwd(), "\n")