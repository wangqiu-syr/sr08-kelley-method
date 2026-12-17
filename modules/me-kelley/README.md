# Module: me-kelley

`R/me_kelley.R` adds to the SR08 engine (sourced from engines/sr08, never edited):
error-prone W (common or equal-reliability error), graded C2 location, methods X / W / kpool /
kelley / contam, the sr08 or dx d model, per-replication output and MCSEs.
Main functions: me_grid(), me_rng(), me_rep(), me_setting(), me_run_par().
Provenance: PROVENANCE.md. Checks: pilots/P0_tests.R. Small pilot: pilots/P1_small.R.

`R/reliability_ci.R` (base R, independent of the engine): confidence intervals for coefficient
alpha, alpha_ci() (van Zyl et al. 2000 normal and log forms; Feldt 1965) and alpha_ci_cov() (general
item covariance matrix, van Zyl et al. 2000 eq. 21). Checks: pilots/P0_tests_reliability_ci.R.
