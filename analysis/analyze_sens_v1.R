# analyze_sens_v1.R -- sensitivity of the Kelley and noise-equalized Kelley scores to misjudged
# reliability (results/sens_v1; reference arm with known reliability in results/sens_v1/known_rho).
# Run from the repository root after runs/sens_v1.R and runs/sens_v1_known.R:
#   Rscript analysis/analyze_sens_v1.R
# Each misjudged setting is paired, replication by replication, with the same setting run with the
# reliability known (same base setting, error structure, rho, method and d model; same random numbers).
# A cell is a mean over settings (B, s2t, C1 : T size); because the settings share random numbers its
# MCSE is a jackknife over the 500 replications. Outputs: analysis/tables/T14_sensitivity_reliability.md,
# analysis/figures/F16_sens_bias.png, F17_sens_se.png.
suppressPackageStartupMessages({ library(data.table); library(ggplot2) })
source(file.path("analysis", "labels.R"))
NREP <- 500
dir_k <- file.path("results", "sens_v1", "known_rho")
dirs_m <- c(`0` = file.path("results", "sens_v1"), `1` = file.path("results", "sens_v1", "g2_1"))   # C2 location g2 = 0 and 1
gk <- as.data.table(readRDS(file.path(dir_k, "meta.rds"))$grid)
gm <- rbindlist(lapply(names(dirs_m), function(k) as.data.table(readRDS(file.path(dirs_m[[k]], "meta.rds"))$grid)[, dir := dirs_m[[k]]]))
ckp <- function(d, id) file.path(d, sprintf("setting_%05d.rds", id))
key <- c("base_id", "err", "rho", "method", "dmodel")
gm <- merge(gm, gk[, c(key, "id"), with = FALSE], by = key, suffixes = c("", "_k"))
stopifnot(nrow(gm) == 2 * 3456, all(gm$g2 %in% c(0, 1)))
# known reliability: the C2 location does not matter (a twin's X is drawn around its Kelley score), so one arm (g2 = NA)
des <- rbind(gk[, c("id", key, "a", "s2t", "B", "ratio", "rho_used"), with = FALSE][, `:=`(arm = "known", g2 = NA_real_, dir = dir_k, id_k = id)],
             gm[, c("id", key, "a", "s2t", "B", "ratio", "rho_used", "g2", "dir", "id_k"), with = FALSE][, arm := gm$bound])

loo_mean <- function(x) { n <- length(x); S <- sum(x); list(f = S / n, l = (S - x) / (n - 1)) }
loo_var <- function(x) { n <- length(x); xc <- x - mean(x); S2 <- sum(xc^2); m <- -xc / (n - 1)
  list(f = S2 / (n - 1), l = pmax((S2 - xc^2 - (n - 1) * m^2) / (n - 2), 0)) }
jk_se <- function(l) { N <- length(l); sqrt((N - 1) / N * sum((l - mean(l))^2)) }
MEAS <- c("bias", "rmse", "bias_vs_known", "se_ratio_cov", "se_ratio_corr", "se_ratio_slope", "cov_cov", "cov_corr", "cov_slope", "lam_err")
stats <- function(r, rk) {
  q <- r$q; b <- loo_mean(q); m2 <- loo_mean(q^2); v <- loo_var(q)
  rat <- function(t) { tt <- loo_mean(t); list(f = sqrt(tt$f / v$f), l = sqrt(tt$l / v$l)) }
  list(bias = b, rmse = list(f = sqrt(m2$f), l = sqrt(m2$l)), bias_vs_known = loo_mean(q - rk$q),
       se_ratio_cov = rat(r$se_cov^2), se_ratio_corr = rat(r$se_corr^2), se_ratio_slope = rat(r$se_corr_slope^2),
       cov_cov = loo_mean(r$cover_cov), cov_corr = loo_mean(r$cover_corr), cov_slope = loo_mean(r$cover_corr_slope),
       lam_err = list(f = mean(r$lamC1), l = rep(mean(r$lamC1), length(q))))
}
cells <- list(); acc <- list()
for (i in seq_len(nrow(des))) {
  d <- des[i]
  x <- readRDS(ckp(d$dir, d$id)); if (!isTRUE(x$summary$avail) || isTRUE(x$summary$contam_noop)) next
  xk <- readRDS(ckp(dir_k, d$id_k))
  kav <- isTRUE(xk$summary$avail) && !isTRUE(xk$summary$contam_noop)   # an assumed rho above the true one can make a setting available that is not at the true rho
  st <- stats(x$reps, if (kav) xk$reps else list(q = rep(NA_real_, NREP)))
  ck <- paste(d$arm, d$method, d$err, d$rho, d$a, d$dmodel, d$g2, sep = "|")
  if (is.null(acc[[ck]])) acc[[ck]] <- list(n = setNames(numeric(length(MEAS)), MEAS), f = setNames(numeric(length(MEAS)), MEAS),
                                            l = matrix(0, NREP, length(MEAS), dimnames = list(NULL, MEAS)), rho_used = d$rho_used)
  for (m in MEAS) if (!is.na(st[[m]]$f)) {
    acc[[ck]]$n[m] <- acc[[ck]]$n[m] + 1; acc[[ck]]$f[m] <- acc[[ck]]$f[m] + st[[m]]$f; acc[[ck]]$l[, m] <- acc[[ck]]$l[, m] + st[[m]]$l }
}
tab <- rbindlist(lapply(names(acc), function(k) {
  p <- strsplit(k, "|", fixed = TRUE)[[1]]; A <- acc[[k]]
  c(list(arm = p[1], method = p[2], err = p[3], rho = as.numeric(p[4]), a = as.numeric(p[5]), dmodel = p[6], g2 = suppressWarnings(as.numeric(p[7])), n_set = A$n[["bias"]], n_paired = A$n[["bias_vs_known"]], rho_used = A$rho_used),
    as.list(ifelse(A$n > 0, A$f / A$n, NA_real_)), setNames(as.list(ifelse(A$n > 0, apply(sweep(A$l, 2, pmax(A$n, 1), "/"), 2, jk_se), NA_real_)), paste0("mcse_", MEAS)))
}))
tab[, arm := factor(arm, c("lower", "known", "upper"))]
tab[, g2lab := fifelse(is.na(g2), "any", as.character(g2))]
setorder(tab, dmodel, method, err, -rho, a, arm, g2)
fwrite(tab, file.path("analysis", "tables", "sens_cells.csv"))

vm <- function(v, se, d = 3) ifelse(is.na(v), "", sprintf(paste0("%.", d, "f (%.", d, "f)"), v, se))
md <- function(dt) { dt <- copy(dt)
  for (j in intersect(c("method", "dmodel", "err"), names(dt))) set(dt, j = j, value = ifelse(is.na(LAB[[j]][as.character(dt[[j]])]), as.character(dt[[j]]), LAB[[j]][as.character(dt[[j]])]))
  c(paste("|", paste(names(dt), collapse = " | "), "|"), paste("|", paste(rep("---", ncol(dt)), collapse = " | "), "|"),
    apply(dt, 1, function(r) paste("|", paste(trimws(r), collapse = " | "), "|")), "") }
ci <- unique(tab[arm != "known", .(rho, arm = as.character(arm), rho_used)])
T14 <- c("# T14. Sensitivity to misjudged reliability (δ₁ = 0)", "",
  "The Kelley score uses λ_g computed from the reliability the analyst assumes; the noise-equalized Kelley score also computes its added noise from it. The data keep the true ρ. Assumed reliability: the lower or upper bound of the 90% Feldt interval for coefficient alpha with 10 items and 100 persons, or the true ρ (known). C2 location g₂ = 0 (at C1) and 1 (at T); with ρ known the C2 location does not matter (g₂ = any). Value (MCSE); a cell is a mean over conditions (B, σ² in T, C1 : T size), its MCSE a jackknife over the 500 replications. bias_vs_known: paired difference from the same condition with ρ known, over the conditions that also have noise equalization at the true ρ (paired). SE ratios and coverage with three model SEs: with the C1-reuse term (cov); plus the group-mean term (corr); plus the group-mean term scaled by the squared score slope of the d model (slope). Conditions where noise equalization is impossible at the assumed ρ, or adds no noise, are left out.", "",
  "Assumed reliability (90% Feldt bounds, p = 10, N = 100):", "", md(dcast(ci, rho ~ arm, value.var = "rho_used")[order(-rho)][, lapply(.SD, function(x) if (is.numeric(x)) sprintf("%.3f", x) else x)]))
for (dm in c("sr08", "dx")) {
  d <- tab[dmodel == dm]
  T14 <- c(T14, sprintf("## %s model: bias and RMSE", LAB$dmodel[[dm]]), "",
           md(d[, .(method, err, `ρ` = rho, a, assumed = arm, `g₂` = g2lab, conditions = n_set, paired = n_paired, bias = vm(bias, mcse_bias), bias_vs_known = vm(bias_vs_known, mcse_bias_vs_known), rmse = vm(rmse, mcse_rmse))]),
           sprintf("## %s model: SE ratio and coverage", LAB$dmodel[[dm]]), "",
           md(d[, .(method, err, `ρ` = rho, a, assumed = arm, `g₂` = g2lab, se_ratio_cov = vm(se_ratio_cov, mcse_se_ratio_cov), se_ratio_corr = vm(se_ratio_corr, mcse_se_ratio_corr),
                    se_ratio_slope = vm(se_ratio_slope, mcse_se_ratio_slope), coverage_cov = vm(cov_cov, mcse_cov_cov), coverage_corr = vm(cov_corr, mcse_cov_corr),
                    coverage_slope = vm(cov_slope, mcse_cov_slope))]))
}
writeLines(fix_terms(T14), file.path("analysis", "tables", "T14_sensitivity_reliability.md"))

pal_arm <- c(lower = "#D7301F", known = "grey30", upper = "#2166AC")
lab_arm <- c(lower = "assumed ρ too low (lower bound)", known = "ρ known", upper = "assumed ρ too high (upper bound)")
th <- theme_bw(base_size = 9) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), strip.background = element_rect(fill = "grey95"))
lab <- labeller(a = function(x) paste("a =", sub("^-", "−", x)), err = as_labeller(function(x) stringr::str_wrap(LAB$err[x], 16)),
                method = as_labeller(function(x) stringr::str_wrap(LAB$method[x], 16)))
dd <- tab[dmodel == "sr08"]
dg <- position_dodge(width = 0.03)
dd[, g2f := factor(g2lab, c("0", "1", "any"), c("C2 at C1 (g₂ = 0)", "C2 at T (g₂ = 1)", "ρ known (any g₂)"))]
g <- ggplot(dd, aes(rho, bias, colour = arm, linetype = g2f, group = interaction(arm, g2f))) + geom_hline(yintercept = 0, linewidth = 0.3) +
  geom_line(position = dg, linewidth = 0.4) + geom_point(position = dg, size = 1) +
  geom_errorbar(aes(ymin = bias - 2 * mcse_bias, ymax = bias + 2 * mcse_bias), position = dg, width = 0.02, linewidth = 0.3, linetype = "solid") +
  facet_grid(a ~ method + err, labeller = lab, scales = "free_y") + scale_x_reverse(breaks = c(.9, .8, .7, .6)) +
  scale_colour_manual(values = pal_arm, labels = lab_arm, name = NULL) +
  scale_linetype_manual(values = c("C2 at C1 (g₂ = 0)" = "solid", "C2 at T (g₂ = 1)" = "dashed", "ρ known (any g₂)" = "solid"), name = NULL) +
  labs(x = LAB$rho, y = LAB$att) + th + theme(legend.box = "vertical")
ggsave(file.path("analysis", "figures", "F16_sens_bias.png"), g, width = 6.5, height = 6.5, dpi = 300)
dd <- dd[g2lab != "1"]                                    # F17: the SE ratios at g2 = 0 and with rho known (g2 = 1 in T14)
se_l <- rbind(dd[, .(arm, method, err, rho, a, se = "with C1-reuse term", y = se_ratio_cov, s = mcse_se_ratio_cov)],
              dd[, .(arm, method, err, rho, a, se = "plus group-mean term", y = se_ratio_corr, s = mcse_se_ratio_corr)],
              dd[, .(arm, method, err, rho, a, se = "plus slope-scaled group-mean term", y = se_ratio_slope, s = mcse_se_ratio_slope)])
se_l[, se := factor(se, c("with C1-reuse term", "plus group-mean term", "plus slope-scaled group-mean term"))]
g <- ggplot(se_l, aes(rho, y, colour = arm, linetype = method, group = interaction(arm, method))) +
  geom_hline(yintercept = 1, linewidth = 0.3) + geom_line(position = dg, linewidth = 0.35) + geom_point(position = dg, size = 0.8) +
  geom_errorbar(aes(ymin = y - 2 * s, ymax = y + 2 * s), position = dg, width = 0.02, linewidth = 0.25, linetype = "solid") +
  facet_grid(a ~ err + se, labeller = labeller(a = function(x) paste("a =", sub("^-", "−", x)), err = as_labeller(function(x) stringr::str_wrap(LAB$err[x], 16)),
                                               se = label_wrap_gen(14))) +
  scale_x_reverse(breaks = c(.9, .8, .7, .6)) + scale_colour_manual(values = pal_arm, labels = lab_arm, name = NULL) +
  scale_linetype_manual(values = c(kelley = "solid", contam = "dashed"), labels = LAB$method, name = NULL) +
  labs(x = LAB$rho, y = "SE ratio ModSE / EmpSE") + th + theme(legend.box = "vertical")
ggsave(file.path("analysis", "figures", "F17_sens_se.png"), g, width = 6.5, height = 7, dpi = 300)
cat("done\n")
