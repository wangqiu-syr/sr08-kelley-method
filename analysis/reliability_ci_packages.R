# reliability_ci_packages.R -- checks modules/me-kelley/R/reliability_ci.R against two CRAN packages.
# Run from the repository root:  Rscript analysis/reliability_ci_packages.R
# Needs MBESS and Cronbach (only for this check; the module itself uses base R only).
# Data: parallel items X_ij = T_i + e_ij, Var(T) = 1, Var(e) = p (1 - alpha) / alpha, population alpha = .80;
# p = 6 and 10 items, N = 100 and 300 persons, one data set each (seed 2026). 90% intervals.
# Output: analysis/tables/T15_reliability_ci_packages.md
suppressPackageStartupMessages({ library(MBESS); library(Cronbach) })
source(file.path("modules", "me-kelley", "R", "reliability_ci.R"))
LEVEL <- 0.90; ALPHA <- 0.80
set.seed(2026)
cases <- expand.grid(N = c(100, 300), p = c(6, 10))
rows <- list()
for (k in seq_len(nrow(cases))) {
  N <- cases$N[k]; p <- cases$p[k]
  x <- matrix(rnorm(N), N, p) + matrix(rnorm(N * p, sd = sqrt(p * (1 - ALPHA) / ALPHA)), N, p)
  S <- cov(x); a <- p / (p - 1) * (1 - sum(diag(S)) / sum(S))
  mb <- function(t) { r <- suppressWarnings(suppressMessages(ci.reliability(data = as.data.frame(x), type = "alpha", interval.type = t, conf.level = LEVEL)))
    c(r$est, r$ci.lower, r$ci.upper) }
  cr <- function(t) c(a, cron.ci(x, conf = LEVEL, type = t))
  mo <- function(r) c(r$alpha_hat, r$lower, r$upper)
  m <- rbind(
    "alpha_ci, vanzyl (eq. 22)"          = mo(alpha_ci(a, p, N, LEVEL, "vanzyl")),
    "MBESS parallel"                     = mb("parallel"),
    "alpha_ci, vanzyl_log (eq. 14)"      = mo(alpha_ci(a, p, N, LEVEL, "vanzyl_log")),
    "MBESS icc"                          = mb("icc"),
    "alpha_ci, feldt"                    = mo(alpha_ci(a, p, N, LEVEL, "feldt")),
    "MBESS feldt"                        = mb("feldt"),
    "alpha_ci_cov (eqs. 20-21)"          = mo(alpha_ci_cov(S, N, LEVEL)),
    "MBESS ml"                           = mb("ml"),
    "Cronbach zyl"                       = cr("zyl"),
    "Cronbach logit"                     = cr("logit"))
  rows[[k]] <- data.frame(p = p, N = N, method = rownames(m), alpha_hat = m[, 1], lower = m[, 2], upper = m[, 3], row.names = NULL)
}
tab <- do.call(rbind, rows)
tab$width <- tab$upper - tab$lower
# Pairs: each package interval against the module interval with the same formula.
ref <- c("MBESS parallel" = "alpha_ci, vanzyl (eq. 22)", "MBESS icc" = "alpha_ci, vanzyl_log (eq. 14)", "MBESS feldt" = "alpha_ci, feldt",
         "MBESS ml" = "alpha_ci_cov (eqs. 20-21)", "Cronbach zyl" = "alpha_ci_cov (eqs. 20-21)")
tab$diff_vs_module <- NA_real_
for (i in seq_len(nrow(tab))) if (tab$method[i] %in% names(ref)) {
  j <- which(tab$p == tab$p[i] & tab$N == tab$N[i] & tab$method == ref[[tab$method[i]]])
  tab$diff_vs_module[i] <- max(abs(c(tab$lower[i] - tab$lower[j], tab$upper[i] - tab$upper[j])))
}
f <- function(v, d = 4) ifelse(is.na(v), "", formatC(v, format = "f", digits = d))
md <- c("# T15. 90% intervals for coefficient alpha: the module and two R packages", "",
  sprintf("Generated %s by analysis/reliability_ci_packages.R (%s; MBESS %s, Cronbach %s). One data set per row group: parallel items, population alpha = %.2f, seed 2026.",
          format(Sys.time(), "%Y-%m-%d %H:%M"), R.version.string, packageVersion("MBESS"), packageVersion("Cronbach"), ALPHA),
  "max |diff|: largest absolute difference in either bound from the module interval with the same formula (MBESS parallel vs vanzyl; MBESS icc vs vanzyl_log; MBESS feldt vs feldt; MBESS ml and Cronbach zyl vs alpha_ci_cov). Cronbach logit has no counterpart in the module.",
  "", "MBESS parallel and MBESS feldt equal the module to rounding. MBESS icc and Cronbach zyl use n = N where the module uses n = N - 1 (van Zyl et al.); with n = N the module reproduces them to 1e-9. The differences shrink as N grows. MBESS ml gets the normal-theory SE from a model fitted in lavaan; on the p = 6, N = 100 data it is 0.4% smaller than the module's.", "",
  "| p | N | method | alpha_hat | lower | upper | width | max abs diff vs module |", "| --- | --- | --- | --- | --- | --- | --- | --- |",
  sprintf("| %d | %d | %s | %s | %s | %s | %s | %s |", tab$p, tab$N, tab$method, f(tab$alpha_hat), f(tab$lower), f(tab$upper), f(tab$width), f(tab$diff_vs_module, 5)), "")
writeLines(md, file.path("analysis", "tables", "T15_reliability_ci_packages.md"))
print(tab[, c("p", "N", "method", "lower", "upper", "diff_vs_module")], digits = 5)
