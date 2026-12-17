# T13. Analytic check: simulated true-X gaps by leg against their expected values

Expected values from E(X | W, g) = mu_g + rho_g (W - mu_g) for normal X and u, with mu_T = B/2, mu_C1 = -B/2, mu_C2 = -B/2 + g2 B; a C2 match has its partner's matching value (W, or the Kelley score). They hold at every a, d1 and d model because matching does not use Y. W under the common error variance is not listed for the legs that involve treated units: its expected gap depends on W itself (rho_T differs from rho_C1). Each condition's simulated gap is a mean over replications with its MCSE; share_within_2mcse is the share of conditions within 2 MCSE of the expected value (about 0.95 if they agree). Conditions share random numbers across g2 and d model, so they are not independent checks.

| leg | method | error structure | conditions | expected | mean_simulated | mean_expected | max_abs_diff | share_within_2mcse | max_abs_z |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| C1 pairs | observed W | equal reliability | 3888 | (1 - rho) B + rho x score gap | 0.253 | 0.254 | 0.006 | 1.000 | 1.996 |
| C1 pairs | Kelley score | common error variance | 1296 | score gap | 0.006 | 0.007 | 0.008 | 0.972 | 2.355 |
| C1 pairs | Kelley score | equal reliability | 1296 | score gap | 0.006 | 0.006 | 0.006 | 1.000 | 1.601 |
| C1 pairs | noise-equalized Kelley score | common error variance | 756 | score gap | 0.011 | 0.008 | 0.021 | 0.976 | 2.169 |
| C1 pairs | noise-equalized Kelley score | equal reliability | 648 | score gap | 0.014 | 0.008 | 0.022 | 0.972 | 2.066 |
| C2 matches of treated units | observed W | equal reliability | 3888 | (1 - rho)(1 - g2) B | 0.147 | 0.125 | 0.392 | 0.889 | 3.075 |
| C2 matches of treated units | Kelley score | common error variance | 1296 | 0 | -0.002 | 0.000 | 0.381 | 0.958 | 2.953 |
| C2 matches of treated units | Kelley score | equal reliability | 1296 | 0 | 0.007 | 0.000 | 0.158 | 0.958 | 2.953 |
| C2 matches of treated units | noise-equalized Kelley score | common error variance | 756 | 0 | 0.008 | 0.000 | 0.319 | 0.976 | 2.003 |
| C2 matches of treated units | noise-equalized Kelley score | equal reliability | 648 | 0 | -0.006 | 0.000 | 0.226 | 1.000 | 1.848 |
| C1 units and their C2 matches | observed W | common error variance | 3888 | -(1 - rho) g2 B | -0.124 | -0.125 | 0.007 | 0.944 | 2.697 |
| C1 units and their C2 matches | observed W | equal reliability | 3888 | -(1 - rho) g2 B | -0.124 | -0.125 | 0.007 | 0.944 | 3.166 |
| C1 units and their C2 matches | Kelley score | common error variance | 1296 | 0 | 0.000 | 0.000 | 0.008 | 0.944 | 2.753 |
| C1 units and their C2 matches | Kelley score | equal reliability | 1296 | 0 | 0.000 | 0.000 | 0.008 | 0.986 | 2.753 |
| C1 units and their C2 matches | noise-equalized Kelley score | common error variance | 756 | 0 | -0.000 | 0.000 | 0.010 | 0.976 | 2.345 |
| C1 units and their C2 matches | noise-equalized Kelley score | equal reliability | 648 | 0 | -0.002 | 0.000 | 0.032 | 0.972 | 2.654 |

