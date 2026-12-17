# figure0_flowchart.R -- Figure 0: structure of the simulation study in the ADEMP order of
# Morris et al. (2019): Aims, Data-generating mechanism, Estimands, Methods, Performance measures.
# Content from design/ADEMP.md; factor levels and full formulas belong in the
# report's ADEMP table (Table 1), so the figure keeps only the structure.
# Sized for a US-letter or A4 text block: 6.5 in wide, at most 9 in high, text 9 pt (headings 9.5 pt).
# Drawn with grid (base R) and ragg, so it needs no software outside R. Run from the repository root:
#   Rscript analysis/figure0_flowchart.R
# Output: analysis/figures/F0_simulation_flowchart.png (600 dpi) and .pdf (vector).
library(grid)
out <- file.path("analysis", "figures", "F0_simulation_flowchart")
W <- 6.5; H <- 20                         # width in inches; height set from the content below
FS <- 9; LH <- FS * 1.32 / 72             # font size (pt) and line height (in)
FAM <- "Arial"; PAD <- 0.07
col <- list(A = c("#f2f2f2", "#4d4d4d"), D = c("#e8f0fb", "#2f5597"), E = c("#f1ecf8", "#5b3a8c"),
            M = c("#e9f5e9", "#2e7d32"), P = c("#fdf0e1", "#a0522d"))

# A line is a string ("**" prefix = bold) or a plotmath call.
draw_lines <- function(lines, x, y, w, align) {
  yy <- y + PAD + LH / 2
  for (ln in lines) {
    bold <- is.character(ln) && startsWith(ln, "**"); if (bold) ln <- substring(ln, 3)
    lab <- if (is.character(ln)) ln else as.expression(ln)
    gp <- gpar(fontsize = FS, fontface = if (bold) 2 else 1, fontfamily = FAM)
    if (align == "centre") grid.text(lab, unit(x + w / 2, "in"), unit(H - yy, "in"), gp = gp)
    else grid.text(lab, unit(x + PAD + 0.02, "in"), unit(H - yy, "in"), just = "left", gp = gp)
    yy <- yy + LH
  }
}
box_h <- function(lines) 2 * PAD + length(lines) * LH
box <- function(x, y, w, lines, band, h = box_h(lines), align = "left", valign = "top") {   # (x, y) = top left
  grid.rect(unit(x, "in"), unit(H - y, "in"), unit(w, "in"), unit(h, "in"), just = c("left", "top"),
            gp = gpar(fill = col[[band]][1], col = col[[band]][2], lwd = 0.9))
  draw_lines(lines, x, y + if (valign == "middle") (h - box_h(lines)) / 2 else 0, w, align)
}
arr <- function(x0, y0, x1, y1)
  grid.lines(unit(c(x0, x1), "in"), unit(H - c(y0, y1), "in"),
             arrow = arrow(length = unit(0.07, "in"), type = "closed"), gp = gpar(col = "#444444", fill = "#444444", lwd = 0.9))
# Band: coloured stripe on the left, heading in the band colour, then the content (drawn by fun).
band <- function(y, letter, title, b, fun) {
  grid.text(paste0(letter, "  ", title), unit(X0, "in"), unit(H - y - 0.09, "in"), just = "left",
            gp = gpar(fontsize = 9.5, fontface = 2, col = col[[b]][2], fontfamily = FAM))
  h <- 0.2 + fun(y + 0.2)
  grid.rect(unit(0.02, "in"), unit(H - y, "in"), unit(0.1, "in"), unit(h, "in"), just = c("left", "top"),
            gp = gpar(fill = col[[b]][2], col = NA))
  h
}
X0 <- 0.2; XW <- W - X0 - 0.02; GAP <- 0.2; mid <- X0 + XW / 2

draw <- function() {
  grid.newpage(); y <- 0.03
  # ---- A ----
  h <- band(y, "A", "Aims", "A", function(yy) {
    l <- list("Bias from measurement error in the matching covariate of the Stuart–Rubin (2008) estimator:",
              "1. how large it is in each leg (local C1 pairs, non-local C2 matches);",
              "2. whether the C2 adjustment cancels it or adds to it;",
              "3. whether Kelley scores or noise-equalized Kelley scores remove it;",
              "4. how it differs from the extrapolation bias of the d model (\u03b4\u2081 > 0).")
    box(X0, yy, XW, l, "A"); box_h(l)
  })
  arr(mid, y + h, mid, y + h + GAP); y <- y + h + GAP

  # ---- D ----
  h <- band(y, "D", "Data-generating mechanism: 13,284 conditions × 500 replications", "D", function(yy) {
    wl <- 2.95
    l <- list("**162 Stuart–Rubin conditions",
              "\u03b4\u2081, B, \u03c3\u00b2 in T, curvature a,", "C1 : T size 2 or 5 (100 treated units)",
              "**× 82 measurement-error conditions",
              "reliability \u03c1: 0.9, 0.8, 0.7, 0.6",
              "benchmark: true X (\u03c1 = 1)",
              "error: common variance or equal reliability",
              "C2 location (W only); 2 d models")
    box(X0, yy, wl, l, "D"); hl <- box_h(l)
    xr <- X0 + wl + 0.15; wr <- X0 + XW - xr
    lx <- list("**True covariate X", "in T, C1 and the C2 pool")
    box(xr, yy, wr, lx, "D", align = "centre"); hx <- box_h(lx)
    wy <- (wr - 0.12) / 2; yb <- yy + hx + 0.2
    ly <- list("**Outcome Y", "computed from X", "true effect 0")
    lw <- list("**Observed W", "W = X + error", "reliability \u03c1")
    hb <- max(box_h(ly), box_h(lw))
    box(xr, yb, wy, ly, "D", h = hb, align = "centre", valign = "middle")
    box(xr + wy + 0.12, yb, wy, lw, "D", h = hb, align = "centre", valign = "middle")
    arr(xr + wy / 2, yy + hx, xr + wy / 2, yb); arr(xr + wr - wy / 2, yy + hx, xr + wr - wy / 2, yb)
    # Side box: the sensitivity analysis (dashed border), below the Y and W boxes.
    ls <- list("**Sensitivity: reliability misjudged", "at the 90% interval bounds (Feldt; 10 items,",
               "N = 100); \u03b4\u2081 = 0, both error structures,", "both d models, C2 at C1 or T mean;",
               "3,456 \u00d7 2 conditions + known-reliability arm")
    ys <- yb + hb + 0.15; hs <- box_h(ls)
    grid.rect(unit(xr, "in"), unit(H - ys, "in"), unit(wr, "in"), unit(hs, "in"), just = c("left", "top"),
              gp = gpar(fill = "white", col = col$D[2], lwd = 0.9, lty = "22"))
    draw_lines(ls, xr, ys, wr, "left")
    max(hl, ys + hs - yy)
  })
  arr(mid, y + h, mid, y + h + GAP); y <- y + h + GAP

  # ---- E ----
  h <- band(y, "E", "Estimands", "E", function(yy) {
    l <- list("Primary: average treatment effect on the treated (ATT), true value 0",
              "Secondary: outcome difference d at the C2 matches, true value \u03b4\u2080 + \u03b4\u2081X")
    box(X0, yy, XW, l, "E"); box_h(l)
  })
  arr(mid, y + h, mid, y + h + GAP); y <- y + h + GAP

  # ---- M ----
  h <- band(y, "M", "Methods: one estimator, four matching variables, two d models", "M", function(yy) {
    wl <- 2.75
    l1 <- list("**Matching variable", "true X (benchmark)", "observed W",
               "Kelley score (within group)", "noise-equalized Kelley score")
    l2 <- list("**d model", "constant d (Stuart–Rubin)", "d varying with the matching variable")
    h1 <- box_h(l1); h2 <- box_h(l2)
    box(X0, yy, wl, l1, "M"); box(X0, yy + h1 + 0.12, wl, l2, "M")
    xr <- X0 + wl + 0.2; wr <- X0 + XW - xr
    l3 <- list("**Stuart–Rubin (2008) adjustment",
               "1. Match treated units to C1",
               "    (nearest, caliper 0.2 SD).",
               "2. Exact C2 match for the others",
               "    and for the matched C1 units.",
               "3. Estimate d from C1 and its C2 matches.",
               "4. Impute Y(0) 50 times; Rubin's rules.",
               "SE: Rubin; with C1-reuse term")
    hr <- max(box_h(l3), h1 + 0.12 + h2)
    box(xr, yy, wr, l3, "M", h = hr)
    arr(X0 + wl, yy + h1 / 2, xr, yy + h1 / 2); arr(X0 + wl, yy + h1 + 0.12 + h2 / 2, xr, yy + h1 + 0.12 + h2 / 2)
    hr
  })
  arr(mid, y + h, mid, y + h + GAP); y <- y + h + GAP

  # ---- P ----
  h <- band(y, "P", "Performance measures (each with its Monte Carlo SE)", "P", function(yy) {
    w1 <- 2.75
    l1 <- list("**Per condition", "bias, RMSE", "empirical and model SE, SE ratio",
               "coverage of the 95% interval", "true-X imbalance by leg")
    l2 <- list("**Paired with the benchmark (same data)",
               "bias removed if within 2 MCSE",
               "of the benchmark's bias",
               "precision relative to the Kelley score")
    hb <- max(box_h(l1), box_h(l2))
    box(X0, yy, w1, l1, "P", h = hb); box(X0 + w1 + 0.2, yy, XW - w1 - 0.2, l2, "P", h = hb)
    hb
  })
  y + h + 0.03
}

# Size the page to the content, then draw for real.
tmp <- tempfile(fileext = ".png")
ragg::agg_png(tmp, width = W, height = H, units = "in", res = 72); total <- draw(); invisible(dev.off()); unlink(tmp)
H <- total
stopifnot(H <= 9)                          # must fit a letter/A4 text block with its caption
ragg::agg_png(paste0(out, ".png"), width = W, height = H, units = "in", res = 600); invisible(draw()); invisible(dev.off())
grDevices::cairo_pdf(paste0(out, ".pdf"), width = W, height = H, family = FAM); invisible(draw()); invisible(dev.off())
cat("Figure 0:", W, "x", round(H, 2), "in, text", FS, "pt\n")
