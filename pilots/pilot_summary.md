# Pilot summary (runs before the main design)

The pilot study is reported in sr08-kelley-pilot (Wang, 2026a; v1.0.0: https://doi.org/10.5281/zenodo.25312326), which holds its code, results and report. It ran in stages:

| Stage | What |
| --- | --- |
| Code | R/sr08_me.R: ME extension, W vs Kelley |
| Stage 1 | rho = 1 anchor |
| Stage 2 | 5,850 settings |
| Report | True-X gaps, signed bias, split by d1 |
| Performance indices | Figures, per-replication checkpoints (v4) |
| Stage 3 | Full grid (23,400 settings); source of the numbers below |
| Paired tests | Paired W-vs-Kelley tests, MCSE, BCa CIs, replication-level plots |

Pilots = ME stages 1-3 (23,400 settings: 1,800 SR08 settings x rho {.9,.8,.7} x mu_C2 {mu_T, mu_C1}
x method {W, Kelley}, + rho = 1), 500 reps, J = 50, seed 2008 (ME draws 2009). Equal reliability in
T, C1 and C2 (error variance set per group). Per-replication output in run v4.

Findings (rho = .7 unless stated)
1. Anchor: rho = 1 identical to the rebuild (sr08-replication v1.1.0), max |diff| 0.
2. True-X gaps follow theory. Matching on W leaves (1 - rho)B = 0.30 in C1 pairs; C2:T twins 0.33
   (mu_C2 = mu_C1) or 0.02 (mu_C2 = mu_T); C1:C2 twins 0 or -0.30. Kelley: <= 0.02 on every leg.
3. d1 = 0 (d model exact): Kelley's signed ATT bias is far smaller (0.017 vs 0.113 at mu_C2 = mu_C1;
   0.003 vs 0.042 at mu_C2 = mu_T); % ISB reduction about equal (~90).
4. d1 > 0: the d model extrapolates from matched C1 units to unmatched treated units and imputes d
   too low (present at rho = 1 too). Kelley bias -0.21 to -0.22; W -0.03 to -0.10, because W's
   measurement-error bias has the opposite sign and partly cancels. % ISB reduction then favours W
   (81 vs 78) while W balances true X worse.
5. Scope: Kelley falls short when the outcome is curved and group variances differ
   (example a = .5, s2t = 1.5: coverage 83% vs 97%).

Implications for the main design
- Primary measures: signed ATT bias and true-X gaps by leg; % ISB reduction secondary (misleading when biases offset).
- Report d1 = 0 and d1 > 0 separately; consider a d model with a score x D term as a method factor.
- Not yet covered: common error variance (unequal reliability), graded C2 gap, estimated reliability, curved outcome x unequal variance as a dedicated condition.
