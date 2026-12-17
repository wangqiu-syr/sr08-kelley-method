# noise_equalizer.R -- working range of the noise-equalized Kelley score for your own data (base R only).
#
# The noise-equalized Kelley score (selective contamination; Lockwood & McCaffrey, 2016, Section 5)
# adds N(0, nu_g^2) to the observed score in some groups so that the conditional variance of true X
# given the Kelley score is the same in every group. In group g, with true-score variance v_g and
# error variance su_g, the reliability is lambda_g = v_g / (v_g + su_g) and the conditional variance is
#   P_g = v_g su_g / (v_g + su_g) = v_g (1 - lambda_g).
# The target is P* = max_g P_g. A group reaches P* by adding noise only if v_g > P*, so the score exists
# iff min_g v_g > P*. The added noise is nu_g^2 = P* v_g / (v_g - P*) - su_g (0 in the group(s) with
# P_g = P*), and the reliability after the noise is 1 - P* / v_g. With kappa = min / max true-score
# variance, the condition is rho > 1 - kappa under equal reliability and rho_min > (1 - kappa) / (2 - kappa)
# under a common error variance (rho_min = reliability in the group with the smallest true-score variance).
# These are the equations of me_errvar() in me_kelley.R and of analysis/figure15_range.R.
#
# Usage (run from the repository root):
#   source(file.path("modules", "me-kelley", "R", "noise_equalizer.R"))
#   noise_equalizer_range(true_var = c(T = 0.5, C1 = 1.5, C2 = 1.5), error_var = 0.6)
#   noise_equalizer_range(observed_var = c(T = 0.7, C1 = 2.1), reliability = c(0.75, 0.8))
# Input: either true_var with reliability (one value, or one per group) or with error_var (one common
# value, or one per group); or observed_var with reliability. Name the groups (T, C1, C2, ...).
# simulated = TRUE adds the simulated median precision loss of the nearest design point of F15
# (read from analysis/tables/paired_by_setting.csv.gz): a simulation result, not computed for your data.

noise_equalizer_range <- function(true_var = NULL, reliability = NULL, error_var = NULL, observed_var = NULL,
                                  simulated = FALSE, root = ".") {
  if (!is.null(observed_var)) {
    if (is.null(reliability) || !is.null(true_var) || !is.null(error_var))
      stop("observed_var needs reliability (and neither true_var nor error_var)")
    ov <- observed_var; rel <- rep_len(reliability, length(ov))
    v <- rel * ov; su <- (1 - rel) * ov; names(v) <- names(ov)
  } else {
    if (is.null(true_var)) stop("give true_var (with reliability or error_var) or observed_var (with reliability)")
    if (is.null(reliability) == is.null(error_var)) stop("give either reliability or error_var, not both")
    v <- true_var
    su <- if (!is.null(reliability)) { rel <- rep_len(reliability, length(v)); v * (1 - rel) / rel }
          else rep_len(error_var, length(v))
  }
  if (is.null(names(v))) names(v) <- paste0("g", seq_along(v))
  names(su) <- names(v)
  if (length(v) < 2 || any(!is.finite(v)) || any(v <= 0)) stop("need at least two groups with true-score variances > 0")
  if (any(!is.finite(su)) || any(su < 0)) stop("error variances must be finite and >= 0 (reliabilities in (0, 1])")

  lam <- v / (v + su)                                   # reliability of each group's observed score
  P <- v * su / (v + su); Pm <- max(P)                  # conditional variances and the target P*
  kappa <- min(v) / max(v)
  ee <- ifelse(v > Pm, Pm * v / (v - Pm), NA_real_); names(ee) <- names(v)   # as me_errvar()
  ee[P >= Pm] <- su[P >= Pm]
  exists <- !anyNA(ee)
  nu2 <- ee - su
  no_noise <- exists && all(abs(nu2) <= 1e-12 * pmax(su, 1e-300))
  rel_after <- v / (v + ee)
  structure_ <- if (isTRUE(all.equal(unname(lam), rep(lam[[1]], length(lam)), tolerance = 1e-12))) "equal reliability"
                else if (isTRUE(all.equal(unname(su), rep(su[[1]], length(su)), tolerance = 1e-12))) "common error variance"
                else "other"
  rho_min <- lam[[which.min(v)]]
  boundary <- switch(structure_, "equal reliability" = 1 - kappa, "common error variance" = (1 - kappa) / (2 - kappa), NA_real_)
  margin_rho <- switch(structure_, "equal reliability" = lam[[1]] - boundary, "common error variance" = rho_min - boundary, NA_real_)

  tab <- data.frame(group = names(v), true_var = unname(v), error_var = unname(su), reliability = unname(lam),
                    P = unname(P), added_noise = unname(nu2), reliability_after = unname(rel_after))
  f3 <- function(x) formatC(x, format = "f", digits = 3)
  mtxt <- if (is.na(margin_rho)) "" else if (structure_ == "equal reliability")
    sprintf("; margin rho - (1 - kappa) = %s", f3(margin_rho)) else sprintf("; margin rho_min - (1 - kappa)/(2 - kappa) = %s", f3(margin_rho))
  verdict <- if (!exists) {
    sprintf("Not available: the smallest true-score variance (%s) is not above P* = %s%s.", f3(min(v)), f3(Pm), mtxt)
  } else if (no_noise) {
    sprintf("Available, no noise needed: every group already has P = P* = %s (the noise-equalized score is the Kelley score).", f3(Pm))
  } else {
    sprintf("Available: add noise in %s (P* = %s; min true-score variance - P* = %s%s).",
            paste(names(v)[nu2 > 0], collapse = ", "), f3(Pm), f3(min(v) - Pm), mtxt)
  }

  sim <- NULL
  if (simulated) sim <- ne_simulated_loss(structure_, kappa, if (structure_ == "equal reliability") lam[[1]] else rho_min,
                                          t_smallest = "T" %in% names(v) && v[["T"]] == min(v), root = root)
  structure(list(table = tab, P_star = Pm, kappa = kappa, exists = exists, no_noise = no_noise,
                 margin_var = min(v) - Pm, structure = structure_, boundary = boundary, margin_rho = margin_rho,
                 verdict = verdict, simulated = sim), class = "noise_equalizer_range")
}

# Simulated median precision loss (%) of the nearest design point of F15 (same err structure; distance in
# (kappa, rho or rho_min); the kappa = 1/3 pattern matched on whether T has the smallest true-score variance).
ne_simulated_loss <- function(structure_, kappa, rho, t_smallest, root = ".") {
  f <- file.path(root, "analysis", "tables", "paired_by_setting.csv.gz")
  if (structure_ == "other" || !file.exists(f)) return(list(note = "no simulated value (mixed error structure or file not found)"))
  if (kappa >= 1) return(list(note = "no simulated value needed: kappa = 1, no noise is added"))
  p <- read.csv(gzfile(f))
  p <- p[p$method == "contam" & p$avail & !p$contam_noop, ]
  err <- if (structure_ == "equal reliability") "equal" else "common"
  p <- p[p$err == err & p$s2t == (if (t_smallest) 0.5 else 1.5), ]
  if (!nrow(p)) return(list(note = "no simulated design point with the noise-equalized score available"))
  d <- aggregate(relprec_ke ~ rho + s2t, data = p, FUN = median)
  d$kappa <- pmin(d$s2t, 2 - d$s2t) / pmax(d$s2t, 2 - d$s2t)
  d$rho_min <- if (err == "equal") d$rho else {   # as figure15_range.R (C2 has the C1 true-score variance)
    su <- (2 - d$s2t) * (1 - d$rho) / d$rho; pmin(d$s2t, 2 - d$s2t) / (pmin(d$s2t, 2 - d$s2t) + su) }
  k <- which.min((d$kappa - kappa)^2 + (d$rho_min - rho)^2)
  list(err = err, rho = d$rho[k], s2t = d$s2t[k], kappa = d$kappa[k], rho_min = d$rho_min[k],
       median_loss_pct = -100 * d$relprec_ke[k],
       note = "simulated (full run, median over conditions), not computed for these data")
}

print.noise_equalizer_range <- function(x, digits = 3, ...) {
  cat(x$verdict, "\n\n")
  t <- x$table; num <- vapply(t, is.numeric, TRUE); t[num] <- lapply(t[num], round, digits)
  print(t, row.names = FALSE)
  cat(sprintf("\nkappa = %s; P* = %s; structure: %s\n", round(x$kappa, digits), round(x$P_star, digits), x$structure))
  if (!is.null(x$simulated)) {
    s <- x$simulated
    if (is.null(s$median_loss_pct)) cat(s$note, "\n")
    else cat(sprintf("Nearest design point (%s, rho = %s, sigma2_T = %s, rho_min = %s): precision loss %.0f%% -- %s\n",
                     s$err, s$rho, s$s2t, round(s$rho_min, 3), s$median_loss_pct, s$note))
  }
  invisible(x)
}
