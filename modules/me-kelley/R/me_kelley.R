# me_kelley.R -- module of the Stuart–Rubin–Kelley method: measurement error in the Stuart & Rubin (2008)
# local/non-local matching adjustment; group-specific Kelley scores and selective
# contamination (Lockwood & McCaffrey, 2016, Section 5). Author: Qiu Wang. License: MIT.
#
# Builds on engines/sr08/R/sr08_appendixB.R (sr08-replication v1.1.0, unchanged; sourced).
# Ported and extended from the pilot code R/sr08_me.R in sr08-kelley-pilot (Wang, 2026a;
# v1.0.0: https://doi.org/10.5281/zenodo.25312326; see ../PROVENANCE.md). Run from the repository root.
#
# Notation: X true covariate; W = X + u observed; rho reliability; groups T, C1, C2.
# Design per setting (design/ADEMP.md):
#   X_T ~ N(B/2, s2t), X_C1 ~ N(-B/2, 2 - s2t), C2 infinite with X_C2 ~ N(mu2, v2),
#   mu2 = -B/2 + g2 * B (g2 = 0: C2 centred at C1; g2 = 1: at T), v2 = Var(X_C1) or Var(X_T).
#   Y from the TRUE X (engine's mu_y), tau = 0, no residual variance. Outcome convention a0 (grid
#   column): "linear" (default) gives Y = X at a = 0 (Rubin 1979 limit), so a = 0 is
#   the linear case; the engine's default "stuart" would give exp(0 X) = 1, a flat outcome.
#   err = "common": one error variance s2u = Var(X_C1)(1 - rho)/rho in every group (one instrument);
#   err = "equal" : s2u_g = Var(X_g)(1 - rho)/rho, so every group has reliability rho (the pilots).
# Methods (matching variable; the C1:C2 d model uses the same variable):
#   X      oracle, true X (= engine corrected rebuild)
#   W      naive, observed W
#   kpool  pooled Kelley (affine in W, so the same matches as W; a check, not a method)
#   kelley group-specific Kelley K_g = lam_g W + (1 - lam_g) mean(W_g), lam_g known
#   contam selective contamination (L&M 2016): add N(0, nu_g^2) to W in the groups whose
#          Var(X | W, g) is below the largest, so it is equal in T, C1, C2; then kelley
# C2 twins: exact matches on the matching variable from the infinite C2 pool; the twin's true X
#   is drawn from X | (matching variable) in C2.
# d model: "sr08" lm(Y ~ score + D) (as the engine); "dx" lm(Y ~ score * D), so the imputed d
#   varies with the twin's score (a remedy for d1 > 0).

if (!exists("sr08_rep")) source(file.path("engines", "sr08", "R", "sr08_appendixB.R"))

# Version of the per-setting output, recorded in meta.rds so a results folder never mixes versions.
# 2: sgap_c1, se_cov, cover_cov (C1-reuse covariance term), 2026-12-11.
# 3: g2 = NA for kelley/contam in the grid; summary flag contam_noop, 2026-12-11.
# 4: dx alias handling and count (dx_alias, n_dx_alias); mse, rmse, n_c2t; labelled reps rows, 2026-12-11.
# 5: a0 grid column (default "linear"); C1-reuse term uses s2 from the twin - C1 pair differences
#    (s2_pair; s2hat kept as output); MCSEs for every summary measure, 2026-12-11.
# 6: optional grid column rho_used (reliability assumed by the analyst; sets lam_g and, for contam,
#    nu_g^2, while the data keep the true rho); per replication the group-mean term gm_term and the
#    d model's score slope beta, with se_corr / cover_corr (T_cov + gm_term) and se_corr_slope /
#    cover_corr_slope (T_cov + beta^2 gm_term). Without rho_used (or rho_used = rho) every v5 output
#    is unchanged, replication by replication, 2026-12-11.
me_version <- 6L

me_grid <- function(rho = c(1, .9, .8, .7, .6), err = c("common", "equal"), g2 = c(0, .5, 1),
                    v2 = "C1", method = c("W", "kelley", "contam"), dmodel = c("sr08", "dx"),
                    d1 = c(0, .5, 1), B = c(.5, 1, 1.5), s2t = c(.5, 1, 1.5), a = c(-.5, 0, .5),
                    Nt = 100, ratio = c(2, 5), oracle = TRUE, a0 = "linear") {
  e <- sr08_grid(); e$base_id <- seq_len(nrow(e))
  b <- e[e$d1 %in% d1 & e$B %in% B & e$s2t %in% s2t & e$a %in% a & e$Nt %in% Nt &
         e$ratio %in% ratio, ]
  me <- NULL
  # g2 is crossed with W (and kpool) only. A kelley/contam twin's true X is drawn as N(K, p2), which
  # does not involve mu2, so those methods are run once with g2 = NA (P0 T11).
  if (any(rho < 1)) {
    mw <- intersect(method, c("W", "kpool")); mk <- intersect(method, c("kelley", "contam"))
    if (length(mw)) me <- expand.grid(dmodel = dmodel, method = mw, v2 = v2, g2 = g2, err = err,
                                      rho = rho[rho < 1], stringsAsFactors = FALSE)
    if (length(mk)) me <- rbind(me, expand.grid(dmodel = dmodel, method = mk, v2 = v2, g2 = NA_real_,
                                                err = err, rho = rho[rho < 1], stringsAsFactors = FALSE))
  }
  if (oracle)   # true X: rho, err, g2, v2 do not matter (twins are exact on X)
    me <- rbind(expand.grid(dmodel = dmodel, method = "X", v2 = "C1", g2 = 0, err = "none",
                            rho = 1, stringsAsFactors = FALSE), me)
  me <- me[, c("rho", "err", "g2", "v2", "method", "dmodel")]
  g <- cbind(b[rep(seq_len(nrow(b)), each = nrow(me)), ],
             me[rep(seq_len(nrow(me)), times = nrow(b)), ])
  g$a0 <- a0
  rownames(g) <- NULL; g$id <- seq_len(nrow(g)); g
}

# Engine X draws and per-base-setting imputation streams; ME draws from seed + 1 in the pilots'
# order (u, then twin X | score), then the contamination draws (new).
me_rng <- function(seed = 2008, reps = 500) {
  r <- sr08_rng(seed, reps)
  set.seed(seed + 1)
  n <- dim(r$zt); m <- dim(r$zc); mk <- function(d) matrix(rnorm(prod(d)), d[1])
  r$ut <- mk(n); r$uc <- mk(m); r$et <- mk(n); r$ec <- mk(m)
  r$ct <- mk(n); r$cc <- mk(m)
  r
}

# True-score variances v, error variances su, and for "contam" the contaminated error
# variances ee (NA if contamination cannot equalize Var(X | W, g)). Same for every replication.
# rho: the true reliability (default) or the one the analyst assumes (rho_used, version 6).
me_errvar <- function(s, rho = s$rho) {
  vt <- s$s2t; vc <- 2 - s$s2t
  v <- c(T = vt, C1 = vc, C2 = if (s$v2 == "T") vt else vc)
  su <- if (rho >= 1) v * 0 else switch(s$err,
    common = c(T = 1, C1 = 1, C2 = 1) * vc * (1 - rho) / rho,
    equal  = v * (1 - rho) / rho,
    stop("err: ", s$err))
  ee <- su
  if (s$method == "contam" && rho < 1) {
    P <- v * su / (v + su); Pm <- max(P)
    ee <- ifelse(v > Pm, Pm * v / (v - Pm), NA_real_); names(ee) <- names(v)
    ee[P >= Pm] <- su[P >= Pm]
  }
  # noop: contamination adds nothing (every nu_g^2 = 0, e.g. s2t = 1), so contam equals kelley exactly
  noop <- s$method == "contam" && rho < 1 && !anyNA(ee) && all(abs(ee - su) <= 1e-12 * su)
  list(v = v, su = su, ee = ee, avail = !anyNA(ee), noop = noop)
}

me_rep <- function(xt, xc, ut, uc, et, ec, ct, cc, s, J = 50, caliper_sd = 0.2, a0 = s$a0) {
  if (length(a0) != 1 || !a0 %in% c("linear", "stuart")) stop("a0 must be 'linear' or 'stuart' (grid column a0)")
  my <- function(x, D) mu_y(x, s$a, s$d0, s$d1, D = D, a0 = a0)
  ev <- me_errvar(s); v <- ev$v; su <- ev$su; ee <- ev$ee
  # Misjudged reliability (version 6): the analyst computes lam_g (and nu_g^2) from rho_used; the data
  # keep the true error variances su. same = TRUE reproduces version 5 exactly.
  ru <- if (!is.null(s$rho_used) && !is.na(s$rho_used)) s$rho_used else s$rho
  same <- isTRUE(all.equal(ru, s$rho, tolerance = 0))
  if (!same) { eu <- me_errvar(s, ru); su_u <- eu$su; ee_u <- eu$ee } else { su_u <- su; ee_u <- ee }
  yt <- my(xt, 0); yc1 <- my(xc, 0)
  iisb <- if (s$a == 0 && a0 == "stuart") (mean(xt) - mean(xc))^2 else (mean(yt) - mean(yc1))^2
  mu2 <- -s$B / 2 + s$g2 * s$B          # NA for kelley/contam (g2 = NA) unless rho_used differs from rho
  wt <- xt + sqrt(su[["T"]]) * ut; wc <- xc + sqrt(su[["C1"]]) * uc
  nu2 <- if (s$method == "contam") pmax(ee_u - su_u, 0) else 0 * v   # added noise, as the analyst computes it
  if (s$method == "contam") {
    nu <- sqrt(nu2); wt <- wt + nu[["T"]] * ct; wc <- wc + nu[["C1"]] * cc
  }
  lam <- v / (v + ee_u); post <- v * (1 - lam)          # reliability and Var(X | W, g), as the analyst assumes
  ee_t <- if (same) ee else su + nu2                     # true error variance of the (noisy) W
  lam_t <- v / (v + ee_t); post_t <- v * (1 - lam_t)    # true reliability and Var(X | W, g)
  sc <- switch(s$method,
    X = list(t = xt, c = xc),
    W = list(t = wt, c = wc),
    kpool = {
      p <- c(wt, wc); sp <- (length(wt) * su[["T"]] + length(wc) * su[["C1"]]) / length(p)
      lp <- max(var(p) - sp, 0) / var(p)
      list(t = lp * wt + (1 - lp) * mean(p), c = lp * wc + (1 - lp) * mean(p))
    },
    kelley = , contam = list(t = lam[["T"]] * wt + (1 - lam[["T"]]) * mean(wt),
                             c = lam[["C1"]] * wc + (1 - lam[["C1"]]) * mean(wc)),
    stop("method: ", s$method))
  m <- greedy_caliper(sc$t, sc$c, caliper_sd * sd(sc$t))  # Step 1: C1:T, caliper inside loop
  has1 <- !is.na(m); kc <- m[has1]; n2 <- sum(!has1); Nt <- length(xt)

  l2 <- lam_t[["C2"]]; p2 <- post_t[["C2"]]              # true X | W in C2 (= lam, post when same)
  if (!same && s$method %in% c("kelley", "contam") && !is.finite(mu2)) stop("rho_used != rho needs g2 (C2 location) for the twins")
  twin_x <- function(xp, wp, kp, e) switch(s$method,
    X = xp,
    W = , kpool = mu2 + l2 * (wp - mu2) + sqrt(p2) * e,     # twin has the partner's W
    # twin has the partner's Kelley score kp = lam_u W + (1 - lam_u) mu2 in C2, so its W is
    # mu2 + (kp - mu2) / lam_u and its true X | W has mean mu2 + lam_t (W - mu2); with lam_u = lam_t
    # (known reliability) this is kp + N(0, p2) and mu2 drops out (version 5)
    kelley = , contam = if (same) kp + sqrt(p2) * e else mu2 + l2 / lam[["C2"]] * (kp - mu2) + sqrt(p2) * e)
  x2c <- twin_x(xc[kc], wc[kc], sc$c[kc], ec[kc])          # C2 twins of matched C1 units
  x2t <- twin_x(xt[!has1], wt[!has1], sc$t[!has1], et[!has1])   # C2 twins of unmatched T

  s12 <- c(sc$c[kc], sc$c[kc]); D12 <- rep(0:1, each = length(kc))   # Step 2: C1:C2
  y12 <- c(yc1[kc], my(x2c, 1)); y2t <- my(x2t, 1); s2tw <- sc$t[!has1]
  if (s$dmodel == "sr08") {                                # Step 4, as the engine
    fit <- lm(y12 ~ s12 + D12); dx_alias <- NA_real_
    dhat <- coef(fit)[["D12"]]; vD <- summary(fit)$cov.unscaled["D12", "D12"]
    ddraw <- function(sig2) rep(rnorm(1, dhat, sqrt(vD * sig2)), n2)
  } else if (s$dmodel == "dx") {
    fit <- lm(y12 ~ s12 * D12)
    bD <- coef(fit)[c("D12", "s12:D12")]
    dx_alias <- as.numeric(anyNA(bD))                      # counted in the output
    if (anyNA(bD)) bD[is.na(bD)] <- 0
    Vf <- summary(fit)$cov.unscaled; V <- diag(0, 2); nm <- c("D12", "s12:D12")
    for (i in 1:2) for (j in 1:2) if (all(nm[c(i, j)] %in% rownames(Vf))) V[i, j] <- Vf[nm[i], nm[j]]
    # if only the interaction is aliased, D12 keeps its own variance (V[1, 1]); chol then falls back below
    L <- tryCatch(chol(V), error = function(e) diag(sqrt(pmax(diag(V), 0)), 2))
    ddraw <- function(sig2) { z <- bD + sqrt(sig2) * drop(crossprod(L, rnorm(2))); z[[1]] + z[[2]] * s2tw }
  } else stop("dmodel: ", s$dmodel)
  k <- if (s$dmodel == "sr08") length(coef(fit)) else sum(!is.na(coef(fit)))   # sr08: as the engine
  n12 <- length(y12)
  s2hat <- sum(resid(fit)^2) / (n12 - k)

  Q <- U <- numeric(J); dsum <- numeric(n2); yt_ord <- c(yt[has1], yt[!has1])
  for (j in seq_len(J)) {                                  # Steps 5-7, as the engine
    sig2 <- if (length(kc) > 0 && n12 > k) (n12 - k) * s2hat / rchisq(1, n12 - k) else 0
    d <- ddraw(sig2); dsum <- dsum + d
    y0 <- c(yc1[kc], y2t - d)
    Q[j] <- mean(yt_ord) - mean(y0)
    U[j] <- var(yt_ord - y0) / length(yt_ord)
  }
  dbar <- dsum / J
  qbar <- mean(Q); ubar <- mean(U); bm <- var(Q); tvar <- ubar + (1 + 1 / J) * bm
  df <- if (bm > 0) (J - 1) * (1 + ubar / ((1 + 1 / J) * bm))^2 else Inf
  half <- qt(0.975, df) * sqrt(tvar)
  sdx <- sqrt((var(xt) + var(xc)) / 2)
  # C1-reuse covariance: the matched C1 outcomes enter both as local
  # controls and in the d model; add 2 n_u s2 / N_T^2 to Rubin's T. s2 is the variance of the part of
  # a C1 outcome NOT shared with its exact twin, estimated from the pair differences (twin - C1)
  # regressed on 1 (sr08) or on the score (dx): s2_pair = RSS / (n - p) / 2. Lack of
  # fit in the score is common to a pair, cancels in d-hat and adds no covariance; s2hat (the d
  # model's residual variance) counts it (spurious term for true X).
  dif <- y12[D12 == 1] - y12[D12 == 0]; skc <- sc$c[kc]
  fp <- if (length(dif)) { if (s$dmodel == "dx") lm(dif ~ skc) else lm(dif ~ 1) } else NULL
  s2_pair <- if (!is.null(fp) && length(dif) > fp$rank) sum(resid(fp)^2) / (length(dif) - fp$rank) / 2 else NA_real_
  tcov <- tvar + if (is.finite(s2_pair)) 2 * n2 * s2_pair / Nt^2 else 0
  half_c <- qt(0.975, df) * sqrt(tcov)
  # Group-mean term (version 6): Kelley scores shrink toward the sample mean of W in T and C1, so every
  # unit of a group shares the shift (1 - lam_g)(mean W_g - mu_g); its variance, (1 - lam_g)^2 Var(W_g) / N_g
  # summed over T and C1, is not in Rubin's T. It is on the score scale: exact for a linear outcome with
  # slope 1 (se_corr); se_corr_slope scales it by beta^2, beta = the d model's coefficient on the score.
  gm_term <- if (s$method %in% c("kelley", "contam"))
    (1 - lam[["T"]])^2 * var(wt) / length(wt) + (1 - lam[["C1"]])^2 * var(wc) / length(wc) else 0
  beta <- unname(coef(fit)[["s12"]]); if (!is.finite(beta)) beta <- 0
  tcorr <- tcov + gm_term; tcorr_s <- tcov + beta^2 * gm_term
  c(iisb = iisb, isb = qbar^2, q = qbar, pct_c1 = mean(has1),
    ubar = ubar, bm = bm, tvar = tvar, df = df, lo = qbar - half, hi = qbar + half,
    cover = as.numeric(abs(qbar) <= half), ci_width = 2 * half,
    smd_c1  = if (length(kc)) mean(xt[has1] - xc[kc]) / sdx else NA_real_,
    smd_c2t = if (n2) mean(xt[!has1] - x2t) / sdx else NA_real_,
    xgap_init = mean(xt) - mean(xc), xgap = mean(xt) - mean(c(xc[kc], x2t)),
    xgap_c1   = if (length(kc)) mean(xt[has1] - xc[kc]) else NA_real_,
    sgap_c1   = if (length(kc)) mean(sc$t[has1] - sc$c[kc]) else NA_real_,   # matched-score gap, C1 pairs
    xgap_c2t  = if (n2) mean(xt[!has1] - x2t) else NA_real_,
    xgap_c1c2 = if (length(kc)) mean(xc[kc] - x2c) else NA_real_,
    bias_c1 = sum(yt[has1] - yc1[kc]) / Nt,
    bias_c2 = (sum(yt[!has1] - y2t) + sum(dbar)) / Nt,       # bias_c1 + bias_c2 = q
    d_err = if (n2) mean(dbar) - mean(s$d0 + s$d1 * x2t) else NA_real_,
    lamT = lam[["T"]], lamC1 = lam[["C1"]], lamC2 = lam[["C2"]],
    se_cov = sqrt(tcov), cover_cov = as.numeric(abs(qbar) <= half_c),
    dx_alias = dx_alias,                                      # dx only: 1 if a d-model coefficient was aliased
    s2hat = s2hat, s2_pair = s2_pair,                         # d-model residual variance; s2 in the C1-reuse term
    gm_term = gm_term, beta = beta,                           # version 6: group-mean term and score slope
    se_corr = sqrt(tcorr), cover_corr = as.numeric(abs(qbar) <= qt(0.975, df) * sqrt(tcorr)),
    se_corr_slope = sqrt(tcorr_s), cover_corr_slope = as.numeric(abs(qbar) <= qt(0.975, df) * sqrt(tcorr_s)))
}

me_setting <- function(id, rng, grid, J = 50) {
  s <- grid[grid$id == id, ]; b <- s$base_id; t0 <- proc.time()[["elapsed"]]
  if (is.null(s$a0)) stop("grid has no a0 column (use me_grid(), or add a0 = \"linear\")")
  ru <- if (!is.null(s$rho_used) && !is.na(s$rho_used)) s$rho_used else s$rho
  ev <- me_errvar(s, ru)                     # availability and noop as the analyst computes them
  if (!ev$avail)
    return(list(summary = data.frame(s, avail = FALSE, contam_noop = FALSE, row.names = NULL), reps = NULL))
  assign(".Random.seed", rng$seeds[[b]], envir = globalenv())   # engine's stream for base_id
  it <- seq_len(s$Nt); ic <- seq_len(s$Nt * s$ratio)
  r <- sapply(seq_len(rng$reps), function(k)
    me_rep(xt = s$B / 2 + sqrt(s$s2t) * rng$zt[it, k], xc = -s$B / 2 + sqrt(2 - s$s2t) * rng$zc[ic, k],
           ut = rng$ut[it, k], uc = rng$uc[ic, k], et = rng$et[it, k], ec = rng$ec[ic, k],
           ct = rng$ct[it, k], cc = rng$cc[ic, k], s = s, J = J))
  reps <- data.frame(id = id, base_id = b, rho = s$rho, err = s$err, g2 = s$g2, v2 = s$v2, method = s$method,
                     dmodel = s$dmodel, a0 = s$a0, rho_used = ru, rep = seq_len(ncol(r)), t(r), row.names = NULL)   # labelled: no join needed
  mn <- function(v) mean(r[v, ], na.rm = TRUE)
  ms <- function(v) { x <- r[v, ]; x <- x[!is.na(x)]; if (length(x) > 1) sd(x) / sqrt(length(x)) else NA_real_ }
  # Monte Carlo SEs (Morris, White & Crowther 2019, Table 6). n = replications; q = estimate (truth 0).
  n <- ncol(r); q <- r["q", ]; es <- sd(q); mse <- mean(q^2)
  mc_mse <- sqrt(sum((q^2 - mse)^2) / (n * (n - 1)))
  modse <- function(tv) sqrt(mean(tv))                                  # ModSE = sqrt(mean of the variance)
  mc_modse <- function(tv) sqrt(var(tv) / (4 * n * mean(tv)))           # Morris: sqrt(Var(V) / (4 n ModSE^2))
  # SE ratio ModSE / EmpSE: delta method, the two relative errors added in quadrature (covariance ignored)
  mc_ratio <- function(tv) modse(tv) / es * sqrt(var(tv) / (4 * n * mean(tv)^2) + 1 / (2 * (n - 1)))
  pc <- function(p) sqrt(p * (1 - p) / n)
  tc <- r["se_cov", ]^2
  summary <- data.frame(s, avail = TRUE, contam_noop = ev$noop, n_reps = n,
    mean_iisb = mn("iisb"), mean_isb = mn("isb"), pct_red = 100 * (1 - mn("isb") / mn("iisb")),   # no MCSE (ratio of means)
    bias = mean(q), mcse_bias = es / sqrt(n), abs_bias = abs(mean(q)),
    emp_se = es, mcse_emp_se = es / sqrt(2 * (n - 1)),
    mse = mse, mcse_mse = mc_mse, rmse = sqrt(mse), mcse_rmse = mc_mse / (2 * sqrt(mse)),    # truth 0 (tau = 0)
    n_c2t = sum(!is.na(r["xgap_c2t", ])), n_dx_alias = sum(r["dx_alias", ] %in% 1),
    # model_se = sqrt(mean T): Morris et al.'s ModSE; the pilot's mean(sqrt(T)) differs
    model_se = modse(r["tvar", ]), mcse_model_se = mc_modse(r["tvar", ]),
    se_ratio = modse(r["tvar", ]) / es, mcse_se_ratio = mc_ratio(r["tvar", ]),
    coverage = mn("cover"), mcse_cov = pc(mn("cover")),
    ci_width = mn("ci_width"), mcse_ci_width = ms("ci_width"), pct_c1 = mn("pct_c1"),
    bias_c1 = mn("bias_c1"), mcse_bias_c1 = ms("bias_c1"), bias_c2 = mn("bias_c2"), mcse_bias_c2 = ms("bias_c2"),
    d_err = mn("d_err"), mcse_d_err = ms("d_err"),
    xgap_init = mn("xgap_init"), xgap = mn("xgap"), mcse_xgap = ms("xgap"),
    xgap_c1 = mn("xgap_c1"), mcse_xgap_c1 = ms("xgap_c1"), sgap_c1 = mn("sgap_c1"),
    xgap_c2t = mn("xgap_c2t"), mcse_xgap_c2t = ms("xgap_c2t"), xgap_c1c2 = mn("xgap_c1c2"), mcse_xgap_c1c2 = ms("xgap_c1c2"),
    smd_c1 = mn("smd_c1"), mcse_smd_c1 = ms("smd_c1"), smd_c2t = mn("smd_c2t"), mcse_smd_c2t = ms("smd_c2t"),
    lamT = mn("lamT"), lamC1 = mn("lamC1"), lamC2 = mn("lamC2"),
    # with the C1-reuse term; model_se_cov = sqrt(mean se_cov^2), the same ModSE rule as model_se
    model_se_cov = modse(tc), mcse_model_se_cov = mc_modse(tc),
    se_ratio_cov = modse(tc) / es, mcse_se_ratio_cov = mc_ratio(tc),
    coverage_cov = mn("cover_cov"), mcse_cov_cov = pc(mn("cover_cov")),
    s2hat = mn("s2hat"), s2_pair = mn("s2_pair"),
    # version 6: with the group-mean term (linear form, and scaled by the score slope beta^2)
    gm_term = mn("gm_term"), beta = mn("beta"),
    model_se_corr = modse(r["se_corr", ]^2), mcse_model_se_corr = mc_modse(r["se_corr", ]^2),
    se_ratio_corr = modse(r["se_corr", ]^2) / es, mcse_se_ratio_corr = mc_ratio(r["se_corr", ]^2),
    coverage_corr = mn("cover_corr"), mcse_cov_corr = pc(mn("cover_corr")),
    model_se_corr_slope = modse(r["se_corr_slope", ]^2), mcse_model_se_corr_slope = mc_modse(r["se_corr_slope", ]^2),
    se_ratio_corr_slope = modse(r["se_corr_slope", ]^2) / es, mcse_se_ratio_corr_slope = mc_ratio(r["se_corr_slope", ]^2),
    coverage_corr_slope = mn("cover_corr_slope"), mcse_cov_corr_slope = pc(mn("cover_corr_slope")),
    sec = proc.time()[["elapsed"]] - t0, row.names = NULL)
  list(summary = summary, reps = reps)
}

# Parallel run with one checkpoint per setting (list(summary, reps)); rerunning resumes.
me_run_par <- function(grid, ids = grid$id, out_dir, reps = 500, J = 50, seed = 2008,
                       workers = max(1, parallel::detectCores() - 1)) {
  dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
  log_file <- file.path(out_dir, "progress.log")
  meta <- list(reps = reps, J = J, seed = seed, grid = grid,   # the grid itself, so ids mean the same settings
               version = me_version)                           # bump me_version when me_rep's output changes
  mf <- file.path(out_dir, "meta.rds")
  if (file.exists(mf)) { if (!identical(readRDS(mf), meta)) stop(out_dir, " holds a different design") }
  else saveRDS(meta, mf)
  ck <- function(id) me_ck(out_dir, id)
  todo <- ids[!file.exists(vapply(ids, ck, ""))]
  sr08_log(log_file, "start: ", length(ids), " settings, ", length(todo), " to run")
  if (length(todo)) {
    rng <- me_rng(seed, reps)
    cl <- parallel::makeCluster(min(workers, length(todo)))
    on.exit(parallel::stopCluster(cl), add = TRUE)
    root <- getwd()
    parallel::clusterCall(cl, function(r) { setwd(r); source(file.path("modules", "me-kelley", "R", "me_kelley.R")); NULL }, root)
    parallel::clusterExport(cl, c("rng", "grid", "J", "out_dir", "log_file"), envir = environment())
    parallel::parLapplyLB(cl, todo, me_worker, chunk.size = 1)   # top-level worker: no closure
  }
  done <- ids[file.exists(vapply(ids, ck, ""))]
  sr08_log(log_file, "finished: ", length(done), "/", length(ids))
  out <- lapply(done, function(id) readRDS(ck(id)))
  list(summary = me_bind(lapply(out, `[[`, "summary")),
       reps = do.call(rbind, lapply(out, `[[`, "reps")))
}

me_ck <- function(out_dir, id) file.path(out_dir, sprintf("setting_%05d.rds", id))

# Runs on a worker; uses the globals exported by me_run_par (rng, grid, J, out_dir, log_file).
me_worker <- function(id) {
  res <- tryCatch(me_setting(id, rng, grid, J), error = function(e) e)
  if (inherits(res, "error")) { sr08_log(log_file, "setting ", id, " ERROR: ", conditionMessage(res)); return(NULL) }
  f <- me_ck(out_dir, id); saveRDS(res, paste0(f, ".tmp"))
  if (!file.rename(paste0(f, ".tmp"), f)) { sr08_log(log_file, "setting ", id, " WRITE FAILED"); return(NULL) }
  sr08_log(log_file, "setting ", id, if (isTRUE(res$summary$avail)) sprintf(" done in %.1fs", res$summary$sec)
           else " not available"); NULL
}

# rbind data frames whose columns differ (unavailable settings have no performance columns).
me_bind <- function(l) {
  l <- Filter(Negate(is.null), l); if (!length(l)) return(NULL)
  cols <- unique(unlist(lapply(l, names)))
  do.call(rbind, lapply(l, function(d) { for (c in setdiff(cols, names(d))) d[[c]] <- NA; d[cols] }))
}
