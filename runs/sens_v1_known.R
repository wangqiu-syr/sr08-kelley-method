# sens_v1_known.R -- reference arm of the sensitivity run: the same 1,728 settings as runs/sens_v1.R
# (d1 = 0; kelley and contam; both err; both d models; rho .9-.6; g2 = 0) with the reliability known
# (rho_used = rho). Under me_version 6 this reproduces results/full_v1 replication by replication (checked
# below) and adds the group-mean term and the d model's score slope, so the slope-scaled model SE can be
# compared with known and misjudged reliability. Output: results/sens_v1/known_rho/. Run from the root:
#   Rscript runs/sens_v1_known.R
t_start <- Sys.time()
source(file.path("modules", "me-kelley", "R", "me_kelley.R"))
stopifnot(me_version == 6L)
out <- file.path("results", "sens_v1", "known_rho"); dir.create(out, showWarnings = FALSE, recursive = TRUE)
reps <- 500; J <- 50; seed <- 2008; workers <- max(1, parallel::detectCores() - 1)
g <- me_grid(rho = c(.9, .8, .7, .6), method = c("kelley", "contam"), d1 = 0, oracle = FALSE)
stopifnot(nrow(g) == 1728)
g$g2 <- 0; g$bound <- "known"; g$rho_used <- g$rho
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
f1 <- f1[f1$method %in% c("kelley", "contam") & f1$d1 == 0, ]
idx <- match(key(g), key(f1)); stopifnot(!anyNA(idx))
dmax <- vapply(seq_len(nrow(g)), function(k) {
  a <- readRDS(me_ck(out, g$id[k])); if (!isTRUE(a$summary$avail)) return(NA_real_)
  b <- readRDS(sprintf("results/full_v1/setting_%05d.rds", f1$id[idx[k]]))$reps
  max(abs(a$reps$q - b$q), abs(a$reps$tvar - b$tvar), abs(a$reps$se_cov - b$se_cov))
}, 0)
txt <- c("# Sensitivity run, reference arm (reliability known): results/sens_v1/known_rho", "",
  sprintf("Run %s to %s (%.1f min wall), %d workers (parallel::detectCores() - 1), %s; me_version %d; runs/sens_v1_known.R.",
          format(t_start, "%Y-%m-%d %H:%M"), format(t_end, "%Y-%m-%d %H:%M"), as.numeric(difftime(t_end, t_start, units = "mins")),
          workers, R.version.string, me_version),
  sprintf("Settings: %d (%d checkpoints, %d available).", nrow(g), sum(have), sum(s_all$avail %in% TRUE)),
  sprintf("Check against results/full_v1 (estimate, Rubin's variance, SE with the C1-reuse term, every replication): max |difference| = %.1e over %d available settings.",
          max(dmax, na.rm = TRUE), sum(!is.na(dmax))))
writeLines(txt, file.path(out, "summary.md")); cat(txt, sep = "\n")
stopifnot(max(dmax, na.rm = TRUE) < 1e-12)
