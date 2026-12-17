# sens_v1_g2_1.R -- the same run as runs/sens_v1.R with the C2 location g2 = 1 (C2 centred at T)
# instead of g2 = 0; output results/sens_v1/g2_1/. Everything else is identical.
#
# sens_v1.R -- sensitivity of the Kelley and noise-equalized Kelley scores to misjudged reliability.
# Run from the repository root: Rscript runs/sens_v1.R
#
# Subset of the full run (results/full_v1): d1 = 0 (54 Stuart-Rubin conditions), methods kelley and
# contam, both error structures, both d models, rho = .9, .8, .7, .6 (1,728 settings), each run twice
# with the reliability the analyst assumes (rho_used) set to the lower and to the upper bound of the 90%
# Feldt (1965) interval for coefficient alpha with p = 10 items and N = 100 persons
# (modules/me-kelley/R/reliability_ci.R): 3,456 settings. The data keep the true rho. Same seeds,
# replications and J as full_v1, so each setting pairs, replication by replication, with its full_v1
# setting (same base_id, err, rho, method, d model). me_version 6 also writes the model SE with the
# group-mean term (linear form, and scaled by the d model's score slope).
# With rho misjudged, a C2 match's true X depends on the C2 location (g2); here g2 = 1 (C2 centred at T).
# Output: results/sens_v1/ -- checkpoints (not in git), meta.rds, progress.log, timing.txt,
# settings_summary.csv.gz and summary.md. Rerunning resumes.
t_start <- Sys.time()
source(file.path("modules", "me-kelley", "R", "me_kelley.R"))
source(file.path("modules", "me-kelley", "R", "reliability_ci.R"))
stopifnot(me_version == 6L)
out <- file.path("results", "sens_v1", "g2_1"); dir.create(out, showWarnings = FALSE, recursive = TRUE)
reps <- 500; J <- 50; seed <- 2008
workers <- max(1, parallel::detectCores() - 1)
P_ITEMS <- 10; N_PERS <- 100; LEVEL <- 0.90; CI_METHOD <- "feldt"

g0 <- me_grid(rho = c(.9, .8, .7, .6), method = c("kelley", "contam"), d1 = 0, oracle = FALSE)
stopifnot(nrow(g0) == 1728, all(g0$a0 == "linear"))
g0$g2 <- 1
ci <- alpha_ci(sort(unique(g0$rho)), P_ITEMS, N_PERS, LEVEL, method = CI_METHOD)
g <- rbind(transform(g0, bound = "lower", rho_used = ci$lower[match(g0$rho, ci$alpha_hat)]),
           transform(g0, bound = "upper", rho_used = ci$upper[match(g0$rho, ci$alpha_hat)]))
g <- g[order(g$base_id, g$bound), ]; g$id <- seq_len(nrow(g)); rownames(g) <- NULL
stopifnot(nrow(g) == 3456, !anyNA(g$rho_used))

tf <- file.path(out, "timing.txt")
tlog <- function(...) { x <- paste0(format(Sys.time(), "%Y-%m-%d %H:%M:%S"), " ", ...); cat(x, "\n"); cat(x, "\n", file = tf, append = TRUE) }
tlog("start: ", nrow(g), " settings, ", workers, " workers (detectCores() - 1), ", R.version.string)

# First 50 settings, timed; then the rest in chunks of 6 base settings (384 settings) so that the
# replication rows returned by me_run_par stay small.
run_ids <- function(ids) {
  r <- tryCatch(me_run_par(g, ids = ids, out_dir = out, reps = reps, J = J, seed = seed, workers = workers), error = function(e) e)
  if (inherits(r, "error")) { sr08_log(file.path(out, "progress.log"), "CHUNK FAILED: ", conditionMessage(r))
    if (grepl("different design", conditionMessage(r))) stop(conditionMessage(r)) }
  rm(r); invisible(gc())
}
t50 <- system.time(run_ids(g$id[1:50]))[["elapsed"]]
tlog(sprintf("first 50 settings: %.1f s (%.2f s per setting); projected total for %d settings: %.1f min",
             t50, t50 / 50, nrow(g), t50 / 50 * nrow(g) / 60))
rest <- g$id[-(1:50)]
for (ch in split(rest, (g$base_id[rest] - 1) %/% 6)) {
  if (all(file.exists(vapply(ch, function(i) me_ck(out, i), "")))) next
  run_ids(ch); tlog("done through id ", max(ch))
}
missing1 <- g$id[!file.exists(vapply(g$id, function(i) me_ck(out, i), ""))]
if (length(missing1)) { tlog("second pass for ", length(missing1), " settings"); run_ids(missing1) }
t_end <- Sys.time()
tlog(sprintf("finished in %.1f min", as.numeric(difftime(t_end, t_start, units = "mins"))))

# ---- summaries ----
have <- file.exists(vapply(g$id, function(i) me_ck(out, i), ""))
s_all <- me_bind(lapply(g$id[have], function(i) readRDS(me_ck(out, i))$summary))
gz <- gzfile(file.path(out, "settings_summary.csv.gz"), "w"); write.csv(s_all, gz, row.names = FALSE); close(gz)
lg <- readLines(file.path(out, "progress.log"), warn = FALSE)
err_lines <- grep(" ERROR: | WRITE FAILED|CHUNK FAILED", lg, value = TRUE)
av <- s_all[s_all$avail %in% TRUE, ]
md_tab <- function(df) c(paste("|", paste(names(df), collapse = " | "), "|"), paste("|", paste(rep("---", ncol(df)), collapse = " | "), "|"),
                         apply(df, 1, function(r) paste("|", paste(trimws(r), collapse = " | "), "|")))
git <- function(...) tryCatch(system2("git", c(...), stdout = TRUE, stderr = FALSE)[1], error = function(e) NA, warning = function(w) NA)
txt <- c("# Sensitivity to misjudged reliability, C2 at T (g2 = 1): results/sens_v1/g2_1", "",
  sprintf("Run %s to %s (%.1f min wall), %d workers (parallel::detectCores() - 1), %s.", format(t_start, "%Y-%m-%d %H:%M"),
          format(t_end, "%Y-%m-%d %H:%M"), as.numeric(difftime(t_end, t_start, units = "mins")), workers, R.version.string),
  sprintf("Code: modules/me-kelley/R/me_kelley.R me_version %d; engine sr08-replication v1.1.0 (unchanged); run script runs/sens_v1.R.",
          me_version),
  sprintf("Design: %d settings = 1,728 full_v1 settings (d1 = 0; kelley and contam; both err; both d models; rho .9-.6) x 2 bounds; %d replications; J = %d; seed %d (engine), %d (ME); g2 = 1.",
          nrow(g), reps, J, seed, seed + 1),
  sprintf("rho_used: %d%% %s interval for coefficient alpha, p = %d items, N = %d persons:", round(100 * LEVEL), CI_METHOD, P_ITEMS, N_PERS), "",
  md_tab(data.frame(rho = ci$alpha_hat, lower = sprintf("%.3f", ci$lower), upper = sprintf("%.3f", ci$upper))), "",
  readLines(tf), "",
  "## Counts", "",
  md_tab(data.frame(item = c("settings", "checkpoints", "available", "not available (contamination impossible at rho_used)",
                             "no added noise (contam = kelley)", "error lines in progress.log"),
                    n = c(nrow(g), sum(have), nrow(av), sum(!(s_all$avail %in% TRUE)), sum(av$contam_noop %in% TRUE), length(err_lines)))), "",
  "Error lines:", "", if (length(err_lines)) paste0("    ", err_lines) else "    (none)", "",
  "Files: settings_summary.csv.gz (committed); setting_XXXXX.rds checkpoints with every replication's row (not in git).")
writeLines(txt, file.path(out, "summary.md")); cat(txt, sep = "\n")
