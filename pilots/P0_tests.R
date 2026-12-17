# P0_tests.R -- checks of modules/me-kelley/R/me_kelley.R before any pilot grid.
# Run from the repository root:  Rscript pilots/P0_tests.R
# Writes pilots/P0_tests_result.md. Small reps/J: these are code checks, not results.
source(file.path("modules", "me-kelley", "R", "me_kelley.R"))
reps <- 20; J <- 10
out <- data.frame(test = character(), value = character(), pass = logical())
add <- function(test, value, pass) out[nrow(out) + 1, ] <<- list(test, value, pass)
e <- sr08_grid()
bid <- function(d1, B, s2t, a, ratio) which(e$d1 == d1 & e$B == B & e$s2t == s2t & e$a == a & e$Nt == 100 & e$ratio == ratio)
bases <- c(bid(0, 1, 1, .5, 2), bid(1, 1.5, 1.5, .5, 2), bid(.5, .5, .5, -.5, 5))
rng_e <- sr08_rng(2008, reps); rng <- me_rng(2008, reps)
row <- function(b, ...) {                       # one grid row for base setting b
  s <- cbind(e[b, ], base_id = b, rho = 1, err = "none", g2 = 0, v2 = "C1", method = "X", dmodel = "sr08",
             a0 = "linear", stringsAsFactors = FALSE)
  a <- list(...); for (n in names(a)) s[[n]] <- a[[n]]; s$id <- 1L; rownames(s) <- NULL; s
}
run <- function(s) me_setting(1L, rng, s, J)

# Result columns of a reps table (drops the id and label columns before "rep")
resc <- function(r) r[, seq(match("rep", names(r)), ncol(r))]
# relative difference of two vectors; NA/Inf must sit in the same places
reld <- function(a, b) {
  if (!identical(is.na(a), is.na(b)) || !identical(a[is.infinite(a)], b[is.infinite(b)])) return(Inf)
  ok <- is.finite(a); max(c(0, abs(a[ok] - b[ok]) / pmax(1, abs(a[ok]))))
}
# T1 anchor: true X with the sr08 d model equals the engine's corrected rebuild run with a0 = "linear"
# (the module's outcome convention), per replication (estimate q and Rubin's SE from sr08_rep, so the
# variance path is covered) and in the summary. Bases 4-5 have a = 0, where a0 matters (Y = X).
t1b <- c(bases, bid(0, 1, 1, 0, 2), bid(1, 1, 1.5, 0, 2))
for (b in t1b) {
  mm <- run(row(b)); m <- mm$summary; g <- sr08_setting(b, rng_e, J = J, a0 = "linear"); s <- e[b, ]
  assign(".Random.seed", rng_e$seeds[[b]], envir = globalenv())
  ge <- sapply(seq_len(reps), function(k) sr08_rep(xt = s$B / 2 + sqrt(s$s2t) * rng_e$zt[seq_len(s$Nt), k],
                                                    xc = -s$B / 2 + sqrt(2 - s$s2t) * rng_e$zc[seq_len(s$Nt * s$ratio), k],
                                                    s = s, J = J, a0 = "linear"))
  d <- max(abs(m$pct_red - g$pct_red) + abs(m$mean_isb - g$mean_isb),
           reld(ge["q", ], mm$reps$q), reld(ge["se", ], sqrt(mm$reps$tvar)), reld(ge["pct_c1", ], mm$reps$pct_c1))
  add(sprintf("T1 oracle = engine(a0 = linear) (per rep: q, se, pct_c1; summary), base %d (a = %s)", b, e$a[b]),
      sprintf("%.2e", d), d < 1e-12)
}
# T2 W at rho = 1 equals the oracle
for (b in t1b) {
  d <- max(abs(run(row(b, method = "W"))$reps$q - run(row(b))$reps$q))
  add(sprintf("T2 W(rho=1) = oracle, base %d", b), sprintf("%.2e", d), d < 1e-10)
}
# T3 pooled Kelley gives the same estimates as W
for (er in c("common", "equal")) {
  s <- row(bases[2], rho = .7, err = er, g2 = .5)
  d <- max(abs(run(transform(s, method = "kpool"))$reps$q - run(transform(s, method = "W"))$reps$q))
  add(paste("T3 kpool = W,", er), sprintf("%.2e", d), d < 1e-10)
}
# T4 true-X gaps, per replication, net of the matched-score gap sgap_c1 left by the caliper:
#   Kelley, contam: d = xgap_c1 - sgap_c1, and the C2:T and C1:C2 twin gaps, expected 0;
#   W, equal reliability (rho in T, C1, C2): d = xgap_c1 - ((1 - rho) B + rho sgap_c1); twins share
#     the partner's W, so C2:T - (1 - rho)(mu_T - mu2) and C1:C2 - (1 - rho)(mu_C1 - mu2);
#   W, common error (v2 = C1, so C1 and C2 both have reliability rho): C1:C2 - (1 - rho)(mu_C1 - mu2);
#     the C1 and C2:T legs depend on W (reliabilities differ from T), so they are report only.
#   Pass if |mean d| < 3 sd(d) / sqrt(n) + 0.005 (n = replications with d defined).
#   At s2t = 1 every group has the same true-score variance, so common = equal and contam = kelley:
#   that base runs equal error with W and kelley only.
chk <- function(d, lab) {
  d <- d[!is.na(d)]   # a leg with no units in a replication (e.g. no C2:T twins) is NA there
  if (length(d) < 5) return(list(ok = TRUE, txt = sprintf("%s n/a (%d reps with this leg)", lab, length(d))))
  m <- mean(d); lim <- 3 * sd(d) / sqrt(length(d)) + .005
  list(ok = abs(m) < lim, txt = sprintf("%s %.4f (limit %.4f)", lab, m, lim))
}
rho4 <- .7; g24 <- .5
for (b in bases) for (er in c("equal", "common")) for (mt in c("W", "kelley", "contam")) {
  if (e$s2t[b] == 1 && (er == "common" || mt == "contam")) next
  res <- run(row(b, rho = rho4, err = er, g2 = g24, method = mt))
  lab <- sprintf("T4 %s %s base %d (s2t %.1f)", mt, er, b, e$s2t[b])
  if (!isTRUE(res$summary$avail)) { add(lab, "contam not available", TRUE); next }
  r <- res$reps; B <- e$B[b]; muT <- B / 2; muC1 <- -B / 2; mu2 <- -B / 2 + g24 * B
  cs <- if (mt == "W" && er == "equal")
          list(chk(r$xgap_c1 - ((1 - rho4) * B + rho4 * r$sgap_c1), "C1 - theory"),
               chk(r$xgap_c2t - (1 - rho4) * (muT - mu2), "C2:T - theory"),
               chk(r$xgap_c1c2 - (1 - rho4) * (muC1 - mu2), "C1:C2 - theory"))
        else if (mt == "W")
          list(chk(r$xgap_c1c2 - (1 - rho4) * (muC1 - mu2), "C1:C2 - theory"))
        else list(chk(r$xgap_c1 - r$sgap_c1, "C1 - score gap"), chk(r$xgap_c2t, "C2:T"), chk(r$xgap_c1c2, "C1:C2"))
  txt <- paste(sapply(cs, `[[`, "txt"), collapse = "; ")
  if (mt == "W" && er == "common")
    txt <- sprintf("%s; report only: C1 %.3f (score gap %.3f), C2:T %.3f", txt, mean(r$xgap_c1, na.rm = TRUE),
                   mean(r$sgap_c1, na.rm = TRUE), mean(r$xgap_c2t, na.rm = TRUE))
  add(lab, txt, all(sapply(cs, `[[`, "ok")))
}
# T5 contamination equalizes Var(X | W, g) across T, C1, C2
for (er in c("common", "equal")) for (s2 in c(.5, 1.5)) {
  ev <- me_errvar(row(bid(0, 1, s2, .5, 2), rho = .7, err = er, method = "contam"))
  p <- ev$v * ev$ee / (ev$v + ev$ee)
  add(sprintf("T5 contam post var equal, %s, s2t=%.1f", er, s2),
      paste(sprintf("%.4f", p), collapse = " / "), ev$avail && diff(range(p)) < 1e-12)
  # simulated: W* = X + sqrt(su) u + sqrt(ee - su) c, as in me_rep; Var(X - K) per group vs the
  # common target; pass if each is within 4 sampling SDs (sd of a variance estimate = P sqrt(2/n))
  set.seed(5); n5 <- 2e5; Pm <- max(p)
  vs <- sapply(names(ev$v), function(gr) {
    x <- rnorm(n5, 0, sqrt(ev$v[[gr]]))
    w <- x + sqrt(ev$su[[gr]]) * rnorm(n5) + sqrt(max(ev$ee[[gr]] - ev$su[[gr]], 0)) * rnorm(n5)
    lam <- ev$v[[gr]] / (ev$v[[gr]] + ev$ee[[gr]]); var(x - lam * w)
  })
  add(sprintf("T5 simulated Var(X - K), %s, s2t=%.1f", er, s2),
      sprintf("%s (target %.4f)", paste(sprintf("%.4f", vs), collapse = " / "), Pm),
      all(abs(vs - Pm) < 4 * Pm * sqrt(2 / n5)))
}
# T6 the dx d model reduces the d error at d1 = 1 (true X)
r1 <- run(row(bases[2]))$summary; r2 <- run(row(bases[2], dmodel = "dx"))$summary
add("T6 |d_err| dx < sr08 (d1 = 1)", sprintf("sr08 %.3f, dx %.3f", r1$d_err, r2$d_err), abs(r2$d_err) < abs(r1$d_err))
# T7 the bias split adds up
r <- run(row(bases[2], rho = .7, err = "common", g2 = .5, method = "contam", dmodel = "dx"))$reps
d <- max(abs(r$bias_c1 + r$bias_c2 - r$q)); add("T7 bias_c1 + bias_c2 = estimate", sprintf("%.2e", d), d < 1e-10)
# T8 (optional) equal-reliability W and Kelley reproduce the pilot code of
# sr08-kelley-pilot (Wang, 2026a), read from a local clone at ../sr08-kelley-pilot. The pilot uses
# the stuart convention; the base has a = .5, where both conventions give exp(aX), so they must agree.
pdir <- file.path("..", "sr08-kelley-pilot")
if (file.exists(file.path(pdir, "R", "sr08_me.R"))) {
  tf <- tempfile(fileext = ".rds"); sf <- tempfile(fileext = ".R"); b <- bases[2]
  writeLines(c(sprintf('setwd("%s")', normalizePath(pdir, winslash = "/")),
    'source("R/sr08_me.R"); g <- me_grid(); out <- list()',
    sprintf('rng <- me_rng(2008, %d)', reps),
    'for (mc in c("C1", "T")) for (mt in c("W", "kelley")) {',
    sprintf('  id <- which(g$base_id == %d & g$rho == .7 & g$mu_C2 == mc & g$method == mt)', b),
    sprintf('  out[[paste(mc, mt)]] <- me_setting(id, rng, g, %d) }', J),
    sprintf('saveRDS(out, "%s")', gsub("\\\\", "/", tf))), sf)
  system2(file.path(R.home("bin"), "Rscript"), shQuote(sf))
  if (file.exists(tf)) {
    old <- readRDS(tf)
    # per replication, every column of the pilot's reps table (pilot name -> module name)
    map <- c(est = "q", T = "tvar", df = "df", lo = "lo", hi = "hi", ubar = "ubar", bm = "bm",
             xgap_c1 = "xgap_c1", xgap_c2t = "xgap_c2t", xgap_c1c2 = "xgap_c1c2", smd_c1 = "smd_c1",
             smd_c2t = "smd_c2t", bias_c1 = "bias_c1", bias_c2 = "bias_c2", d_err = "d_err",
             pct_c1 = "pct_c1", iisb = "iisb", xgap_init = "xgap_init", xgap = "xgap")
    for (mc in c("C1", "T")) for (mt in c("W", "kelley")) {
      new <- run(row(b, rho = .7, err = "equal", g2 = if (mc == "T") 1 else 0, v2 = mc, method = mt))
      o <- old[[paste(mc, mt)]]
      dd <- sapply(names(map), function(k) reld(o$reps[[k]], new$reps[[map[[k]]]]))
      d <- max(dd, abs(new$summary$bias - o$summary$bias))
      add(sprintf("T8 = pilot code per rep (%d columns), mu_C2 %s, %s", length(map), mc, mt),
          if (is.finite(d)) sprintf("%.2e", d) else paste("NA/Inf mismatch in", paste(names(dd)[!is.finite(dd)], collapse = ", ")),
          d < 1e-8)
    }
  } else add("T8 = pilot code", "pilot run failed (run from the repo root; see code)", FALSE)
} else add("T8 = pilot code", "skipped: ../sr08-kelley-pilot not found", TRUE)
# T9 timing of one full-size setting (500 reps, J = 50), the slowest kind
rngf <- me_rng(2008, 500); s <- row(bid(1, 1.5, 1.5, .5, 5), rho = .7, err = "common", g2 = .5, method = "contam", dmodel = "dx")
tm <- system.time(me_setting(1L, rngf, s, 50))[["elapsed"]]
g <- me_grid(); add("T9 seconds for one slow setting; grid size", sprintf("%.1f s; %d settings", tm, nrow(g)), TRUE)

# T10 SE with the C1-reuse covariance term, 500 reps, J = 50. s2 comes from the twin - C1
# pair differences (s2_pair). True X: a C1 unit and its exact twin differ by d0 + d1 X exactly, so with
# the right d model s2_pair = 0 and the term adds nothing (pass: se_cov = Rubin SE in every replication).
# Kelley/W: report only (s2_pair next to s2hat, the d model's residual variance).
t10p <- list(list("true X, d1 = 0, sr08, a = .5", row(bid(0, 1, 1, .5, 2))),
             list("true X, d1 = 1, dx, a = .5", row(bid(1, 1, 1, .5, 2), dmodel = "dx")))
for (x in t10p) {
  rr <- me_setting(1L, rngf, x[[2]], 50); r <- rr$summary
  d <- max(abs(rr$reps$se_cov - sqrt(rr$reps$tvar)))
  add(paste("T10", x[[1]], "(term = 0)"), sprintf("max |se_cov - Rubin SE| %.1e; s2_pair %.1e (s2hat %.1e); se_ratio %.3f = %.3f",
                                                   d, r$s2_pair, r$s2hat, r$se_ratio, r$se_ratio_cov), d < 1e-6)
}
t10 <- list(list("kelley rho .7 common, d1 = 0, sr08, a = .5",
                 row(bid(0, 1, 1, .5, 2), rho = .7, err = "common", method = "kelley")),
            list("kelley rho .7 common, d1 = 0, sr08, a = 0 (linear)",
                 row(bid(0, 1, 1, 0, 2), rho = .7, err = "common", method = "kelley")),
            list("W rho .7 equal g2 .5, d1 = 0, sr08, a = .5",
                 row(bid(0, 1, 1, .5, 2), rho = .7, err = "equal", g2 = .5, method = "W")))
for (x in t10) {
  r <- me_setting(1L, rngf, x[[2]], 50)$summary
  add(paste("T10", x[[1]]), sprintf("emp SE %.4f; s2_pair %.4f vs s2hat %.4f; Rubin se_ratio %.3f (MCSE %.3f), cover %.3f; with cov term %.3f, cover %.3f",
                                    r$emp_se, r$s2_pair, r$s2hat, r$se_ratio, r$mcse_se_ratio, r$coverage,
                                    r$se_ratio_cov, r$coverage_cov), TRUE)
}
# T12 a = 0 is the linear case (a0 = "linear"): Y = X, so the IISB equals the squared X gap in every
# replication, and Kelley at rho = .7, d1 = 0 has a non-degenerate empirical SE (stuart: Y = 1, SE ~ 0)
r12 <- me_setting(1L, rngf, row(bid(0, 1, 1, 0, 2), rho = .7, err = "common", method = "kelley"), 50)
d12 <- max(abs(r12$reps$iisb - r12$reps$xgap_init^2))
add("T12 a = 0 linear: iisb = xgap_init^2 per rep; emp SE > 0", sprintf("max diff %.1e; emp SE %.4f", d12, r12$summary$emp_se),
    d12 < 1e-12 && r12$summary$emp_se > 1e-3)

# T11 g2 does not matter for kelley and contam (so the grid runs them once with g2 = NA), and
# contam_noop: where every nu^2 = 0 (s2t = 1), contam is flagged and equals kelley exactly
for (mt in c("kelley", "contam")) for (dm in c("sr08", "dx")) {
  s <- row(bases[2], rho = .7, err = "common", method = mt, dmodel = dm)
  q <- lapply(list(0, 1, NA_real_), function(gg) run(transform(s, g2 = gg))$reps)
  same <- identical(resc(q[[1]]), resc(q[[2]])) && identical(resc(q[[1]]), resc(q[[3]]))   # results, not labels
  add(sprintf("T11 %s %s identical for g2 = 0, 1, NA", mt, dm), if (same) "identical" else "DIFFER", same)
}
s1 <- row(bases[1], rho = .7, err = "common", method = "contam"); rc <- run(s1); rk <- run(transform(s1, method = "kelley"))
ok <- isTRUE(rc$summary$contam_noop) && identical(resc(rc$reps), resc(rk$reps)) &&
      !isTRUE(run(row(bases[2], rho = .7, err = "common", method = "contam"))$summary$contam_noop)
add("T11 contam_noop at s2t = 1 (contam = kelley exactly); not flagged at s2t = 1.5",
    sprintf("flag %s; identical to kelley %s", rc$summary$contam_noop, identical(resc(rc$reps), resc(rk$reps))), ok)
gd <- me_grid(); add("T11 default grid (ADEMP final draft): 13,284 settings; kelley/contam rows with g2 = NA; a0 = linear",
  sprintf("%d; %d of %d; a0 %s", nrow(gd), sum(is.na(gd$g2) & gd$method %in% c("kelley", "contam")),
          sum(gd$method %in% c("kelley", "contam")), paste(unique(gd$a0), collapse = ",")),
  nrow(gd) == 13284 && all(is.na(gd$g2[gd$method %in% c("kelley", "contam")])) && !anyNA(gd$g2[!gd$method %in% c("kelley", "contam")]) &&
    identical(unique(gd$a0), "linear"))

md <- c("# P0 tests", "", sprintf("Run %s, R %s, reps = %d, J = %d (T9: 500, 50).", format(Sys.time(), "%Y-%m-%d %H:%M"),
        getRversion(), reps, J), "T10: 500 reps, J = 50, report only.", "", "| Test | Value | Pass |", "| --- | --- | --- |",
        sprintf("| %s | %s | %s |", out$test, out$value, ifelse(out$pass, "yes", "**NO**")))
writeLines(md, file.path("pilots", "P0_tests_result.md")); cat(md, sep = "\n")
