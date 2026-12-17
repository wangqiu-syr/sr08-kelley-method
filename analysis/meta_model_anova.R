# meta_model_anova.R -- meta-model of the design factors (Morris et al., 2019, meta-models; Stuart & Rubin,
# 2008, Appendix B, an ANOVA on % reduction in ISB). For each method (observed W, Kelley score,
# noise-equalized Kelley score) the per-condition performance (bias, |bias|, RMSE, coverage, % ISB reduction)
# is regressed on the design factors as categorical factors, with all two-way interactions (and, as a check,
# all three-way interactions). Each term gets a type II sum of squares (the term added to the model with
# every term that does not contain it) and partial eta^2 = SS_term / (SS_term + SS_residual).
# No new simulation: input is results/full_v1/settings_summary.csv.gz (one row per condition); coverage with the
# corrected SE (slope-scaled group-mean term) of the Kelley scores comes from the me_version 6 reruns that
# reproduce full_v1: results/sens_v1/known_rho (d1 = 0) and results/full_v1_corr (d1 = .5, 1). For observed W
# the group-mean term is 0, so its corrected coverage is the coverage with the C1-reuse term.
# Run from the repository root:  Rscript analysis/meta_model_anova.R
# Output: analysis/tables/T16_meta_model_anova.md, analysis/figures/F18_meta_model_eta2.png.
suppressPackageStartupMessages({ library(data.table); library(ggplot2) })
source(file.path("analysis", "labels.R"))

s <- fread(file.path("results", "full_v1", "settings_summary.csv.gz"))
# Measurement-error conditions only (rho < 1): the benchmark X has no error factors. Unavailable and
# no-added-noise conditions of the noise-equalized Kelley score are left out (as in T1-T10).
s <- s[method %in% c("W", "kelley", "contam") & avail & !contam_noop]
v6 <- rbindlist(lapply(c(file.path("results", "sens_v1", "known_rho"), file.path("results", "full_v1_corr")), function(dd)
  fread(file.path(dd, "settings_summary.csv.gz"))[, .(base_id, err, rho, method, dmodel, q6 = bias, coverage_corr6 = coverage_corr_slope)]))
s <- merge(s, v6, by = c("base_id", "err", "rho", "method", "dmodel"), all.x = TRUE)
stopifnot(all(!is.na(s[method != "W"]$coverage_corr6)), max(abs(s[method != "W", bias - q6])) < 1e-12)
s[, coverage_corr := fifelse(method == "W", coverage_cov, coverage_corr6)]
MEAS <- c(bias = "bias", abs_bias = "|bias|", rmse = "RMSE", coverage_corr = "coverage (corrected SE)",
          pct_red = "% reduction in ISB")
FAC <- c(rho = "ρ", err = "error structure", d1 = "δ₁", B = "B", s2t = "σ²<sub>T</sub>", a = "a",
         ratio = "C1 : T size", g2 = "C2 location g₂", dmodel = "d model")
# The same terms as plotmath, for F18.
FAC_PM <- c(rho = "rho", err = '"error structure"', d1 = "delta[1]", B = "B", s2t = "sigma[T]^2", a = "a",
            ratio = '"C1 : T size"', g2 = '"C2 location "*g[2]', dmodel = '"d model"')
fac_of <- function(m) if (m == "W") names(FAC) else setdiff(names(FAC), "g2")   # g2 varies for W only

# Type II SS for every term of a hierarchical model with all interactions up to order k.
# One model matrix; for term T: M0 = columns of all terms not containing T, M1 = M0 + columns of T.
anova2 <- function(d, y, facs, k) {
  d <- as.data.frame(d); for (f in facs) d[[f]] <- factor(d[[f]])
  fo <- as.formula(sprintf("%s ~ (%s)^%d", y, paste(facs, collapse = " + "), k))
  X <- model.matrix(fo, d); asg <- attr(X, "assign"); tl <- attr(terms(fo), "term.labels"); yv <- d[[y]]
  sets <- strsplit(tl, ":", fixed = TRUE)
  rss <- function(cols) sum(lm.fit(X[, cols, drop = FALSE], yv)$residuals^2)
  full <- lm.fit(X, yv); rss_full <- sum(full$residuals^2); df_res <- length(yv) - full$rank
  out <- rbindlist(lapply(seq_along(tl), function(i) {
    keep0 <- c(0, which(!vapply(sets, function(u) all(sets[[i]] %in% u), logical(1))))
    c0 <- which(asg %in% keep0); c1 <- c(c0, which(asg == i))
    ss <- rss(c0) - rss(c1)
    data.table(term = tl[i], order = length(sets[[i]]), df = qr(X[, c1])$rank - qr(X[, c0])$rank, ss = ss)
  }))
  out[, eta2p := ss / (ss + rss_full)]
  list(tab = out, r2 = 1 - rss_full / sum((yv - mean(yv))^2), df_res = df_res, n = length(yv))
}
# Balanced full factorial (observed W, Kelley score): sequential SS of aov equal the type II SS, in one fit.
anova_bal <- function(d, y, facs, k) {
  d <- as.data.frame(d); for (f in facs) d[[f]] <- factor(d[[f]])
  stopifnot(nrow(d) == prod(vapply(facs, function(f) nlevels(d[[f]]), 1)))
  fo <- as.formula(sprintf("%s ~ (%s)^%d", y, paste(facs, collapse = " + "), k))
  a <- summary(aov(fo, d))[[1]]; tl <- trimws(rownames(a)); yv <- d[[y]]
  rr <- tl == "Residuals"; rss_full <- a[rr, "Sum Sq"]
  out <- data.table(term = gsub(" ", "", tl[!rr]), df = a[!rr, "Df"], ss = a[!rr, "Sum Sq"])
  out[, order := lengths(strsplit(term, ":", fixed = TRUE))][, eta2p := ss / (ss + rss_full)]
  list(tab = out[, .(term, order, df, ss, eta2p)], r2 = 1 - rss_full / sum((yv - mean(yv))^2), df_res = a[rr, "Df"], n = length(yv))
}
# Check once: both routes agree on a balanced design.
local({
  a1 <- anova2(s[method == "kelley"], "bias", fac_of("kelley"), 2)$tab
  a2 <- anova_bal(s[method == "kelley"], "bias", fac_of("kelley"), 2)$tab
  stopifnot(isTRUE(all.equal(a1$ss, a2$ss[match(a1$term, a2$term)], tolerance = 1e-6)))
})
lab_term <- function(t) vapply(strsplit(t, ":", fixed = TRUE), function(z) paste(FAC[z], collapse = " × "), "")
pm_term <- function(t) vapply(strsplit(t, ":", fixed = TRUE), function(z) paste(FAC_PM[z], collapse = '*" × "*'), "")

res <- list(); r2 <- list()
# The noise-equalized Kelley score is unbalanced (some conditions unavailable): exact type II SS by nested fits,
# two-way model only (the three-way model is too large for that route).
for (m in c("W", "kelley", "contam")) for (y in names(MEAS)) for (k in 2:3) {
  if (m == "contam" && k == 3) next
  a <- if (m == "contam") anova2(s[method == m], y, fac_of(m), k) else anova_bal(s[method == m], y, fac_of(m), k)
  res[[length(res) + 1]] <- a$tab[, `:=`(method = m, measure = y, k = k)]
  r2[[length(r2) + 1]] <- data.table(method = m, measure = y, k = k, r2 = a$r2, n = a$n, df_res = a$df_res)
  cat(m, y, k, "R2 =", round(a$r2, 4), "\n")
}
res <- rbindlist(res); r2 <- rbindlist(r2)
res[, label := lab_term(term)][, pm := pm_term(term)]

# ---- T16 ----
mcols <- c("W", "kelley", "contam")
f2 <- function(x) ifelse(is.na(x), "—", sprintf("%.3f", x))
L <- c("# T16. Meta-model of the design factors: partial η² per term",
       sprintf("Generated %s by analysis/meta_model_anova.R (R %s) from results/full_v1/settings_summary.csv.gz.",
               format(Sys.time(), "%Y-%m-%d %H:%M"), paste(R.version$major, R.version$minor, sep = ".")),
       "",
       paste("One row per condition (ρ = .9, .8, .7, .6; unavailable and no added noise conditions of the noise-equalized",
             "Kelley score left out). Each measure is regressed, separately per method, on the design factors as",
             "categorical factors: ρ, error structure, δ₁, B, σ²<sub>T</sub>, a, C1 : T size, d model, and the C2 location g₂ (observed W",
             "only). Two-way model: all main effects and two-way interactions; three-way model: also all three-way",
             "interactions (observed W and Kelley score only: the noise-equalized Kelley score is unbalanced). Type II sums of squares (each term added to the model of all terms that do not contain it);",
             "partial η² = SS_term / (SS_term + SS_residual). Monte Carlo noise is small, so the residual of the two-way model",
             "is mostly the higher-order interactions; read the order of the terms more than their size. Signed bias is analysed as it is,",
             "so terms with effects of opposite sign (for example a) can be large. Coverage uses the corrected SE (Rubin's total variance + the C1-reuse term + the group-mean term scaled by the squared score slope of the d model; for observed W the group-mean term is 0).",
             "% reduction in ISB follows Stuart and Rubin (2008, Appendix B)."),
       "")
for (y in names(MEAS)) {
  L <- c(L, sprintf("## %s", MEAS[[y]]), "")
  rr <- dcast(r2[measure == y], k ~ method, value.var = "r2"); for (m in setdiff(mcols, names(rr))) rr[, (m) := NA_real_]
  nn <- r2[measure == y & k == 2]
  L <- c(L, sprintf("Conditions: %s. R², two-way model: %s. R², three-way model: %s.",
                    paste(sprintf("%s %s", LAB$method[mcols], format(nn$n[match(mcols, nn$method)], big.mark = ",")), collapse = ", "),
                    paste(sprintf("%s %.3f", LAB$method[mcols], unlist(rr[k == 2, ..mcols])), collapse = ", "),
                    paste(sprintf("%s %.3f", LAB$method[c("W", "kelley")], unlist(rr[k == 3, .(W, kelley)])), collapse = ", ")), "")
  w <- dcast(res[measure == y & k == 2], label + order ~ method, value.var = "eta2p")
  w[, mx := pmax(W, kelley, contam, na.rm = TRUE)]; setorder(w, -mx)
  L <- c(L, "Two-way model, sorted by the largest partial η² over the methods:", "",
         sprintf("| term | %s |", paste(LAB$method[mcols], collapse = " | ")), "| --- | --- | --- | --- |",
         w[, sprintf("| %s | %s | %s | %s |", label, f2(W), f2(kelley), f2(contam))], "")
  w3 <- dcast(res[measure == y & k == 3 & order == 3], label ~ method, value.var = "eta2p")
  w3[, mx := pmax(W, kelley, na.rm = TRUE)]; setorder(w3, -mx); w3 <- w3[mx >= 0.5]
  L <- c(L, sprintf("Three-way model (observed W and Kelley score): number of three-way terms with partial η² ≥ .5 for either method: %d.", nrow(w3)), "")
  if (nrow(w3)) L <- c(L, sprintf("| term | %s |", paste(LAB$method[c("W", "kelley")], collapse = " | ")), "| --- | --- | --- |",
                       w3[, sprintf("| %s | %s | %s |", label, f2(W), f2(kelley))], "")
}
writeLines(fix_terms(L), file.path("analysis", "tables", "T16_meta_model_anova.md"), useBytes = TRUE)

# ---- F18: the eight largest partial eta^2 terms (two-way model) per method and measure ----
top <- res[k == 2][order(-eta2p), head(.SD, 8), by = .(method, measure)]
top[, meth := factor(LAB$method[method], LAB$method[mcols])]
MEAS_F <- c(bias = "bias", abs_bias = "|bias|", rmse = "RMSE", coverage_corr = "coverage (corrected SE)", pct_red = "% reduction in ISB")
top[, meas := factor(MEAS_F[measure], MEAS_F)]
top[, key := paste(pm, method, measure, sep = "___")]
top[, key := factor(key, top[order(meth, meas, eta2p), key])]
top[, typ := ifelse(order == 1, "main effect", "two-way interaction")]
g <- ggplot(top, aes(eta2p, key, shape = typ)) + geom_point(size = 1.4) +
  scale_y_discrete(labels = function(x) parse(text = sub("___.*$", "", x))) +
  scale_x_continuous(limits = c(0, 1), breaks = c(0, .5, 1), labels = c("0", ".5", "1")) +
  scale_shape_manual(values = c(16, 1), name = NULL) +
  facet_wrap(~ meas + meth, ncol = 3, scales = "free_y", labeller = label_value) +
  labs(x = "partial η² (two-way model, type II)", y = NULL) +
  theme_bw(base_size = 8) + theme(panel.grid.minor = element_blank(), legend.position = "top",
                                  strip.text = element_text(size = 7), axis.text.y = element_text(size = 6))
ggsave(file.path("analysis", "figures", "F18_meta_model_eta2.png"), g, width = 6.5, height = 8.5, dpi = 300)
cat("done\n")
