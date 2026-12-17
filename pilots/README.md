# Pilots and code checks

Run from the repository root.

| File | What |
| --- | --- |
| `P0_tests.R` | Checks of `modules/me-kelley/R/me_kelley.R` against the engine (small reps); writes `P0_tests_result.md` |
| `P0_tests_v6.R` | Checks of module version 6 (assumed reliability, group-mean term, score slope); needs the checkpoints of `results/full_v1` |
| `P0_tests_reliability_ci.R` | Checks of `modules/me-kelley/R/reliability_ci.R` against reference values |
| `P0_tests_noise_equalizer.R` | Checks of `modules/me-kelley/R/noise_equalizer.R` against the full run's availability table (T4) |
| `P1_small.R` | Small pilot grid (100 reps) used to set the ranges of the main run; writes `P1_summary.md` (run logs in `results/pilot_P1*/progress.log`) |
| `pilot_summary.md` | Summary of the earlier pilot runs of the measurement-error extension, reported in sr08-kelley-pilot (Wang, 2026a) |