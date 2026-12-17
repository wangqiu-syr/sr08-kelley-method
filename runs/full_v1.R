# full_v1.R -- full run (design: design/ADEMP.md): me_grid() default (13,284
# settings), 500 replications, J = 50, seed 2008. Run from the repository root:
#   Rscript runs/full_v1.R
# Output: results/full_v1/ -- one checkpoint per setting (setting_XXXXX.rds: summary row and every
# replication's row; not in git), meta.rds, progress.log, summary_all.rds (all summary rows; not in
# git), settings_summary.csv.gz (the same rows, committed) and summary.md (counts, errors, headline
# tables). Rerunning resumes: settings already on disk are skipped.
#
# The settings are run in chunks through me_run_par(), one chunk per block of 12 engine base ids
# (the default grid uses 162 of the engine's bases, so this gives 54 chunks of 3 bases, 246 settings)
# (modules/me-kelley/R/me_kelley.R, unchanged). Each call returns its chunk's summary and replication
# rows; only the summary is kept, because the replication rows of the whole grid (6.6 million rows)
# do not fit in this machine's memory. The replication rows stay in the checkpoints.
t_start <- Sys.time()
source(file.path("modules", "me-kelley", "R", "me_kelley.R"))
out <- file.path("results", "full_v1")
reps <- 500; J <- 50; seed <- 2008
workers <- max(1, parallel::detectCores() - 1)
g <- me_grid()
stopifnot(nrow(g) == 13284, all(g$a0 == "linear"))
chunks <- split(g$id, (g$base_id - 1) %/% 12)

run_all <- function(pass) {
  for (k in seq_along(chunks)) {
    ids <- chunks[[k]]
    if (all(file.exists(vapply(ids, function(i) me_ck(out, i), "")))) next
    cat(format(Sys.time(), "%H:%M:%S"), "pass", pass, "chunk", k, "of", length(chunks), "\n")
    r <- tryCatch(me_run_par(g, ids = ids, out_dir = out, reps = reps, J = J, seed = seed, workers = workers),
                  error = function(e) e)
    if (inherits(r, "error")) {
      sr08_log(file.path(out, "progress.log"), "CHUNK ", k, " FAILED (pass ", pass, "): ", conditionMessage(r))
      if (grepl("different design", conditionMessage(r))) stop(conditionMessage(r))
    }
    rm(r); invisible(gc())
  }
}
run_all(1)
# A second pass reruns anything missing (a write that failed, a chunk that stopped). Each setting
# draws from its own base setting's stream, so a rerun gives the same numbers.
missing1 <- g$id[!file.exists(vapply(g$id, function(i) me_ck(out, i), ""))]
if (length(missing1)) run_all(2)
t_end <- Sys.time()

# ---- collect the summary rows (replication rows dropped as each checkpoint is read) ----
have <- file.exists(vapply(g$id, function(i) me_ck(out, i), ""))
s_all <- me_bind(lapply(g$id[have], function(i) readRDS(me_ck(out, i))$summary))
saveRDS(s_all, file.path(out, "summary_all.rds"))
gz <- gzfile(file.path(out, "settings_summary.csv.gz"), "w")
write.csv(s_all, gz, row.names = FALSE); close(gz)

# ---- counts and errors ----
lg <- readLines(file.path(out, "progress.log"), warn = FALSE)
n_err <- sum(grepl(" ERROR: ", lg)); n_wf <- sum(grepl("WRITE FAILED", lg)); n_cf <- sum(grepl("CHUNK .* FAILED", lg))
err_lines <- grep(" ERROR: | WRITE FAILED|CHUNK .* FAILED", lg, value = TRUE)
av <- s_all[s_all$avail %in% TRUE, ]
na <- s_all[!(s_all$avail %in% TRUE), ]
ev <- av[!(av$contam_noop %in% TRUE), ]          # evidence: available and not contam_noop
git <- function(...) tryCatch(system2("git", c(...), stdout = TRUE, stderr = FALSE)[1], error = function(e) NA, warning = function(w) NA)

md_tab <- function(df) c(paste("|", paste(names(df), collapse = " | "), "|"),
                         paste("|", paste(rep("---", ncol(df)), collapse = " | "), "|"),
                         apply(df, 1, function(r) paste("|", paste(trimws(r), collapse = " | "), "|")))
# Mean over the settings in each cell (aggregate() drops NA groups, so g2 is never a grouping
# variable here: W's g2 levels are pooled with the rest of the cell).
agg <- function(d, by, v = c("bias", "rmse", "xgap_c1", "xgap_c2t", "coverage", "coverage_cov", "se_ratio", "se_ratio_cov")) {
  if (!nrow(d)) return(data.frame(note = "(no settings)"))
  a <- aggregate(d[v], d[by], function(x) round(mean(x, na.rm = TRUE), 3))
  n <- aggregate(list(n_set = d$id), d[by], length)
  a <- merge(n, a, by = by)
  a[do.call(order, unname(a[by])), ]   # unname: a column called "method" would hit order()'s argument
}
cnt <- function(d, by) { if (!nrow(d)) return("(none)"); a <- aggregate(list(n = d$id), d[by], length); md_tab(a[do.call(order, unname(a[by])), ]) }
num <- function(x) format(x, big.mark = ",")

alias <- av[av$n_dx_alias > 0, ]
txt <- c("# Full run: results/full_v1", "",
  sprintf("Run %s to %s (%.1f h wall), %d workers, %s.", format(t_start, "%Y-%m-%d %H:%M"),
          format(t_end, "%Y-%m-%d %H:%M"), as.numeric(difftime(t_end, t_start, units = "hours")),
          workers, R.version.string),
  sprintf("Code: modules/me-kelley/R/me_kelley.R me_version %d; engine sr08-replication v1.1.0 (unchanged).",
          me_version),
  sprintf("Design: me_grid() default, %s settings; %d replications; J = %d; seed %d (engine draws), %d (ME draws); a0 = \"linear\".",
          num(nrow(g)), reps, J, seed, seed + 1),
  sprintf("Run script: runs/full_v1.R (me_run_par in %d chunks of 3 base settings, 246 settings each; only the summary rows are combined).",
          length(chunks)), "",
  "## Counts", "",
  md_tab(data.frame(item = c("settings in the grid", "checkpoints on disk", "missing (no checkpoint)",
                             "available", "contamination not available (avail = FALSE)", "contam_noop (contam = kelley exactly)",
                             "available and not contam_noop (evidence)",
                             "ERROR lines in progress.log", "WRITE FAILED lines", "chunk failures",
                             paste("available settings with n_reps !=", reps),"replications with a dx alias (sum of n_dx_alias)",
                             "available settings with NA bias / NA coverage / NA coverage_cov"),
                    n = c(num(nrow(g)), num(sum(have)), num(sum(!have)), num(nrow(av)), num(nrow(na)),
                          num(sum(av$contam_noop %in% TRUE)), num(nrow(ev)), n_err, n_wf, n_cf,
                          sum(av$n_reps != reps), num(sum(av$n_dx_alias, na.rm = TRUE)),
                          paste(sum(is.na(av$bias)), sum(is.na(av$coverage)), sum(is.na(av$coverage_cov)), sep = " / ")))), "",
  if (length(missing1)) c(sprintf("Missing after the first pass: %d settings (rerun in a second pass).", length(missing1)), "") else NULL,
  "Error lines from progress.log:", "", if (length(err_lines)) paste0("    ", err_lines) else "    (none)", "",
  "### Where contamination is not available (method contam), by err, rho and s2t", "",
  cnt(na, c("err", "rho", "s2t")), "",
  "### contam_noop settings, by err, rho and s2t", "",
  cnt(av[av$contam_noop %in% TRUE, ], c("err", "rho", "s2t")), "",
  if (nrow(alias)) c("### Settings with dx aliasing (n_dx_alias > 0), by method, dmodel and d1", "",
                     md_tab(merge(aggregate(list(settings = alias$id), alias[c("method", "dmodel", "d1")], length),
                                  aggregate(list(reps = alias$n_dx_alias), alias[c("method", "dmodel", "d1")], sum))), "") else NULL,
  "## Headline tables (means over settings; not the paper's analysis)", "",
  "Each cell averages the setting-level measures over B, s2t, Nc1/Nt and, for W, g2 (and over d1 = .5, 1 in the d1 > 0 tables).",
  "Unavailable and contam_noop settings are left out, so the contam cells average over fewer settings (n_set) than kelley.",
  "Signed bias is never averaged over a (ADEMP). Oracle (X) SE ratios and coverage are not interpreted (ADEMP).",
  "coverage, se_ratio: Rubin's rules. coverage_cov, se_ratio_cov: with the C1-reuse covariance term. Per setting, the MCSE of coverage is about 0.01 at 500 replications.", "",
  "### d1 = 0, sr08 d model: by method, err, rho and a", "",
  md_tab(agg(ev[ev$d1 == 0 & ev$dmodel == "sr08", ], c("method", "err", "rho", "a"))), "",
  "### d1 > 0, dx d model (the main d model for d1 > 0): by method, err, rho and a", "",
  md_tab(agg(ev[ev$d1 > 0 & ev$dmodel == "dx", ], c("method", "err", "rho", "a"))), "",
  "### d1 > 0, sr08 d model (comparison with SR08): by method, rho and a", "",
  md_tab(agg(ev[ev$d1 > 0 & ev$dmodel == "sr08", ], c("method", "rho", "a"))), "",
  "### Curved outcome with unequal variances (a = .5, s2t = 1.5, d1 = 0, sr08), by method, err and rho", "",
  md_tab(agg(ev[ev$a == .5 & ev$s2t == 1.5 & ev$d1 == 0 & ev$dmodel == "sr08", ], c("method", "err", "rho"))), "",
  "### C2 location, W only (d1 = 0, sr08), by g2, err and a", "",
  md_tab(agg(ev[ev$method == "W" & ev$d1 == 0 & ev$dmodel == "sr08", ], c("g2", "err", "a"))), "",
  "### SE shortfall: SE ratios of kelley and contam at d1 = 0 (sr08), by a, method, err and rho", "",
  md_tab(agg(ev[ev$d1 == 0 & ev$dmodel == "sr08" & ev$method %in% c("kelley", "contam"), ], c("a", "method", "err", "rho"),
             v = c("emp_se", "model_se", "model_se_cov", "se_ratio", "se_ratio_cov", "mcse_se_ratio_cov", "coverage", "coverage_cov"))), "",
  sprintf("Mean seconds per available setting: %.2f (max %.1f).", mean(av$sec), max(av$sec)), "",
  "Files: settings_summary.csv.gz (one row per setting, every summary column with its MCSE; committed),",
  "summary_all.rds (the same as an R data frame), setting_XXXXX.rds checkpoints with every replication's row",
  "(not in git: regenerable from the code, the seeds and this script).")
writeLines(txt, file.path(out, "summary.md")); cat(txt, sep = "\n")
