# Checks for me_kelley.R version 6 (rho_used; group-mean term and score slope). Run from the
# repository root: Rscript pilots/P0_tests_v6.R. Needs results/full_v1 (version 5 checkpoints).
source(file.path("modules", "me-kelley", "R", "me_kelley.R"))
stopifnot(me_version == 6L)
ok <- function(name, cond) { cat(sprintf("%-78s %s\n", name, if (isTRUE(cond)) "PASS" else "FAIL")); invisible(isTRUE(cond)) }
res <- logical(0)
meta <- readRDS(file.path("results", "full_v1", "meta.rds")); g <- meta$grid
rng <- me_rng(meta$seed, meta$reps)
ck <- function(id) readRDS(sprintf("results/full_v1/setting_%05d.rds", id))
v5cols <- c("iisb", "isb", "q", "pct_c1", "ubar", "bm", "tvar", "df", "lo", "hi", "cover", "ci_width", "smd_c1",
            "smd_c2t", "xgap_init", "xgap", "xgap_c1", "sgap_c1", "xgap_c2t", "xgap_c1c2", "bias_c1", "bias_c2",
            "d_err", "lamT", "lamC1", "lamC2", "se_cov", "cover_cov", "dx_alias", "s2hat", "s2_pair")
pick <- function(...) { x <- subset(g, ...); x$id[1] }
b <- 469   # a = -.5, s2t = .5, B = 1.5, ratio 5 (the base of the C2-leg check)
ids <- c(X = pick(base_id == b & method == "X" & dmodel == "dx"),
         W = pick(base_id == b & method == "W" & err == "common" & rho == .7 & g2 == .5 & dmodel == "sr08"),
         kelley = pick(base_id == b & method == "kelley" & err == "equal" & rho == .8 & dmodel == "dx"),
         contam = pick(base_id == b & method == "contam" & err == "common" & rho == .8 & dmodel == "sr08"))
dif <- function(a, b) max(abs(as.matrix(a[v5cols]) - as.matrix(b[v5cols])), na.rm = TRUE)
for (m in names(ids)) {
  old <- ck(ids[[m]])$reps; new <- me_setting(ids[[m]], rng, g, J = meta$J)$reps
  res <- c(res, ok(sprintf("V1 %-6s: version 6 reproduces version 5 on all 31 columns (max diff < 1e-12)", m), dif(old, new) < 1e-12))
  g2 <- g; g2$rho_used <- g2$rho
  new2 <- me_setting(ids[[m]], rng, g2, J = meta$J)$reps
  res <- c(res, ok(sprintf("V2 %-6s: rho_used = rho gives the same replications", m), dif(old, new2) < 1e-12))
  if (m %in% c("X", "W")) res <- c(res, ok(sprintf("V3 %-6s: group-mean term is 0, se_corr = se_cov", m),
                                           all(new$gm_term == 0) && max(abs(new$se_corr - new$se_cov)) < 1e-12))
}
# V4. Mean group-mean term = its design value ee^2 / ((v + ee) N) summed over T and C1 (Kelley, known rho).
s <- g[g$id == ids[["kelley"]], ]; ev <- me_errvar(s); v <- ev$v[1:2]; ee <- ev$ee[1:2]
pv <- sum(ee^2 / ((v + ee) * c(s$Nt, s$Nt * s$ratio)))
new <- me_setting(ids[["kelley"]], rng, g, J = meta$J)$reps
res <- c(res, ok(sprintf("V4 kelley: mean gm_term %.5f vs design %.5f (within 2%%)", mean(new$gm_term), pv), abs(mean(new$gm_term) / pv - 1) < 0.02))
# V5. Misjudged reliability needs a C2 location for the Kelley twins.
g3 <- g; g3$rho_used <- g3$rho; g3$rho_used[g3$id == ids[["kelley"]]] <- 0.7
res <- c(res, ok("V5 rho_used != rho with g2 = NA stops", inherits(tryCatch(me_setting(ids[["kelley"]], rng, g3, J = 5), error = function(e) e), "error")))
# V6. With C2 centred at C1 (g2 = 0, v2 = C1) and equal reliability, a C1 unit and its C2 match have
# the same true-score distribution given W, so the C1:C2 true-X gap is about 0 even when rho is misjudged.
g3$g2[g3$id == ids[["kelley"]]] <- 0
for (ru in c(0.7, 0.9)) {
  g3$rho_used[g3$id == ids[["kelley"]]] <- ru
  r3 <- me_setting(ids[["kelley"]], rng, g3, J = 5)$reps
  z <- mean(r3$xgap_c1c2) / (sd(r3$xgap_c1c2) / sqrt(nrow(r3)))
  res <- c(res, ok(sprintf("V6 kelley, rho .8 judged %.1f: C1:C2 true-X gap %.4f, |z| = %.2f < 3", ru, mean(r3$xgap_c1c2), abs(z)), abs(z) < 3))
  res <- c(res, ok(sprintf("V6 kelley, rho .8 judged %.1f: lamC1 = %.4f is the analyst's (v / (v + su_used))", ru, r3$lamC1[1]),
                   abs(r3$lamC1[1] - ru) < 1e-12))
}
cat(sprintf("\n%d/%d pass\n", sum(res), length(res)))
if (!all(res)) quit(status = 1)
