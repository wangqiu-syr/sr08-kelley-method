# Analysis of the full run (results/full_v1)

Script: `analysis/analyze_full_v1.R` (run from the repository root; `--repass` rereads the 13,284
checkpoints, about 10 min; otherwise it reuses `analysis/cache/`, not in git, and takes about 1 min).
Labels for every figure and table are in `analysis/labels.R`. Every value carries its Monte Carlo SE
(MCSE): ±2 MCSE bars in figures, value (MCSE) in tables. A cell value is a mean over conditions;
because those conditions share random numbers, its MCSE is a jackknife over the 500 independent
replications. Built-in check: every summary measure recomputed from the replication rows matches
settings_summary.csv.gz to < 1e-10, and the recomputed 95% intervals match the run's coverage
indicators exactly. Colours: benchmark (true X) grey, observed W red, Kelley score blue,
noise-equalized Kelley score green; score-varying d solid, constant d dashed. Figures are 6.5 in wide
(a letter or A4 text block), at most 8.5 in high, 9 pt text, with no title in the image. In the figures
with ρ on the horizontal axis the points are offset horizontally (by at most ±0.006) for legibility.

The report uses seven of the figures: Figure 1 `F00b_anatomy.png`, Figure 2 `F0_simulation_flowchart.png`, Figure 3 `F01_bias_d1eq0.png`, Figure 4 `F03_nested_loop_rho07.png`, Figure 5 `F04_rmse_d1eq0.png`, Figure 6 `F06_se_ratio_d1eq0.png` and Figure 7 `F15_noise_equalizer_range.png`. The other figures in `analysis/figures/` are Supplementary Figures, and the tables in `analysis/tables/` are Supplementary Tables T1–T18.

## Performance measures (Morris et al. 2019), each with its MCSE
Bias, |bias|, standardized bias (100 × bias / EmpSE), RMSE, empirical SE, model SE, relative error in
the model SE (SE ratio − 1), coverage of the 95% interval, bias-eliminated coverage (interval around the
mean estimate instead of 0), rejection rate of H0: ATT = 0 at the 5% level (= 1 − coverage; the Type I
error rate, since the true ATT is 0), mean CI width and precision relative to the Kelley score. The model
SE is given three ways: Rubin's rules; with the C1-reuse covariance term; and the corrected SE, which adds
the group-mean term scaled by the squared score slope of the d model, per replication (the group-mean term
is the variance of the shift that the Kelley score's sample group mean gives every unit of a group; its
linear form is the a = 0 special case). results/full_v1 (me_version 5) does not keep the slope, so the
corrected SE of the Kelley scores is read from reruns under me_version 6 that reproduce full_v1
replication by replication: results/sens_v1/known_rho (δ₁ = 0) and results/full_v1_corr (δ₁ = .5, 1;
runs/full_v1_corr.R). For W and true X the group-mean term is 0. Power is not estimable: no condition has a
non-zero ATT.

## Figures (figures/, 300 dpi)
- F0_simulation_flowchart (.png, .pdf): structure of the study, with a side box for the sensitivity analysis; 6.5 × 8.4 in; drawn by `analysis/figure0_flowchart.R`.
- F01_bias_d1eq0: signed bias vs ρ, rows a, columns error structure, δ₁ = 0, both d models (+ F01_appendix_s2t15: only σ² in T = 1.5).
- F02_bias_d1gt0: the same for δ₁ > 0: the constant-d model's extrapolation bias (benchmark included) and its removal by the score-varying-d model.
- F03_nested_loop_rho07 (+ appendix ρ = .9, .8, .6): bias of every Stuart–Rubin condition, nested δ₁ > B > σ²_T > a > N_C1/N_T (the ladder under the lines gives each factor's levels; each step down = next higher level; x axis = condition 1–162); W averaged over g₂; gaps where the noise-equalized Kelley score is not available or adds no noise.
- F04_rmse_d1eq0 / F04b_rmse_d1gt0: RMSE vs ρ.
- F05_coverage_d1eq0: coverage with the three model SEs, nominal .95 with the one-condition 2-MCSE band.
- F06_se_ratio_d1eq0 / F06b_se_ratio_d1gt0 (+ F06_appendix_s2t15): SE ratio ModSE / EmpSE with the three model SEs.
- F07_zip_curved_unequal: zip plot of the 500 intervals (corrected SE; Rubin coverage printed beside), a = .5, σ² in T = 1.5, ρ = .7 (one condition: δ₁ = 0, constant d, B = 1, C1 : T size 2, W at g₂ = 0).
- F08_estimates_curved_unequal: distribution of the 500 estimates, same condition.
- F09_xgaps_by_leg: true-X gaps by leg (C1 pairs, C2 matches of treated units, C1 units and their C2 matches) vs ρ, W by g₂.
- F10_paired_vs_oracle: paired bias difference vs the benchmark for every condition, ±2 paired MCSE.
- F11_contam_cost_vs_nu2: precision of the noise-equalized vs the Kelley score, (EmpSE_Kelley / EmpSE_noise-equalized)² − 1, against the largest added noise variance ν² (ν is set in a serif font so that it is not read as v).
- F12_c2_location_W: C2 location (W only): bias by a and the true-X gaps of the C2 matches vs g₂.
- F13_bias_by_leg: the bias split into its C1-pair and C2-match parts (they sum to the bias); δ₁ = 0, constant d.
- F14_se_shortfall_source: per condition, the variance the model SE misses (EmpSE² − ModSE² with the C1-reuse term) against the predicted group-mean term.
- F15_noise_equalizer_range: where the noise-equalized Kelley score exists (κ = smallest / largest true-score variance against the reliability of the smallest-variance group), with the design's conditions and the precision lost (%); from `analysis/figure15_range.R` (run after `analyze_full_v1.R`).

- F16_sens_bias, F17_sens_se: sensitivity to misjudged reliability (δ₁ = 0, constant d): bias and SE ratios with the reliability assumed at the lower or upper 90% Feldt bound (10 items, 100 persons) or known; from `analysis/analyze_sens_v1.R` (runs/sens_v1.R, runs/sens_v1_known.R).

## Tables (tables/, .md)
- T1_main_d1eq0, T2_main_d1gt0: all measures by method × error structure × ρ × a (and d model).
- T3_curved_unequal: a = .5, σ² in T = 1.5, by method × error structure × ρ, four δ₁ × d-model panels.
- T4_contam_availability: where the noise-equalized Kelley score exists or adds no noise, and the largest ν², by error structure × ρ × σ² in T.
- T5_bias_vs_benchmark: conditions whose bias is within 2 paired MCSE of the benchmark's, by method × error structure × ρ × a.
- T6_paired_methods: W and the noise-equalized Kelley score vs the Kelley score: paired bias difference and relative precision.
- T7_ranking: share of conditions in which each method ranks first on |bias| and on RMSE.
- T8_bias_by_leg: bias, its C1-pair and C2-match parts, share matched in C1; W by g₂.
- T9_d_error: secondary estimand, error of d at the C2 matches of treated units.
- T10_pct_isb_reduction: % reduction in ISB (comparability with Stuart and Rubin 2008; not for ranking).
- T11_se_shortfall_source: missed variance vs the predicted group-mean term, and the fit at a = 0.
- T12_se_coverage_rejection: SE ratio, coverage, rejection rate and bias-eliminated coverage with the three model SEs.
- T13_gap_check: simulated true-X gaps by leg against their expected values.
- T14_sensitivity_reliability (+ sens_cells.csv): sensitivity to misjudged reliability; from `analysis/analyze_sens_v1.R`.
- F00b_anatomy: anatomy of the bias (seven panels: groups and overlap of T, C1 and C2, the gap after matching on W, the three legs, bias against ρ with the simulated points of T1, the Kelley score, curved outcome, constant d with δ₁ > 0, extrapolated from the C1 units used for d to the treated units matched in C2, with panel A's set-up; panel A is illustrative, panel G is computed exactly from panel A's densities); 6.5 × 9 in; from `analysis/figure_anatomy.R`.
- T15_reliability_ci_packages: the module's alpha intervals against MBESS and Cronbach; from `analysis/reliability_ci_packages.R` (needs MBESS and Cronbach).
- T16_meta_model_anova, F18_meta_model_eta2: meta-model of the design factors (ANOVA per method on bias, |bias|, RMSE, coverage and % reduction in ISB; partial η², type II; two-way model, three-way check for observed W and the Kelley score); from `analysis/meta_model_anova.R`.
- T17_excess_bias_by_factor, T18_att_bias_by_dmodel_d1, F19_excess_bias_by_factor, F19b_percent_removed_by_factor: does each matching method remove the measurement-error bias? T17 and F19: excess bias = |bias − benchmark bias| (same Stuart–Rubin condition and d model), mean and maximum by level of each design factor, with Y (mean ≤ .02) / H (≤ .05) / N (> .05); T17 and F19b also give the percent of W's excess removed, 100 × (1 − mean excess / mean excess of W in the same conditions), with Y (≥ 90%) / H (75% to < 90%) / N (< 75%). Letters are assigned from the printed value; cells within 2 MCSE of a cut-off are listed in the table notes. T18: mean |bias of the ATT estimate| by d model × δ₁ for the four methods, same letters. MCSEs: jackknife over the 500 replications. From `analysis/method_by_factor.R` (cache: leave-one-out mean estimates, `analysis/cache/loo_q_full_v1.rds`).
- paired_by_setting.csv.gz: per condition, the paired differences vs the benchmark and the Kelley score with MCSEs, ν², and the predicted group-mean term.

## Working range of the noise-equalized Kelley score for your own data

`modules/me-kelley/R/noise_equalizer.R` gives, for your groups' true-score variances and reliabilities (or one common
error variance), the conditional variances P_g and P*, κ, whether the noise-equalized Kelley score exists and the margin
to the boundary of F15, the noise ν²_g to add in each group and the reliability after it; `simulated = TRUE` adds the
simulated precision loss at the nearest design point of F15 (labelled as simulated). Tests: `pilots/P0_tests_noise_equalizer.R`.

```r
source(file.path("modules", "me-kelley", "R", "noise_equalizer.R"))
noise_equalizer_range(true_var = c(T = 0.5, C1 = 1.5, C2 = 1.5), error_var = 0.6, simulated = TRUE)
# Available: add noise in T (P* = 0.429; min true-score variance - P* = 0.071; margin ... = 0.055)
```
