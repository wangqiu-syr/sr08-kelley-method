# Measurement Error and Local/Non-Local Matching on Group-Specific Kelley Scores: The Stuart–Rubin–Kelley Method

Qiu Wang, Syracuse University · Version 1.0.0 · December 2026 · DOI [10.5281/zenodo.25315817](https://doi.org/10.5281/zenodo.25315817) · **[Read the report](report/report.md)** ([PDF](report/report.pdf))

This repository is the replication package for the report. The study itself is in [report/report.md](report/report.md): the question, the design, the results and the discussion. This README says how to reproduce every number in it. The simulation engine is the checked rebuild of Stuart and Rubin's (2008) simulation, [sr08-replication v1.1.0](https://github.com/wangqiu-syr/sr08-replication) (Wang, 2026b; https://doi.org/10.5281/zenodo.24412461), used unchanged.

## Key findings

Stuart and Rubin (2008) match treated units first to local controls and then, for units with no close local match, to a non-local pool, with an adjustment for the local/non-local difference. This study adds measurement error to the matching covariate.

- **Bias follows the classical attenuation.** Matching on the observed covariate W leaves a bias of (1 − ρ)B, so it removes 100ρ% of the initial bias (Cochran, 1968a). The adjustment for the local/non-local difference passes this bias on unchanged in every matched comparison and for every location of the non-local pool.
- **Kelley scores remove it.** Matching on group-specific Kelley scores (Kelley, 1947) removes about 90% of the measurement-error bias at reliabilities from 0.6 to 0.9.
- **Standard errors need two more terms.** A standard error proposed in this study and checked by simulation adds a covariance from local controls used twice (in a matched pair and in the estimate of the local/non-local difference) and the variance of the estimated group means. It gives coverage close to 95% wherever the estimate is unbiased.
- **The noise-equalized Kelley score is conditional.** Lockwood and McCaffrey's (2016) selective contamination removes more of the remaining bias only in the easier parts of the design (for example, 94% against 87% when the treated group's variance is small) and less than the Kelley score elsewhere. It does not exist at low reliabilities and loses up to 83% of the precision near the edge of its working range.
- **Extrapolation is a separate bias.** When the local/non-local difference changes with the covariate, a constant adjustment biases every method, matching on the true covariate included; a score-varying adjustment removes it.

## Results

Linear outcome, constant adjustment, δ₁ = 0, common error variance; means over conditions (Supplementary Table T1, `analysis/tables/T1_main_d1eq0.md`).

| ρ | Bias, W | Bias, Kelley score | Bias, noise-equalized | Coverage, W (corrected SE) | Coverage, Kelley score (corrected SE) |
| --- | --- | --- | --- | --- | --- |
| 0.9 | 0.103 | 0.004 | 0.005 | 0.455 | 0.951 |
| 0.8 | 0.203 | 0.004 | 0.006 | 0.272 | 0.950 |
| 0.7 | 0.302 | 0.005 | 0.011 | 0.185 | 0.949 |
| 0.6 | 0.401 | 0.005 | 0.009 | 0.142 | 0.950 |

The true ATT is 0. Monte Carlo SEs are 0.002 to 0.006 for bias (up to 0.011 for the noise-equalized Kelley score) and up to 0.012 for coverage.

## Repository layout

```
README.md            this file: the replication guide
report/              the study (report.md, report.pdf; pdf/ builds the PDF; the figures are in analysis/figures/)
engines/sr08/        the Stuart–Rubin engine, sr08-replication v1.1.0, unchanged (PROVENANCE.md)
modules/me-kelley/R/
  me_kelley.R          measurement error, Kelley scores, noise-equalized Kelley scores, d models, standard errors
  reliability_ci.R     confidence intervals for coefficient alpha (van Zyl et al., 2000; Feldt, 1965)
  noise_equalizer.R    working range of the noise-equalized Kelley score for your own data
runs/                full_v1.R (main run), full_v1_corr.R (corrected SE), sens_v1*.R (misjudged reliability)
analysis/            analyze_full_v1.R, analyze_sens_v1.R, figure and table scripts; figures/ and tables/
results/             summary.md, settings_summary.csv.gz and progress.log for each run
notes/               LM2016_notes.md, reading notes cited by the design
design/              ADEMP.md, the simulation design (Morris et al., 2019; Siepe et al., 2024)
pilots/              checks of the code before the main run (P0 tests; P1, a small run: script and summary, log in results/pilot_P1*/)
CITATION.cff         citation metadata
LICENSE              MIT, for the code
LICENSE-report       CC BY 4.0, for the report text and figures
```

## Computational requirements


- **R.** R 4.1 or later (the engine uses the native pipe). The main run was produced with R 4.4.1, the other runs and the analysis with R 4.5.1, all on Windows. The corrected-SE run and the known-reliability arm reproduce the main run replication by replication, so the change of R version and number of workers did not change the results.
- **Packages.** The simulation (engine, module, `runs/`) uses base R and the bundled `parallel` package only. The analysis uses data.table (1.18.6), ggplot2 (4.0.3), patchwork (1.3.2), stringr (1.6.0), ragg (1.5.2) and systemfonts (1.3.4); the T15 comparison also uses MBESS (5.0.1) and Cronbach (0.4). Versions are those used for the published results.
- **Runtime.** Main run about 90 minutes with 7 worker processes (13,284 conditions). With 13 worker processes (`parallel::detectCores() - 1`): corrected-SE run about 90 minutes (3,456 conditions); misjudged-reliability runs about 35, 40 and 20 minutes (`sens_v1.R`, `sens_v1_g2_1.R`, `sens_v1_known.R`). The analysis scripts take about 2–10 minutes each the first time (they read the checkpoints once and keep a cache in `analysis/cache/`), and seconds to 3 minutes afterwards. The code checks take under 15 seconds each.
- **Randomness.** Seed 2008 for the engine draws (covariates and imputations); the measurement-error draws use seed 2009 (seed + 1, set by the module). Every run records its seed in `meta.rds` and `summary.md`.
- **Storage.** Per-replication checkpoints are written for every condition, about 2.3 GB in all (main run 1.1 GB). They are not tracked or posted: the runs above regenerate them exactly from the fixed seeds (about 4.5 hours in all). Without them, `analysis/meta_model_anova.R`, `analysis/figure15_range.R`, `analysis/figure_anatomy.R`, `analysis/figure0_flowchart.R` and `analysis/reliability_ci_packages.R` still run from the committed summaries.

## Reproduce


From the repository root, in this order:

```sh
# 1. Code checks (seconds)
Rscript pilots/P0_tests.R                 # module against the engine; writes pilots/P0_tests_result.md
Rscript pilots/P0_tests_reliability_ci.R  # reliability intervals against reference values
Rscript pilots/P0_tests_noise_equalizer.R # working range of the noise-equalized score against T4

# 2. Simulation runs (about 4.5 hours in all; rerunning resumes)
Rscript runs/full_v1.R          # main run: 13,284 conditions x 500 replications -> results/full_v1/
Rscript runs/full_v1_corr.R     # corrected SE, Kelley scores at delta1 = .5 and 1 -> results/full_v1_corr/ (needs full_v1)
Rscript runs/sens_v1_known.R    # reliability known, delta1 = 0 (also the corrected SE there) -> results/sens_v1/known_rho/ (needs full_v1)
Rscript runs/sens_v1.R          # reliability misjudged, C2 at C1 -> results/sens_v1/
Rscript runs/sens_v1_g2_1.R     # reliability misjudged, C2 at T -> results/sens_v1/g2_1/
Rscript pilots/P0_tests_v6.R    # optional: module version 6 against the main run's checkpoints

# 3. Tables and figures (analysis/tables/, analysis/figures/)
Rscript analysis/analyze_full_v1.R          # T1-T13, F01-F14 (needs all runs except sens_v1 and g2_1)
Rscript analysis/analyze_sens_v1.R          # T14, F16, F17
Rscript analysis/meta_model_anova.R         # T16, F18
Rscript analysis/method_by_factor.R         # T17, T18, F19, F19b
Rscript analysis/figure_anatomy.R           # F00b (reads T1, so after analyze_full_v1.R)
Rscript analysis/figure15_range.R           # F15
Rscript analysis/figure0_flowchart.R        # F0 (png and pdf)
Rscript analysis/reliability_ci_packages.R  # T15 (needs MBESS and Cronbach)

# 4. Report PDF (optional; pandoc 3 and Node with Playwright, or on Windows pandoc and Chrome)
bash report/pdf/build.sh                    # or: powershell -File report\pdf\build_windows.ps1
```

Rerunning an analysis script rewrites its tables with a new "Generated" date and otherwise the same content.

To check your own data (does the noise-equalized Kelley score exist, and how much noise does each group need?):

```r
source(file.path("modules", "me-kelley", "R", "noise_equalizer.R"))
noise_equalizer_range(true_var = c(T = 0.5, C1 = 1.5, C2 = 1.5), error_var = 0.6, simulated = TRUE)
# Available: add noise in T (P* = 0.429; ...); simulated precision loss at the nearest design point: 73%
```

## Pilot study

The pilot study under equal reliability is a separate repository: [sr08-kelley-pilot](https://github.com/wangqiu-syr/sr08-kelley-pilot) (Wang, 2026a; all versions: https://doi.org/10.5281/zenodo.25312325).

## Acknowledgment

The design follows Stuart and Rubin (2008). The engine is the independent rebuild in sr08-replication; no code from the original 2009 program is used or redistributed here.

## AI assistance

Code, documentation and analyses were developed with Claude (Anthropic) as a coding assistant, under the author's direction. The author designed the study, checked the results and is responsible for the content.

## How to cite

Report and code: Wang, Q. (2026). *Measurement Error and Local/Non-Local Matching on Group-Specific Kelley Scores: The Stuart–Rubin–Kelley Method* (Version 1.0.0) [Computer software and report]. Zenodo. https://doi.org/10.5281/zenodo.25315818 (all versions: https://doi.org/10.5281/zenodo.25315817)

Please also cite Stuart and Rubin (2008), the engine and the pilot study:

> Stuart, E. A., & Rubin, D. B. (2008). Matching with multiple control groups with adjustment for group differences. *Journal of Educational and Behavioral Statistics, 33*(3), 279–306. https://doi.org/10.3102/1076998607306078
>
> Wang, Q. (2026a). *Kelley scores in the Stuart–Rubin local/non-local matching design: A pilot study under equal reliability* [Computer software and report]. Zenodo. https://doi.org/10.5281/zenodo.25312325 (all versions)
>
> Wang, Q. (2026b). *Matching with local and non-local control groups: An R rebuild of Stuart and Rubin's (2008) simulation* (Version 1.1.0) [Computer software and report]. Zenodo. https://doi.org/10.5281/zenodo.24412461

## License

Code: MIT ([LICENSE](LICENSE)). Report text and figures: CC BY 4.0 ([LICENSE-report](LICENSE-report)).

