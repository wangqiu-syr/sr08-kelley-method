# Tests for modules/me-kelley/R/reliability_ci.R. Run from the repository root:
#   Rscript pilots/P0_tests_reliability_ci.R
source(file.path("modules", "me-kelley", "R", "reliability_ci.R"))
ok <- function(name, cond) { cat(sprintf("%-70s %s\n", name, if (isTRUE(cond)) "PASS" else "FAIL")); invisible(isTRUE(cond)) }
res <- logical(0)
r2 <- function(d) round(c(d$lower, d$upper), 2)

# R1-R2. Reference values (alpha .70, p 10, N 100; alpha .60, p 6, N 100; 90% level), to 2 decimals.
res <- c(res, ok("R1 vanzyl  alpha .70 p 10 N 100: .63-.77", identical(r2(alpha_ci(.70, 10, 100, method = "vanzyl")), c(.63, .77))))
res <- c(res, ok("R1 feldt   alpha .70 p 10 N 100: .62-.77", identical(r2(alpha_ci(.70, 10, 100, method = "feldt")), c(.62, .77))))
res <- c(res, ok("R2 vanzyl  alpha .60 p 6 N 100: .50-.70", identical(r2(alpha_ci(.60, 6, 100, method = "vanzyl")), c(.50, .70))))
# (The upper bound is 0.6946, so .69 to 2 decimals; the spec's .70 was rounded up.)
res <- c(res, ok("R2 feldt   alpha .60 p 6 N 100: .49-.69", identical(r2(alpha_ci(.60, 6, 100, method = "feldt")), c(.49, .69))))

# R3. General-covariance form on a compound-symmetric S equals the compound-symmetry form (eq. 22).
cs <- function(p, r, phi2 = 1.3) phi2 * (r * matrix(1, p, p) + (1 - r) * diag(p))
for (pr in list(c(10, .19), c(6, .2), c(3, .5))) {
  S <- cs(pr[1], pr[2]); a <- alpha_ci_cov(S, 100)
  b <- alpha_ci(a$alpha_hat, pr[1], 100, method = "vanzyl")
  res <- c(res, ok(sprintf("R3 alpha_ci_cov = vanzyl under compound symmetry (p %d)", pr[1]),
                   max(abs(c(a$lower - b$lower, a$upper - b$upper))) < 1e-12))
}

# R4. The log form keeps the upper bound below 1 and contains alpha_hat; all forms are vectorised.
v <- alpha_ci(c(.6, .7, .8, .9, .97), 10, 30, method = "vanzyl_log")
res <- c(res, ok("R4 vanzyl_log: upper < 1, lower < alpha_hat < upper, vectorised", all(v$upper < 1, v$lower < v$alpha_hat, v$alpha_hat < v$upper) && nrow(v) == 5))

# R5. Coverage by simulation under compound symmetry (normal items; 4000 samples; 90% level):
# feldt is exact, so its coverage should be .90 within 3 MC SE (.014).
set.seed(2010)
p <- 10; N <- 100; S0 <- cs(p, .19); a0 <- p * .19 / (1 + (p - 1) * .19); L <- chol(S0)
cover <- replicate(4000, {
  X <- matrix(rnorm(N * p), N) %*% L; ah <- p / (p - 1) * (1 - sum(diag(var(X))) / sum(var(X)))
  sapply(c("vanzyl", "vanzyl_log", "feldt"), function(m) { d <- alpha_ci(ah, p, N, method = m); d$lower <= a0 && a0 <= d$upper })
})
cv <- rowMeans(cover); print(round(cv, 3))
res <- c(res, ok("R5 feldt coverage .90 within 3 MC SE (simulation, compound symmetry)", abs(cv[["feldt"]] - .90) < 3 * sqrt(.9 * .1 / 4000)))

cat(sprintf("\n%d/%d pass\n", sum(res), length(res)))
if (!all(res)) quit(status = 1)
