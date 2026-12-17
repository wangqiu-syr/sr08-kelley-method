# labels.R -- display labels for every figure and table: the paper's terms, in one place.
# Data keep the code names (method X, W, kelley, contam; dmodel sr08, dx; err common, equal); figures
# and tables show these labels. Figures use plain text (Greek letters as characters, no plotmath), as
# Figure 0 does. Sourced by analysis/analyze_full_v1.R and analysis/figure0_flowchart.R.
LAB <- list(
  method = c(X = "true X (benchmark)", W = "observed W", kelley = "Kelley score", contam = "noise-equalized Kelley score"),
  dmodel = c(sr08 = "constant d", dx = "score-varying d"),
  err    = c(common = "common error variance", equal = "equal reliability", none = "—"),
  leg    = c(c1 = "C1 pairs", c2t = "C2 matches of treated units", c1c2 = "C1 units and their C2 matches"),
  se     = c(rubin = "Rubin's rules", cov = "with C1-reuse term", corr = "corrected (slope-scaled group-mean term)"),
  rho    = "reliability ρ in C1",
  rho_b  = "reliability ρ in C1 (1 = benchmark)",
  d1     = "δ₁",
  s2t    = "σ² in T",
  ratio  = "C1 : T size",
  g2     = "C2 location g₂",
  nu2    = "added error variance ν²",
  att    = "bias of the ATT estimate (true ATT = 0)"
)
lab_a <- function(x) paste("a =", sub("^-", "−", x))          # facet strips for the curvature a

# Column headers of the tables: code name -> paper term.
LAB_COL <- c(method = "method", err = "error structure", rho = "ρ", a = "a", dmodel = "d model",
             g2 = "g₂", g2lab = "g₂", s2t = "σ² in T", n_set = "conditions",
             d1grp = "δ₁", settings = "conditions", groups = "condition groups",
             within2 = "within 2 MCSE of benchmark", std_bias = "standardized bias (%)")

# Words in table notes and headings: code or working terms -> paper terms.
fix_terms <- function(x) {
  x <- gsub("\\bsettings\\b", "conditions", x); x <- gsub("\\bsetting\\b", "condition", x)
  x <- gsub("Oracle", "Benchmark", x); x <- gsub("oracle", "benchmark", x)
  x <- gsub("\\btwins\\b", "C2 matches", x); x <- gsub("\\btwin\\b", "C2 match", x)
  x <- gsub("sr08 d model", "constant-d model", x); x <- gsub("dx d model", "score-varying-d model", x)
  x <- gsub("d1 = 0", "δ₁ = 0", x); x <- gsub("d1 > 0", "δ₁ > 0", x)
  x <- gsub("contam_noop", "no added noise", x); x <- gsub("[Cc]ontamination", "noise equalization", x)
  x <- gsub("\\bcontam\\b", "noise-equalized Kelley score", x); x <- gsub("\\bkelley\\b", "Kelley score", x)
  x <- gsub(" ?\\(ADEMP[^)]*\\)", "", x)                         # no references to the study plan in outputs
  x
}
