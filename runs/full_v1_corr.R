# full_v1_corr.R -- the corrected SE for the full run. results/full_v1 was run under me_version 5, which
# does not keep the group-mean term or the d model's score slope per replication. This rerun covers the
# Kelley and noise-equalized Kelley settings with d1 = .5 and 1 (3,456 settings; d1 = 0 is in
# results/sens_v1/known_rho) under me_version 6 with the reliability known (no rho_used), which
# reproduces results/full_v1 replication by replication (checked below) and adds gm_term, beta,
# se_corr_slope and cover_corr_slope. Observed W and true X need no rerun: their group-mean term is 0,
# so their corrected SE equals the SE with the C1-reuse term. Output: results/full_v1_corr/.
# Run from the repository root:  Rscript runs/full_v1_corr.R
t_start <- Sys.time()
source(file.path("modules", "me-kelley", "R", "me_kelley.R"))
stopifnot(me_version == 6L)
out <- file.path("results", "full_v1_corr"); dir.create(out, showWarnings = FALSE, recursive = TRUE)
reps <- 500; J <- 50; seed <- 2008; workers <- max(1, parallel::detectCores() - 1)
g <- me_grid(rho = c(.9, .8, .7, .6), method = c("kelley", "contam"), d1 = c(.5, 1), oracle = FALSE)
stopifnot(nrow(g) == 3456)
for (ch in split(g$id, (g$base_id - 1) %/% 6)) {
  if (all(file.exists(vapply(ch, function(i) me_ck(out, i), "")))) next
  r <- me_run_par(g, ids = ch, out_dir = out, reps = reps, J = J, seed = seed, workers = workers); rm(r); invisible(gc())
}
t_end <- Sys.time()
have <- file.exists(vapply(g$id, function(i) me_ck(out, i), ""))
s_all <- me_bind(lapply(g$id[have], function(i) readRDS(me_ck(out, i))$summary))
gz <- gzfile(file.path(out, "settings_summary.csv.gz"), "w"); write.csv(s_all, gz, row.names = FALSE); close(gz)

# Check: every available setting reproduces its full_v1 setting's estimates, replication by replication.
f1 <- readRDS(file.path("results", "full_v1", "meta.rds"))$grid
key <- function(d) paste(d$base_id, d$err, d$rho, d$method, d$dmodel)
f1 <- f1[f1$method %in% c("kelley", "contam") & f1$d1 > 0, ]
idx <- match(key(g), key(f1)); stopifnot(!anyNA(idx))
dmax <- vapply(seq_len(nrow(g)), function(k) {
  a <- readRDS(me_ck(out, g$id[k])); if (!isTRUE(a$summary$avail)) return(NA_real_)
  b <- readRDS(sprintf("results/full_v1/setting_%05d.rds", f1$id[idx[k]]))$reps
  max(abs(a$reps$q - b$q), abs(a$reps$tvar - b$tvar), abs(a$reps$se_cov - b$se_cov))
}, 0)
txt <- c("# Full run, corrected SE (Kelley scores, d1 = .5 and 1): results/full_v1_corr", "",
  sprintf("Run %s to %s (%.1f min wall), %d workers (parallel::detectCores() - 1), %s; me_version %d; runs/full_v1_corr.R.",
          format(t_start, "%Y-%m-%d %H:%M"), format(t_end, "%Y-%m-%d %H:%M"), as.numeric(difftime(t_end, t_start, units = "mins")),
          workers, R.version.string, me_version),
  sprintf("Settings: %d (%d checkpoints, %d available).", nrow(g), sum(have), sum(s_all$avail %in% TRUE)),
  sprintf("Check against results/full_v1 (estimate, Rubin's variance, SE with the C1-reuse term, every replication): max |difference| = %.1e over %d available settings.",
          max(dmax, na.rm = TRUE), sum(!is.na(dmax))))
writeLines(txt, file.path(out, "summary.md")); cat(txt, sep = "\n")
stopifnot(max(dmax, na.rm = TRUE) < 1e-12)
