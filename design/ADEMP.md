# ADEMP — the Stuart–Rubin–Kelley method (simulation design, written before the full run)

Measurement error in the Stuart & Rubin (2008; SR08) local/non-local matching adjustment, and
group-specific Kelley scores with selective contamination as remedies. Structure: Morris et al.
(2019); ADEMP-PreReg template of Siepe et al. (2024). Notation: X true covariate,
W = X + u observed, rho reliability, groups T (treated), C1 (local controls), C2 (non-local pool).
Code: modules/me-kelley/R/me_kelley.R (me_version 5) on engines/sr08 (sr08-replication v1.1.0, unchanged).

## 0. Pilots and prior work
- Pilots: ME stages 1-3 reported in sr08-kelley-pilot (Wang, 2026a; summary in
  pilots/pilot_summary.md): 23,400 settings, equal reliability in every group, W vs Kelley.
  Findings that shaped this design: Kelley removes the true-X gap on every leg; at d1 > 0 the
  d model's extrapolation bias dominates and offsets W's bias, so % ISB reduction misleads;
  Kelley falls short with a curved outcome and unequal group variances.
- Theory: Lockwood & McCaffrey (2016) (notes/LM2016_notes.md). No single function of W is a valid
  matching function in common error settings; group-specific E[X | W, g] is valid when the groups'
  true-score variances are equal; selective contamination restores validity when they differ.
- New here: common error variance (unequal reliability), graded C2 location, contamination,
  a d model with a score x D term, a linear outcome at a = 0, the C1-reuse covariance SE, and MCSEs
  for every measure. Checks before the main run: pilots/P0_tests.R; ranges from pilots/P1_small.R.
- Code checks before the full run: P0 53/53 pass (pilots/P0_tests_result.md);
  P1 done (results/pilot_P1f/: 756 settings, 36 with contamination not available, 48 contam_noop,
  no errors; pilots/P1_summary.md). Two design choices follow from the pilots:
  a = 0 is the linear outcome (a0 = "linear"), and
  the C1-reuse covariance term uses s2 from the twin - C1 pair differences.

## A. Aims
1. Quantify how measurement error in the matching covariate biases the SR08 estimator, by leg
   (C1 pairs, C1:C2 twins for d, C2:T twins).
2. Test whether the C2 adjustment cancels or adds to that bias, by error structure and C2 location.
3. Evaluate group-specific Kelley matching and selective contamination against the oracle.
4. Separate measurement-error bias from the d model's extrapolation bias (d1 > 0), with and
   without a score x D term.

## D. Data-generating mechanisms
- X_T ~ N(B/2, s2t), X_C1 ~ N(-B/2, 2 - s2t) (SR08); C2 infinite, X_C2 ~ N(mu2, v2),
  mu2 = -B/2 + g2 B, v2 = Var(X_C1).
- Y from the true X: E(Y | X, D) = f_a(X) + (d0 + d1 X) D, tau = 0, no residual variance (SR08), with
  f_a(X) = exp(aX) for a != 0 and f_0(X) = X (the Rubin 1979 limit; engine option a0 = "linear",
  grid column a0). So a = 0 is the linear outcome, where Kelley theory is exact. (The engine's default
  a0 = "stuart" would give exp(0 X) = 1, a flat outcome; not used.) IISB and ISB are then both on the
  Y scale at every a.
- W = X + u, u ~ N(0, s2u_g), independent of everything else.
  err = common: s2u = Var(X_C1)(1 - rho)/rho in every group (one instrument; L&M 2016), so
  reliability differs by group when s2t != 1. err = equal: s2u_g = Var(X_g)(1 - rho)/rho (pilots).
- C2 twins: exact matches on the matching variable; the twin's true X is drawn from X | variable in C2.
- Matching: greedy 1:1, caliper 0.2 SD of the matching variable in T, applied inside the loop,
  random order (the engine's corrected rebuild). J = 50 imputations, Rubin's rules.

| Factor | Levels |
| --- | --- |
| rho (reliability in C1) | 1 (oracle only), .9, .8, .7, .6 |
| err (error structure) | common, equal |
| g2 (C2 location, 0 = at C1, 1 = at T) | 0, .5, 1 for W; not applicable to kelley and contam (see below) |
| d1 | 0, .5, 1 |
| B | .5, 1, 1.5 |
| s2t | .5, 1, 1.5 |
| a | -.5, 0 (linear), .5 |
| Nt; Nc1/Nt | 100; 2, 5 |
| d0 | 0 |

g2 does not apply to kelley or contam: a twin's true X is drawn around its Kelley score with
variance v2(1 - lam2), neither of which involves mu2, so results are identical across g2 (P0 T11).
They are run once (g2 recorded as NA), so no setting is an exact copy of another.
This invariance is itself a result: matching on group-specific scores makes the C2 location irrelevant.
162 SR08 settings x (2 oracle + 4 rho x 2 err x (3 g2 for W + 1 kelley + 1 contam) x 2 d models)
= 162 x 82 = 13,284 settings (me_grid() default; P0 T11).
500 replications; seed 2008 (engine draws), 2009 (ME draws); per-replication output saved
(one checkpoint per setting with the summary row and every replication's row, labelled with the design).
J = 50 (P0 T9: 1.1 s for the slowest setting at 500 reps; the full grid takes about an hour on 13 workers).

## E. Estimands
- Primary: ATT (true value 0).
- Secondary: d at the C2:T twins (true d0 + d1 X averaged over the twins).

## M. Methods (factor `method` x factor `dmodel`)
| Code | Matching and d-model variable |
| --- | --- |
| M0 X | true X (oracle; equals the engine run with a0 = "linear", P0 T1) |
| M1 W | observed W |
| M2 kpool | pooled Kelley: affine in W, so identical to M1 (verified in P0, T3; not run in the full grid) |
| M3 kelley | group-specific Kelley, lam_g W + (1 - lam_g) mean(W_g), reliabilities known |
| M4 contam | L&M (2016, Section 5): add N(0, nu_g^2) to W where Var(X | W, g) is below the largest, so it is equal in T, C1, C2; then M3. Available when every nu_g^2 is finite and >= 0; unavailable otherwise (counted and located). Where all nu_g^2 = 0 (equal posterior variances, e.g. s2t = 1) M4 equals M3 exactly; these settings are flagged (contam_noop) and not counted as separate evidence |
| M5 | M3/M4 with estimated reliability (not in this design) |

d model: `sr08` lm(Y ~ score + D) (SR08); `dx` lm(Y ~ score * D) (imputed d varies with the score).
`dx` is the main d model for d1 > 0 (P1: it removes the extrapolation bias for every method,
including the oracle); `sr08` is kept for comparison with SR08. If a dx coefficient is aliased,
it is set to 0 and D keeps its own variance; such replications are counted (n_dx_alias; 0 in P1).

## P. Performance measures (each with its Monte Carlo SE; Morris et al. 2019, Table 6)
Per setting, from the n = 500 replications (estimate q, truth 0):
- Primary: signed bias = mean(q) (MCSE sd(q)/sqrt(n)); |bias|; RMSE = sqrt(mean(q^2)) (MCSE of the
  MSE, sqrt(sum((q^2 - MSE)^2) / (n(n - 1))), divided by 2 RMSE); true-X gaps by leg (C1 pairs,
  C2:T twins, C1:C2 twins), each a mean over replications with MCSE sd/sqrt(n).
- Secondary:
  - empirical SE, EmpSE = sd(q) (MCSE EmpSE/sqrt(2(n - 1)));
  - model SE, ModSE = sqrt(mean T), T = Rubin's total variance (MCSE sqrt(Var(T)/(4 n mean T)));
  - SE ratio = ModSE/EmpSE (MCSE by the delta method, the two relative errors
    added in quadrature);
  - coverage of the 95% Rubin's-rules interval, qbar +/- t(df) sqrt(T) with Rubin's df
    (MCSE sqrt(p(1 - p)/n)); mean CI width;
  - error of d at the twins; the bias split into its C1-pair and C2-twin parts; share matched in C1;
  - % reduction in ISB (comparability with SR08; no MCSE, a ratio of means; interpret with care when
    biases offset).
- Secondary, C1-reuse covariance SE: T_cov = T + 2 n_u s2_pair / N_T^2, with n_u
  the treated units without a C1 match and s2_pair the variance of the part of a C1 outcome not
  shared with its exact twin: the twin - C1 pair differences regressed on 1 (sr08) or on the score
  (dx), s2_pair = RSS/(n - p)/2. Lack of fit in the score is common to a pair and cancels in d-hat,
  so it is left out (for the oracle s2_pair = 0 and the term vanishes; P0 T10). Reported:
  ModSE_cov = sqrt(mean T_cov), SE ratio and coverage with T_cov (same df), with MCSEs as above;
  s2hat (the d model's residual variance) is kept for comparison.

## Analysis plan
Tables and figures by rho x method x err, split d1 = 0 vs d1 > 0 and by a (a = 0 is the linear
case). Signed bias is never averaged over levels of a (a = -.5 and .5 have opposite slopes and cancel;
P1); a dedicated condition for a curved outcome with unequal variances (a = .5, s2t = 1.5); C2 location as a
panel (W only; tables grouped by g2 must recode g2 = NA for kelley/contam or they drop those rows).
Paired W vs Kelley vs contam comparisons use common random numbers (same base setting and replication).
Settings where contamination is not available (P1: 36 of 756) are counted and located in a table.
SE ratios and coverage of the oracle are not interpreted at any d1 or a (no outcome noise: the
empirical SE is tiny, so either SE overstates it at a != 0, and at a = 0 the caliper's residual
imbalance dominates coverage; P0 T10, P1).

Pilot finding (P1): the SE shortfall of Kelley and contam. With the covariance term, their SE
ratios at d1 = 0 (P1 cells by err x rho, 100 reps; MCSE about 0.06 per setting) are about 1 at
a = -.5 (0.94-1.05) but 0.85-0.92 at a = 0 and 0.79-0.90 at a = .5 (coverage_cov 0.91-0.94 and
0.86-0.92). The C1-reuse covariance explains part of the gap (Rubin ratios 0.76-0.84 at a = 0); the remainder was traced with the per-replication output of the full run to the Kelley group means,
which are estimated but treated as fixed. The report adds a group-mean term for it (the corrected SE,
run in runs/full_v1_corr.R and runs/sens_v1_known.R; report Section 2.6).

## Rules for judging the methods
- Code checks: P0 tests all pass (T1: oracle equals the engine run with a0 = "linear", per
  replication (q, Rubin's SE, share in C1) to 1e-12, including two a = 0 bases; T8: equal-reliability
  W and Kelley reproduce the pilot code per replication on all 19 columns of its table to 1e-8;
  T4: per replication, d = true-X gap minus its expected value (Kelley/contam: the matched-score gap;
  W with equal reliability: (1 - rho)B + rho x score gap), pass if |mean d| < 3 sd(d)/sqrt(n) + 0.005;
  T10: with true X the covariance term is exactly 0; T12: at a = 0 the outcome is Y = X).
- A method "removes the measurement-error bias" in a cell if its signed bias is within 2 MCSE of
  the oracle's (M0) bias in the same SR08 setting and d model.
- Methods are ranked on primary measures; % ISB reduction is not used for ranking.

## The full run
The full run (results/full_v1/; R 4.4.1, 7 workers, 1.5 h) used the design, seeds,
replications and J above. The run was driven by runs/full_v1.R, which calls me_run_par in
chunks and combines only the summary rows (a memory limit, not a design change: checkpoints and
numbers are as me_run_par writes them).

In the rule "signed bias within 2 MCSE of the oracle's (M0) bias", the MCSE is that of the paired
difference (method - oracle) across replications, sd(q_method - q_oracle)/sqrt(n), pairing by
replication within the same SR08 setting and d model (common random numbers).
