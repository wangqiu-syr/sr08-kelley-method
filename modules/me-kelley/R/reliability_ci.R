# reliability_ci.R -- confidence intervals for coefficient alpha (base R only).
# Used to set plausible ranges of reliability for the sensitivity analysis of the Kelley and
# noise-equalized Kelley scores to misjudged reliability.
#
# Notation (van Zyl, Neudecker & Nel, 2000): p items, N persons, n = N - 1, alpha_hat = sample alpha.
#   vanzyl      normal theory under compound symmetry (their eqs. 13 and 22):
#               Var(alpha_hat) ~ 2 (1 - alpha)^2 p / ((p - 1) n); CI = alpha_hat -/+ z se.
#   vanzyl_log  their eq. 14: 0.5 log(1 - alpha_hat) ~ N(0.5 log(1 - alpha), p / (2 n (p - 1)));
#               back-transformed, so the upper bound stays below 1.
#   feldt       exact under compound symmetry (Feldt, 1965; Kristof, 1963):
#               (1 - alpha) / (1 - alpha_hat) ~ F(n, n (p - 1)); bounds 1 - (1 - alpha_hat) F_q.
#   alpha_ci_cov: general covariance matrix of the items (van Zyl et al., eqs. 20 and 21):
#               n Var(alpha_hat) -> p^2 / (p - 1)^2 omega,
#               omega = 2 / (j'Sj)^3 [ (j'Sj)(tr S^2 + (tr S)^2) - 2 tr S (j'S^2 j) ].
#
# References: Feldt, L. S. (1965). Psychometrika, 30, 357-370. van Zyl, J. M., Neudecker, H., & Nel, D. G.
# (2000). Psychometrika, 65, 271-280.

alpha_ci <- function(alpha_hat, p, N, level = 0.90, method = c("vanzyl_log", "vanzyl", "feldt")) {   # default: vanzyl_log
  method <- match.arg(method)
  stopifnot(all(p >= 2), all(N >= 3), level > 0, level < 1, all(alpha_hat < 1))
  n <- N - 1; g <- 1 - level; z <- qnorm(1 - g / 2)
  out <- switch(method,
    vanzyl = {
      se <- (1 - alpha_hat) * sqrt(2 * p / ((p - 1) * n))
      cbind(lower = alpha_hat - z * se, upper = alpha_hat + z * se)
    },
    vanzyl_log = {
      m <- 0.5 * log(1 - alpha_hat); sd <- sqrt(p / (2 * n * (p - 1)))
      cbind(lower = 1 - exp(2 * (m + z * sd)), upper = 1 - exp(2 * (m - z * sd)))
    },
    feldt = cbind(lower = 1 - (1 - alpha_hat) * qf(1 - g / 2, n, n * (p - 1)),
                  upper = 1 - (1 - alpha_hat) * qf(g / 2, n, n * (p - 1))))
  data.frame(alpha_hat = alpha_hat, p = p, N = N, level = level, method = method, out, row.names = NULL)
}

# General case, no compound symmetry: S = item covariance matrix (p x p), N persons.
alpha_ci_cov <- function(S, N, level = 0.90) {
  S <- as.matrix(S); p <- nrow(S); stopifnot(p >= 2, ncol(S) == p, isSymmetric(S), N >= 3)
  j <- rep(1, p); jSj <- drop(t(j) %*% S %*% j); trS <- sum(diag(S)); S2 <- S %*% S
  alpha_hat <- p / (p - 1) * (1 - trS / jSj)
  omega <- 2 / jSj^3 * (jSj * (sum(diag(S2)) + trS^2) - 2 * trS * drop(t(j) %*% S2 %*% j))
  se <- sqrt(p^2 / (p - 1)^2 * omega / (N - 1)); z <- qnorm(1 - (1 - level) / 2)
  data.frame(alpha_hat = alpha_hat, p = p, N = N, level = level, method = "vanzyl_cov",
             lower = alpha_hat - z * se, upper = alpha_hat + z * se, se = se)
}
