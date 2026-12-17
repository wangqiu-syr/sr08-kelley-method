# Lockwood & McCaffrey (2016), JASA 111(516), 1831-1839 — reading notes

What they prove (two groups, T = 0/1, W error-prone, Z error-free)
- A valid matching function H must make (X, Z) independent of T given H (sufficient; Cor. 2).
- "Strong surrogates" (any single function f(W, Z) used for both groups) fail in common error
  settings: normal additive error, misclassification, factor and IRT models (Thm 3). So matching on W,
  or on a pooled Kelley score, is not valid in general.
- Group-specific functions can work (Section 5). Example 1: W = X + U, U ~ N(0, Psi) common to both
  groups, X | T ~ N(mu_T, Sigma) with the SAME Sigma. Then H = T E[X | W, T=1] + (1-T) E[X | W, T=0]
  (the group-specific Kelley score) makes X independent of T given H: the whole conditional
  distribution is aligned, not only the mean, so it holds for nonlinear outcomes too.
- If the groups' true-score variances differ (sigma_1^2 > sigma_0^2), E[X | W, T] is no longer valid,
  because var[X | W, T] differs by group. Remedy, "selective contamination": add U* ~ N(0, nu^2) to W
  in the lower-variance group only,
    nu^2 = psi^4 (sigma_1^2 - sigma_0^2) / (sigma_0^2 sigma_1^2 - psi^2 (sigma_1^2 - sigma_0^2)),
  valid when 0 < nu^2 < infinity; then match on the Kelley score computed from W*.
- Discussion: with error-prone covariates, consistent weighting is easier to build than matching
  (McCaffrey, Lockwood & Setodji, 2013).

What this means for this study
1. Backs the pilots: the group-specific Kelley score (M3) is L&M's valid matching function when the
   groups have equal true-score variances (s2t = 1 in SR08); pooled Kelley/naive W (M1, M2) are not.
2. Explains the pilot's failure cell: with s2t != 1 the T and C1 true-score variances differ (s2t vs 2 - s2t),
   so Kelley aligns means but not variances; with a curved outcome (a != 0) bias remains.
3. Note: the pilots set reliability equal per group, so the error variance differed by group. L&M use
   a common error variance (one instrument). This study should run both error structures.
4. New method M5 = selective contamination + group-specific Kelley (L&M Section 5), extended to three
   groups (T, C1, C2): contaminate so var[X | score, g] is equal in every leg (C1 pairs, C1:C2 twins,
   C2:T twins). Cells where nu^2 is not in (0, inf) are reported as "M5 not available".
5. What L&M do not cover, and this study adds: the non-local group C2 and the C1:C2 estimate of d
   (its bias, and its interaction with the extrapolation bias at d1 > 0), caliper matching with a
   finite local pool, and Rubin's-rules intervals.
