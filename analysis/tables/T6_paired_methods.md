# T6. Paired comparisons between methods (vs Kelley score, same base condition, err, rho, d model)

Generated 2026-12-13 00:51 by analysis/analyze_full_v1.R (R 4.5.1) from results/full_v1 (13,284 conditions, 500 replications, J = 50, seed 2008).
Value (MCSE). A cell is a mean over conditions (B, s2t, Nc1/Nt; g2 for W; d1 = .5 and 1 in δ₁ > 0); its MCSE is a jackknife over the 500 replications (the conditions share random numbers). Unavailable and no added noise conditions are left out. Signed bias is never averaged over a. Benchmark (X) SE ratios and coverage are not interpreted.

bias_vs_kelley: paired bias difference. relprec: relative change in precision vs Kelley score, (EmpSE_kelley/EmpSE_method)^2 - 1 (negative = less precise than Kelley score; Morris et al. 2019).

## δ₁ = 0, constant-d model, by a

| method | error structure | ρ | a | conditions | bias_vs_kelley | relprec |
| --- | --- | --- | --- | --- | --- | --- |
| observed W | common error variance | 0.9 | −0.5 | 54 | -0.045 (0.000) | 0.036 (0.022) |
| observed W | common error variance | 0.9 | 0.0 | 54 | 0.099 (0.001) | 0.090 (0.026) |
| observed W | common error variance | 0.9 | 0.5 | 54 | 0.069 (0.001) | 0.047 (0.028) |
| observed W | common error variance | 0.8 | −0.5 | 54 | -0.091 (0.001) | 0.087 (0.025) |
| observed W | common error variance | 0.8 | 0.0 | 54 | 0.199 (0.001) | 0.205 (0.036) |
| observed W | common error variance | 0.8 | 0.5 | 54 | 0.139 (0.001) | 0.169 (0.043) |
| observed W | common error variance | 0.7 | −0.5 | 54 | -0.138 (0.001) | 0.204 (0.033) |
| observed W | common error variance | 0.7 | 0.0 | 54 | 0.297 (0.002) | 0.406 (0.049) |
| observed W | common error variance | 0.7 | 0.5 | 54 | 0.204 (0.002) | 0.354 (0.054) |
| observed W | common error variance | 0.6 | −0.5 | 54 | -0.188 (0.001) | 0.299 (0.040) |
| observed W | common error variance | 0.6 | 0.0 | 54 | 0.396 (0.003) | 0.637 (0.065) |
| observed W | common error variance | 0.6 | 0.5 | 54 | 0.269 (0.002) | 0.642 (0.076) |
| observed W | equal reliability | 0.9 | −0.5 | 54 | -0.046 (0.000) | 0.047 (0.020) |
| observed W | equal reliability | 0.9 | 0.0 | 54 | 0.098 (0.001) | 0.092 (0.025) |
| observed W | equal reliability | 0.9 | 0.5 | 54 | 0.067 (0.001) | 0.086 (0.028) |
| observed W | equal reliability | 0.8 | −0.5 | 54 | -0.094 (0.001) | 0.085 (0.025) |
| observed W | equal reliability | 0.8 | 0.0 | 54 | 0.198 (0.001) | 0.213 (0.035) |
| observed W | equal reliability | 0.8 | 0.5 | 54 | 0.132 (0.001) | 0.231 (0.040) |
| observed W | equal reliability | 0.7 | −0.5 | 54 | -0.144 (0.001) | 0.173 (0.032) |
| observed W | equal reliability | 0.7 | 0.0 | 54 | 0.298 (0.002) | 0.389 (0.052) |
| observed W | equal reliability | 0.7 | 0.5 | 54 | 0.195 (0.002) | 0.425 (0.060) |
| observed W | equal reliability | 0.6 | −0.5 | 54 | -0.197 (0.001) | 0.285 (0.038) |
| observed W | equal reliability | 0.6 | 0.0 | 54 | 0.398 (0.003) | 0.619 (0.066) |
| observed W | equal reliability | 0.6 | 0.5 | 54 | 0.256 (0.002) | 0.684 (0.077) |
| noise-equalized Kelley score | common error variance | 0.9 | −0.5 | 12 | 0.001 (0.000) | -0.063 (0.021) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | 12 | 0.001 (0.001) | -0.082 (0.019) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | 12 | 0.002 (0.000) | -0.077 (0.016) |
| noise-equalized Kelley score | common error variance | 0.8 | −0.5 | 12 | 0.002 (0.001) | -0.195 (0.022) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | 12 | 0.003 (0.002) | -0.212 (0.020) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | 12 | 0.008 (0.001) | -0.193 (0.019) |
| noise-equalized Kelley score | common error variance | 0.7 | −0.5 | 12 | 0.003 (0.002) | -0.466 (0.016) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | 12 | 0.006 (0.004) | -0.474 (0.015) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | 12 | 0.012 (0.003) | -0.446 (0.014) |
| noise-equalized Kelley score | common error variance | 0.6 | −0.5 | 6 | -0.008 (0.002) | -0.335 (0.027) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | 6 | 0.001 (0.002) | -0.306 (0.027) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | 6 | -0.013 (0.001) | -0.228 (0.022) |
| noise-equalized Kelley score | equal reliability | 0.9 | −0.5 | 12 | -0.001 (0.001) | -0.426 (0.018) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | 12 | 0.001 (0.001) | -0.421 (0.019) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | 12 | -0.000 (0.001) | -0.384 (0.019) |
| noise-equalized Kelley score | equal reliability | 0.8 | −0.5 | 12 | -0.003 (0.001) | -0.564 (0.016) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | 12 | 0.004 (0.002) | -0.552 (0.017) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | 12 | -0.000 (0.002) | -0.481 (0.018) |
| noise-equalized Kelley score | equal reliability | 0.7 | −0.5 | 12 | -0.008 (0.003) | -0.824 (0.008) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | 12 | 0.010 (0.006) | -0.807 (0.009) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | 12 | -0.000 (0.004) | -0.708 (0.013) |

## noise-equalized Kelley score vs Kelley score, δ₁ = 0, constant-d model, by s2t (pooled over a for precision only; signed bias by a is above)

| error structure | ρ | σ² in T | conditions | rmse_contam | relprec | se_ratio_corr | coverage_corr |
| --- | --- | --- | --- | --- | --- | --- | --- |
| common error variance | 0.9 | 0.5 | 18 | 0.046 (0.001) | -0.069 (0.027) | 1.025 (0.024) | 0.951 (0.006) |
| common error variance | 0.9 | 1.5 | 18 | 0.034 (0.001) | -0.079 (0.021) | 1.009 (0.020) | 0.949 (0.005) |
| common error variance | 0.8 | 0.5 | 18 | 0.078 (0.002) | -0.280 (0.030) | 1.042 (0.026) | 0.954 (0.006) |
| common error variance | 0.8 | 1.5 | 18 | 0.051 (0.001) | -0.119 (0.022) | 0.999 (0.019) | 0.949 (0.005) |
| common error variance | 0.7 | 0.5 | 18 | 0.168 (0.005) | -0.733 (0.017) | 1.061 (0.030) | 0.941 (0.007) |
| common error variance | 0.7 | 1.5 | 18 | 0.069 (0.002) | -0.192 (0.022) | 0.985 (0.022) | 0.945 (0.006) |
| common error variance | 0.6 | 1.5 | 18 | 0.089 (0.002) | -0.290 (0.023) | 0.983 (0.021) | 0.941 (0.006) |
| equal reliability | 0.9 | 0.5 | 18 | 0.046 (0.001) | -0.347 (0.029) | 1.045 (0.024) | 0.958 (0.006) |
| equal reliability | 0.9 | 1.5 | 18 | 0.060 (0.001) | -0.474 (0.018) | 0.991 (0.021) | 0.946 (0.006) |
| equal reliability | 0.8 | 0.5 | 18 | 0.079 (0.002) | -0.513 (0.024) | 1.033 (0.026) | 0.955 (0.006) |
| equal reliability | 0.8 | 1.5 | 18 | 0.095 (0.002) | -0.551 (0.019) | 0.988 (0.021) | 0.942 (0.006) |
| equal reliability | 0.7 | 0.5 | 18 | 0.168 (0.005) | -0.819 (0.011) | 1.059 (0.029) | 0.937 (0.007) |
| equal reliability | 0.7 | 1.5 | 18 | 0.166 (0.004) | -0.741 (0.013) | 0.993 (0.021) | 0.947 (0.005) |

## δ₁ > 0, score-varying-d model, by a

| method | error structure | ρ | a | conditions | bias_vs_kelley | relprec |
| --- | --- | --- | --- | --- | --- | --- |
| observed W | common error variance | 0.9 | −0.5 | 108 | -0.040 (0.000) | 0.129 (0.020) |
| observed W | common error variance | 0.9 | 0.0 | 108 | 0.099 (0.001) | 0.204 (0.023) |
| observed W | common error variance | 0.9 | 0.5 | 108 | 0.073 (0.001) | 0.168 (0.025) |
| observed W | common error variance | 0.8 | −0.5 | 108 | -0.083 (0.001) | 0.275 (0.025) |
| observed W | common error variance | 0.8 | 0.0 | 108 | 0.200 (0.001) | 0.447 (0.037) |
| observed W | common error variance | 0.8 | 0.5 | 108 | 0.146 (0.001) | 0.431 (0.049) |
| observed W | common error variance | 0.7 | −0.5 | 108 | -0.129 (0.001) | 0.501 (0.038) |
| observed W | common error variance | 0.7 | 0.0 | 108 | 0.299 (0.002) | 0.847 (0.054) |
| observed W | common error variance | 0.7 | 0.5 | 108 | 0.214 (0.002) | 0.839 (0.067) |
| observed W | common error variance | 0.6 | −0.5 | 108 | -0.178 (0.001) | 0.864 (0.061) |
| observed W | common error variance | 0.6 | 0.0 | 108 | 0.397 (0.003) | 1.500 (0.086) |
| observed W | common error variance | 0.6 | 0.5 | 108 | 0.279 (0.003) | 1.555 (0.114) |
| observed W | equal reliability | 0.9 | −0.5 | 108 | -0.041 (0.000) | 0.130 (0.020) |
| observed W | equal reliability | 0.9 | 0.0 | 108 | 0.098 (0.001) | 0.157 (0.023) |
| observed W | equal reliability | 0.9 | 0.5 | 108 | 0.071 (0.001) | 0.170 (0.026) |
| observed W | equal reliability | 0.8 | −0.5 | 108 | -0.086 (0.001) | 0.256 (0.026) |
| observed W | equal reliability | 0.8 | 0.0 | 108 | 0.199 (0.001) | 0.388 (0.036) |
| observed W | equal reliability | 0.8 | 0.5 | 108 | 0.140 (0.001) | 0.432 (0.046) |
| observed W | equal reliability | 0.7 | −0.5 | 108 | -0.134 (0.001) | 0.443 (0.036) |
| observed W | equal reliability | 0.7 | 0.0 | 108 | 0.297 (0.002) | 0.770 (0.054) |
| observed W | equal reliability | 0.7 | 0.5 | 108 | 0.204 (0.002) | 0.884 (0.078) |
| observed W | equal reliability | 0.6 | −0.5 | 108 | -0.186 (0.001) | 0.806 (0.062) |
| observed W | equal reliability | 0.6 | 0.0 | 108 | 0.398 (0.004) | 1.422 (0.090) |
| observed W | equal reliability | 0.6 | 0.5 | 108 | 0.266 (0.003) | 1.597 (0.121) |
| noise-equalized Kelley score | common error variance | 0.9 | −0.5 | 24 | 0.001 (0.000) | -0.052 (0.018) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | 24 | 0.001 (0.001) | -0.075 (0.018) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | 24 | 0.002 (0.001) | -0.077 (0.016) |
| noise-equalized Kelley score | common error variance | 0.8 | −0.5 | 24 | 0.002 (0.001) | -0.202 (0.019) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | 24 | 0.003 (0.002) | -0.238 (0.020) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | 24 | 0.008 (0.001) | -0.211 (0.020) |
| noise-equalized Kelley score | common error variance | 0.7 | −0.5 | 24 | 0.002 (0.002) | -0.495 (0.015) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | 24 | 0.007 (0.005) | -0.516 (0.014) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | 24 | 0.013 (0.003) | -0.485 (0.015) |
| noise-equalized Kelley score | common error variance | 0.6 | −0.5 | 12 | -0.009 (0.002) | -0.410 (0.023) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | 12 | 0.004 (0.006) | -0.440 (0.021) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | 12 | -0.011 (0.004) | -0.402 (0.022) |
| noise-equalized Kelley score | equal reliability | 0.9 | −0.5 | 24 | -0.002 (0.001) | -0.454 (0.016) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | 24 | 0.002 (0.002) | -0.494 (0.017) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | 24 | 0.000 (0.002) | -0.458 (0.018) |
| noise-equalized Kelley score | equal reliability | 0.8 | −0.5 | 24 | -0.002 (0.002) | -0.608 (0.014) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | 24 | 0.004 (0.004) | -0.643 (0.013) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | 24 | 0.001 (0.003) | -0.590 (0.016) |
| noise-equalized Kelley score | equal reliability | 0.7 | −0.5 | 24 | -0.012 (0.005) | -0.860 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | 24 | 0.029 (0.013) | -0.878 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | 24 | 0.011 (0.009) | -0.842 (0.009) |

## noise-equalized Kelley score vs Kelley score, δ₁ > 0, score-varying-d model, by s2t (pooled over a for precision only; signed bias by a is above)

| error structure | ρ | σ² in T | conditions | rmse_contam | relprec | se_ratio_corr | coverage_corr |
| --- | --- | --- | --- | --- | --- | --- | --- |
| common error variance | 0.9 | 0.5 | 36 | 0.052 (0.001) | -0.062 (0.025) | 1.048 (0.022) | 0.957 (0.005) |
| common error variance | 0.9 | 1.5 | 36 | 0.054 (0.001) | -0.074 (0.018) | 1.092 (0.017) | 0.965 (0.004) |
| common error variance | 0.8 | 0.5 | 36 | 0.087 (0.002) | -0.268 (0.027) | 1.062 (0.023) | 0.957 (0.005) |
| common error variance | 0.8 | 1.5 | 36 | 0.085 (0.002) | -0.166 (0.019) | 1.046 (0.017) | 0.961 (0.004) |
| common error variance | 0.7 | 0.5 | 36 | 0.186 (0.005) | -0.714 (0.016) | 1.098 (0.027) | 0.941 (0.006) |
| common error variance | 0.7 | 1.5 | 36 | 0.121 (0.003) | -0.284 (0.017) | 1.025 (0.018) | 0.955 (0.004) |
| common error variance | 0.6 | 1.5 | 36 | 0.172 (0.003) | -0.418 (0.017) | 1.027 (0.016) | 0.956 (0.004) |
| equal reliability | 0.9 | 0.5 | 36 | 0.051 (0.001) | -0.309 (0.027) | 1.066 (0.022) | 0.963 (0.005) |
| equal reliability | 0.9 | 1.5 | 36 | 0.103 (0.002) | -0.628 (0.013) | 1.026 (0.019) | 0.955 (0.004) |
| equal reliability | 0.8 | 0.5 | 36 | 0.088 (0.002) | -0.486 (0.022) | 1.058 (0.023) | 0.959 (0.005) |
| equal reliability | 0.8 | 1.5 | 36 | 0.194 (0.005) | -0.742 (0.011) | 1.024 (0.020) | 0.957 (0.004) |
| equal reliability | 0.7 | 0.5 | 36 | 0.186 (0.005) | -0.795 (0.012) | 1.096 (0.026) | 0.937 (0.006) |
| equal reliability | 0.7 | 1.5 | 36 | 0.534 (0.012) | -0.925 (0.004) | 1.064 (0.018) | 0.953 (0.003) |

