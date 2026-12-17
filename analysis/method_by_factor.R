# method_by_factor.R -- does each matching method remove the measurement-error bias? Tables T17, T18 and
# figure F19, from the full run (results/full_v1). Run from the repository root:
#   Rscript analysis/method_by_factor.R            reuses analysis/cache/loo_q_full_v1.rds if present
#   Rscript analysis/method_by_factor.R --repass   rereads the 13,284 checkpoints (only q is kept)
#
# Excess bias of a condition = |bias(method) - bias(true-X benchmark)|, the benchmark in the same Stuart-Rubin
# condition (base setting) with the same d model: the extrapolation bias, which the benchmark shares, cancels,
# and what remains comes from matching on an error-prone score. Unavailable and no-added-noise conditions of
# the noise-equalized score are left out. Summaries by factor level: mean and maximum over the conditions at
# that level. Letters on the mean: Y (removed) <= .02 < H (partly removed) <= .05 < N (not removed).
# T18: mean |bias of the ATT estimate| by d model x delta1 for the four methods, same letters.
#
# Monte Carlo SE of a mean over conditions: the conditions share random numbers (same base setting and
# replication), so their MCSEs are not combined as if independent. The MCSE is a jackknife over the 500
# replications, which are independent: leaving out replication r in every condition at once. Per condition the
# leave-one-out mean estimate is kept (13,284 x 500), so the jackknife works for any grouping; for an absolute
# value it is applied to |leave-one-out difference| (bias of the jackknife ignored).
suppressPackageStartupMessages({ library(data.table); library(ggplot2) })
source(file.path("analysis", "labels.R"))
ck_dir <- file.path("results", "full_v1"); tab_dir <- file.path("analysis", "tables")
fig_dir <- file.path("analysis", "figures"); cache <- file.path("analysis", "cache", "loo_q_full_v1.rds")
NREP <- 500; CUT <- c(Y = .02, H = .05)
s <- fread(file.path(ck_dir, "settings_summary.csv.gz"))
stopifnot(nrow(s) == 13284, identical(s$id, seq_len(13284)))
s[, err := fifelse(method == "X", "none", err)]

# Leave-one-out mean estimate per condition and replication (NA rows: not available).
if (!file.exists(cache) || "--repass" %in% commandArgs(trailingOnly = TRUE)) {
  t0 <- Sys.time(); L <- matrix(NA_real_, nrow(s), NREP)
  for (b in sort(unique(s$base_id))) {                     # one base setting (82 checkpoints) at a time
    for (i in s[base_id == b & avail == TRUE]$id) {
      q <- readRDS(file.path(ck_dir, sprintf("setting_%05d.rds", i)))$reps$q
      stopifnot(length(q) == NREP); L[i, ] <- (sum(q) - q) / (NREP - 1)
    }
  }
  saveRDS(L, cache); cat(sprintf("pass: %.1f min\n", as.numeric(difftime(Sys.time(), t0, units = "mins"))))
}
L <- readRDS(cache)
stopifnot(max(abs(rowMeans(L[s$avail, ]) - s$bias[s$avail])) < 1e-10)   # mean of the LOO means = bias

jk <- function(th) { th <- th[is.finite(th)]; n <- length(th); sqrt((n - 1) / n * sum((th - mean(th))^2)) }
# Letters are assigned from the printed value: the mean rounded to 3 digits, the percentage to a whole number.
letter <- function(m) { m <- round(m, 3); ifelse(m <= CUT[["Y"]], "Y", ifelse(m <= CUT[["H"]], "H", "N")) }
PCUT <- c(Y = 90, H = 75)
pletter <- function(p) { p <- round(p); ifelse(p >= PCUT[["Y"]], "Y", ifelse(p >= PCUT[["H"]], "H", "N")) }
fp <- function(p) sub("^-", "−", sprintf("%.0f%%", p))
f3 <- function(x) sub("^0\\.", ".", sub("^-0\\.", "−.", sprintf("%.3f", x)))
f2 <- function(x) sub("^0\\.", ".", sprintf("%.2f", x))
fm <- function(x) ifelse(x < 5e-5, "<.0001", sub("^0\\.", ".", sprintf("%.4f", x)))

# Excess bias per condition, paired with the benchmark (same base_id and d model).
xo <- s[method == "X", .(base_id, dmodel, xid = id, xbias = bias)]
e <- merge(s[method %in% c("W", "kelley", "contam") & avail & !contam_noop], xo, by = c("base_id", "dmodel"))
stopifnot(nrow(e) == nrow(s[method %in% c("W", "kelley", "contam") & avail & !contam_noop]))
e[, ex := abs(bias - xbias)]
EL <- abs(L[e$id, , drop = FALSE] - L[e$xid, , drop = FALSE])   # LOO excess, rows as e

# Percent of W's excess removed: W's excess in the same Stuart-Rubin condition, d model, rho and error
# structure, averaged over the C2 locations g2, beside each condition (and its leave-one-out version).
ekey <- paste(e$base_id, e$dmodel, e$rho, e$err)
wg <- split(which(e$method == "W"), ekey[e$method == "W"])
stopifnot(all(lengths(wg) == 3))
WX <- sapply(wg, function(r) mean(e$ex[r])); WL <- t(sapply(wg, function(r) colMeans(EL[r, , drop = FALSE])))
e[, wex := WX[ekey]]; ELW <- WL[ekey, , drop = FALSE]; stopifnot(!anyNA(e$wex))

# Factor sets and level labels (plotmath for the figure, plain text for the tables).
FAC <- list(
  sr = list(d1 = c("δ₁", "delta[1]"), B = c("B", '"B"'), s2t = c("σ²_T", "sigma[T]^2"), a = c("a", '"a"'),
            ratio = c("N_C1/N_T", "N[C1]/N[T]")),
  pb = list(rho = c("ρ", "rho"), err = c("error structure", NA), dmodel = c("d model", NA), g2 = c("C2 location g₂ (W only)", "g[2]")))
SETLAB <- c(sr = "Stuart–Rubin factors", pb = "factors added in this study")
lev_txt <- function(v) sub("^-", "−", format(v, drop0trailing = TRUE, trim = TRUE))
DMORD <- c("dx", "sr08"); ERRORD <- c("common", "equal")

summ <- function(set, f) {
  meths <- if (f == "g2") "W" else c("W", "kelley", "contam")
  lv <- switch(f, err = ERRORD, dmodel = DMORD, rho = c(.9, .8, .7, .6), sort(unique(e[method == "W"][[f]])))
  rbindlist(lapply(meths, function(m) rbindlist(lapply(lv, function(l) {
    i <- which(e$method == m & e[[f]] == l)
    if (!length(i)) return(data.table(set = set, fac = f, level = as.character(l), method = m, n = 0L,
                                      mean = NA_real_, mcse = NA_real_, max = NA_real_, pct = NA_real_, pmcse = NA_real_))
    pc <- if (m == "W") c(NA, NA) else
      c(100 * (1 - mean(e$ex[i]) / mean(e$wex[i])),
        jk(100 * (1 - colMeans(EL[i, , drop = FALSE]) / colMeans(ELW[i, , drop = FALSE]))))
    data.table(set = set, fac = f, level = as.character(l), method = m, n = length(i), mean = mean(e$ex[i]),
               mcse = jk(colMeans(EL[i, , drop = FALSE])), max = max(e$ex[i]), pct = pc[1], pmcse = pc[2])
  }))))
}
T <- rbindlist(lapply(names(FAC), function(st) rbindlist(lapply(names(FAC[[st]]), function(f) summ(st, f)))))
T[, let := letter(mean)]; T[, plet := pletter(pct)]
T[, near := !is.na(mean) & (abs(mean - CUT[["Y"]]) < 2 * mcse | abs(mean - CUT[["H"]]) < 2 * mcse)]
T[, pnear := !is.na(pct) & (abs(pct - PCUT[["Y"]]) < 2 * pmcse | abs(pct - PCUT[["H"]]) < 2 * pmcse)]

# Spot checks against a separate computation (Kelley, rho .6: mean .029, max .177; noise-equalized, delta1 = 1: .040, .521;
# percent removed: Kelley delta1 = 0 93%, noise-equalized a = -.5 74%).
chk <- rbind(T[method == "kelley" & fac == "rho" & level == "0.6"], T[method == "contam" & fac == "d1" & level == "1"],
             T[method == "kelley" & fac == "d1" & level == "0"], T[method == "contam" & fac == "a" & level == "-0.5"])
print(chk[, .(method, fac, level, n, mean = round(mean, 3), mcse = round(mcse, 4), max = round(max, 3), pct = round(pct, 1), pmcse = round(pmcse, 2))])
cat("means within 2 MCSE of a cut-off:\n"); print(T[near == TRUE, .(method, fac, level, mean = round(mean, 4), mcse = round(mcse, 4), let)])
cat("percentages within 2 MCSE of a cut-off:\n"); print(T[pnear == TRUE, .(method, fac, level, pct = round(pct, 2), pmcse = round(pmcse, 2), plet)])

# ---- T17 ----
lvl_name <- function(f, l) switch(f, err = LAB$err[l], dmodel = LAB$dmodel[l], lev_txt(as.numeric(l)))
NOADD <- "— (no added noise = Kelley score)"
cell <- function(d) paste(ifelse(is.na(d$mean), NOADD, sprintf("%s %s (%s)", d$let, f3(d$mean), f2(d$max))), collapse = " / ")
pcell <- function(d) paste(ifelse(is.na(d$pct), NOADD, sprintf("%s %s", d$plet, fp(d$pct))), collapse = " / ")
rowlab <- function(f) {
  d <- T[fac == f & method == "W"]
  nm <- FAC[[unique(d$set)]][[f]][1]
  paste0(nm, if (f %in% c("err", "dmodel")) ": " else " = ", paste(sapply(d$level, function(l) lvl_name(f, l)), collapse = " / "))
}
T[, mcse_txt := fm(mcse)]; T[, pmcse_txt := sprintf("%.1f points", pmcse)]
lvl_full <- function(st, f, l) if (f %in% c("err", "dmodel")) lvl_name(f, l) else paste(FAC[[st]][[f]][1], "=", lvl_name(f, l))
near_list <- function(d, val, se, fmt) paste(sprintf("%s, %s (%s, MCSE %s)", LAB$method[d$method],
  mapply(lvl_full, d$set, d$fac, d$level), fmt(d[[val]]), d[[se]]), collapse = "; ")
nearA <- T[near == TRUE]; nearP <- T[pnear == TRUE]
mlab <- LAB$method[c("W", "kelley", "contam")]
t17 <- c("# T17. Bias beyond the benchmark, by design factor (each matching method)", "",
         paste0("Generated ", format(Sys.time(), "%Y-%m-%d %H:%M"), " by analysis/method_by_factor.R from results/full_v1."), "",
         "Excess bias of a condition = |bias of the method − bias of the true-X benchmark|, the benchmark in the same Stuart–Rubin condition with the same d model, so the extrapolation bias that the benchmark shares cancels.",
         "",
         "- Excess: for each level of the factor, the letter, the mean excess over all conditions at that level and, in brackets, the maximum. Y (removed): mean ≤ .02; H (partly removed): .02 < mean ≤ .05; N (not removed): mean > .05.",
         "- % removed: 100 × (1 − mean excess of the method / mean excess of W), W in the same Stuart–Rubin conditions, d model, ρ and error structure, averaged over the C2 locations g₂ (W is the reference, 0%). Y: ≥ 90%; H: 75% to < 90%; N: < 75%. A percentage does not depend on the size of W's bias; the absolute excess is the bias a user is left with.",
         "- Letters are assigned from the printed value (the mean to 3 digits, the percentage to a whole number).",
         "- Not available and no-added-noise conditions of the noise-equalized Kelley score are left out (at σ²_T = 1 it adds no noise and equals the Kelley score). W: every C2 location g₂ is included in each mean.",
         "- MCSEs (jackknife over the 500 replications) are in the second table.",
         paste0("- Near a cut-off (within 2 MCSE), excess: ", if (nrow(nearA)) near_list(nearA, "mean", "mcse_txt", f3) else "none", "."),
         paste0("- Near a cut-off (within 2 MCSE), % removed: ", if (nrow(nearP)) near_list(nearP, "pct", "pmcse_txt", fp) else "none", "."), "",
         paste0("| factor | ", mlab[1], ": excess | ", mlab[2], ": excess | ", mlab[2], ": % removed | ", mlab[3], ": excess | ", mlab[3], ": % removed |"),
         "|---|---|---|---|---|---|")
for (st in names(FAC)) {
  t17 <- c(t17, sprintf("| **%s** | | | | | |", SETLAB[[st]]))
  for (f in names(FAC[[st]])) {
    cs <- sapply(c("W", "kelley", "contam"), function(m) { d <- T[fac == f & method == m]; if (nrow(d)) cell(d) else "—" })
    ps <- sapply(c("kelley", "contam"), function(m) { d <- T[fac == f & method == m]; if (nrow(d)) pcell(d) else "—" })
    t17 <- c(t17, sprintf("| %s | %s | %s | %s | %s | %s |", rowlab(f), cs[1], cs[2], ps[1], cs[3], ps[2]))
  }
}
t17 <- c(t17, "", "## Every level: conditions, mean excess (MCSE), maximum, % removed (MCSE)", "",
         "| factor | level | method | conditions | mean excess (MCSE) | maximum | letter | % removed (MCSE) | letter |", "|---|---|---|---|---|---|---|---|---|")
for (k in seq_len(nrow(T))) with(T[k], t17 <<- c(t17, sprintf("| %s | %s | %s | %d | %s | %s | %s | %s | %s |", FAC[[set]][[fac]][1],
  lvl_name(fac, level), LAB$method[[method]], n, if (is.na(mean)) "—" else sprintf("%s (%s)", f3(mean), fm(mcse)),
  if (is.na(max)) "—" else f3(max), if (is.na(mean)) "—" else let,
  if (is.na(pct)) (if (method == "W") "reference" else "—") else sprintf("%s (%.1f)", fp(pct), pmcse), if (is.na(pct)) "—" else plet)))
writeLines(enc2utf8(t17), file.path(tab_dir, "T17_excess_bias_by_factor.md"), useBytes = TRUE)

# ---- T18: mean |bias of the ATT estimate| by d model x delta1 ----
a <- s[avail & !contam_noop & (method == "X" | rho < 1)]
A <- rbindlist(lapply(DMORD, function(dm) rbindlist(lapply(c(0, .5, 1), function(dd) rbindlist(lapply(c("X", "W", "kelley", "contam"), function(m) {
  i <- a[dmodel == dm & d1 == dd & method == m]$id
  data.table(dmodel = dm, d1 = dd, method = m, n = length(i), mean = mean(abs(s$bias[i])),
             mcse = jk(colMeans(abs(L[i, , drop = FALSE]))), max = max(abs(s$bias[i])))
}))))))
A[, let := letter(mean)]; A[, near := abs(mean - CUT[["Y"]]) < 2 * mcse | abs(mean - CUT[["H"]]) < 2 * mcse]
nearT <- A[near == TRUE]
near18 <- if (nrow(nearT)) paste(sprintf("%s, %s, δ₁ = %s (%s, MCSE %s)", LAB$method[nearT$method], LAB$dmodel[nearT$dmodel],
  lev_txt(nearT$d1), f3(nearT$mean), fm(nearT$mcse)), collapse = "; ") else "none"
t18 <- c("# T18. Mean |bias of the ATT estimate|, by d model and δ₁ (each method, benchmark included)", "",
         paste0("Generated ", format(Sys.time(), "%Y-%m-%d %H:%M"), " by analysis/method_by_factor.R from results/full_v1."), "",
         "Mean over the conditions of |bias of the ATT estimate| (true ATT = 0), with its MCSE (jackknife over the 500 replications) and the number of conditions. Letters with the cut-offs of T17: Y ≤ .02 < H ≤ .05 < N, assigned from the printed (3-digit) mean. The ATT bias includes the extrapolation bias of the constant d when δ₁ > 0, which no matching variable removes; there W's positive measurement-error bias offsets part of the negative extrapolation bias, so |bias| alone would favour W. T17 (excess over the benchmark) measures what the matching variable does. Not available and no-added-noise conditions of the noise-equalized Kelley score are left out; W: every C2 location g₂ is included.", "",
         paste0("Near a cut-off (within 2 MCSE): ", near18, "."), "",
         paste0("| d model | δ₁ | ", paste(LAB$method[c("X", "W", "kelley", "contam")], collapse = " | "), " |"), "|---|---|---|---|---|---|")
for (dm in DMORD) for (dd in c(0, .5, 1)) {
  d <- A[dmodel == dm & d1 == dd]
  t18 <- c(t18, sprintf("| %s | %s | %s |", LAB$dmodel[[dm]], lev_txt(dd),
    paste(sprintf("%s %s (%s), n = %d", d$let, f3(d$mean), fm(d$mcse), d$n), collapse = " | ")))
}
writeLines(enc2utf8(t18), file.path(tab_dir, "T18_att_bias_by_dmodel_d1.md"), useBytes = TRUE)

# ---- F19 ----
pm_lvl <- function(f, l) {
  p <- FAC[[if (f %in% names(FAC$sr)) "sr" else "pb"]][[f]][2]
  if (f == "err") return(sprintf('"%s"', LAB$err[[l]]))
  if (f == "dmodel") return(sprintf('"%s"', LAB$dmodel[[l]]))
  sprintf('%s*" = %s"', p, lev_txt(as.numeric(l)))
}
G <- copy(T)[, ylab := mapply(pm_lvl, fac, level)]
yord <- unique(G[, .(set, fac, level, ylab)])[, ord := .I]
G[, ylab := factor(ylab, rev(yord$ylab))]
G[, method := factor(method, c("W", "kelley", "contam"), LAB$method[c("W", "kelley", "contam")])]
G[, set := factor(SETLAB[set], SETLAB)]
G <- G[!(fac == "g2" & method != LAB$method[["W"]]) ]
# rows that exist in every panel: W has all levels; empty levels of the other methods stay as blank rows
G[, fac_sep := fac]
xlo <- 0.002; xhi <- 1.5
pal3 <- c("#D7301F", "#2166AC", "#1B9E77"); names(pal3) <- levels(G$method)
bands <- data.frame(xmin = c(xlo, CUT[["Y"]], CUT[["H"]]), xmax = c(CUT[["Y"]], CUT[["H"]], xhi),
                    b = factor(c("Y: mean ≤ .02 (removed)", "H: .02–.05 (partly removed)", "N: > .05 (not removed)"),
                               c("Y: mean ≤ .02 (removed)", "H: .02–.05 (partly removed)", "N: > .05 (not removed)")))
nn <- G[is.na(mean)]
g <- ggplot(G, aes(y = ylab)) +
  geom_rect(data = bands, aes(xmin = xmin, xmax = xmax, ymin = -Inf, ymax = Inf, fill = b), inherit.aes = FALSE) +
  geom_segment(aes(x = mean, xend = max, yend = ylab, colour = method), linewidth = 0.4, na.rm = TRUE) +
  geom_point(aes(x = max, colour = method), shape = 124, size = 2.2, na.rm = TRUE) +
  geom_point(aes(x = mean, colour = method), size = 1.6, na.rm = TRUE) +
  geom_text(aes(x = xlo * 1.15, label = let), hjust = 0, size = 8 / .pt, fontface = "bold", na.rm = TRUE) +
  geom_text(data = nn, aes(x = xlo * 1.15, label = "no added noise (= Kelley score)"), hjust = 0, size = 7 / .pt, colour = "grey30") +
  facet_grid(set ~ method, scales = "free_y", space = "free_y") +
  scale_y_discrete(labels = function(x) parse(text = x)) +
  scale_x_log10(limits = c(xlo, xhi), breaks = c(.005, .02, .05, .2, 1), labels = c(".005", ".02", ".05", ".2", "1"), expand = expansion(0)) +
  scale_fill_manual(values = c("#E5F5E0", "#FFF7BC", "#FDE0DD"), name = NULL) +
  scale_colour_manual(values = pal3, guide = "none") +
  labs(x = "excess bias over the benchmark, |bias − benchmark bias| (log scale)\ndot = mean over the conditions at that level; line to | = maximum", y = NULL) +
  theme_bw(base_size = 9) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), panel.grid.major.y = element_blank(),
                                  strip.background = element_rect(fill = "grey95"), axis.text.y = element_text(size = 8))
ggsave(file.path(fig_dir, "F19_excess_bias_by_factor.png"), g, width = 6.5, height = 7.2, dpi = 300)
# ---- F19b: percent of W's excess removed (Kelley scores), beside F19 ----
P <- G[method != LAB$method[["W"]] & fac != "g2"]
P[, method := droplevels(method)]; P[, ylab := droplevels(ylab)]
plo <- min(50, floor(min(P$pct - 2 * P$pmcse, na.rm = TRUE) / 10) * 10); phi <- 103   # room so 100% and the next panel's first tick do not touch
pbands <- data.frame(xmin = c(plo, PCUT[["H"]], PCUT[["Y"]]), xmax = c(PCUT[["H"]], PCUT[["Y"]], phi),
                     b = factor(c("N: < 75% (not removed)", "H: 75% to < 90% (partly removed)", "Y: ≥ 90% (removed)"),
                                c("Y: ≥ 90% (removed)", "H: 75% to < 90% (partly removed)", "N: < 75% (not removed)")))
pn <- P[is.na(pct)]
g <- ggplot(P, aes(y = ylab)) +
  geom_rect(data = pbands, aes(xmin = xmin, xmax = xmax, ymin = -Inf, ymax = Inf, fill = b), inherit.aes = FALSE) +
  geom_errorbar(aes(xmin = pct - 2 * pmcse, xmax = pct + 2 * pmcse, colour = method), orientation = "y", width = 0, linewidth = 0.4, na.rm = TRUE) +
  geom_point(aes(x = pct, colour = method), size = 1.6, na.rm = TRUE) +
  geom_text(aes(x = plo + 1, label = ifelse(is.na(pct), NA, sprintf("%s %s", plet, fp(pct)))), hjust = 0, size = 8 / .pt, fontface = "bold", na.rm = TRUE) +
  geom_text(data = pn, aes(x = plo + 1, label = "no added noise (= Kelley score)"), hjust = 0, size = 7 / .pt, colour = "grey30") +
  facet_grid(set ~ method, scales = "free_y", space = "free_y") +
  scale_y_discrete(labels = function(x) parse(text = x)) +
  scale_x_continuous(limits = c(plo, phi), breaks = c(seq(plo + 10, 60, 10), 75, 90, 100), labels = function(x) paste0(x, "%"), expand = expansion(0)) +
  scale_fill_manual(values = c("#E5F5E0", "#FFF7BC", "#FDE0DD"), name = NULL) +
  scale_colour_manual(values = pal3[levels(P$method)], guide = "none") +
  labs(x = "% of W's excess bias removed, 100 × (1 − mean excess / mean excess of W)\ndot = level mean; line = ± 2 MCSE", y = NULL) +
  theme_bw(base_size = 9) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), panel.grid.major.y = element_blank(),
                                  strip.background = element_rect(fill = "grey95"), axis.text.y = element_text(size = 8))
ggsave(file.path(fig_dir, "F19b_percent_removed_by_factor.png"), g, width = 6.5, height = 6.2, dpi = 300)
cat("done\n")
