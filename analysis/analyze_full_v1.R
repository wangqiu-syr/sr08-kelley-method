# analyze_full_v1.R -- analysis of the full run (results/full_v1): figures F1-F14 and tables
# T1-T11, the tables and figures of the analysis plan in design/ADEMP.md. The 2-MCSE rule uses the MCSE
# of the paired difference method - oracle (design/ADEMP.md, last section).
#
# Run from the repository root:
#   Rscript analysis/analyze_full_v1.R            reuses analysis/cache/pass_full_v1.rds if present
#   Rscript analysis/analyze_full_v1.R --repass   rereads the 13,284 checkpoints (about 5-10 min)
#
# Inputs: results/full_v1/settings_summary.csv.gz (one row per setting) and the checkpoints
# results/full_v1/setting_XXXXX.rds, read one base setting (82 checkpoints) at a time: the 6.6
# million replication rows are never held at once.
#
# Monte Carlo SEs. Per setting: the MCSEs of settings_summary.csv.gz (ADEMP section P). For a value
# pooled over several settings (a "cell": mean over B, s2t, Nc1/Nt, g2 for W, and d1 = .5, 1 in the
# d1 > 0 panels), the settings share random numbers (same base setting and replication), so their
# MCSEs cannot be combined as if independent. The cell MCSE is a jackknife over the 500
# replications, which are independent: leaving out replication r in every setting of the cell at
# once. The leave-one-out values are sums over settings, so each checkpoint is read once and only
# 500 x (number of measures) sums are kept per design key. For a mean (bias, coverage) the
# jackknife equals the usual sd/sqrt(n) of the per-replication cell averages.
#
# Outputs: analysis/figures/F01..F12*.png (300 dpi), analysis/tables/T1..T7*.md, analysis/README.md
# is written by hand (one line per figure). Cache: analysis/cache/ (not in git).
suppressPackageStartupMessages({ library(data.table); library(ggplot2) })
source(file.path("analysis", "labels.R"))                  # paper terms for every figure and table
t0 <- Sys.time()
ck_dir <- file.path("results", "full_v1")
fig_dir <- file.path("analysis", "figures"); tab_dir <- file.path("analysis", "tables")
cache_dir <- file.path("analysis", "cache")
for (d in c(fig_dir, tab_dir, cache_dir)) dir.create(d, showWarnings = FALSE, recursive = TRUE)
repass <- "--repass" %in% commandArgs(trailingOnly = TRUE)
NREP <- 500

s <- fread(file.path(ck_dir, "settings_summary.csv.gz"))
stopifnot(nrow(s) == 13284, uniqueN(s$id) == 13284, all(s$v2 == "C1"))
s[, d1grp := fifelse(d1 == 0, "d1 = 0", "d1 > 0")]
s[, g2lab := fifelse(is.na(g2), "n/a", as.character(g2))]
s[, err := fifelse(method == "X", "none", err)]
s[, evidence := avail & !contam_noop & method != "X"]
ck <- function(id) file.path(ck_dir, sprintf("setting_%05d.rds", id))

# Corrected SE (slope-scaled): Rubin's total variance + the C1-reuse term + beta^2 x the group-mean term, per
# replication (me_version 6: se_corr_slope, beta = the d model's coefficient on the score). results/full_v1
# (me_version 5) does not keep it, so for the Kelley scores it is read from reruns that reproduce full_v1
# replication by replication: results/sens_v1/known_rho (d1 = 0) and results/full_v1_corr (d1 = .5, 1).
# For W and X the group-mean term is 0 and the corrected SE equals the SE with the C1-reuse term.
v6_dirs <- c(file.path("results", "sens_v1", "known_rho"), file.path("results", "full_v1_corr"))
v6_map <- rbindlist(lapply(v6_dirs, function(dd) {
  gg <- as.data.table(readRDS(file.path(dd, "meta.rds"))$grid)
  gg[, .(base_id, err, rho, method, dmodel, v6_path = file.path(dd, sprintf("setting_%05d.rds", id)))]
}))
stopifnot(!anyDuplicated(v6_map[, .(base_id, err, rho, method, dmodel)]))
s <- merge(s, v6_map, by = c("base_id", "err", "rho", "method", "dmodel"), all.x = TRUE, sort = FALSE)
setorder(s, id)
stopifnot(all(!is.na(s[method %in% c("kelley", "contam") & avail == TRUE]$v6_path)),
          all(file.exists(s[method %in% c("kelley", "contam") & avail == TRUE]$v6_path)))
# Per-replication corrected variance of one setting (path NA: W and X).
tcorr_of <- function(path, r) {
  if (is.na(path)) return(r$se_cov^2)
  v <- readRDS(path)$reps
  stopifnot(nrow(v) == NREP, max(abs(v$q - r$q)) < 1e-12, max(abs(v$se_cov - r$se_cov)) < 1e-12)
  v$se_corr_slope^2
}

# Contamination variances nu_g^2 from the design (as me_errvar() in the module); checked against avail/noop.
nu2_of <- function(s2t, rho, err) {
  v <- c(s2t, 2 - s2t, 2 - s2t)                                  # T, C1, C2 (v2 = Var(X_C1))
  su <- if (err == "common") rep((2 - s2t) * (1 - rho) / rho, 3) else v * (1 - rho) / rho
  P <- v * su / (v + su); Pm <- max(P); atm <- abs(P - Pm) < 1e-12
  if (any(!atm & v <= Pm)) return(Inf)
  ee <- ifelse(atm, su, Pm * v / (v - Pm)); max(ee - su)
}
s[method %in% c("kelley", "contam"), nu2max := mapply(nu2_of, s2t, rho, err)]
stopifnot(identical(s[method == "contam"]$avail, is.finite(s[method == "contam"]$nu2max)),
          identical(s[method == "contam" & avail]$contam_noop, s[method == "contam" & avail]$nu2max < 1e-12))

# Group-mean term of the SE (source of the SE shortfall). Kelley scores shrink toward the SAMPLE group
# mean of W (me_kelley.R), so every unit of group g shares the shift (1 - lam_g)(mu_g - mean W_g), which
# the within-replication (Rubin) variance cannot see. Its variance is (1 - lam_g)^2 Var(mean W_g) =
# ee_g^2 / ((v_g + ee_g) N_g), ee_g = error variance of the score's W (with the added noise for contam).
# For a linear outcome (a = 0, Y = X) the treated-minus-control shift adds pred_var = the sum over T and
# C1 to the variance of the estimate. W and X use no group mean: pred_var = 0. pred_var uses the design's
# variances and the known reliabilities (as the Kelley scores do) and the linear-outcome form at every a.
ee_of <- function(s2t, rho, err, method) {
  v <- c(s2t, 2 - s2t, 2 - s2t)
  su <- if (err == "common") rep((2 - s2t) * (1 - rho) / rho, 3) else v * (1 - rho) / rho
  if (method != "contam") return(su)
  P <- v * su / (v + su); Pm <- max(P); atm <- abs(P - Pm) < 1e-12
  ifelse(atm, su, Pm * v / (v - Pm))
}
s[, pred_var := 0]
s[method %in% c("kelley", "contam") & avail == TRUE, pred_var := mapply(function(s2t, rho, err, method, Nt, ratio) {
  v <- c(s2t, 2 - s2t); ee <- ee_of(s2t, rho, err, method)[1:2]; sum(ee^2 / ((v + ee) * c(Nt, Nt * ratio)))
}, s2t, rho, err, method, Nt, ratio)]

# ---------------------------------------------------------------------------------------------
# 1. One pass over the checkpoints: per-setting paired statistics and leave-one-out sums per key
# ---------------------------------------------------------------------------------------------
MEAS <- c("bias", "abs_bias", "rmse", "emp_se", "model_se", "model_se_cov", "se_ratio", "se_ratio_cov",
          "coverage", "coverage_cov", "ci_width", "pct_c1", "xgap_c1", "xgap_c2t", "xgap_c1c2",
          "bias_vs_or", "bias_vs_ke", "relprec_ke",
          "bias_c1", "bias_c2", "d_err", "pct_red", "miss_var", "miss_var_rubin",
          "std_bias", "model_se_corr", "se_ratio_corr", "coverage_corr", "becov", "becov_cov", "becov_corr")
# std_bias = 100 bias / EmpSE. _corr: the corrected model SE, T_cov + beta^2 x group-mean term per
# replication (se_corr_slope; see v6_map above). becov*: bias-eliminated coverage, the share of intervals that cover the mean
# estimate instead of 0 (Morris et al. 2019); its MCSE treats the mean as fixed. Rejection rate of
# H0: ATT = 0 at the 5% level = 1 - coverage (true ATT = 0), with the same MCSE; computed in the tables.
# bias_c1 + bias_c2 = estimate (C1-pair and C2-match parts; me_kelley.R); d_err = error of d at the
# C2 matches of treated units (secondary estimand); pct_red = 100 (1 - mean ISB / mean IISB) per
# setting (SR08's % ISB reduction); miss_var = EmpSE^2 - ModSE_cov^2 (miss_var_rubin: with Rubin's
# ModSE), the variance the model SE misses (section 2b).
KEYV <- c("d1grp", "dmodel", "method", "err", "rho", "a", "g2lab", "s2t")
loo_mean <- function(x) {                     # full mean (NAs dropped) and the 500 leave-one-out means
  ok <- !is.na(x); nn <- sum(ok)
  if (nn == 0) return(list(f = NA_real_, l = rep(NA_real_, length(x))))
  S <- sum(x[ok]); f <- S / nn; l <- rep(f, length(x))
  if (nn > 1) l[ok] <- (S - x[ok]) / (nn - 1)
  list(f = f, l = l)
}
loo_var <- function(x) {                      # sample variance and its leave-one-out values (no NAs)
  n <- length(x); xc <- x - mean(x); S2 <- sum(xc^2); m <- -xc / (n - 1)
  list(f = S2 / (n - 1), l = pmax((S2 - xc^2 - (n - 1) * m^2) / (n - 2), 0))
}
setting_stats <- function(r, ror, rke, tcorr) {
  q <- r$q; n <- length(q)
  b <- loo_mean(q); m2 <- loo_mean(q^2); v <- loo_var(q); tv <- loo_mean(r$tvar); tc <- loo_mean(r$se_cov^2)
  out <- list(
    bias = b, abs_bias = list(f = abs(b$f), l = abs(b$l)),
    rmse = list(f = sqrt(m2$f), l = sqrt(m2$l)), emp_se = list(f = sqrt(v$f), l = sqrt(v$l)),
    model_se = list(f = sqrt(tv$f), l = sqrt(tv$l)), model_se_cov = list(f = sqrt(tc$f), l = sqrt(tc$l)),
    se_ratio = list(f = sqrt(tv$f / v$f), l = sqrt(tv$l / v$l)),
    se_ratio_cov = list(f = sqrt(tc$f / v$f), l = sqrt(tc$l / v$l)),
    coverage = loo_mean(r$cover), coverage_cov = loo_mean(r$cover_cov), ci_width = loo_mean(r$ci_width),
    pct_c1 = loo_mean(r$pct_c1), xgap_c1 = loo_mean(r$xgap_c1), xgap_c2t = loo_mean(r$xgap_c2t),
    xgap_c1c2 = loo_mean(r$xgap_c1c2))
  out$bias_c1 <- loo_mean(r$bias_c1); out$bias_c2 <- loo_mean(r$bias_c2); out$d_err <- loo_mean(r$d_err)
  is_ <- loo_mean(r$isb); ii <- loo_mean(r$iisb)
  out$pct_red <- list(f = 100 * (1 - is_$f / ii$f), l = 100 * (1 - is_$l / ii$l))
  out$miss_var <- list(f = v$f - tc$f, l = v$l - tc$l)
  out$miss_var_rubin <- list(f = v$f - tv$f, l = v$l - tv$l)
  out$std_bias <- list(f = 100 * b$f / sqrt(v$f), l = 100 * b$l / sqrt(v$l))
  tq <- qt(0.975, r$df); tr <- loo_mean(tcorr)
  stopifnot(all(as.numeric(abs(q) <= tq * sqrt(r$tvar)) == r$cover),          # same interval as the engine's
            all(as.numeric(abs(q) <= tq * r$se_cov) == r$cover_cov))
  out$model_se_corr <- list(f = sqrt(tr$f), l = sqrt(tr$l))
  out$se_ratio_corr <- list(f = sqrt(tr$f / v$f), l = sqrt(tr$l / v$l))
  out$coverage_corr <- loo_mean(as.numeric(abs(q) <= tq * sqrt(tcorr)))
  out$becov <- loo_mean(as.numeric(abs(q - b$f) <= tq * sqrt(r$tvar)))
  out$becov_cov <- loo_mean(as.numeric(abs(q - b$f) <= tq * r$se_cov))
  out$becov_corr <- loo_mean(as.numeric(abs(q - b$f) <= tq * sqrt(tcorr)))
  na <- list(f = NA_real_, l = rep(NA_real_, n))
  out$bias_vs_or <- if (is.null(ror)) na else loo_mean(q - ror$q)
  if (is.null(rke)) { out$bias_vs_ke <- na; out$relprec_ke <- na } else {
    vk <- loo_var(rke$q)
    out$bias_vs_ke <- loo_mean(q - rke$q)
    out$relprec_ke <- list(f = vk$f / v$f - 1, l = vk$l / v$l - 1)   # (EmpSE_kelley/EmpSE_m)^2 - 1
  }
  out[MEAS]
}
jk_se <- function(l) { N <- length(l); sqrt((N - 1) / N * sum((l - mean(l))^2)) }

test <- "--test" %in% commandArgs(trailingOnly = TRUE)   # 3 bases only, then stop (development check)
cache_file <- file.path(cache_dir, if (test) "pass_test.rds" else "pass_full_v1_corr.rds")   # _corr: slope-scaled corrected SE
if (test || repass || !file.exists(cache_file)) {
  cols <- c("rep", "q", "tvar", "df", "se_cov", "cover", "cover_cov", "ci_width", "pct_c1", "xgap_c1", "xgap_c2t", "xgap_c1c2",
            "bias_c1", "bias_c2", "d_err", "isb", "iisb")
  keys <- unique(s[method == "X" | evidence, ..KEYV]); keys[, k := .I]
  s_k <- merge(s, keys, by = KEYV, all.x = TRUE)
  M <- length(MEAS)
  acc_n <- matrix(0L, nrow(keys), M, dimnames = list(NULL, MEAS))
  acc_f <- matrix(0, nrow(keys), M, dimnames = list(NULL, MEAS))
  acc_l <- array(0, c(nrow(keys), NREP, M), dimnames = list(NULL, NULL, MEAS))
  link <- c(bias = 0, rmse = 0, emp_se = 0, model_se = 0, model_se_cov = 0, se_ratio = 0, se_ratio_cov = 0,
            coverage = 0, coverage_cov = 0, ci_width = 0, pct_c1 = 0, xgap_c1 = 0, xgap_c2t = 0, xgap_c1c2 = 0,
            bias_c1 = 0, bias_c2 = 0, d_err = 0, pct_red = 0)
  pr <- list(); bases <- sort(unique(s$base_id)); if (test) bases <- bases[1:3]
  for (bi in seq_along(bases)) {
    sb <- s_k[base_id == bases[bi] & avail == TRUE]
    R <- lapply(sb$id, function(i) {
      r <- readRDS(ck(i))$reps
      stopifnot(nrow(r) == NREP, all(r$id == i), identical(as.integer(r$rep), 1:NREP))
      as.list(r[cols])
    })
    names(R) <- sb$id
    for (j in seq_len(nrow(sb))) {
      row <- sb[j]; r <- R[[as.character(row$id)]]
      orid <- if (row$method == "X") NA else sb[method == "X" & dmodel == row$dmodel]$id
      keid <- if (row$method %in% c("W", "contam")) sb[method == "kelley" & dmodel == row$dmodel & err == row$err & rho == row$rho]$id else integer(0)
      stopifnot(length(orid) == 1, length(keid) <= 1)
      ror <- if (is.na(orid)) NULL else R[[as.character(orid)]]
      rke <- if (length(keid) == 1) R[[as.character(keid)]] else NULL
      st <- setting_stats(r, ror, rke, tcorr_of(row$v6_path, r))
      for (m in names(link)) link[m] <- max(link[m], abs(st[[m]]$f - row[[m]]), na.rm = TRUE)
      if (row$method != "X") {
        d <- r$q - ror$q
        pr[[length(pr) + 1]] <- list(id = row$id, or_diff = mean(d), or_mcse = sd(d) / sqrt(NREP),
          ke_diff = st$bias_vs_ke$f, ke_mcse = jk_se(st$bias_vs_ke$l),
          ke_cor = if (is.null(rke)) NA_real_ else cor(r$q, rke$q),
          relprec_ke = st$relprec_ke$f, relprec_mcse = jk_se(st$relprec_ke$l),
          miss_var = st$miss_var$f, miss_var_mcse = jk_se(st$miss_var$l))
      }
      if (!is.na(row$k)) for (m in MEAS) if (!is.na(st[[m]]$f)) {
        acc_n[row$k, m] <- acc_n[row$k, m] + 1L
        acc_f[row$k, m] <- acc_f[row$k, m] + st[[m]]$f
        acc_l[row$k, , m] <- acc_l[row$k, , m] + st[[m]]$l
      }
    }
    if (bi %% 18 == 0) cat(format(Sys.time(), "%H:%M:%S"), "base", bi, "of", length(bases), "\n")
  }
  saveRDS(list(keys = keys, n = acc_n, f = acc_f, l = acc_l, paired = rbindlist(pr), link = link), cache_file)
}
P <- readRDS(cache_file)
P$keys[, g2lab := sub("\\.0$", "", g2lab)]   # caches written before the as.character fix had "0.0", "1.0"
stopifnot(all(P$keys$g2lab %in% c("0", "0.5", "1", "n/a")))
cat("link test, max |from reps - settings_summary| per measure:\n"); print(signif(P$link, 2))
stopifnot(all(P$link < 1e-10))
if (test) { cat("test pass done in", format(round(difftime(Sys.time(), t0, units = "secs"))), "\n"); quit(save = "no") }
s <- merge(s, P$paired, by = "id", all.x = TRUE)
stopifnot(all(!is.na(s[method != "X" & avail == TRUE]$or_diff)))
orb <- s[method == "X", .(base_id, dmodel, bias_or = bias)]
s <- merge(s, orb, by = c("base_id", "dmodel"), all.x = TRUE)
stopifnot(max(abs(s[method != "X" & avail == TRUE, or_diff - (bias - bias_or)])) < 1e-12)
s[, within2 := abs(or_diff) <= 2 * or_mcse]      # bias indistinguishable from the benchmark's (ADEMP rule, clarified)

# Pool keys into cells: value = mean over settings; mcse = jackknife over replications.
agg <- function(by, filter = TRUE) {
  K <- P$keys[eval(substitute(filter), P$keys, parent.frame())]
  rbindlist(lapply(split(K$k, K[, ..by], drop = TRUE, sep = "\r"), function(ks) {
    n <- colSums(P$n[ks, , drop = FALSE]); f <- colSums(P$f[ks, , drop = FALSE])
    l <- apply(P$l[ks, , , drop = FALSE], c(2, 3), sum)
    val <- f / n; se <- vapply(seq_along(MEAS), function(m) if (n[m] > 0) jk_se(l[, m] / n[m]) else NA_real_, 0)
    c(as.list(K[k == ks[1], ..by]), list(n_set = n[["bias"]]), as.list(val), setNames(as.list(se), paste0("mcse_", MEAS)))
  }))
}

# ---------------------------------------------------------------------------------------------
# 2. Tables (analysis/tables): value (MCSE)
# ---------------------------------------------------------------------------------------------
vm <- function(v, se, d = 3) ifelse(is.na(v), "", sprintf(paste0("%.", d, "f (%.", d, "f)"), v, se))
md <- function(dt) {
  dt <- copy(dt)
  for (j in intersect(c("rho", "s2t", "a", "g2"), names(dt))) if (is.double(dt[[j]])) set(dt, j = j, value = sub("^-", "−", format(dt[[j]])))
  if ("n_set" %in% names(dt)) dt[, n_set := as.integer(n_set)]
  for (j in names(dt)) if (is.double(dt[[j]])) set(dt, j = j, value = formatC(dt[[j]], format = "f", digits = 3))
  for (j in intersect(c("method", "dmodel", "err"), names(dt))) {          # paper labels (analysis/labels.R)
    v <- as.character(dt[[j]]); m <- LAB[[j]][v]; set(dt, j = j, value = ifelse(is.na(m), v, m))
  }
  setnames(dt, names(dt), ifelse(names(dt) %in% names(LAB_COL), LAB_COL[names(dt)], names(dt)))
  c(paste("|", paste(names(dt), collapse = " | "), "|"), paste("|", paste(rep("---", ncol(dt)), collapse = " | "), "|"),
    apply(dt, 1, function(r) paste("|", paste(trimws(r), collapse = " | "), "|")), "")
}
mlev <- c("X", "W", "kelley", "contam")
wl <- function(x, f) writeLines(fix_terms(x), f, useBytes = FALSE)   # tables: paper terms in notes and headings
ord <- function(d) {                          # method (X, W, kelley, contam), err, rho descending, a
  d <- copy(d); d[, mo_ := match(as.character(method), mlev)]
  cols <- intersect(c("mo_", "err", "rho", "a"), names(d))
  setorderv(d, cols, ifelse(cols == "rho", -1L, 1L)); d[, mo_ := NULL]; d
}
rule_share <- function(by, filter) s[eval(filter) & (evidence), .(within2 = sprintf("%d/%d", sum(within2), .N)), by = by]
head_note <- c(sprintf("Generated %s by analysis/analyze_full_v1.R (R %s) from results/full_v1 (13,284 settings, 500 replications, J = 50, seed 2008).",
                       format(Sys.time(), "%Y-%m-%d %H:%M"), getRversion()),
               "Value (MCSE). A cell is a mean over settings (B, s2t, Nc1/Nt; g2 for W; d1 = .5 and 1 in d1 > 0); its MCSE is a jackknife over the 500 replications (the settings share random numbers). Unavailable and contam_noop settings are left out. Signed bias is never averaged over a. Oracle (X) SE ratios and coverage are not interpreted (ADEMP).", "")
main_tab <- function(d) {
  d <- ord(d)
  d[, .(method, err, rho, a, n_set, bias = vm(bias, mcse_bias), abs_bias = vm(abs_bias, mcse_abs_bias),
        std_bias = vm(std_bias, mcse_std_bias, 1),
        rmse = vm(rmse, mcse_rmse), emp_se = vm(emp_se, mcse_emp_se), model_se = vm(model_se, mcse_model_se),
        model_se_cov = vm(model_se_cov, mcse_model_se_cov), model_se_corr = vm(model_se_corr, mcse_model_se_corr),
        relerr_modse = vm(se_ratio - 1, mcse_se_ratio), relerr_modse_cov = vm(se_ratio_cov - 1, mcse_se_ratio_cov),
        relerr_modse_corr = vm(se_ratio_corr - 1, mcse_se_ratio_corr), coverage = vm(coverage, mcse_coverage),
        coverage_cov = vm(coverage_cov, mcse_coverage_cov), coverage_corr = vm(coverage_corr, mcse_coverage_corr),
        ci_width = vm(ci_width, mcse_ci_width),
        pct_c1 = vm(pct_c1, mcse_pct_c1))]
}
byc <- c("method", "err", "rho", "a")
T1 <- c("# T1. Main results, d1 = 0, by method, err, rho and a", "", head_note,
        "relerr_modse = SE ratio - 1 (Rubin); _cov with the C1-reuse covariance term; _corr the corrected SE (C1-reuse term + group-mean term scaled by the squared score slope of the d model; equal to _cov for W and X). std_bias = 100 bias / EmpSE. within2: conditions whose bias is within 2 MCSE of the benchmark's, using the MCSE of the paired difference (count/total).", "")
for (dm in c("sr08", "dx")) {
  d <- agg(c(byc, "dmodel"), d1grp == "d1 = 0" & dmodel == dm)
  d <- merge(main_tab(d), rule_share(byc, quote(d1grp == "d1 = 0" & dmodel == dm)), by = byc, all.x = TRUE)
  T1 <- c(T1, sprintf("## %s d model%s", dm, if (dm == "sr08") " (main at d1 = 0)" else ""), "", md(ord(d)))
}
wl(T1, file.path(tab_dir, "T1_main_d1eq0.md"))

T2 <- c("# T2. Main results, d1 > 0 (d1 = .5 and 1 pooled), by d model, method, err, rho and a", "", head_note,
        "dx is the main d model at d1 > 0; sr08 shows the extrapolation bias. Columns as T1.", "")
for (dm in c("dx", "sr08")) {
  d <- agg(c(byc, "dmodel"), d1grp == "d1 > 0" & dmodel == dm)
  d <- merge(main_tab(d), rule_share(byc, quote(d1grp == "d1 > 0" & dmodel == dm)), by = byc, all.x = TRUE)
  T2 <- c(T2, sprintf("## %s d model", dm), "", md(ord(d)))
}
wl(T2, file.path(tab_dir, "T2_main_d1gt0.md"))

T3 <- c("# T3. Curved outcome with unequal variances (a = .5, s2t = 1.5)", "", head_note,
        "bias_vs_oracle: paired difference method - oracle (jackknife MCSE over the pooled settings).", "")
for (p in list(c("d1 = 0", "sr08"), c("d1 = 0", "dx"), c("d1 > 0", "dx"), c("d1 > 0", "sr08"))) {
  d <- agg(c("method", "err", "rho"), a == 0.5 & s2t == 1.5 & d1grp == p[1] & dmodel == p[2])
  d <- ord(d)[, .(method, err, rho, n_set, bias = vm(bias, mcse_bias), bias_vs_oracle = vm(bias_vs_or, mcse_bias_vs_or),
                  rmse = vm(rmse, mcse_rmse), emp_se = vm(emp_se, mcse_emp_se), coverage_rubin = vm(coverage, mcse_coverage),
                  coverage_corr = vm(coverage_corr, mcse_coverage_corr))]
  d <- merge(d, rule_share(c("method", "err", "rho"), bquote(a == 0.5 & s2t == 1.5 & d1grp == .(p[1]) & dmodel == .(p[2]))),
             by = c("method", "err", "rho"), all.x = TRUE)
  T3 <- c(T3, sprintf("## %s, %s d model", p[1], p[2]), "", md(ord(d)))
}
wl(T3, file.path(tab_dir, "T3_curved_unequal.md"))

cnt <- s[method == "contam", .(settings = .N, not_available = sum(!avail), contam_noop = sum(avail & contam_noop),
                               evidence = sum(evidence), nu2max = if (all(is.finite(nu2max))) sprintf("%.3f", max(nu2max)) else "Inf"),
         by = .(err, rho, s2t)][order(err, -rho, s2t)]
wl(c("# T4. Contamination: availability and contam_noop, by err, rho and s2t", "",
             "Each err x rho x s2t cell has 108 contam settings (the 54 SR08 bases with that s2t x 2 d models). nu2max = largest added error variance nu_g^2 over T, C1, C2 (Inf = not available: some group's true-score variance is below the target posterior variance). contam_noop: all nu_g^2 = 0 (contam = kelley exactly).", "",
             md(cnt), sprintf("Totals: %d contam settings, %d not available, %d contam_noop, %d evidence.",
                              sum(cnt$settings), sum(cnt$not_available), sum(cnt$contam_noop), sum(cnt$evidence))),
           file.path(tab_dir, "T4_contam_availability.md"))

T5 <- c("# T5. Conditions whose bias is indistinguishable from the benchmark's", "",
        "Per SR08 setting and d model: |bias_method - bias_oracle| <= 2 MCSE of the paired difference method - oracle over the 500 replications. Count of such settings / settings (contam: available settings with added noise only). Main d models: sr08 at d1 = 0, dx at d1 > 0.", "")
for (p in list(c("d1 = 0", "sr08"), c("d1 > 0", "dx"), c("d1 = 0", "dx"), c("d1 > 0", "sr08"))) {
  d <- dcast(s[d1grp == p[1] & dmodel == p[2] & evidence, .(cell = sprintf("%d/%d", sum(within2), .N)), by = .(method, err, rho, a)],
             method + err + rho ~ a, value.var = "cell")
  setnames(d, c("-0.5", "0", "0.5"), c("a = -.5", "a = 0", "a = .5"), skip_absent = TRUE)
  T5 <- c(T5, sprintf("## %s, %s d model", p[1], p[2]), "", md(ord(d)))
}
T5 <- c(T5, "## Overall, main d models", "",
        md(ord(s[evidence & ((d1grp == "d1 = 0" & dmodel == "sr08") | (d1grp == "d1 > 0" & dmodel == "dx")),
                 .(settings = .N, within2 = sum(within2), share = mean(within2)), by = .(method, err)])))
wl(T5, file.path(tab_dir, "T5_bias_vs_benchmark.md"))

T6 <- c("# T6. Paired comparisons between methods (vs kelley, same base setting, err, rho, d model)", "", head_note,
        "bias_vs_kelley: paired bias difference. relprec: relative change in precision vs kelley, (EmpSE_kelley/EmpSE_method)^2 - 1 (negative = less precise than kelley; Morris et al. 2019).", "")
for (p in list(c("d1 = 0", "sr08"), c("d1 > 0", "dx"))) {
  d <- agg(c("method", "err", "rho", "a"), method %in% c("W", "contam") & d1grp == p[1] & dmodel == p[2])
  T6 <- c(T6, sprintf("## %s, %s d model, by a", p[1], p[2]), "",
          md(ord(d)[, .(method, err, rho, a, n_set, bias_vs_kelley = vm(bias_vs_ke, mcse_bias_vs_ke), relprec = vm(relprec_ke, mcse_relprec_ke))]))
  d <- agg(c("method", "err", "rho", "s2t"), method == "contam" & d1grp == p[1] & dmodel == p[2])
  d <- d[order(err, -rho, s2t)]
  T6 <- c(T6, sprintf("## contam vs kelley, %s, %s d model, by s2t (pooled over a for precision only; signed bias by a is above)", p[1], p[2]), "",
          md(d[, .(err, rho, s2t, n_set, rmse_contam = vm(rmse, mcse_rmse), relprec = vm(relprec_ke, mcse_relprec_ke),
                   se_ratio_corr = vm(se_ratio_corr, mcse_se_ratio_corr), coverage_corr = vm(coverage_corr, mcse_coverage_corr))]))
}
wl(T6, file.path(tab_dir, "T6_paired_methods.md"))

# T7. Ranking on the primary measures (ADEMP: % ISB reduction is not used for ranking).
rk <- s[evidence & ((d1grp == "d1 = 0" & dmodel == "sr08") | (d1grp == "d1 > 0" & dmodel == "dx"))]
rk[, grp := paste(base_id, err, rho, dmodel)]
rk <- rk[grp %in% rk[, .(ok = all(c("W", "kelley", "contam") %in% method)), by = grp][ok == TRUE]$grp]
rank_tab <- rbindlist(lapply(c("0", "0.5", "1"), function(gg) {
  r <- rk[(method == "W" & g2lab == gg) | method != "W"]
  r[, `:=`(r_abs = frank(abs_bias, ties.method = "min"), r_rmse = frank(rmse, ties.method = "min")), by = grp]
  r[, .(g2_of_W = gg, groups = uniqueN(grp), first_abs_bias = mean(r_abs == 1), first_rmse = mean(r_rmse == 1)), by = .(d1grp, err, rho, method)]
}))
wl(c("# T7. Ranking on the primary measures", "",
             "Per SR08 setting x err x rho x main d model, W (at one g2), kelley and contam ranked by |bias| and by RMSE; share of setting groups in which each method ranks first. Only groups where all three are evidence (contam available, not noop).", "",
             md(rank_tab[order(d1grp, g2_of_W, err, -rho, match(method, mlev))])), file.path(tab_dir, "T7_ranking.md"))

# ---------------------------------------------------------------------------------------------
# 3. Figures (analysis/figures, 300 dpi): oracle grey, W red, kelley blue, contam green; dx solid, sr08 dashed
# ---------------------------------------------------------------------------------------------
pal <- c(X = "grey45", W = "#D7301F", kelley = "#2166AC", contam = "#1B9E77")
lty <- c(dx = "solid", sr08 = "dashed")
th <- theme_bw(base_size = 9) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), strip.background = element_rect(fill = "grey95"))
alab <- labeller(a = lab_a, err = as_labeller(function(x) stringr::str_wrap(LAB$err[x], 16)), dmodel = as_labeller(LAB$dmodel), method = as_labeller(LAB$method), se_type = label_wrap_gen(14), .default = label_value)
# Every figure: 6.5 in wide (a letter/A4 text block), at most 8.5 in high, 9 pt text; no title in the
# image (captions and Notes are in the report). w is ignored and kept only for the call sites.
save <- function(g, f, w = NULL, h = 6)
  ggsave(file.path(fig_dir, f), g + labs(title = NULL, subtitle = NULL), width = 6.5, height = min(h, 8.5), dpi = 300)
partial_shape <- scale_shape_manual(values = c(`FALSE` = 16, `TRUE` = 1), guide = "none")   # hollow: contaminated Kelley at rho .6 (only the available conditions)
dodge <- position_dodge(width = 0.012)        # small horizontal offset for legibility (captions say so)
with_oracle <- function(d) {                 # oracle (err "none") drawn at rho = 1 in each err panel
  o <- d[method == "X"]; rbind(d[method != "X"], rbind(copy(o)[, err := "common"], copy(o)[, err := "equal"]))
}
vs_rho <- function(d, y, se, ylab, title, sub, href = NULL) {
  d <- copy(d); d[, `:=`(yv = get(y), lo = get(y) - 2 * get(se), hi = get(y) + 2 * get(se))]
  d[, partial := method == "contam" & rho == 0.6][, method := factor(method, mlev)]
  g <- ggplot(d, aes(rho, yv, colour = method, linetype = dmodel, group = interaction(method, dmodel)))
  if (!is.null(href)) g <- g + geom_hline(yintercept = href, colour = "black", linewidth = 0.3)
  g + geom_line(position = dodge, linewidth = 0.4) + geom_point(aes(shape = partial), position = dodge, size = 1.1) + partial_shape +
    geom_errorbar(aes(ymin = lo, ymax = hi), position = dodge, width = 0.02, linewidth = 0.35, linetype = "solid") +
    facet_grid(a ~ err, labeller = alab, scales = "free_y") + scale_colour_manual(values = pal, labels = LAB$method) +
    scale_linetype_manual(values = lty, labels = LAB$dmodel) + scale_x_reverse(breaks = c(1, .9, .8, .7, .6)) +
    labs(x = LAB$rho_b, y = ylab, title = title, subtitle = sub, colour = "method", linetype = "d model") + th +
    guides(colour = guide_legend(nrow = 2), linetype = guide_legend(nrow = 2))
}
cellsub <- "mean over settings in the cell; bars +/- 2 MCSE (jackknife over replications)"

c0 <- with_oracle(agg(c("method", "err", "rho", "a", "dmodel"), d1grp == "d1 = 0"))
cp <- with_oracle(agg(c("method", "err", "rho", "a", "dmodel"), d1grp == "d1 > 0"))
save(vs_rho(c0, "bias", "mcse_bias", LAB$att, "F1. Bias by reliability, d1 = 0", cellsub, 0), "F01_bias_d1eq0.png")
save(vs_rho(cp, "bias", "mcse_bias", LAB$att, "F2. Bias by reliability, d1 > 0 (d1 = .5, 1): sr08 vs dx d model", cellsub, 0), "F02_bias_d1gt0.png")
save(vs_rho(c0, "rmse", "mcse_rmse", "RMSE", "F4. RMSE by reliability, d1 = 0", cellsub), "F04_rmse_d1eq0.png")
save(vs_rho(cp, "rmse", "mcse_rmse", "RMSE", "F4b. RMSE by reliability, d1 > 0", cellsub), "F04b_rmse_d1gt0.png")

two_se <- function(d, v1, s1, v2, s2, v3 = NULL, s3 = NULL) {      # one row per model SE (Rubin, + C1 reuse, + group mean)
  out <- rbind(copy(d)[, `:=`(se_type = LAB$se[["rubin"]], yv = get(v1), sev = get(s1))], copy(d)[, `:=`(se_type = LAB$se[["cov"]], yv = get(v2), sev = get(s2))])
  if (!is.null(v3)) out <- rbind(out, copy(d)[, `:=`(se_type = LAB$se[["corr"]], yv = get(v3), sev = get(s3))])
  out[, se_type := factor(se_type, unname(LAB$se))]
}
se_fig <- function(d, href, band, ylab, title) {
  d <- d[method != "X"]; d[, partial := method == "contam" & rho == 0.6][, method := factor(method, mlev)]
  g <- ggplot(d, aes(rho, yv, colour = method, linetype = dmodel, group = interaction(method, dmodel)))
  if (!is.null(band)) g <- g + annotate("rect", xmin = -Inf, xmax = Inf, ymin = href - band, ymax = href + band, alpha = 0.15)
  g + geom_hline(yintercept = href, linewidth = 0.3) + geom_line(position = dodge, linewidth = 0.4) + geom_point(aes(shape = partial), position = dodge, size = 1.1) + partial_shape +
    geom_errorbar(aes(ymin = yv - 2 * sev, ymax = yv + 2 * sev), position = dodge, width = 0.02, linewidth = 0.35, linetype = "solid") +
    facet_grid(a ~ err + se_type, labeller = alab) + scale_colour_manual(values = pal, labels = LAB$method) + scale_linetype_manual(values = lty, labels = LAB$dmodel) +
    scale_x_reverse(breaks = c(.9, .8, .7, .6)) +
    guides(colour = guide_legend(nrow = 2), linetype = guide_legend(nrow = 2)) +
    labs(x = LAB$rho, y = ylab, title = title, colour = "method", linetype = "d model",
         subtitle = paste0(cellsub, if (!is.null(band)) "; grey band: .95 +/- 2 MCSE of one setting (500 reps)" else "", ". Oracle not shown (not interpreted, ADEMP).")) + th
}
save(se_fig(two_se(c0, "coverage", "mcse_coverage", "coverage_cov", "mcse_coverage_cov", "coverage_corr", "mcse_coverage_corr"), 0.95, 2 * sqrt(.95 * .05 / NREP),
            "coverage of the 95% interval", "F5. Coverage, d1 = 0: Rubin's rules, with the C1-reuse term, corrected"), "F05_coverage_d1eq0.png", h = 6.5)
save(se_fig(two_se(c0, "se_ratio", "mcse_se_ratio", "se_ratio_cov", "mcse_se_ratio_cov", "se_ratio_corr", "mcse_se_ratio_corr"), 1, NULL,
            "SE ratio ModSE/EmpSE", "F6. SE ratio (SE shortfall), d1 = 0"), "F06_se_ratio_d1eq0.png", h = 6.5)
save(se_fig(two_se(cp, "se_ratio", "mcse_se_ratio", "se_ratio_cov", "mcse_se_ratio_cov", "se_ratio_corr", "mcse_se_ratio_corr"), 1, NULL,
            "SE ratio ModSE/EmpSE", "F6b. SE ratio, d1 > 0"), "F06b_se_ratio_d1gt0.png", h = 6.5)
# Appendix versions of F01 and F06 restricted to the conditions available at every rho for the
# contaminated Kelley score (variance in T = 1.5), so that rho .6 and .7 are comparable.
c15 <- with_oracle(agg(c("method", "err", "rho", "a", "dmodel"), d1grp == "d1 = 0" & s2t == 1.5))
save(vs_rho(c15, "bias", "mcse_bias", LAB$att, "F1 appendix", cellsub, 0), "F01_appendix_s2t15.png", h = 6.5)
save(se_fig(two_se(c15, "se_ratio", "mcse_se_ratio", "se_ratio_cov", "mcse_se_ratio_cov", "se_ratio_corr", "mcse_se_ratio_corr"), 1, NULL,
            "SE ratio ModSE/EmpSE", "F6 appendix"), "F06_appendix_s2t15.png", h = 6.5)

# F3. Nested-loop plot (Ruecker & Schwarzer 2014) of bias over the 162 SR08 bases per method.
base_ord <- unique(s[, .(base_id, d1, B, s2t, a, ratio)])[order(d1, B, s2t, a, ratio)][, x := .I]
nested <- function(rh, f) {
  d <- s[method == "X" | (rho == rh & evidence)]
  d <- d[, .(bias = mean(bias), mcse = mean(mcse_bias)), by = .(base_id, method, err, dmodel)]   # W: mean over g2; MCSE bound
  d <- with_oracle(d)
  d <- merge(CJ(base_id = base_ord$base_id, method = unique(d$method), err = c("common", "equal"), dmodel = c("dx", "sr08")),
             d, by = c("base_id", "method", "err", "dmodel"), all.x = TRUE)          # NA rows break the line at gaps
  d <- merge(d, base_ord, by = "base_id"); d[, method := factor(method, mlev)]
  rng <- d[, .(lo = min(bias - 2 * mcse, na.rm = TRUE), hi = max(bias + 2 * mcse, na.rm = TRUE)), by = .(err, dmodel)]
  fac <- c("d1", "B", "s2t", "a", "ratio")
  # Ladder labels (plotmath): factor and its levels, low to high; each step down = next higher level.
  lev <- sapply(fac, function(f) paste(sub("^-", "−", format(sort(unique(base_ord[[f]])), drop0trailing = TRUE, trim = TRUE)), collapse = " / "))
  facl <- c(d1 = 'delta[1]', B = '"B"', s2t = 'sigma[T]^2', a = '"a"', ratio = 'N[C1]/N[T]')
  facl <- setNames(sprintf('%s*": %s"', facl, lev[names(facl)]), names(facl))
  st <- rbindlist(lapply(seq_along(fac), function(i) {
    v <- base_ord[[fac[i]]]; sc <- (v - min(v)) / (max(v) - min(v))
    rbindlist(lapply(seq_len(nrow(rng)), function(k) data.table(err = rng$err[k], dmodel = rng$dmodel[k], x = base_ord$x,
      y = rng$lo[k] - (rng$hi[k] - rng$lo[k]) * (0.06 + 0.09 * (i - 1) + 0.06 * sc), fac = fac[i])))
  }))
  lab <- st[x == 1, .(y = max(y)), by = .(err, dmodel, fac)]
  g <- ggplot(d, aes(x, bias, colour = method)) + geom_hline(yintercept = 0, linewidth = 0.3) +
    geom_ribbon(aes(ymin = bias - 2 * mcse, ymax = bias + 2 * mcse, fill = method), colour = NA, alpha = 0.2) +
    geom_step(linewidth = 0.35, direction = "mid") +
    geom_step(data = d[method == "X"], linewidth = 0.7, direction = "mid") +   # benchmark on top, thicker
    geom_step(data = st, aes(x, y, group = fac), colour = "grey30", linewidth = 0.3, inherit.aes = FALSE, direction = "mid") +
    geom_text(data = lab, aes(x = 0, y = y, label = facl[fac]), hjust = 1, size = 2.3, parse = TRUE, inherit.aes = FALSE) +
    facet_grid(dmodel ~ err, scales = "free_y", labeller = alab) + scale_colour_manual(values = pal, labels = LAB$method) + scale_fill_manual(values = pal, labels = LAB$method) +
    scale_x_continuous(breaks = c(1, 54, 108, 162), expand = expansion(mult = c(0.30, 0.01))) + guides(colour = guide_legend(nrow = 2), fill = guide_legend(nrow = 2)) +
    labs(x = "condition (1–162); in the ladder below the lines, each step down = next higher level", y = LAB$att,
         title = sprintf("F3. Nested-loop plot of bias, rho = %s (oracle: rho = 1)", rh),
         subtitle = "162 conditions; each step down = next higher level") + th
  save(g, f, h = 7)
}
nested(0.7, "F03_nested_loop_rho07.png")
for (rh in c(0.9, 0.8, 0.6)) nested(rh, sprintf("F03_appendix_nested_loop_rho%02d.png", round(rh * 10)))

# F7, F8. Zip plot and distribution of the 500 estimates in the curved-outcome condition (a = .5, s2t = 1.5,
# rho = .7). One representative SR08 setting: d1 = 0, sr08 d model, B = 1, Nc1/Nt = 2; W at g2 = 0.
pc <- s[a == 0.5 & s2t == 1.5 & d1 == 0 & dmodel == "sr08" & B == 1 & ratio == 2 &
        (method == "X" | (rho == 0.7 & (method != "W" | g2lab == "0")))]
stopifnot(nrow(pc) == 7, all(pc$avail))
zr <- rbindlist(lapply(seq_len(nrow(pc)), function(i) {
  r <- as.data.table(readRDS(ck(pc$id[i]))$reps)[, .(rep, q, df, tvar, se_cov, cover, cover_cov)]
  r[, se_c := sqrt(tcorr_of(pc$v6_path[i], r))]                 # corrected SE
  r[, `:=`(method = pc$method[i], err = pc$err[i])]
}))
zr <- with_oracle(zr); zr[, method := factor(method, mlev)]
zr[, `:=`(lo = q - qt(0.975, df) * se_c, hi = q + qt(0.975, df) * se_c)][, cover_c := as.numeric(lo <= 0 & hi >= 0)]
zr[, z := abs(q) / se_c][, centile := frank(z) / .N, by = .(method, err)]
zcov <- zr[, .(cov = mean(cover_c), cov_r = mean(cover)), by = .(method, err)]
g <- ggplot(zr, aes(y = centile)) + geom_segment(aes(x = lo, xend = hi, yend = centile, colour = factor(cover_c, 0:1, c("misses 0", "covers 0"))), linewidth = 0.25) +
  geom_vline(xintercept = 0, linewidth = 0.3) + geom_hline(yintercept = 0.95, linetype = 2, linewidth = 0.3) +
  geom_text(data = zcov, aes(x = Inf, y = 0.05, label = sprintf("coverage %.3f\n(Rubin %.3f)", cov, cov_r)), hjust = 1.05, size = 2.2, lineheight = 0.9) +
  facet_grid(err ~ method, scales = "free_x", labeller = alab) + scale_colour_manual(values = c("misses 0" = "#D7301F", "covers 0" = "grey55")) +
  labs(x = "95% interval (corrected SE)", y = "fractional centile of |estimate| / SE", colour = NULL,
       title = "F7. Zip plot of the 500 intervals, a = .5, s2t = 1.5, rho = .7",
       subtitle = "one SR08 setting: d1 = 0, sr08 d model, B = 1, Nc1/Nt = 2; W at g2 = 0; oracle: rho = 1") + th
save(g, "F07_zip_curved_unequal.png", h = 6)
g <- ggplot(zr, aes(method, q, fill = method)) + geom_hline(yintercept = 0, linewidth = 0.3) +
  geom_violin(scale = "width", linewidth = 0.3, alpha = 0.6) + geom_boxplot(width = 0.12, outlier.size = 0.3, linewidth = 0.3, fill = "white") +
  facet_grid(. ~ err, labeller = alab) + scale_x_discrete(labels = function(x) stringr::str_wrap(LAB$method[x], 12)) + scale_fill_manual(values = pal, labels = LAB$method, guide = "none") +
  labs(x = NULL, y = "estimate of the ATT (true ATT = 0)", title = "F8. Distribution of the 500 estimates, a = .5, s2t = 1.5, rho = .7",
       subtitle = "same setting as F7") + th
save(g, "F08_estimates_curved_unequal.png", h = 4)

# F9. True-X gaps by leg vs rho (the mechanism). Matching does not involve Y, so the gaps are pooled over a, d1, d model.
gp <- with_oracle(agg(c("method", "err", "rho", "g2lab"), TRUE))
legs <- c(xgap_c1 = LAB$leg[["c1"]], xgap_c2t = LAB$leg[["c2t"]], xgap_c1c2 = LAB$leg[["c1c2"]])
gl <- rbindlist(lapply(names(legs), function(v) {
  d <- copy(gp); d[, `:=`(leg = legs[[v]], yv = d[[v]], sev = d[[paste0("mcse_", v)]])]; d
}))
gl[, leg := factor(leg, unname(legs))][, method := factor(method, mlev)]
gl[, g2lab := factor(g2lab, c("0", "0.5", "1", "n/a"))]
g <- ggplot(gl, aes(rho, yv, colour = method, shape = g2lab, group = interaction(method, g2lab))) + geom_hline(yintercept = 0, linewidth = 0.3) +
  geom_line(position = dodge, linewidth = 0.35) + geom_point(position = dodge, size = 1.1) +
  geom_errorbar(aes(ymin = yv - 2 * sev, ymax = yv + 2 * sev), position = dodge, width = 0.02, linewidth = 0.3) +
  facet_grid(leg ~ err, scales = "free_y", labeller = labeller(err = as_labeller(LAB$err), leg = label_wrap_gen(18))) + scale_colour_manual(values = pal, labels = LAB$method) + scale_shape_manual(values = c("0" = 16, "0.5" = 17, "1" = 15, "n/a" = 1)) +
  scale_x_reverse(breaks = c(1, .9, .8, .7, .6)) +
  guides(colour = guide_legend(nrow = 2)) +
  labs(x = LAB$rho_b, y = "mean true-X gap", shape = paste0(LAB$g2, " (observed W)"), colour = "method",
       title = "F9. True-X gaps by leg (mechanism), pooled over a, d1 and d model", subtitle = cellsub) + th + theme(legend.box = "vertical")
save(g, "F09_xgaps_by_leg.png", h = 7)

# F10. Paired bias difference vs the oracle, every setting, flagged by the 2-MCSE rule.
d <- s[evidence & ((d1grp == "d1 = 0" & dmodel == "sr08") | (d1grp == "d1 > 0" & dmodel == "dx"))]
d[, panel := paste0(fix_terms(d1grp), ", ", LAB$dmodel[dmodel])][, method := factor(method, mlev)]
d[, xr := frank(or_diff, ties.method = "first") / .N, by = .(method, panel)]
g <- ggplot(d, aes(xr, or_diff, colour = within2)) + geom_hline(yintercept = 0, linewidth = 0.3) +
  geom_linerange(aes(ymin = or_diff - 2 * or_mcse, ymax = or_diff + 2 * or_mcse), linewidth = 0.15, alpha = 0.5) +
  geom_point(size = 0.2) + facet_grid(method ~ panel, scales = "free_y", labeller = labeller(method = as_labeller(function(x) sub(" (", "\n(", LAB$method[x], fixed = TRUE)))) +
  scale_colour_manual(values = c(`TRUE` = "#1B9E77", `FALSE` = "#D7301F"), labels = c(`TRUE` = "within 2 paired MCSE of the benchmark", `FALSE` = "outside")) +
  labs(x = "conditions ranked by the difference (fraction)", y = "bias − benchmark bias (paired), ± 2 MCSE", colour = NULL,
       title = "F10. Paired bias difference vs the oracle, every setting (main d models)", subtitle = "flagged: bias differs from the oracle's by more than 2 MCSE of the paired difference") + th
save(g, "F10_paired_vs_oracle.png", h = 7.5)

# F11. Contamination precision cost vs nu^2.
d <- s[method == "contam" & avail & !contam_noop & ((d1grp == "d1 = 0" & dmodel == "sr08") | (d1grp == "d1 > 0" & dmodel == "dx"))]
d[, panel := paste0(fix_terms(d1grp), ", ", LAB$dmodel[dmodel])]
xmax <- max(d$nu2max) * 1.6
na_lab <- s[method == "contam" & !avail, .N, by = .(err, rho, s2t)][, paste0(err, " rho ", rho, " s2t ", s2t, collapse = "; ")]
g <- ggplot(d, aes(nu2max, relprec_ke, colour = factor(rho), shape = factor(s2t))) +
  annotate("rect", xmin = max(d$nu2max) * 1.15, xmax = Inf, ymin = -Inf, ymax = Inf, alpha = 0.15) +
  annotate("text", x = max(d$nu2max) * 1.3, y = 0, label = 'atop("not available", "("*nu^2*" infinite)")', parse = TRUE, angle = 90, size = 2.3) +
  geom_hline(yintercept = 0, linewidth = 0.3) +
  geom_errorbar(aes(ymin = relprec_ke - 2 * relprec_mcse, ymax = relprec_ke + 2 * relprec_mcse), width = 0, linewidth = 0.25, alpha = 0.6) +
  geom_point(size = 0.8) + facet_grid(panel ~ err, labeller = labeller(err = as_labeller(LAB$err))) + scale_x_log10(limits = c(NA, xmax)) +
  scale_colour_manual(values = c(`0.6` = "#E69F00", `0.7` = "#CC79A7", `0.8` = "#56B4E9", `0.9` = "#009E73")) +
  labs(x = quote("largest added error variance "*nu^2*" (log scale)"),
       y = quote("relative precision, ("*EmpSE[Kelley]*" / "*EmpSE["noise-equalized"]*")"^2*" − 1"),
       colour = "ρ", shape = quote(sigma[T]^2), title = "F11. Precision cost of contamination vs nu^2 (each setting, +/- 2 MCSE)",
       subtitle = paste("not available:", na_lab)) + th
# In the sans font nu looks like v: plotmath Greek is drawn in the "symbol" font, so for this figure only that
# font is mapped to a serif face (Cambria, else Times New Roman); the rest of the text stays sans.
serif <- Filter(function(p) nzchar(p) && file.exists(p), sapply(c("Cambria", "Times New Roman"), function(f) systemfonts::match_fonts(f)$path))
if (length(serif)) systemfonts::register_font("symbol", plain = serif[[1]])
save(g, "F11_contam_cost_vs_nu2.png", h = 6.5)
if (length(serif)) systemfonts::clear_registry()

# F12. C2 location (W only): bias and twin gaps vs g2.
w <- agg(c("err", "rho", "g2lab", "a"), method == "W" & d1grp == "d1 = 0" & dmodel == "sr08")
w2 <- agg(c("err", "rho", "g2lab"), method == "W" & d1grp == "d1 = 0" & dmodel == "sr08")
fl <- rbind(w[, .(err, rho, g2 = as.numeric(g2lab), row = paste0("bias, ", lab_a(a)), yv = bias, sev = mcse_bias)],
            w2[, .(err, rho, g2 = as.numeric(g2lab), row = "true-X gap, C2 matches of treated units", yv = xgap_c2t, sev = mcse_xgap_c2t)],
            w2[, .(err, rho, g2 = as.numeric(g2lab), row = "true-X gap, C1 units and their C2 matches", yv = xgap_c1c2, sev = mcse_xgap_c1c2)])
fl[, row := factor(row, c(paste0("bias, ", lab_a(c(-0.5, 0, 0.5))), "true-X gap, C2 matches of treated units", "true-X gap, C1 units and their C2 matches"))]
g <- ggplot(fl, aes(g2, yv, colour = factor(rho), group = rho)) + geom_hline(yintercept = 0, linewidth = 0.3) +
  geom_line(linewidth = 0.4, position = position_dodge(width = 0.05)) + geom_point(size = 1, position = position_dodge(width = 0.05)) +
  geom_errorbar(aes(ymin = yv - 2 * sev, ymax = yv + 2 * sev), width = 0.03, linewidth = 0.3, position = position_dodge(width = 0.05)) +
  facet_grid(row ~ err, scales = "free_y", labeller = labeller(err = as_labeller(LAB$err), row = label_wrap_gen(16))) + scale_x_continuous(breaks = c(0, .5, 1)) +
  scale_colour_manual(values = c(`0.6` = "#E69F00", `0.7` = "#CC79A7", `0.8` = "#56B4E9", `0.9` = "#009E73")) +
  labs(x = paste0(LAB$g2, " (0 = at C1, 1 = at T)"), y = NULL, colour = "ρ",
       title = "F12. C2 location, W only, d1 = 0, sr08 d model: bias and true-X twin gaps", subtitle = cellsub) + th
save(g, "F12_c2_location_W.png", h = 8)

# ---------------------------------------------------------------------------------------------
# 4. Added analyses: bias by leg (aims 1-2), error in d (secondary estimand),
#    % ISB reduction (comparability with SR08), and the source of the SE shortfall.
# ---------------------------------------------------------------------------------------------
panels2 <- list(c("d1 = 0", "sr08"), c("d1 > 0", "dx"), c("d1 > 0", "sr08"))
byl <- c("method", "g2lab", "err", "rho", "a")
ordl <- function(d) { d <- ord(d); d }

T8 <- c("# T8. Bias by leg: C1 pairs and C2 matches (aims 1 and 2)", "", head_note,
        "bias = bias_c1 + bias_c2 exactly: bias_c1 = sum over C1 pairs of (Y_T - Y_C1) / N_T; bias_c2 = the rest (treated units matched in C2, including the estimated d). g2 = C2 location (W only; 0 = at C1, 1 = at T). pct_c1 = share of treated units matched in C1.", "")
for (p in panels2) {
  d <- ordl(agg(byl, d1grp == p[1] & dmodel == p[2]))
  T8 <- c(T8, sprintf("## %s, %s d model", p[1], p[2]), "",
          md(d[, .(method, g2 = g2lab, err, rho, a, n_set, bias = vm(bias, mcse_bias), bias_c1 = vm(bias_c1, mcse_bias_c1),
                   bias_c2 = vm(bias_c2, mcse_bias_c2), pct_c1 = vm(pct_c1, mcse_pct_c1))]))
}
wl(T8, file.path(tab_dir, "T8_bias_by_leg.md"))

T9 <- c("# T9. Secondary estimand: error of d at the C2 matches of treated units", "", head_note,
        "d_err = mean imputed d minus the true d0 + d1 X averaged over the C2 matches of treated units (replications with no such match are skipped).", "")
for (p in panels2) {
  d <- ordl(agg(c("method", "err", "rho", "a"), d1grp == p[1] & dmodel == p[2]))
  T9 <- c(T9, sprintf("## %s, %s d model", p[1], p[2]), "", md(d[, .(method, err, rho, a, n_set, d_err = vm(d_err, mcse_d_err))]))
}
wl(T9, file.path(tab_dir, "T9_d_error.md"))

vm1 <- function(v, se) ifelse(is.na(v), "", sprintf("%.1f (%.1f)", v, se))
T10 <- c("# T10. Percent reduction in ISB (comparability with Stuart & Rubin, 2008)", "", head_note,
         "pct_red = 100 (1 - mean ISB / mean IISB) per setting, then averaged over the cell; MCSE by the jackknife. Not used for ranking (ADEMP): it can be high when biases offset (d1 > 0, sr08 d model).", "")
for (p in panels2) {
  d <- dcast(ordl(agg(c("method", "err", "rho", "a"), d1grp == p[1] & dmodel == p[2]))[, .(method, err, rho, a, v = vm1(pct_red, mcse_pct_red))],
             method + err + rho ~ a, value.var = "v")
  setnames(d, c("-0.5", "0", "0.5"), c("a = -.5", "a = 0", "a = .5"), skip_absent = TRUE)
  T10 <- c(T10, sprintf("## %s, %s d model", p[1], p[2]), "", md(ord(d)))
}
wl(T10, file.path(tab_dir, "T10_pct_isb_reduction.md"))

# SE shortfall (pred_var is defined in section 0). Test: observed miss_var = EmpSE^2 - ModSE_cov^2
# against pred_var.
T11 <- c("# T11. Source of the SE shortfall: variance missed by the model SE vs the predicted group-mean term", "", head_note,
         "miss_var = EmpSE^2 - ModSE_cov^2 (variance of the estimate not covered by the model SE with the C1-reuse term). pred_var = sum over T and C1 of ee_g^2 / ((v_g + ee_g) N_g): the variance of the shift shared by all units of a group because Kelley scores shrink toward the SAMPLE group mean of W (exact for the linear outcome, a = 0; at a = -.5, .5 the outcome slope rescales it). W and X: pred_var = 0. Values x 1000.", "")
for (p in list(c("d1 = 0", "sr08"), c("d1 = 0", "dx"), c("d1 > 0", "dx"))) {
  d <- ordl(agg(c("method", "err", "rho", "a"), method != "X" & d1grp == p[1] & dmodel == p[2]))
  pv <- s[evidence & d1grp == p[1] & dmodel == p[2], .(pred_var = mean(pred_var)), by = .(method, err, rho, a)]
  d <- ordl(merge(d, pv, by = c("method", "err", "rho", "a")))
  T11 <- c(T11, sprintf("## %s, %s d model", p[1], p[2]), "",
           md(d[, .(method, err, rho, a, n_set, miss_var_x1000 = vm(1000 * miss_var, 1000 * mcse_miss_var),
                    pred_var_x1000 = sprintf("%.3f", 1000 * pred_var), se_ratio_cov = vm(se_ratio_cov, mcse_se_ratio_cov))]))
}
fit <- s[evidence & a == 0 & d1 == 0 & method %in% c("kelley", "contam")]
fit_txt <- fit[, .(settings = .N, mean_miss_x1000 = 1000 * mean(miss_var), mean_pred_x1000 = 1000 * mean(pred_var),
                   slope_obs_on_pred = coef(lm(miss_var ~ 0 + pred_var))[[1]], cor = cor(miss_var, pred_var)), by = .(method, dmodel)]
T11 <- c(T11, "## Fit at a = 0, d1 = 0 (linear outcome), per setting", "",
         "slope_obs_on_pred: least-squares slope of miss_var on pred_var through the origin (1 = the group-mean term accounts for the missed variance).", "",
         md(fit_txt[order(dmodel, match(method, mlev))]))
wl(T11, file.path(tab_dir, "T11_se_shortfall_source.md"))

# T12. Three model SEs: Rubin's rules (T), with the C1-reuse term (T_cov), and corrected (T_cov +
# beta^2 x group-mean term, per replication). SE ratio, coverage, rejection rate of H0: ATT = 0 at the 5% level
# (= 1 - coverage, since the true ATT is 0) and bias-eliminated coverage, each with its MCSE.
T12 <- c("# T12. Model SE, coverage and rejection rate with three variance estimates", "", head_note,
         "Three model variances: Rubin's rules (rubin); plus the C1-reuse covariance term (cov); corrected (corr: T_cov + beta^2 x the group-mean term per replication, beta = the score slope of the d model; the linear form of T11, pred_var, is its a = 0 special case; the term is 0 for W, so corr = cov for W). SE ratio = ModSE / EmpSE. reject = rejection rate of H0: ATT = 0 at the 5% level = 1 - coverage (the true ATT is 0, so this is the Type I error rate; nominal 0.05). becov = bias-eliminated coverage: share of intervals covering the mean estimate instead of 0 (Morris et al. 2019), which separates SE error from bias. Power is not estimable: no condition has a non-zero ATT.", "")
for (p in list(c("d1 = 0", "sr08"), c("d1 > 0", "dx"))) {
  d <- ordl(agg(c("method", "err", "rho", "a"), method != "X" & d1grp == p[1] & dmodel == p[2]))
  T12 <- c(T12, sprintf("## %s, %s d model: SE ratio and rejection rate", p[1], p[2]), "",
           md(d[, .(method, err, rho, a, n_set, se_ratio_rubin = vm(se_ratio, mcse_se_ratio), se_ratio_cov = vm(se_ratio_cov, mcse_se_ratio_cov),
                    se_ratio_corr = vm(se_ratio_corr, mcse_se_ratio_corr), reject_rubin = vm(1 - coverage, mcse_coverage),
                    reject_cov = vm(1 - coverage_cov, mcse_coverage_cov), reject_corr = vm(1 - coverage_corr, mcse_coverage_corr))]),
           sprintf("## %s, %s d model: coverage and bias-eliminated coverage", p[1], p[2]), "",
           md(d[, .(method, err, rho, a, n_set, coverage_rubin = vm(coverage, mcse_coverage), coverage_cov = vm(coverage_cov, mcse_coverage_cov),
                    coverage_corr = vm(coverage_corr, mcse_coverage_corr), becov_rubin = vm(becov, mcse_becov),
                    becov_cov = vm(becov_cov, mcse_becov_cov), becov_corr = vm(becov_corr, mcse_becov_corr))]))
}
wl(T12, file.path(tab_dir, "T12_se_coverage_rejection.md"))

# F13. Bias by leg, d1 = 0, sr08 d model (W by g2).
bl <- with_oracle(agg(byl, d1grp == "d1 = 0" & dmodel == "sr08"))
bl <- rbind(bl[, .(method, g2lab, err, rho, a, leg = "C1 pairs", yv = bias_c1, sev = mcse_bias_c1)],
            bl[, .(method, g2lab, err, rho, a, leg = "C2 matches", yv = bias_c2, sev = mcse_bias_c2)])
bl[, method := factor(method, mlev)][, g2lab := factor(g2lab, c("0", "0.5", "1", "n/a"))]
g <- ggplot(bl, aes(rho, yv, colour = method, shape = g2lab, group = interaction(method, g2lab))) + geom_hline(yintercept = 0, linewidth = 0.3) +
  geom_line(position = dodge, linewidth = 0.35) + geom_point(position = dodge, size = 1) +
  geom_errorbar(aes(ymin = yv - 2 * sev, ymax = yv + 2 * sev), position = dodge, width = 0.02, linewidth = 0.3) +
  facet_grid(a ~ err + leg, labeller = alab, scales = "free_y") + scale_colour_manual(values = pal, labels = LAB$method) +
  scale_shape_manual(values = c("0" = 16, "0.5" = 17, "1" = 15, "n/a" = 1)) + scale_x_reverse(breaks = c(1, .9, .8, .7, .6)) +
  guides(colour = guide_legend(nrow = 2)) +
  labs(x = LAB$rho_b, y = "part of the bias (the two parts sum to the bias)", shape = paste0(LAB$g2, " (observed W)"), colour = "method",
       title = "F13. Bias by leg, d1 = 0, sr08 d model: C1 pairs and C2 matches", subtitle = cellsub) + th + theme(legend.box = "vertical")
save(g, "F13_bias_by_leg.png", h = 7)

# F14. Missed variance vs the predicted group-mean term, per setting.
d <- s[evidence & d1 == 0 & dmodel == "sr08"]
d[, method := factor(method, mlev)]
lim <- range(c(0, 1000 * d[method != "W"]$pred_var))
g <- ggplot(d, aes(1000 * pred_var, 1000 * miss_var, colour = method)) + geom_abline(slope = 1, intercept = 0, linewidth = 0.3) +
  geom_hline(yintercept = 0, linewidth = 0.2, colour = "grey60") +
  geom_errorbar(aes(ymin = 1000 * (miss_var - 2 * miss_var_mcse), ymax = 1000 * (miss_var + 2 * miss_var_mcse)), width = 0, linewidth = 0.2, alpha = 0.5) +
  geom_point(size = 0.6, alpha = 0.8) + facet_grid(a ~ err, labeller = alab) + scale_colour_manual(values = pal, labels = LAB$method) +
  labs(x = "predicted: variance of the group-mean shift (× 1000)", y = "observed: EmpSE² − ModSE² with C1-reuse term (× 1000), ± 2 MCSE",
       title = "F14. Source of the SE shortfall: missed variance vs the group-mean term, d1 = 0, sr08 d model",
       subtitle = "each point a setting; line = equality. Exact prediction for the linear outcome (a = 0); W and X use no group mean (prediction 0)") + th
save(g, "F14_se_shortfall_source.png", h = 7.5)

# T13. Analytic check of the true-X gaps by leg. With normal X and u, E(X | W, g) = mu_g + rho_g (W - mu_g),
# mu_T = B/2, mu_C1 = -B/2, mu_C2 = -B/2 + g2 B, and a C2 match has the partner's matching value. Matching
# does not use Y, so the expected gaps hold at every a, d1 and d model. sgap_c1 = mean score gap of C1 pairs.
ck3 <- s[(evidence)]
ck3[, g2n := fifelse(is.na(g2), 0, g2)]
p3 <- rbind(
  ck3[method == "W" & err == "equal", .(leg = "C1 pairs", method, err, expected = "(1 - rho) B + rho x score gap", sim = xgap_c1, pred = (1 - rho) * B + rho * sgap_c1, mc = mcse_xgap_c1)],
  ck3[method != "W", .(leg = "C1 pairs", method, err, expected = "score gap", sim = xgap_c1, pred = sgap_c1, mc = mcse_xgap_c1)],
  ck3[method == "W" & err == "equal", .(leg = "C2 matches of treated units", method, err, expected = "(1 - rho)(1 - g2) B", sim = xgap_c2t, pred = (1 - rho) * (1 - g2n) * B, mc = mcse_xgap_c2t)],
  ck3[method != "W", .(leg = "C2 matches of treated units", method, err, expected = "0", sim = xgap_c2t, pred = 0, mc = mcse_xgap_c2t)],
  ck3[method == "W", .(leg = "C1 units and their C2 matches", method, err, expected = "-(1 - rho) g2 B", sim = xgap_c1c2, pred = -(1 - rho) * g2n * B, mc = mcse_xgap_c1c2)],
  ck3[method != "W", .(leg = "C1 units and their C2 matches", method, err, expected = "0", sim = xgap_c1c2, pred = 0, mc = mcse_xgap_c1c2)])[!is.na(sim)]
p3t <- p3[, .(n_set = .N, expected = expected[1], mean_simulated = mean(sim), mean_expected = mean(pred), max_abs_diff = max(abs(sim - pred)),
              share_within_2mcse = mean(abs(sim - pred) <= 2 * mc), max_abs_z = max(abs(sim - pred) / mc)), by = .(leg, method, err)]
p3t[, leg := factor(leg, unname(LAB$leg))]
wl(c("# T13. Analytic check: simulated true-X gaps by leg against their expected values", "",
     "Expected values from E(X | W, g) = mu_g + rho_g (W - mu_g) for normal X and u, with mu_T = B/2, mu_C1 = -B/2, mu_C2 = -B/2 + g2 B; a C2 match has its partner's matching value (W, or the Kelley score). They hold at every a, d1 and d model because matching does not use Y. W under the common error variance is not listed for the legs that involve treated units: its expected gap depends on W itself (rho_T differs from rho_C1). Each condition's simulated gap is a mean over replications with its MCSE; share_within_2mcse is the share of conditions within 2 MCSE of the expected value (about 0.95 if they agree). Conditions share random numbers across g2 and d model, so they are not independent checks.", "",
     md(p3t[order(leg, match(method, mlev), err)])), file.path(tab_dir, "T13_gap_check.md"))

# F15 (working range of the noise-equalized Kelley score) is drawn by analysis/figure15_range.R from
# paired_by_setting.csv.gz below.

fwrite(s[, .(id, method, err, rho, dmodel, d1, a, s2t, g2, avail, contam_noop, nu2max, or_diff, or_mcse, within2,
             ke_diff, ke_mcse, ke_cor, relprec_ke, relprec_mcse, miss_var, miss_var_mcse, pred_var)], file.path(tab_dir, "paired_by_setting.csv.gz"))
cat("done in", format(round(difftime(Sys.time(), t0, units = "mins"), 1)), "\n")
