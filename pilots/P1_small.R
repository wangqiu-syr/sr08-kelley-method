# P1_small.R -- small pilot grid to set the ranges of the main run (not a result).
# Run from the repository root, after P0_tests.R passes:  Rscript pilots/P1_small.R
# Output: results/pilot_P1f/ (checkpoints with per-replication rows), pilots/P1_summary.md
# P1f (me_version 5): a0 = "linear" (a = 0 is Y = X) and a = 0 added; C1-reuse term with s2 from pair differences.
source(file.path("modules", "me-kelley", "R", "me_kelley.R"))
g <- me_grid(rho = c(1, .8, .6), err = c("common", "equal"), g2 = c(0, .5, 1),
             method = c("W", "kelley", "contam"), dmodel = c("sr08", "dx"),
             d1 = c(0, 1), B = 1, s2t = c(.5, 1, 1.5), a = c(-.5, 0, .5), Nt = 100, ratio = 2)
cat(nrow(g), "settings\n")
out <- file.path("results", "pilot_P1f")
res <- me_run_par(g, out_dir = out, reps = 100, J = 20)
s <- res$summary; s <- s[s$avail %in% TRUE, ]
saveRDS(res, file.path(out, "pilot_P1_all.rds"))

# Note: aggregate() drops rows whose grouping value is NA, so a table grouped by g2 loses kelley and
# contam (g2 = NA); group by g2 only within method W, or recode NA first.
agg <- function(d, by) {
  v <- c("bias", "xgap_c1", "xgap_c2t", "xgap_c1c2", "coverage", "coverage_cov", "se_ratio", "se_ratio_cov", "pct_red", "pct_c1")
  a <- aggregate(d[v], d[by], function(x) round(mean(x, na.rm = TRUE), 3))
  a[do.call(order, unname(a[by])), ]   # unname: a column called "method" would hit order()'s argument
}
md_tab <- function(df) c(paste("|", paste(names(df), collapse = " | "), "|"),
                         paste("|", paste(rep("---", ncol(df)), collapse = " | "), "|"),
                         apply(df, 1, function(r) paste("|", paste(r, collapse = " | "), "|")))
na <- sum(!(res$summary$avail %in% TRUE))
txt <- c("# Pilot P1 (small grid; not a result)", "",
  sprintf("Run %s, R %s, me_version %d. %d settings (%d with contamination not available, %d contam_noop), 100 reps, J = 20, seed 2008. Output: %s.",
          format(Sys.time(), "%Y-%m-%d %H:%M"), getRversion(), me_version, nrow(g), na, sum(s$contam_noop), out), "",
  "Grid: rho {1,.8,.6} x err {common, equal} x g2 {0,.5,1} (W only) x method {W, kelley, contam} x dmodel {sr08, dx};",
  "SR08 part: d1 {0,1}, B = 1, s2t {.5,1,1.5}, a {-.5,0,.5}, Nt = 100, ratio 2. a0 = \"linear\": a = 0 is the linear outcome Y = X.", "",
  "coverage, se_ratio: Rubin's rules. coverage_cov, se_ratio_cov: with the C1-reuse covariance term, s2 from the twin - C1 pair differences.",
  "SE ratio = ModSE / EmpSE, ModSE = sqrt(mean T). At 100 reps the MCSE of a cell's coverage is about 0.02 per setting.", "",
  "Signed bias is never averaged over a (ADEMP): every pooled table is split by a.", "",
  "## By method, error structure, rho and a (d1 = 0)", "", md_tab(agg(s[s$d1 == 0, ], c("method", "err", "rho", "a"))), "",
  "## By method, d model, rho and a (d1 = 1)", "", md_tab(agg(s[s$d1 == 1, ], c("method", "dmodel", "rho", "a"))), "",
  "## Curved outcome x unequal variances (a = .5, s2t = 1.5, d1 = 0, sr08 d model)", "",
  md_tab(agg(s[s$a == .5 & s$s2t == 1.5 & s$d1 == 0 & s$dmodel == "sr08", ], c("method", "err", "rho"))), "",
  "## SE ratio and coverage by a, kelley and contam, d1 = 0 (where the remaining SE shortfall sits)", "",
  md_tab(agg(s[s$d1 == 0 & s$method %in% c("kelley", "contam"), ], c("a", "method", "rho"))), "",
  "## s2 in the C1-reuse term: s2_pair vs s2hat (mean over settings), by method and a, d1 = 0", "",
  md_tab(aggregate(cbind(s2hat, s2_pair) ~ method + a, data = s[s$d1 == 0, ], FUN = function(x) round(mean(x), 4))), "",
  "## C2 location, W only (g2 does not apply to kelley/contam; rho = .6, d1 = 0, sr08 d model), by a", "",
  md_tab(agg(s[s$rho == .6 & s$d1 == 0 & s$dmodel == "sr08" & s$method == "W", ], c("method", "g2", "a"))), "",
  sprintf("Mean seconds per setting: %.1f", mean(s$sec)))
writeLines(txt, file.path("pilots", "P1_summary.md")); cat(txt, sep = "\n")
