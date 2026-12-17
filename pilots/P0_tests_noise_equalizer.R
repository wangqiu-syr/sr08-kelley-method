# Tests for modules/me-kelley/R/noise_equalizer.R. Run from the repository root:
#   Rscript pilots/P0_tests_noise_equalizer.R
source(file.path("modules", "me-kelley", "R", "me_kelley.R"))
source(file.path("modules", "me-kelley", "R", "noise_equalizer.R"))
ok <- function(name, cond) { cat(sprintf("%-78s %s\n", name, if (isTRUE(cond)) "PASS" else "FAIL")); invisible(isTRUE(cond)) }
res <- logical(0)

# N1. Every design cell (err x rho x s2t; C2 has the C1 true-score variance): availability, no added
# noise and nu_g^2 per group equal me_errvar() for the noise-equalized score.
cells <- expand.grid(err = c("common", "equal"), rho = c(.9, .8, .7, .6), s2t = c(.5, 1, 1.5), stringsAsFactors = FALSE)
n1 <- vapply(seq_len(nrow(cells)), function(i) {
  s <- list(err = cells$err[i], rho = cells$rho[i], s2t = cells$s2t[i], v2 = "C1", method = "contam")
  e <- me_errvar(s); v <- c(T = s$s2t, C1 = 2 - s$s2t, C2 = 2 - s$s2t)
  r <- if (s$err == "equal") noise_equalizer_range(v, reliability = s$rho)
       else noise_equalizer_range(v, error_var = (2 - s$s2t) * (1 - s$rho) / s$rho)
  same_avail <- r$exists == e$avail && r$no_noise == e$noop
  same_nu <- if (e$avail) max(abs(r$table$added_noise - unname(e$ee - e$su))) < 1e-12 else all(is.na(r$table$added_noise) == is.na(e$ee))
  same_avail && same_nu
}, TRUE)
res <- c(res, ok(sprintf("N1 availability, no-noise flag and nu2 equal me_errvar() in %d/%d cells", sum(n1), length(n1)), all(n1)))

# N2. The same cells reproduce T4 (not available, no added noise, nu2max to the printed 3 decimals).
t4 <- grep("^\\| (common|equal)", readLines(file.path("analysis", "tables", "T4_contam_availability.md"), encoding = "UTF-8"), value = TRUE)
t4 <- do.call(rbind, lapply(strsplit(t4, "\\|"), function(z) trimws(z[-1])))
n2 <- vapply(seq_len(nrow(t4)), function(i) {
  err <- if (startsWith(t4[i, 1], "common")) "common" else "equal"; rho <- as.numeric(t4[i, 2]); s2t <- as.numeric(t4[i, 3])
  v <- c(T = s2t, C1 = 2 - s2t, C2 = 2 - s2t)
  r <- if (err == "equal") noise_equalizer_range(v, reliability = rho) else noise_equalizer_range(v, error_var = (2 - s2t) * (1 - rho) / rho)
  nu2max <- if (r$exists) sprintf("%.3f", max(r$table$added_noise)) else "Inf"
  (as.numeric(t4[i, 5]) > 0) == !r$exists && (as.numeric(t4[i, 6]) > 0) == r$no_noise && nu2max == t4[i, 8]
}, TRUE)
res <- c(res, ok(sprintf("N2 T4 reproduced (availability, no added noise, nu2max) in %d/%d rows", sum(n2), length(n2)), nrow(t4) == 24 && all(n2)))

# N3. kappa = 1 (equal true-score variances): no noise for any reliability, under both input forms.
n3 <- c(vapply(c(.95, .8, .6, .3), function(r) noise_equalizer_range(c(T = 1.2, C1 = 1.2, C2 = 1.2), reliability = r)$no_noise, TRUE),
        vapply(c(.1, 1, 5), function(u) noise_equalizer_range(c(T = 2, C1 = 2), error_var = u)$no_noise, TRUE))
res <- c(res, ok("N3 kappa = 1 gives no added noise (equal reliability and common error variance)", all(n3)))

# N4. observed_var with reliability equals true_var with the implied error variances.
a <- noise_equalizer_range(observed_var = c(T = 0.7, C1 = 2.1, C2 = 1.6), reliability = c(.75, .8, .7))
b <- noise_equalizer_range(c(T = 0.7 * .75, C1 = 2.1 * .8, C2 = 1.6 * .7), error_var = c(0.7 * .25, 2.1 * .2, 1.6 * .3))
res <- c(res, ok("N4 observed_var + reliability = true_var + error_var", isTRUE(all.equal(a$table, b$table)) && a$exists == b$exists))

# N5. Random inputs: the margin to the boundary has the sign of existence, the noise equalizes P,
# and the reliability after the noise is 1 - P* / v.
set.seed(2015)
n5 <- vapply(1:2000, function(i) {
  v <- setNames(runif(3, .2, 3), c("T", "C1", "C2"))
  r <- if (i %% 2) noise_equalizer_range(v, reliability = runif(1, .3, .99)) else noise_equalizer_range(v, error_var = runif(1, .01, 3))
  ok_sign <- (r$margin_rho > 0) == r$exists && (r$margin_var > 0) == r$exists
  ok_eq <- if (!r$exists) TRUE else {
    ee <- r$table$error_var + r$table$added_noise
    max(abs(v * ee / (v + ee) - r$P_star)) < 1e-10 && max(abs(r$table$reliability_after - (1 - r$P_star / v))) < 1e-12 }
  ok_sign && ok_eq
}, TRUE)
res <- c(res, ok(sprintf("N5 margin sign = existence; noise equalizes P; reliability after = 1 - P*/v (%d/2000)", sum(n5)), all(n5)))

# N6. The simulated lookup returns F15's median precision loss at a design point (common, rho .7,
# sigma2_T = .5), computed here as figure15_range.R does.
r <- noise_equalizer_range(c(T = .5, C1 = 1.5, C2 = 1.5), error_var = 1.5 * .3 / .7, simulated = TRUE)
pb <- read.csv(gzfile(file.path("analysis", "tables", "paired_by_setting.csv.gz")))
pb <- pb[pb$method == "contam" & pb$avail & !pb$contam_noop & pb$err == "common" & pb$rho == .7 & pb$s2t == .5, ]
res <- c(res, ok("N6 simulated lookup = F15 value at its design point, labelled simulated",
                 isTRUE(all.equal(r$simulated$median_loss_pct, -100 * median(pb$relprec_ke))) && grepl("simulated", r$simulated$note)))

cat("\nExample:\n"); print(noise_equalizer_range(c(T = .5, C1 = 1.5, C2 = 1.5), error_var = 0.6, simulated = TRUE))
cat(sprintf("\n%d/%d pass\n", sum(res), length(res)))
if (!all(res)) quit(status = 1)
