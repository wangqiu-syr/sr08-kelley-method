# figure_anatomy.R -- anatomy figure: where T and C1 overlap and where C2 is used, why matching on W leaves a gap, how the three legs of the
# local/non-local estimator carry it, why the Kelley score closes it, and what remains with a curved outcome
# and a score-varying treatment-control difference. Run from the repository root:
#   Rscript analysis/figure_anatomy.R
# Output: analysis/figures/F00b_anatomy.png (6.5 in wide). Panel D reads the simulated points from
# analysis/tables/T1_main_d1eq0.md (constant-d model, a = 0, common error variance), so run
# analysis/analyze_full_v1.R first. Panels B, C, E and F are exact for the values stated in them;
# panel A is an illustration (C2 drawn wide and tall, not to scale); panel G uses panel A's set-up and shading rule (delta1 = 1), computed exactly, not simulated.
suppressPackageStartupMessages({ library(ggplot2); library(patchwork) })
source(file.path("analysis", "labels.R"))
pal <- c(X = "grey45", W = "#D7301F", kelley = "#2166AC", contam = "#1B9E77")
col_T <- "#D7301F"; col_C1 <- "grey30"; col_C2 <- "#B35806"
TS <- 2.9                                                    # annotation text size in mm (about 8 pt)
th <- theme_bw(base_size = 9) + theme(panel.grid.minor = element_blank(), plot.title = element_text(face = "bold", size = 9),
                                      legend.background = element_blank(), legend.key = element_blank(),
                                      legend.text = element_text(size = 8), legend.key.height = unit(9, "pt"))

# A. Groups and overlap (true X; B = 1, sigma2_T = 1.5): T = N(0.5, 1.5), 100 units; C1 = N(-0.5, 0.5), 200 units;
# C2 = non-local pool, unlimited, drawn as 3 x N(0, 2.5) (wide and tall; covers T and C1; not to scale).
# Shaded: the treated density beyond the point where the T and C1 densities cross (x > 0), where C1 thins out
# and treated units are matched in C2 (Stuart & Rubin, 2008, Figure 1).
fT <- function(x) dnorm(x, 0.5, sqrt(1.5)); fC <- function(x) dnorm(x, -0.5, sqrt(0.5))
xi <- uniroot(function(x) fT(x) - fC(x), c(0, 2), tol = 1e-12)$root      # 0.2546
xa <- seq(-4, 4.5, length.out = 801)
kA <- c("C2: non-local pool, unlimited (drawn wide and tall; covers T and C1)", "C1: local controls, N(−0.5, 0.5), 200 units",
        "T: treated, N(0.5, 1.5), 100 units", "treated with few C1 neighbours → matched in C2")
lA <- rbind(data.frame(x = xa, y = 3 * dnorm(xa, 0, sqrt(2.5)), k = kA[1]), data.frame(x = xa, y = fC(xa), k = kA[2]),
            data.frame(x = xa, y = fT(xa), k = kA[3]))
rA <- rbind(data.frame(x = xa, y = 3 * dnorm(xa, 0, sqrt(2.5)), k = kA[1]),
            data.frame(x = xa[xa >= xi], y = fT(xa[xa >= xi]), k = kA[4]))
lA$k <- factor(lA$k, kA); rA$k <- factor(rA$k, kA)
pA <- ggplot() + geom_area(data = rA, aes(x, y, fill = k), colour = NA, position = "identity") +
  geom_line(data = lA, aes(x, y, colour = k, linetype = k), linewidth = 0.7) +
  scale_colour_manual(values = c(col_C2, col_C1, col_T, NA), breaks = kA, drop = FALSE, name = NULL) +
  scale_linetype_manual(values = c("dashed", "solid", "solid", "blank"), breaks = kA, drop = FALSE, name = NULL) +
  scale_fill_manual(values = c(alpha(col_C2, 0.1), NA, NA, alpha(col_T, 0.3)), breaks = kA, drop = FALSE, name = NULL) +
  guides(colour = guide_legend(ncol = 2, byrow = FALSE)) +
  scale_y_continuous(limits = c(0, 1.25), breaks = c(0, .5, 1)) + scale_x_continuous(breaks = seq(-4, 4, 2)) +
  labs(title = "A. T and C1 overlap only partly; C2 covers the rest", x = "true covariate X", y = "density") +
  th + theme(legend.position = c(0.5, 0.99), legend.justification = c(0.5, 1), legend.key.width = unit(12, "pt"),
             legend.text = element_text(size = 7), legend.spacing.x = unit(2, "pt"))
# B. Expected true X given W in T and C1: equal reliability rho = .7, mu_T = .5, mu_C1 = -.5 (B = 1).
rho <- .7; muT <- .5; muC <- -.5; w0 <- 0.6
dA <- rbind(data.frame(W = c(-2.5, 2.5), g = "treated (T)", mu = muT), data.frame(W = c(-2.5, 2.5), g = "local controls (C1)", mu = muC))
dA$EX <- dA$mu + rho * (dA$W - dA$mu)
dA$g <- factor(dA$g, c("treated (T)", "local controls (C1)"))
yT <- muT + rho * (w0 - muT); yC <- muC + rho * (w0 - muC)
pB <- ggplot(dA, aes(W, EX, colour = g)) + geom_line(linewidth = 0.7) +
  geom_vline(xintercept = w0, linetype = "dotted", linewidth = 0.3) +
  annotate("segment", x = w0, xend = w0, y = yC, yend = yT, arrow = arrow(ends = "both", length = unit(3, "pt")), linewidth = 0.4) +
  annotate("text", x = 2.6, y = -1.45, hjust = 1, size = TS, label = "at the same W, expected X\ndiffers by (1 − ρ)B = 0.30\n(ρ = 0.7, B = 1)") +
  scale_colour_manual(values = c(col_T, col_C1), name = NULL) +
  labs(title = "B. Why matching on W leaves a gap", x = "observed covariate W", y = "expected true X given W") +
  th + theme(legend.position = c(0.02, 0.98), legend.justification = c(0, 1))

# C. The three legs: matched comparisons and the gap in expected true X each carries when matching on W.
ry <- c(4.3, 2.75, 1.2)                                       # rows: leg 1, 2, 3; left boxes 0-1.8, right boxes 3.6-5
bx <- data.frame(x0 = rep(c(0, 3.6), each = 3), x1 = rep(c(1.8, 5), each = 3), y = rep(ry, 2),
                 lab = c("treated unit\nwith C1 match", "treated unit\nwithout C1 match", "matched\nC1 unit", "C1 match", "C2 match", "its C2 match"),
                 col = c(col_T, col_T, col_C1, col_C1, col_C2, col_C2))
# Labels with subscripts are plotmath strings (parse = TRUE).
gapx <- function(a, b) sprintf('"gap (1 − "*rho*")("*mu[%s]*" − "*mu[%s]*")"', a, b)
lg <- data.frame(y = ry, top = c(paste0('"leg 1: C1 pairs; "*', gapx("T", "C1")), paste0('"leg 2: C2 matches of treated units; "*', gapx("T", "C2")),
                                   paste0('"leg 3: estimates d; "*', gapx("C1", "C2"))))
nC <- c('"Leg 2 is corrected by the d estimated in leg 3:"',
        '"net gap = leg 2 − leg 3 = (1 − "*rho*")("*mu[T]*" − "*mu[C1]*")."',
        '"The C2 location "*mu[C2]*" cancels; the error gap stays."')
TC <- 2.55                                                   # smaller text inside panel C
pC <- ggplot() + geom_segment(data = lg, aes(x = 1.8, xend = 3.6, y = y, yend = y), linewidth = 0.4) +
  geom_rect(data = bx, aes(xmin = x0, xmax = x1, ymin = y - 0.38, ymax = y + 0.38), fill = "white", colour = bx$col, linewidth = 0.6) +
  geom_text(data = bx, aes(x = (x0 + x1) / 2, y = y, label = lab), size = TC, lineheight = 0.85) +
  geom_text(data = lg, aes(x = 2.5, y = y + 0.62, label = top), size = TC, parse = TRUE) +
  annotate("text", x = 2.5, y = c(0.45, 0.07, -0.31), size = TC, colour = col_C2, label = nC, parse = TRUE) + coord_cartesian(xlim = c(-0.05, 5.05), ylim = c(-0.6, 5.0), clip = "off") +
  labs(title = "C. Three legs (matched comparisons)") + theme_void(base_size = 9) +
  theme(plot.title = element_text(face = "bold", size = 9))

# D. Bias of the ATT estimate against rho: theory (1 - rho)B with B = 1 (the mean of B over conditions)
# and the simulated points of T1 (constant d, a = 0, common error variance), with +/- 2 MCSE.
t1 <- readLines(file.path("analysis", "tables", "T1_main_d1eq0.md"), encoding = "UTF-8")
t1 <- t1[seq(grep("^## constant-d", t1), grep("^## score-varying", t1) - 1)]
rd <- function(m) {
  r <- grep(sprintf("^\\| %s \\| %s \\| 0\\.[6-9] \\| 0\\.0 \\|", LAB$method[[m]], LAB$err[["common"]]), t1, value = TRUE)
  p <- lapply(strsplit(r, "|", fixed = TRUE), trimws)
  data.frame(method = m, rho = sapply(p, function(z) as.numeric(z[4])),
             bias = sapply(p, function(z) as.numeric(sub(" .*", "", z[7]))),
             mcse = sapply(p, function(z) as.numeric(sub(".*\\((.*)\\)", "\\1", z[7]))))
}
pts <- rbind(rd("W"), rd("kelley")); stopifnot(nrow(pts) == 8)
th_l <- rbind(data.frame(method = "W", rho = c(1, .6), bias = 1 - c(1, .6)), data.frame(method = "kelley", rho = c(1, .6), bias = 0))
# One legend with four keys: theory lines (dashed) and simulated points (±2 MCSE bars, not in the key).
kD4 <- c("theory, W: (1 − ρ)B", "theory, Kelley score: 0", "simulated, W (±2 MCSE)", "simulated, Kelley score")
th_l$k <- factor(kD4[ifelse(th_l$method == "W", 1, 2)], kD4); pts$k <- factor(kD4[ifelse(pts$method == "W", 3, 4)], kD4)
pD <- ggplot() + geom_line(data = th_l, aes(rho, bias, colour = k), linetype = "dashed", linewidth = 0.5) +
  geom_errorbar(data = pts, aes(rho, ymin = bias - 2 * mcse, ymax = bias + 2 * mcse, colour = k), width = 0.012, linewidth = 0.4, show.legend = FALSE) +
  geom_point(data = pts, aes(rho, bias, colour = k, shape = k), size = 1.8) +
  scale_x_reverse(breaks = c(1, .9, .8, .7, .6)) +
  scale_y_continuous(limits = c(-0.02, 0.46), breaks = seq(0, .4, .1),
                     sec.axis = sec_axis(~ 100 * (1 - .), name = "bias reduction (%)", breaks = seq(60, 100, 10))) +
  scale_colour_manual(values = unname(pal[c("W", "kelley", "W", "kelley")]), breaks = kD4, drop = FALSE, name = NULL) +
  scale_shape_manual(values = c(NA, NA, 16, 15), breaks = kD4, drop = FALSE, name = NULL) +
  guides(colour = guide_legend(override.aes = list(linetype = c("dashed", "dashed", "blank", "blank")))) +
  labs(title = "D. Bias (1 − ρ)B; bias reduction 100ρ%", x = "reliability ρ", y = "bias of the ATT estimate") +
  th + theme(legend.position = c(0.02, 0.99), legend.justification = c(0, 1), legend.text = element_text(size = 7.5))

# E. With the Kelley score K = lambda_g W + (1 - lambda_g) mu_g, E(X | K, g) = K in every group.
# Bands: +/- 1 SD of true X given K, sqrt(sigma2_g (1 - rho)): equal reliability, rho = .7, sigma2_T = 1.5,
# sigma2_C1 = .5 (the values of panel F): T +/- 0.67, C1 +/- 0.39.
sdT <- sqrt(1.5 * (1 - rho)); sdC <- sqrt(0.5 * (1 - rho))
kD <- c(-2.5, 2.5)
bD <- rbind(data.frame(K = kD, lo = kD - sdT, hi = kD + sdT, b = sprintf("T: ±1 SD of true X (%.2f)", sdT)),
            data.frame(K = kD, lo = kD - sdC, hi = kD + sdC, b = sprintf("C1: ±1 SD of true X (%.2f)", sdC)))
bD$b <- factor(bD$b, unique(bD$b))
lD <- rbind(data.frame(K = kD, y = kD, l = "T: E(X | K)"), data.frame(K = kD, y = kD, l = "C1: E(X | K), same line"))
lD$l <- factor(lD$l, unique(lD$l))
pE <- ggplot() + geom_ribbon(data = bD, aes(K, ymin = lo, ymax = hi, fill = b)) +
  geom_line(data = lD, aes(K, y, colour = l, linetype = l), linewidth = 0.8) +
  annotate("text", x = 2.6, y = -2.55, hjust = 1, size = TS, label = "the lines of panel B merge;\nthe spread differs (panel F)") +
  scale_fill_manual(values = c(alpha(col_T, 0.15), alpha("grey40", 0.35)), name = NULL) +
  scale_colour_manual(values = c(col_T, "grey30"), name = NULL) + scale_linetype_manual(values = c("solid", "22"), name = NULL) +
  scale_y_continuous(limits = c(-3.3, 4.3), breaks = -3:3) +
  guides(fill = guide_legend(order = 1), colour = guide_legend(order = 2), linetype = guide_legend(order = 2)) +
  labs(title = "E. Kelley score: same mean", x = quote("Kelley score K = "*lambda[g]*"W + (1 − "*lambda[g]*")"*mu[g]), y = "true X given K") +
  th + theme(legend.position = c(0.02, 0.99), legend.justification = c(0, 1), legend.spacing.y = unit(0, "pt"), legend.box = "vertical")

# F. At the same K the spread of true X differs by group: Var(X | K) = sigma2_g (1 - rho). Equal reliability,
# rho = .7, sigma2_T = 1.5, sigma2_C1 = .5: 0.45 vs 0.15; noise equalization raises C1 to 0.45.
# With outcome exp(aX), a = .5, the means at K = 0 differ by exp(a^2 .45/2) - exp(a^2 .15/2) = 0.039,
# about (a^2/2)(0.45 - 0.15) = 0.0375.
x <- seq(-2, 2, length.out = 401)
dE <- rbind(data.frame(x = x, y = dnorm(x, 0, sqrt(.45)), g = "T: Var(X | K) = 0.45"),
            data.frame(x = x, y = dnorm(x, 0, sqrt(.15)), g = "C1 before: 0.15"),
            data.frame(x = x, y = dnorm(x, 0, sqrt(.45)), g = "C1 + added noise: 0.45"))
dE$g <- factor(dE$g, unique(dE$g))
pF <- ggplot(dE, aes(x, y, colour = g, linetype = g)) + geom_line(linewidth = 0.7) +
  annotate("text", x = 2, y = 1.1, hjust = 1, size = TS, label = "a = 0.5: outcomes\ndiffer by ≈\n(a²/2)(0.45 − 0.15)\n= 0.04") +
  scale_colour_manual(values = c(col_T, col_C1, pal[["contam"]]), name = NULL) +
  scale_linetype_manual(values = c("solid", "solid", "dashed"), name = NULL) +
  scale_y_continuous(limits = c(0, 1.6), breaks = seq(0, 1.5, .3)) +
  labs(title = "F. Curved outcome: spread matters", x = "true X − K (units matched at the same K)", y = "density") +
  th + theme(legend.position = c(0.02, 0.99), legend.justification = c(0, 1))

# G. Panel A's set-up with delta1 = 1, true d(X) = delta1 X. Panel A's shading rule: treated units below the
# crossing xi have C1 matches (exact, so the C1 units used for d have the same X); treated units above it are
# matched in C2. Bands: 10th-90th centiles of treated X below / above xi (truncated normal); marks: their means.
# The constant d estimate is delta1 x (mean X of the C1 units used for d); at the C2-matched treated units the
# true d is delta1 x their mean X, so the extrapolation bias is -delta1 dx (dx = difference of the means).
d1G <- 1; sT <- sqrt(1.5); FG <- pnorm(xi, 0.5, sT); zG <- (xi - 0.5) / sT
bandE <- qnorm(c(.1, .9) * FG, 0.5, sT); bandU <- qnorm(FG + c(.1, .9) * (1 - FG), 0.5, sT)
mE <- 0.5 - sT * dnorm(zG) / pnorm(zG); mU <- 0.5 + sT * dnorm(zG) / (1 - pnorm(zG)); dxG <- mU - mE
dhat <- d1G * mE                                              # -0.64
kG <- c("true d(X) = δ₁X (δ₁ = 1)", "score-varying d estimate (follows d(X))", "constant d estimate")   # longest entry second, clear of the line
xr <- c(-2.3, 3.2)
dF <- rbind(data.frame(x = xr, y = d1G * xr, g = kG[1]), data.frame(x = xr, y = d1G * xr, g = kG[2]),
            data.frame(x = xr, y = dhat, g = kG[3]))
dF$g <- factor(dF$g, kG)
pG <- ggplot(dF, aes(x, y, colour = g, linetype = g)) +
  annotate("rect", xmin = bandE[1], xmax = bandE[2], ymin = -Inf, ymax = Inf, fill = "grey85", alpha = 0.6) +
  annotate("rect", xmin = bandU[1], xmax = bandU[2], ymin = -Inf, ymax = Inf, fill = "#F4CCCC", alpha = 0.5) +
  geom_hline(yintercept = 0, linewidth = 0.25, colour = "grey40") +
  annotate("segment", x = c(mE, mU), xend = c(mE, mU), y = -2.5, yend = -2.2, linewidth = 0.5) +
  geom_line(linewidth = 0.7) +
  annotate("segment", x = mE, xend = mU, y = -1.75, yend = -1.75, arrow = arrow(ends = "both", length = unit(3, "pt")), linewidth = 0.4) +
  annotate("text", x = (mE + mU) / 2, y = -1.62, vjust = 0, size = TS, label = sprintf("Δx = %.2f", dxG)) +
  annotate("segment", x = mU, xend = mU, y = dhat, yend = d1G * mU, arrow = arrow(ends = "both", length = unit(3, "pt")), linewidth = 0.4) +
  annotate("text", x = mU + 0.08, y = -0.45, hjust = 0, vjust = 0, size = TS * 0.9, lineheight = 0.9, label = "extrapolation bias\nfor these units") +
  annotate("text", x = mU + 0.08, y = -0.85, hjust = 0, vjust = 1, size = TS * 0.9, label = "= −δ₁Δx") +
  annotate("text", x = mE, y = -2.75, size = TS * 0.9, label = sub("-", "−", sprintf("mean %.2f", mE))) +
  annotate("text", x = mU, y = -2.62, vjust = 1, size = TS * 0.9, lineheight = 0.85, label = sprintf("mean %.2f\n(%.0f%% of treated)", mU, 100 * (1 - FG))) +
  annotate("text", x = mean(bandE), y = -4.75, size = TS * 0.9, lineheight = 0.85, label = "where d is estimated\n(C1 units\nused for d)") +
  annotate("text", x = mean(bandU), y = -4.75, size = TS * 0.9, lineheight = 0.85, label = "where d is used\n(treated units\nmatched in C2)") +
  scale_colour_manual(values = c("black", pal[["contam"]], col_C2), name = NULL) +
  scale_linetype_manual(values = c("solid", "dotted", "dashed"), name = NULL) +
  scale_x_continuous(breaks = -2:3, expand = expansion(0)) + coord_cartesian(xlim = xr, ylim = c(-5.5, 3.2)) +
  labs(title = "G. δ₁ > 0: a constant d is extrapolated\nto the treated units matched in C2", x = "covariate X", y = "C2 − C1 outcome difference d") +
  th + theme(legend.position = c(0.01, 0.99), legend.justification = c(0, 1), legend.text = element_text(size = 7),
                 legend.key.width = unit(12, "pt"))

g <- pA / (pB | pC) / (pD | pE) / (pF | pG) + plot_layout(heights = c(0.85, 1, 1, 1))
ggsave(file.path("analysis", "figures", "F00b_anatomy.png"), g, width = 6.5, height = 9, dpi = 300)
cat("done\n")
