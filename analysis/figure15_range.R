# figure15_range.R -- F15: where the noise-equalized Kelley score exists (shaded) and how much precision it
# costs there (colour). It exists iff min_g var_g > max_g var_g (1 - rho_g) (true-score variances var_g);
# with kappa = smallest / largest true-score variance this is rho > 1 - kappa under equal reliability and
# rho_min > (1 - kappa) / (2 - kappa) under a common error variance (rho_min = reliability in the group with
# the smallest true-score variance). Checked against the design's availability in every err x rho x s2t cell.
# Design points: kappa = 1/3 for sigma2_T = 0.5 (T 0.5; C1 and C2 1.5) and for sigma2_T = 1.5 (T 1.5;
# C1 and C2 0.5); kappa = 1 for sigma2_T = 1 (all groups 1: no noise needed). Precision lost (%) =
# -100 x the median over conditions of (EmpSE_Kelley / EmpSE_noise-equalized)^2 - 1.
# Inputs: results/full_v1/settings_summary.csv.gz and analysis/tables/paired_by_setting.csv.gz (written by
# analysis/analyze_full_v1.R). Run from the repository root:  Rscript analysis/figure15_range.R
# Output: analysis/figures/F15_noise_equalizer_range.png (6.5 x 4.9 in, 300 dpi).
suppressPackageStartupMessages({ library(data.table); library(ggplot2); library(patchwork) })
s <- fread(file.path("results", "full_v1", "settings_summary.csv.gz"))
pb <- fread(file.path("analysis", "tables", "paired_by_setting.csv.gz"))[, .(id, relprec_ke)]
s <- merge(s, pb, by = "id")

kap_of <- function(s2t) min(s2t, 2 - s2t) / max(s2t, 2 - s2t)
rmin_of <- function(err, rho, s2t) if (err == "equal") rho else { su <- (2 - s2t) * (1 - rho) / rho; min(s2t, 2 - s2t) / (min(s2t, 2 - s2t) + su) }
bound_of <- function(err, kap) if (err == "equal") 1 - kap else (1 - kap) / (2 - kap)
dp <- unique(s[method == "contam", .(err, rho, s2t, avail, contam_noop)])
dp[, `:=`(kappa = kap_of(s2t), rho_min = rmin_of(err, rho, s2t)), by = .(err, rho, s2t)]
dp[, exists := rho_min > bound_of(err, kappa) | kappa == 1, by = .(err, rho, s2t)]
stopifnot(identical(dp$exists, dp$avail))
rp <- s[method == "contam" & avail & !contam_noop, .(lost = -100 * median(relprec_ke)), by = .(err, rho, s2t)]
dp <- merge(dp, rp, by = c("err", "rho", "s2t"), all.x = TRUE)
# One symbol key: filled circle / triangle = available (colour = precision lost), x = not available,
# open circle = kappa = 1, no noise needed. The two kappa = 1/3 patterns are offset vertically.
KEYS <- c("s05", "s15", "na", "noop")
KLAB <- c(s05 = quote(sigma[T]^2 == 0.5*": available"), s15 = quote(sigma[T]^2 == 1.5*": available"),
          na = quote("not available (outside the region)"), noop = quote(kappa == 1*": no noise needed (= Kelley score)"))
dp[, key := fifelse(!avail, "na", fifelse(contam_noop, "noop", fifelse(s2t < 1, "s05", "s15")))]
dp[, key := factor(key, KEYS)]
dp[, ky := kappa + fifelse(kappa < 1, fifelse(s2t < 1, -0.025, 0.025), 0)]
kg <- seq(0.05, 1, by = 0.005)
TS <- 2.8
panel <- function(e) {
  d <- dp[err == e]
  reg <- data.table(kappa = kg, lo = if (e == "equal") 1 - kg else (1 - kg) / (2 - kg))
  g <- ggplot() + geom_ribbon(data = reg, aes(y = kappa, xmin = lo, xmax = 1), orientation = "y", fill = "#1B9E77", alpha = 0.15) +
    geom_line(data = reg, aes(lo, kappa), linewidth = 0.4, orientation = "y") +
    annotate("text", x = 0.97, y = 0.62, hjust = 1, size = TS, colour = "#14705A", label = "noise-equalized\nscore exists") +
    geom_point(data = d[key %in% c("s05", "s15")], aes(rho_min, ky, shape = key, fill = lost), size = 2.4, stroke = 0.4) +
    geom_point(data = d[key %in% c("na", "noop")], aes(rho_min, ky, shape = key), size = 2.4, stroke = 0.7) +
    scale_shape_manual(values = c(s05 = 21, s15 = 24, na = 4, noop = 1), breaks = KEYS, labels = KLAB, drop = FALSE, name = NULL) +
    scale_fill_gradient(low = "grey92", high = "#67000D", limits = c(0, 100), breaks = c(0, 25, 50, 75, 100),
                        name = "precision lost relative to\nthe Kelley score (%)") +
    guides(shape = guide_legend(order = 1, ncol = 2, override.aes = list(fill = "grey60")), fill = guide_colourbar(order = 2, barwidth = unit(90, "pt"))) +
    scale_x_continuous(limits = c(0, 1.04), breaks = seq(0, 1, .2)) +
    scale_y_continuous(limits = c(0.05, 1.04), breaks = c(.2, 1/3, .6, .8, 1), labels = c("0.2", "1/3", "0.6", "0.8", "1")) +
    labs(y = "κ = smallest / largest true-score variance") +
    theme_bw(base_size = 9) + theme(panel.grid.minor = element_blank(), plot.title = element_text(face = "bold", size = 9))
  if (e == "equal") {
    g + annotate("text", x = 0.33, y = 0.72, size = TS, angle = -38, label = "ρ = 1 − κ") +
      labs(title = "A. Equal reliability", x = "reliability ρ")
  } else {
    lab <- d[key != "noop", .(rho_min, ky, txt = sprintf("ρ = %s", sub("^0", "", format(rho))), s2t)]
    # the label of the point closest to the boundary (sigma2_T = 0.5, rho = .7) goes above its point, clear of the curve
    lab[, up := s2t > 1 | txt == "ρ = .7"]
    g + geom_text(data = lab, aes(rho_min, ky + fifelse(up, 0.04, -0.04), label = txt, hjust = fifelse(up, 0, 1)), size = 2.3, angle = 90) +
      annotate("text", x = 0.17, y = 0.62, size = TS, angle = -60, parse = TRUE,
               label = 'rho[min] == (1 - kappa) / (2 - kappa)') +
      labs(title = "B. Common error variance",
           x = quote(atop("reliability in the group with the smallest", "true-score variance, "*rho[min])))
  }
}
g <- (panel("equal") | panel("common")) + plot_layout(guides = "collect") &
  theme(legend.position = "bottom", legend.box = "vertical", legend.text = element_text(size = 8), legend.title = element_text(size = 8))
ggsave(file.path("analysis", "figures", "F15_noise_equalizer_range.png"), g, width = 6.5, height = 4.9, dpi = 300)
print(dp[order(err, -rho, s2t), .(err, rho, s2t, kappa, rho_min = round(rho_min, 3), avail, contam_noop, lost = round(lost, 1))])
cat("done\n")
