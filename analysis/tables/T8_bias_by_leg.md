# T8. Bias by leg: C1 pairs and C2 matches (aims 1 and 2)

Generated 2026-12-13 00:51 by analysis/analyze_full_v1.R (R 4.5.1) from results/full_v1 (13,284 conditions, 500 replications, J = 50, seed 2008).
Value (MCSE). A cell is a mean over conditions (B, s2t, Nc1/Nt; g2 for W; d1 = .5 and 1 in δ₁ > 0); its MCSE is a jackknife over the 500 replications (the conditions share random numbers). Unavailable and no added noise conditions are left out. Signed bias is never averaged over a. Benchmark (X) SE ratios and coverage are not interpreted.

bias = bias_c1 + bias_c2 exactly: bias_c1 = sum over C1 pairs of (Y_T - Y_C1) / N_T; bias_c2 = the rest (treated units matched in C2, including the estimated d). g2 = C2 location (W only; 0 = at C1, 1 = at T). pct_c1 = share of treated units matched in C1.

## δ₁ = 0, constant-d model

| method | g₂ | error structure | ρ | a | conditions | bias | bias_c1 | bias_c2 | pct_c1 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| true X (benchmark) | 0 | — | 1.0 | −0.5 | 18 | -0.001 (0.000) | -0.001 (0.000) | 0.000 (0.000) | 0.809 (0.001) |
| true X (benchmark) | 0 | — | 1.0 | 0.0 | 18 | 0.004 (0.000) | 0.004 (0.000) | 0.000 (0.000) | 0.809 (0.001) |
| true X (benchmark) | 0 | — | 1.0 | 0.5 | 18 | 0.003 (0.000) | 0.003 (0.000) | 0.000 (0.000) | 0.809 (0.001) |
| observed W | 0 | common error variance | 0.9 | −0.5 | 18 | -0.044 (0.001) | -0.039 (0.001) | -0.005 (0.000) | 0.826 (0.001) |
| observed W | 0.5 | common error variance | 0.9 | −0.5 | 18 | -0.047 (0.001) | -0.039 (0.001) | -0.008 (0.000) | 0.826 (0.001) |
| observed W | 1 | common error variance | 0.9 | −0.5 | 18 | -0.050 (0.001) | -0.039 (0.001) | -0.011 (0.000) | 0.826 (0.001) |
| observed W | 0 | common error variance | 0.9 | 0.0 | 18 | 0.103 (0.002) | 0.076 (0.001) | 0.026 (0.001) | 0.826 (0.001) |
| observed W | 0.5 | common error variance | 0.9 | 0.0 | 18 | 0.103 (0.002) | 0.076 (0.001) | 0.026 (0.001) | 0.826 (0.001) |
| observed W | 1 | common error variance | 0.9 | 0.0 | 18 | 0.103 (0.002) | 0.076 (0.001) | 0.026 (0.001) | 0.826 (0.001) |
| observed W | 0 | common error variance | 0.9 | 0.5 | 18 | 0.078 (0.001) | 0.042 (0.001) | 0.036 (0.001) | 0.826 (0.001) |
| observed W | 0.5 | common error variance | 0.9 | 0.5 | 18 | 0.072 (0.001) | 0.042 (0.001) | 0.030 (0.001) | 0.826 (0.001) |
| observed W | 1 | common error variance | 0.9 | 0.5 | 18 | 0.065 (0.001) | 0.042 (0.001) | 0.023 (0.001) | 0.826 (0.001) |
| observed W | 0 | common error variance | 0.8 | −0.5 | 18 | -0.090 (0.001) | -0.080 (0.001) | -0.010 (0.000) | 0.843 (0.001) |
| observed W | 0.5 | common error variance | 0.8 | −0.5 | 18 | -0.095 (0.001) | -0.080 (0.001) | -0.015 (0.000) | 0.843 (0.001) |
| observed W | 1 | common error variance | 0.8 | −0.5 | 18 | -0.100 (0.001) | -0.080 (0.001) | -0.020 (0.000) | 0.843 (0.001) |
| observed W | 0 | common error variance | 0.8 | 0.0 | 18 | 0.203 (0.002) | 0.154 (0.002) | 0.049 (0.001) | 0.843 (0.001) |
| observed W | 0.5 | common error variance | 0.8 | 0.0 | 18 | 0.203 (0.002) | 0.154 (0.002) | 0.049 (0.001) | 0.843 (0.001) |
| observed W | 1 | common error variance | 0.8 | 0.0 | 18 | 0.203 (0.002) | 0.154 (0.002) | 0.049 (0.001) | 0.843 (0.001) |
| observed W | 0 | common error variance | 0.8 | 0.5 | 18 | 0.149 (0.002) | 0.086 (0.001) | 0.063 (0.001) | 0.843 (0.001) |
| observed W | 0.5 | common error variance | 0.8 | 0.5 | 18 | 0.138 (0.002) | 0.086 (0.001) | 0.053 (0.001) | 0.843 (0.001) |
| observed W | 1 | common error variance | 0.8 | 0.5 | 18 | 0.127 (0.002) | 0.086 (0.001) | 0.042 (0.001) | 0.843 (0.001) |
| observed W | 0 | common error variance | 0.7 | −0.5 | 18 | -0.139 (0.001) | -0.124 (0.001) | -0.015 (0.000) | 0.860 (0.001) |
| observed W | 0.5 | common error variance | 0.7 | −0.5 | 18 | -0.145 (0.001) | -0.124 (0.001) | -0.021 (0.000) | 0.860 (0.001) |
| observed W | 1 | common error variance | 0.7 | −0.5 | 18 | -0.151 (0.001) | -0.124 (0.001) | -0.027 (0.000) | 0.860 (0.001) |
| observed W | 0 | common error variance | 0.7 | 0.0 | 18 | 0.302 (0.003) | 0.236 (0.003) | 0.066 (0.001) | 0.860 (0.001) |
| observed W | 0.5 | common error variance | 0.7 | 0.0 | 18 | 0.302 (0.003) | 0.236 (0.003) | 0.066 (0.001) | 0.860 (0.001) |
| observed W | 1 | common error variance | 0.7 | 0.0 | 18 | 0.302 (0.003) | 0.236 (0.003) | 0.066 (0.001) | 0.860 (0.001) |
| observed W | 0 | common error variance | 0.7 | 0.5 | 18 | 0.214 (0.002) | 0.132 (0.002) | 0.082 (0.001) | 0.860 (0.001) |
| observed W | 0.5 | common error variance | 0.7 | 0.5 | 18 | 0.201 (0.002) | 0.132 (0.002) | 0.069 (0.001) | 0.860 (0.001) |
| observed W | 1 | common error variance | 0.7 | 0.5 | 18 | 0.188 (0.002) | 0.132 (0.002) | 0.056 (0.001) | 0.860 (0.001) |
| observed W | 0 | common error variance | 0.6 | −0.5 | 18 | -0.190 (0.002) | -0.172 (0.002) | -0.019 (0.000) | 0.877 (0.001) |
| observed W | 0.5 | common error variance | 0.6 | −0.5 | 18 | -0.198 (0.002) | -0.172 (0.002) | -0.026 (0.000) | 0.877 (0.001) |
| observed W | 1 | common error variance | 0.6 | −0.5 | 18 | -0.204 (0.002) | -0.172 (0.002) | -0.033 (0.000) | 0.877 (0.001) |
| observed W | 0 | common error variance | 0.6 | 0.0 | 18 | 0.401 (0.003) | 0.323 (0.003) | 0.078 (0.001) | 0.877 (0.001) |
| observed W | 0.5 | common error variance | 0.6 | 0.0 | 18 | 0.401 (0.003) | 0.323 (0.003) | 0.078 (0.001) | 0.877 (0.001) |
| observed W | 1 | common error variance | 0.6 | 0.0 | 18 | 0.401 (0.003) | 0.323 (0.003) | 0.078 (0.001) | 0.877 (0.001) |
| observed W | 0 | common error variance | 0.6 | 0.5 | 18 | 0.275 (0.003) | 0.182 (0.002) | 0.093 (0.001) | 0.877 (0.001) |
| observed W | 0.5 | common error variance | 0.6 | 0.5 | 18 | 0.262 (0.003) | 0.182 (0.002) | 0.081 (0.001) | 0.877 (0.001) |
| observed W | 1 | common error variance | 0.6 | 0.5 | 18 | 0.248 (0.003) | 0.182 (0.002) | 0.066 (0.001) | 0.877 (0.001) |
| observed W | 0 | equal reliability | 0.9 | −0.5 | 18 | -0.044 (0.001) | -0.038 (0.001) | -0.005 (0.000) | 0.822 (0.001) |
| observed W | 0.5 | equal reliability | 0.9 | −0.5 | 18 | -0.047 (0.001) | -0.038 (0.001) | -0.008 (0.000) | 0.822 (0.001) |
| observed W | 1 | equal reliability | 0.9 | −0.5 | 18 | -0.049 (0.001) | -0.038 (0.001) | -0.011 (0.000) | 0.822 (0.001) |
| observed W | 0 | equal reliability | 0.9 | 0.0 | 18 | 0.102 (0.002) | 0.080 (0.001) | 0.022 (0.001) | 0.822 (0.001) |
| observed W | 0.5 | equal reliability | 0.9 | 0.0 | 18 | 0.102 (0.002) | 0.080 (0.001) | 0.022 (0.001) | 0.822 (0.001) |
| observed W | 1 | equal reliability | 0.9 | 0.0 | 18 | 0.102 (0.002) | 0.080 (0.001) | 0.022 (0.001) | 0.822 (0.001) |
| observed W | 0 | equal reliability | 0.9 | 0.5 | 18 | 0.078 (0.002) | 0.049 (0.001) | 0.029 (0.001) | 0.822 (0.001) |
| observed W | 0.5 | equal reliability | 0.9 | 0.5 | 18 | 0.071 (0.002) | 0.049 (0.001) | 0.023 (0.001) | 0.822 (0.001) |
| observed W | 1 | equal reliability | 0.9 | 0.5 | 18 | 0.065 (0.002) | 0.049 (0.001) | 0.016 (0.001) | 0.822 (0.001) |
| observed W | 0 | equal reliability | 0.8 | −0.5 | 18 | -0.090 (0.001) | -0.080 (0.001) | -0.010 (0.000) | 0.836 (0.001) |
| observed W | 0.5 | equal reliability | 0.8 | −0.5 | 18 | -0.095 (0.001) | -0.080 (0.001) | -0.015 (0.000) | 0.836 (0.001) |
| observed W | 1 | equal reliability | 0.8 | −0.5 | 18 | -0.100 (0.001) | -0.080 (0.001) | -0.020 (0.000) | 0.836 (0.001) |
| observed W | 0 | equal reliability | 0.8 | 0.0 | 18 | 0.202 (0.002) | 0.162 (0.002) | 0.040 (0.001) | 0.836 (0.001) |
| observed W | 0.5 | equal reliability | 0.8 | 0.0 | 18 | 0.202 (0.002) | 0.162 (0.002) | 0.040 (0.001) | 0.836 (0.001) |
| observed W | 1 | equal reliability | 0.8 | 0.0 | 18 | 0.202 (0.002) | 0.162 (0.002) | 0.040 (0.001) | 0.836 (0.001) |
| observed W | 0 | equal reliability | 0.8 | 0.5 | 18 | 0.148 (0.002) | 0.097 (0.001) | 0.051 (0.001) | 0.836 (0.001) |
| observed W | 0.5 | equal reliability | 0.8 | 0.5 | 18 | 0.138 (0.002) | 0.097 (0.001) | 0.040 (0.001) | 0.836 (0.001) |
| observed W | 1 | equal reliability | 0.8 | 0.5 | 18 | 0.126 (0.002) | 0.097 (0.001) | 0.029 (0.001) | 0.836 (0.001) |
| observed W | 0 | equal reliability | 0.7 | −0.5 | 18 | -0.139 (0.001) | -0.125 (0.001) | -0.014 (0.000) | 0.850 (0.001) |
| observed W | 0.5 | equal reliability | 0.7 | −0.5 | 18 | -0.146 (0.001) | -0.125 (0.001) | -0.021 (0.000) | 0.850 (0.001) |
| observed W | 1 | equal reliability | 0.7 | −0.5 | 18 | -0.152 (0.001) | -0.125 (0.001) | -0.027 (0.000) | 0.850 (0.001) |
| observed W | 0 | equal reliability | 0.7 | 0.0 | 18 | 0.302 (0.003) | 0.248 (0.003) | 0.054 (0.001) | 0.850 (0.001) |
| observed W | 0.5 | equal reliability | 0.7 | 0.0 | 18 | 0.302 (0.003) | 0.248 (0.003) | 0.054 (0.001) | 0.850 (0.001) |
| observed W | 1 | equal reliability | 0.7 | 0.0 | 18 | 0.302 (0.003) | 0.248 (0.003) | 0.054 (0.001) | 0.850 (0.001) |
| observed W | 0 | equal reliability | 0.7 | 0.5 | 18 | 0.214 (0.002) | 0.147 (0.002) | 0.066 (0.001) | 0.850 (0.001) |
| observed W | 0.5 | equal reliability | 0.7 | 0.5 | 18 | 0.201 (0.002) | 0.147 (0.002) | 0.053 (0.001) | 0.850 (0.001) |
| observed W | 1 | equal reliability | 0.7 | 0.5 | 18 | 0.186 (0.002) | 0.147 (0.002) | 0.039 (0.001) | 0.850 (0.001) |
| observed W | 0 | equal reliability | 0.6 | −0.5 | 18 | -0.191 (0.002) | -0.173 (0.002) | -0.018 (0.000) | 0.864 (0.001) |
| observed W | 0.5 | equal reliability | 0.6 | −0.5 | 18 | -0.199 (0.002) | -0.173 (0.002) | -0.026 (0.000) | 0.864 (0.001) |
| observed W | 1 | equal reliability | 0.6 | −0.5 | 18 | -0.205 (0.002) | -0.173 (0.002) | -0.033 (0.000) | 0.864 (0.001) |
| observed W | 0 | equal reliability | 0.6 | 0.0 | 18 | 0.402 (0.003) | 0.337 (0.003) | 0.065 (0.001) | 0.864 (0.001) |
| observed W | 0.5 | equal reliability | 0.6 | 0.0 | 18 | 0.402 (0.003) | 0.337 (0.003) | 0.065 (0.001) | 0.864 (0.001) |
| observed W | 1 | equal reliability | 0.6 | 0.0 | 18 | 0.402 (0.003) | 0.337 (0.003) | 0.065 (0.001) | 0.864 (0.001) |
| observed W | 0 | equal reliability | 0.6 | 0.5 | 18 | 0.275 (0.003) | 0.199 (0.002) | 0.076 (0.001) | 0.864 (0.001) |
| observed W | 0.5 | equal reliability | 0.6 | 0.5 | 18 | 0.261 (0.003) | 0.199 (0.002) | 0.062 (0.001) | 0.864 (0.001) |
| observed W | 1 | equal reliability | 0.6 | 0.5 | 18 | 0.246 (0.003) | 0.199 (0.002) | 0.046 (0.001) | 0.864 (0.001) |
| Kelley score | n/a | common error variance | 0.9 | −0.5 | 18 | -0.002 (0.001) | -0.002 (0.001) | -0.000 (0.000) | 0.788 (0.002) |
| Kelley score | n/a | common error variance | 0.9 | 0.0 | 18 | 0.004 (0.002) | 0.004 (0.001) | 0.000 (0.001) | 0.788 (0.002) |
| Kelley score | n/a | common error variance | 0.9 | 0.5 | 18 | 0.003 (0.002) | 0.002 (0.001) | 0.001 (0.001) | 0.788 (0.002) |
| Kelley score | n/a | common error variance | 0.8 | −0.5 | 18 | -0.004 (0.001) | -0.004 (0.001) | -0.000 (0.000) | 0.764 (0.002) |
| Kelley score | n/a | common error variance | 0.8 | 0.0 | 18 | 0.004 (0.003) | 0.004 (0.002) | -0.000 (0.001) | 0.764 (0.002) |
| Kelley score | n/a | common error variance | 0.8 | 0.5 | 18 | -0.000 (0.002) | -0.001 (0.001) | 0.000 (0.001) | 0.764 (0.002) |
| Kelley score | n/a | common error variance | 0.7 | −0.5 | 18 | -0.007 (0.002) | -0.007 (0.001) | -0.000 (0.001) | 0.736 (0.002) |
| Kelley score | n/a | common error variance | 0.7 | 0.0 | 18 | 0.005 (0.004) | 0.006 (0.003) | -0.001 (0.002) | 0.736 (0.002) |
| Kelley score | n/a | common error variance | 0.7 | 0.5 | 18 | -0.004 (0.003) | -0.003 (0.002) | -0.001 (0.002) | 0.736 (0.002) |
| Kelley score | n/a | common error variance | 0.6 | −0.5 | 18 | -0.010 (0.002) | -0.009 (0.002) | -0.000 (0.001) | 0.702 (0.002) |
| Kelley score | n/a | common error variance | 0.6 | 0.0 | 18 | 0.005 (0.005) | 0.008 (0.003) | -0.003 (0.002) | 0.702 (0.002) |
| Kelley score | n/a | common error variance | 0.6 | 0.5 | 18 | -0.008 (0.004) | -0.004 (0.002) | -0.003 (0.002) | 0.702 (0.002) |
| Kelley score | n/a | equal reliability | 0.9 | −0.5 | 18 | -0.001 (0.001) | -0.001 (0.001) | 0.000 (0.000) | 0.793 (0.002) |
| Kelley score | n/a | equal reliability | 0.9 | 0.0 | 18 | 0.004 (0.002) | 0.004 (0.001) | 0.000 (0.001) | 0.793 (0.002) |
| Kelley score | n/a | equal reliability | 0.9 | 0.5 | 18 | 0.005 (0.002) | 0.001 (0.001) | 0.004 (0.001) | 0.793 (0.002) |
| Kelley score | n/a | equal reliability | 0.8 | −0.5 | 18 | -0.001 (0.001) | -0.002 (0.001) | 0.001 (0.000) | 0.774 (0.002) |
| Kelley score | n/a | equal reliability | 0.8 | 0.0 | 18 | 0.004 (0.003) | 0.004 (0.002) | -0.000 (0.001) | 0.774 (0.002) |
| Kelley score | n/a | equal reliability | 0.8 | 0.5 | 18 | 0.005 (0.002) | -0.000 (0.001) | 0.006 (0.001) | 0.774 (0.002) |
| Kelley score | n/a | equal reliability | 0.7 | −0.5 | 18 | -0.001 (0.002) | -0.003 (0.001) | 0.002 (0.001) | 0.751 (0.002) |
| Kelley score | n/a | equal reliability | 0.7 | 0.0 | 18 | 0.005 (0.004) | 0.006 (0.003) | -0.001 (0.002) | 0.751 (0.002) |
| Kelley score | n/a | equal reliability | 0.7 | 0.5 | 18 | 0.005 (0.003) | -0.001 (0.002) | 0.007 (0.002) | 0.751 (0.002) |
| Kelley score | n/a | equal reliability | 0.6 | −0.5 | 18 | -0.001 (0.002) | -0.004 (0.002) | 0.003 (0.001) | 0.722 (0.002) |
| Kelley score | n/a | equal reliability | 0.6 | 0.0 | 18 | 0.004 (0.005) | 0.008 (0.003) | -0.004 (0.002) | 0.722 (0.002) |
| Kelley score | n/a | equal reliability | 0.6 | 0.5 | 18 | 0.005 (0.004) | -0.002 (0.002) | 0.006 (0.002) | 0.722 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.9 | −0.5 | 12 | -0.002 (0.001) | -0.002 (0.001) | -0.000 (0.000) | 0.764 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.9 | 0.0 | 12 | 0.005 (0.002) | 0.005 (0.001) | 0.000 (0.001) | 0.764 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.9 | 0.5 | 12 | 0.004 (0.002) | 0.003 (0.001) | 0.001 (0.001) | 0.764 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.8 | −0.5 | 12 | -0.003 (0.001) | -0.003 (0.001) | 0.000 (0.000) | 0.720 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.8 | 0.0 | 12 | 0.006 (0.003) | 0.007 (0.002) | -0.001 (0.001) | 0.720 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.8 | 0.5 | 12 | 0.005 (0.002) | 0.005 (0.001) | -0.000 (0.001) | 0.720 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.7 | −0.5 | 12 | -0.007 (0.003) | -0.008 (0.002) | 0.001 (0.001) | 0.599 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.7 | 0.0 | 12 | 0.011 (0.006) | 0.016 (0.003) | -0.005 (0.003) | 0.599 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.7 | 0.5 | 12 | 0.005 (0.004) | 0.009 (0.002) | -0.004 (0.002) | 0.599 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.6 | −0.5 | 6 | -0.004 (0.002) | -0.003 (0.001) | -0.000 (0.001) | 0.552 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.6 | 0.0 | 6 | 0.009 (0.004) | 0.009 (0.002) | 0.000 (0.003) | 0.552 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.6 | 0.5 | 6 | 0.008 (0.004) | 0.007 (0.001) | 0.002 (0.003) | 0.552 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.9 | −0.5 | 12 | -0.002 (0.001) | -0.002 (0.001) | 0.000 (0.000) | 0.743 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.9 | 0.0 | 12 | 0.005 (0.002) | 0.006 (0.002) | -0.000 (0.001) | 0.743 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.9 | 0.5 | 12 | 0.005 (0.002) | 0.004 (0.001) | 0.001 (0.001) | 0.743 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.8 | −0.5 | 12 | -0.004 (0.002) | -0.004 (0.001) | -0.000 (0.001) | 0.663 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.8 | 0.0 | 12 | 0.008 (0.004) | 0.009 (0.002) | -0.001 (0.002) | 0.663 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.8 | 0.5 | 12 | 0.005 (0.003) | 0.005 (0.001) | -0.000 (0.002) | 0.663 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.7 | −0.5 | 12 | -0.009 (0.003) | -0.010 (0.002) | 0.001 (0.002) | 0.464 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.7 | 0.0 | 12 | 0.015 (0.007) | 0.018 (0.003) | -0.004 (0.004) | 0.464 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.7 | 0.5 | 12 | 0.006 (0.005) | 0.010 (0.002) | -0.004 (0.003) | 0.464 (0.002) |

## δ₁ > 0, score-varying-d model

| method | g₂ | error structure | ρ | a | conditions | bias | bias_c1 | bias_c2 | pct_c1 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| true X (benchmark) | 0 | — | 1.0 | −0.5 | 36 | -0.001 (0.000) | -0.001 (0.000) | -0.000 (0.000) | 0.809 (0.001) |
| true X (benchmark) | 0 | — | 1.0 | 0.0 | 36 | 0.004 (0.000) | 0.004 (0.000) | 0.000 (0.000) | 0.809 (0.001) |
| true X (benchmark) | 0 | — | 1.0 | 0.5 | 36 | 0.003 (0.000) | 0.003 (0.000) | 0.000 (0.000) | 0.809 (0.001) |
| observed W | 0 | common error variance | 0.9 | −0.5 | 36 | -0.044 (0.001) | -0.039 (0.001) | -0.005 (0.000) | 0.826 (0.001) |
| observed W | 0.5 | common error variance | 0.9 | −0.5 | 36 | -0.042 (0.001) | -0.039 (0.001) | -0.003 (0.000) | 0.826 (0.001) |
| observed W | 1 | common error variance | 0.9 | −0.5 | 36 | -0.040 (0.001) | -0.039 (0.001) | -0.002 (0.000) | 0.826 (0.001) |
| observed W | 0 | common error variance | 0.9 | 0.0 | 36 | 0.102 (0.002) | 0.076 (0.001) | 0.026 (0.001) | 0.826 (0.001) |
| observed W | 0.5 | common error variance | 0.9 | 0.0 | 36 | 0.102 (0.002) | 0.076 (0.001) | 0.026 (0.001) | 0.826 (0.001) |
| observed W | 1 | common error variance | 0.9 | 0.0 | 36 | 0.102 (0.002) | 0.076 (0.001) | 0.026 (0.001) | 0.826 (0.001) |
| observed W | 0 | common error variance | 0.9 | 0.5 | 36 | 0.078 (0.002) | 0.042 (0.001) | 0.035 (0.001) | 0.826 (0.001) |
| observed W | 0.5 | common error variance | 0.9 | 0.5 | 36 | 0.075 (0.002) | 0.042 (0.001) | 0.033 (0.001) | 0.826 (0.001) |
| observed W | 1 | common error variance | 0.9 | 0.5 | 36 | 0.073 (0.002) | 0.042 (0.001) | 0.030 (0.001) | 0.826 (0.001) |
| observed W | 0 | common error variance | 0.8 | −0.5 | 36 | -0.090 (0.001) | -0.080 (0.001) | -0.010 (0.000) | 0.843 (0.001) |
| observed W | 0.5 | common error variance | 0.8 | −0.5 | 36 | -0.087 (0.001) | -0.080 (0.001) | -0.008 (0.000) | 0.843 (0.001) |
| observed W | 1 | common error variance | 0.8 | −0.5 | 36 | -0.085 (0.001) | -0.080 (0.001) | -0.005 (0.000) | 0.843 (0.001) |
| observed W | 0 | common error variance | 0.8 | 0.0 | 36 | 0.203 (0.003) | 0.154 (0.002) | 0.048 (0.002) | 0.843 (0.001) |
| observed W | 0.5 | common error variance | 0.8 | 0.0 | 36 | 0.203 (0.003) | 0.154 (0.002) | 0.048 (0.002) | 0.843 (0.001) |
| observed W | 1 | common error variance | 0.8 | 0.0 | 36 | 0.203 (0.003) | 0.154 (0.002) | 0.048 (0.002) | 0.843 (0.001) |
| observed W | 0 | common error variance | 0.8 | 0.5 | 36 | 0.149 (0.003) | 0.086 (0.001) | 0.063 (0.002) | 0.843 (0.001) |
| observed W | 0.5 | common error variance | 0.8 | 0.5 | 36 | 0.145 (0.003) | 0.086 (0.001) | 0.059 (0.002) | 0.843 (0.001) |
| observed W | 1 | common error variance | 0.8 | 0.5 | 36 | 0.141 (0.003) | 0.086 (0.001) | 0.055 (0.002) | 0.843 (0.001) |
| observed W | 0 | common error variance | 0.7 | −0.5 | 36 | -0.139 (0.002) | -0.124 (0.001) | -0.015 (0.001) | 0.860 (0.001) |
| observed W | 0.5 | common error variance | 0.7 | −0.5 | 36 | -0.136 (0.002) | -0.124 (0.001) | -0.012 (0.001) | 0.860 (0.001) |
| observed W | 1 | common error variance | 0.7 | −0.5 | 36 | -0.133 (0.002) | -0.124 (0.001) | -0.009 (0.001) | 0.860 (0.001) |
| observed W | 0 | common error variance | 0.7 | 0.0 | 36 | 0.302 (0.003) | 0.236 (0.003) | 0.066 (0.002) | 0.860 (0.001) |
| observed W | 0.5 | common error variance | 0.7 | 0.0 | 36 | 0.302 (0.003) | 0.236 (0.003) | 0.066 (0.002) | 0.860 (0.001) |
| observed W | 1 | common error variance | 0.7 | 0.0 | 36 | 0.302 (0.003) | 0.236 (0.003) | 0.066 (0.002) | 0.860 (0.001) |
| observed W | 0 | common error variance | 0.7 | 0.5 | 36 | 0.214 (0.003) | 0.132 (0.002) | 0.082 (0.002) | 0.860 (0.001) |
| observed W | 0.5 | common error variance | 0.7 | 0.5 | 36 | 0.210 (0.003) | 0.132 (0.002) | 0.078 (0.002) | 0.860 (0.001) |
| observed W | 1 | common error variance | 0.7 | 0.5 | 36 | 0.205 (0.003) | 0.132 (0.002) | 0.074 (0.002) | 0.860 (0.001) |
| observed W | 0 | common error variance | 0.6 | −0.5 | 36 | -0.190 (0.002) | -0.172 (0.002) | -0.018 (0.001) | 0.877 (0.001) |
| observed W | 0.5 | common error variance | 0.6 | −0.5 | 36 | -0.187 (0.002) | -0.172 (0.002) | -0.015 (0.001) | 0.877 (0.001) |
| observed W | 1 | common error variance | 0.6 | −0.5 | 36 | -0.184 (0.002) | -0.172 (0.002) | -0.013 (0.001) | 0.877 (0.001) |
| observed W | 0 | common error variance | 0.6 | 0.0 | 36 | 0.402 (0.004) | 0.323 (0.003) | 0.078 (0.002) | 0.877 (0.001) |
| observed W | 0.5 | common error variance | 0.6 | 0.0 | 36 | 0.402 (0.004) | 0.323 (0.003) | 0.078 (0.002) | 0.877 (0.001) |
| observed W | 1 | common error variance | 0.6 | 0.0 | 36 | 0.402 (0.004) | 0.323 (0.003) | 0.078 (0.002) | 0.877 (0.001) |
| observed W | 0 | common error variance | 0.6 | 0.5 | 36 | 0.275 (0.003) | 0.182 (0.002) | 0.094 (0.002) | 0.877 (0.001) |
| observed W | 0.5 | common error variance | 0.6 | 0.5 | 36 | 0.272 (0.003) | 0.182 (0.002) | 0.090 (0.002) | 0.877 (0.001) |
| observed W | 1 | common error variance | 0.6 | 0.5 | 36 | 0.267 (0.003) | 0.182 (0.002) | 0.086 (0.002) | 0.877 (0.001) |
| observed W | 0 | equal reliability | 0.9 | −0.5 | 36 | -0.043 (0.001) | -0.038 (0.001) | -0.005 (0.000) | 0.822 (0.001) |
| observed W | 0.5 | equal reliability | 0.9 | −0.5 | 36 | -0.042 (0.001) | -0.038 (0.001) | -0.003 (0.000) | 0.822 (0.001) |
| observed W | 1 | equal reliability | 0.9 | −0.5 | 36 | -0.040 (0.001) | -0.038 (0.001) | -0.002 (0.000) | 0.822 (0.001) |
| observed W | 0 | equal reliability | 0.9 | 0.0 | 36 | 0.101 (0.002) | 0.080 (0.001) | 0.021 (0.001) | 0.822 (0.001) |
| observed W | 0.5 | equal reliability | 0.9 | 0.0 | 36 | 0.101 (0.002) | 0.080 (0.001) | 0.021 (0.001) | 0.822 (0.001) |
| observed W | 1 | equal reliability | 0.9 | 0.0 | 36 | 0.101 (0.002) | 0.080 (0.001) | 0.021 (0.001) | 0.822 (0.001) |
| observed W | 0 | equal reliability | 0.9 | 0.5 | 36 | 0.077 (0.002) | 0.049 (0.001) | 0.029 (0.001) | 0.822 (0.001) |
| observed W | 0.5 | equal reliability | 0.9 | 0.5 | 36 | 0.075 (0.002) | 0.049 (0.001) | 0.026 (0.001) | 0.822 (0.001) |
| observed W | 1 | equal reliability | 0.9 | 0.5 | 36 | 0.072 (0.002) | 0.049 (0.001) | 0.024 (0.001) | 0.822 (0.001) |
| observed W | 0 | equal reliability | 0.8 | −0.5 | 36 | -0.090 (0.001) | -0.080 (0.001) | -0.010 (0.000) | 0.836 (0.001) |
| observed W | 0.5 | equal reliability | 0.8 | −0.5 | 36 | -0.087 (0.001) | -0.080 (0.001) | -0.007 (0.000) | 0.836 (0.001) |
| observed W | 1 | equal reliability | 0.8 | −0.5 | 36 | -0.084 (0.001) | -0.080 (0.001) | -0.005 (0.001) | 0.836 (0.001) |
| observed W | 0 | equal reliability | 0.8 | 0.0 | 36 | 0.202 (0.003) | 0.162 (0.002) | 0.040 (0.002) | 0.836 (0.001) |
| observed W | 0.5 | equal reliability | 0.8 | 0.0 | 36 | 0.202 (0.003) | 0.162 (0.002) | 0.040 (0.002) | 0.836 (0.001) |
| observed W | 1 | equal reliability | 0.8 | 0.0 | 36 | 0.202 (0.003) | 0.162 (0.002) | 0.040 (0.002) | 0.836 (0.001) |
| observed W | 0 | equal reliability | 0.8 | 0.5 | 36 | 0.148 (0.003) | 0.097 (0.001) | 0.051 (0.002) | 0.836 (0.001) |
| observed W | 0.5 | equal reliability | 0.8 | 0.5 | 36 | 0.144 (0.003) | 0.097 (0.001) | 0.047 (0.002) | 0.836 (0.001) |
| observed W | 1 | equal reliability | 0.8 | 0.5 | 36 | 0.140 (0.003) | 0.097 (0.001) | 0.043 (0.002) | 0.836 (0.001) |
| observed W | 0 | equal reliability | 0.7 | −0.5 | 36 | -0.139 (0.002) | -0.125 (0.001) | -0.015 (0.001) | 0.850 (0.001) |
| observed W | 0.5 | equal reliability | 0.7 | −0.5 | 36 | -0.136 (0.002) | -0.125 (0.001) | -0.011 (0.001) | 0.850 (0.001) |
| observed W | 1 | equal reliability | 0.7 | −0.5 | 36 | -0.132 (0.002) | -0.125 (0.001) | -0.008 (0.001) | 0.850 (0.001) |
| observed W | 0 | equal reliability | 0.7 | 0.0 | 36 | 0.303 (0.003) | 0.248 (0.003) | 0.054 (0.002) | 0.850 (0.001) |
| observed W | 0.5 | equal reliability | 0.7 | 0.0 | 36 | 0.303 (0.003) | 0.248 (0.003) | 0.054 (0.002) | 0.850 (0.001) |
| observed W | 1 | equal reliability | 0.7 | 0.0 | 36 | 0.303 (0.003) | 0.248 (0.003) | 0.054 (0.002) | 0.850 (0.001) |
| observed W | 0 | equal reliability | 0.7 | 0.5 | 36 | 0.214 (0.003) | 0.147 (0.002) | 0.067 (0.002) | 0.850 (0.001) |
| observed W | 0.5 | equal reliability | 0.7 | 0.5 | 36 | 0.209 (0.003) | 0.147 (0.002) | 0.062 (0.002) | 0.850 (0.001) |
| observed W | 1 | equal reliability | 0.7 | 0.5 | 36 | 0.204 (0.003) | 0.147 (0.002) | 0.057 (0.002) | 0.850 (0.001) |
| observed W | 0 | equal reliability | 0.6 | −0.5 | 36 | -0.190 (0.002) | -0.173 (0.002) | -0.018 (0.001) | 0.864 (0.001) |
| observed W | 0.5 | equal reliability | 0.6 | −0.5 | 36 | -0.187 (0.002) | -0.173 (0.002) | -0.014 (0.001) | 0.864 (0.001) |
| observed W | 1 | equal reliability | 0.6 | −0.5 | 36 | -0.183 (0.002) | -0.173 (0.002) | -0.011 (0.001) | 0.864 (0.001) |
| observed W | 0 | equal reliability | 0.6 | 0.0 | 36 | 0.402 (0.004) | 0.337 (0.003) | 0.065 (0.002) | 0.864 (0.001) |
| observed W | 0.5 | equal reliability | 0.6 | 0.0 | 36 | 0.402 (0.004) | 0.337 (0.003) | 0.065 (0.002) | 0.864 (0.001) |
| observed W | 1 | equal reliability | 0.6 | 0.0 | 36 | 0.402 (0.004) | 0.337 (0.003) | 0.065 (0.002) | 0.864 (0.001) |
| observed W | 0 | equal reliability | 0.6 | 0.5 | 36 | 0.275 (0.003) | 0.199 (0.002) | 0.076 (0.002) | 0.864 (0.001) |
| observed W | 0.5 | equal reliability | 0.6 | 0.5 | 36 | 0.271 (0.003) | 0.199 (0.002) | 0.072 (0.002) | 0.864 (0.001) |
| observed W | 1 | equal reliability | 0.6 | 0.5 | 36 | 0.266 (0.003) | 0.199 (0.002) | 0.066 (0.002) | 0.864 (0.001) |
| Kelley score | n/a | common error variance | 0.9 | −0.5 | 36 | -0.002 (0.001) | -0.002 (0.001) | -0.000 (0.000) | 0.788 (0.002) |
| Kelley score | n/a | common error variance | 0.9 | 0.0 | 36 | 0.003 (0.002) | 0.004 (0.001) | -0.001 (0.001) | 0.788 (0.002) |
| Kelley score | n/a | common error variance | 0.9 | 0.5 | 36 | 0.002 (0.002) | 0.002 (0.001) | 0.000 (0.001) | 0.788 (0.002) |
| Kelley score | n/a | common error variance | 0.8 | −0.5 | 36 | -0.004 (0.001) | -0.004 (0.001) | -0.000 (0.001) | 0.764 (0.002) |
| Kelley score | n/a | common error variance | 0.8 | 0.0 | 36 | 0.003 (0.003) | 0.004 (0.002) | -0.001 (0.002) | 0.764 (0.002) |
| Kelley score | n/a | common error variance | 0.8 | 0.5 | 36 | -0.001 (0.003) | -0.001 (0.001) | -0.001 (0.002) | 0.764 (0.002) |
| Kelley score | n/a | common error variance | 0.7 | −0.5 | 36 | -0.007 (0.002) | -0.007 (0.001) | -0.000 (0.001) | 0.736 (0.002) |
| Kelley score | n/a | common error variance | 0.7 | 0.0 | 36 | 0.003 (0.005) | 0.006 (0.003) | -0.003 (0.003) | 0.736 (0.002) |
| Kelley score | n/a | common error variance | 0.7 | 0.5 | 36 | -0.005 (0.004) | -0.003 (0.002) | -0.003 (0.003) | 0.736 (0.002) |
| Kelley score | n/a | common error variance | 0.6 | −0.5 | 36 | -0.010 (0.002) | -0.009 (0.002) | -0.001 (0.001) | 0.702 (0.002) |
| Kelley score | n/a | common error variance | 0.6 | 0.0 | 36 | 0.005 (0.006) | 0.008 (0.003) | -0.003 (0.004) | 0.702 (0.002) |
| Kelley score | n/a | common error variance | 0.6 | 0.5 | 36 | -0.008 (0.005) | -0.004 (0.002) | -0.004 (0.004) | 0.702 (0.002) |
| Kelley score | n/a | equal reliability | 0.9 | −0.5 | 36 | -0.000 (0.001) | -0.001 (0.001) | 0.001 (0.000) | 0.793 (0.002) |
| Kelley score | n/a | equal reliability | 0.9 | 0.0 | 36 | 0.003 (0.002) | 0.004 (0.001) | -0.001 (0.001) | 0.793 (0.002) |
| Kelley score | n/a | equal reliability | 0.9 | 0.5 | 36 | 0.004 (0.002) | 0.001 (0.001) | 0.003 (0.002) | 0.793 (0.002) |
| Kelley score | n/a | equal reliability | 0.8 | −0.5 | 36 | -0.001 (0.001) | -0.002 (0.001) | 0.001 (0.001) | 0.774 (0.002) |
| Kelley score | n/a | equal reliability | 0.8 | 0.0 | 36 | 0.003 (0.003) | 0.004 (0.002) | -0.002 (0.002) | 0.774 (0.002) |
| Kelley score | n/a | equal reliability | 0.8 | 0.5 | 36 | 0.004 (0.003) | -0.000 (0.001) | 0.005 (0.002) | 0.774 (0.002) |
| Kelley score | n/a | equal reliability | 0.7 | −0.5 | 36 | -0.001 (0.002) | -0.003 (0.001) | 0.001 (0.001) | 0.751 (0.002) |
| Kelley score | n/a | equal reliability | 0.7 | 0.0 | 36 | 0.005 (0.005) | 0.006 (0.003) | -0.001 (0.003) | 0.751 (0.002) |
| Kelley score | n/a | equal reliability | 0.7 | 0.5 | 36 | 0.005 (0.004) | -0.001 (0.002) | 0.007 (0.003) | 0.751 (0.002) |
| Kelley score | n/a | equal reliability | 0.6 | −0.5 | 36 | -0.001 (0.002) | -0.004 (0.002) | 0.004 (0.001) | 0.722 (0.002) |
| Kelley score | n/a | equal reliability | 0.6 | 0.0 | 36 | 0.004 (0.006) | 0.008 (0.003) | -0.004 (0.004) | 0.722 (0.002) |
| Kelley score | n/a | equal reliability | 0.6 | 0.5 | 36 | 0.004 (0.005) | -0.002 (0.002) | 0.006 (0.004) | 0.722 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.9 | −0.5 | 24 | -0.002 (0.001) | -0.002 (0.001) | -0.000 (0.000) | 0.764 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.9 | 0.0 | 24 | 0.004 (0.002) | 0.005 (0.001) | -0.001 (0.001) | 0.764 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.9 | 0.5 | 24 | 0.003 (0.002) | 0.003 (0.001) | -0.000 (0.001) | 0.764 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.8 | −0.5 | 24 | -0.003 (0.001) | -0.003 (0.001) | -0.001 (0.001) | 0.720 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.8 | 0.0 | 24 | 0.006 (0.004) | 0.007 (0.002) | -0.002 (0.002) | 0.720 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.8 | 0.5 | 24 | 0.004 (0.003) | 0.005 (0.001) | -0.001 (0.002) | 0.720 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.7 | −0.5 | 24 | -0.007 (0.003) | -0.008 (0.002) | 0.000 (0.002) | 0.599 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.7 | 0.0 | 24 | 0.010 (0.007) | 0.016 (0.003) | -0.006 (0.004) | 0.599 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.7 | 0.5 | 24 | 0.004 (0.005) | 0.009 (0.002) | -0.005 (0.004) | 0.599 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.6 | −0.5 | 12 | -0.005 (0.003) | -0.003 (0.001) | -0.002 (0.003) | 0.552 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.6 | 0.0 | 12 | 0.013 (0.008) | 0.009 (0.002) | 0.003 (0.008) | 0.552 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.6 | 0.5 | 12 | 0.011 (0.007) | 0.007 (0.001) | 0.004 (0.006) | 0.552 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.9 | −0.5 | 24 | -0.002 (0.001) | -0.002 (0.001) | 0.000 (0.001) | 0.743 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.9 | 0.0 | 24 | 0.005 (0.003) | 0.006 (0.002) | -0.001 (0.003) | 0.743 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.9 | 0.5 | 24 | 0.005 (0.003) | 0.004 (0.001) | 0.000 (0.002) | 0.743 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.8 | −0.5 | 24 | -0.002 (0.002) | -0.004 (0.001) | 0.002 (0.002) | 0.663 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.8 | 0.0 | 24 | 0.007 (0.006) | 0.009 (0.002) | -0.002 (0.005) | 0.663 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.8 | 0.5 | 24 | 0.005 (0.005) | 0.005 (0.001) | -0.000 (0.004) | 0.663 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.7 | −0.5 | 24 | -0.013 (0.005) | -0.010 (0.002) | -0.004 (0.005) | 0.464 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.7 | 0.0 | 24 | 0.034 (0.014) | 0.018 (0.003) | 0.016 (0.013) | 0.464 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.7 | 0.5 | 24 | 0.018 (0.010) | 0.010 (0.002) | 0.008 (0.009) | 0.464 (0.002) |

## δ₁ > 0, constant-d model

| method | g₂ | error structure | ρ | a | conditions | bias | bias_c1 | bias_c2 | pct_c1 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| true X (benchmark) | 0 | — | 1.0 | −0.5 | 36 | -0.217 (0.002) | -0.001 (0.000) | -0.216 (0.002) | 0.809 (0.001) |
| true X (benchmark) | 0 | — | 1.0 | 0.0 | 36 | -0.212 (0.002) | 0.004 (0.000) | -0.216 (0.002) | 0.809 (0.001) |
| true X (benchmark) | 0 | — | 1.0 | 0.5 | 36 | -0.212 (0.002) | 0.003 (0.000) | -0.216 (0.002) | 0.809 (0.001) |
| observed W | 0 | common error variance | 0.9 | −0.5 | 36 | -0.233 (0.002) | -0.039 (0.001) | -0.194 (0.002) | 0.826 (0.001) |
| observed W | 0.5 | common error variance | 0.9 | −0.5 | 36 | -0.236 (0.002) | -0.039 (0.001) | -0.197 (0.002) | 0.826 (0.001) |
| observed W | 1 | common error variance | 0.9 | −0.5 | 36 | -0.239 (0.002) | -0.039 (0.001) | -0.200 (0.002) | 0.826 (0.001) |
| observed W | 0 | common error variance | 0.9 | 0.0 | 36 | -0.086 (0.003) | 0.076 (0.001) | -0.163 (0.002) | 0.826 (0.001) |
| observed W | 0.5 | common error variance | 0.9 | 0.0 | 36 | -0.086 (0.003) | 0.076 (0.001) | -0.163 (0.002) | 0.826 (0.001) |
| observed W | 1 | common error variance | 0.9 | 0.0 | 36 | -0.086 (0.003) | 0.076 (0.001) | -0.163 (0.002) | 0.826 (0.001) |
| observed W | 0 | common error variance | 0.9 | 0.5 | 36 | -0.111 (0.002) | 0.042 (0.001) | -0.153 (0.002) | 0.826 (0.001) |
| observed W | 0.5 | common error variance | 0.9 | 0.5 | 36 | -0.117 (0.002) | 0.042 (0.001) | -0.159 (0.002) | 0.826 (0.001) |
| observed W | 1 | common error variance | 0.9 | 0.5 | 36 | -0.124 (0.002) | 0.042 (0.001) | -0.166 (0.002) | 0.826 (0.001) |
| observed W | 0 | common error variance | 0.8 | −0.5 | 36 | -0.252 (0.002) | -0.080 (0.001) | -0.172 (0.002) | 0.843 (0.001) |
| observed W | 0.5 | common error variance | 0.8 | −0.5 | 36 | -0.257 (0.002) | -0.080 (0.001) | -0.177 (0.002) | 0.843 (0.001) |
| observed W | 1 | common error variance | 0.8 | −0.5 | 36 | -0.261 (0.002) | -0.080 (0.001) | -0.182 (0.002) | 0.843 (0.001) |
| observed W | 0 | common error variance | 0.8 | 0.0 | 36 | 0.041 (0.003) | 0.154 (0.002) | -0.113 (0.002) | 0.843 (0.001) |
| observed W | 0.5 | common error variance | 0.8 | 0.0 | 36 | 0.041 (0.003) | 0.154 (0.002) | -0.113 (0.002) | 0.843 (0.001) |
| observed W | 1 | common error variance | 0.8 | 0.0 | 36 | 0.041 (0.003) | 0.154 (0.002) | -0.113 (0.002) | 0.843 (0.001) |
| observed W | 0 | common error variance | 0.8 | 0.5 | 36 | -0.013 (0.002) | 0.086 (0.001) | -0.099 (0.002) | 0.843 (0.001) |
| observed W | 0.5 | common error variance | 0.8 | 0.5 | 36 | -0.023 (0.003) | 0.086 (0.001) | -0.109 (0.002) | 0.843 (0.001) |
| observed W | 1 | common error variance | 0.8 | 0.5 | 36 | -0.034 (0.003) | 0.086 (0.001) | -0.120 (0.002) | 0.843 (0.001) |
| observed W | 0 | common error variance | 0.7 | −0.5 | 36 | -0.273 (0.002) | -0.124 (0.001) | -0.150 (0.002) | 0.860 (0.001) |
| observed W | 0.5 | common error variance | 0.7 | −0.5 | 36 | -0.280 (0.002) | -0.124 (0.001) | -0.156 (0.002) | 0.860 (0.001) |
| observed W | 1 | common error variance | 0.7 | −0.5 | 36 | -0.286 (0.002) | -0.124 (0.001) | -0.162 (0.002) | 0.860 (0.001) |
| observed W | 0 | common error variance | 0.7 | 0.0 | 36 | 0.167 (0.003) | 0.236 (0.003) | -0.069 (0.002) | 0.860 (0.001) |
| observed W | 0.5 | common error variance | 0.7 | 0.0 | 36 | 0.167 (0.003) | 0.236 (0.003) | -0.069 (0.002) | 0.860 (0.001) |
| observed W | 1 | common error variance | 0.7 | 0.0 | 36 | 0.167 (0.003) | 0.236 (0.003) | -0.069 (0.002) | 0.860 (0.001) |
| observed W | 0 | common error variance | 0.7 | 0.5 | 36 | 0.079 (0.003) | 0.132 (0.002) | -0.053 (0.002) | 0.860 (0.001) |
| observed W | 0.5 | common error variance | 0.7 | 0.5 | 36 | 0.066 (0.003) | 0.132 (0.002) | -0.065 (0.002) | 0.860 (0.001) |
| observed W | 1 | common error variance | 0.7 | 0.5 | 36 | 0.053 (0.003) | 0.132 (0.002) | -0.079 (0.002) | 0.860 (0.001) |
| observed W | 0 | common error variance | 0.6 | −0.5 | 36 | -0.300 (0.002) | -0.172 (0.002) | -0.128 (0.001) | 0.877 (0.001) |
| observed W | 0.5 | common error variance | 0.6 | −0.5 | 36 | -0.307 (0.002) | -0.172 (0.002) | -0.135 (0.002) | 0.877 (0.001) |
| observed W | 1 | common error variance | 0.6 | −0.5 | 36 | -0.314 (0.002) | -0.172 (0.002) | -0.142 (0.002) | 0.877 (0.001) |
| observed W | 0 | common error variance | 0.6 | 0.0 | 36 | 0.292 (0.004) | 0.323 (0.003) | -0.031 (0.001) | 0.877 (0.001) |
| observed W | 0.5 | common error variance | 0.6 | 0.0 | 36 | 0.292 (0.004) | 0.323 (0.003) | -0.031 (0.001) | 0.877 (0.001) |
| observed W | 1 | common error variance | 0.6 | 0.0 | 36 | 0.292 (0.004) | 0.323 (0.003) | -0.031 (0.001) | 0.877 (0.001) |
| observed W | 0 | common error variance | 0.6 | 0.5 | 36 | 0.166 (0.003) | 0.182 (0.002) | -0.016 (0.002) | 0.877 (0.001) |
| observed W | 0.5 | common error variance | 0.6 | 0.5 | 36 | 0.153 (0.003) | 0.182 (0.002) | -0.029 (0.002) | 0.877 (0.001) |
| observed W | 1 | common error variance | 0.6 | 0.5 | 36 | 0.138 (0.003) | 0.182 (0.002) | -0.043 (0.002) | 0.877 (0.001) |
| observed W | 0 | equal reliability | 0.9 | −0.5 | 36 | -0.235 (0.002) | -0.038 (0.001) | -0.196 (0.002) | 0.822 (0.001) |
| observed W | 0.5 | equal reliability | 0.9 | −0.5 | 36 | -0.238 (0.002) | -0.038 (0.001) | -0.199 (0.002) | 0.822 (0.001) |
| observed W | 1 | equal reliability | 0.9 | −0.5 | 36 | -0.240 (0.002) | -0.038 (0.001) | -0.202 (0.002) | 0.822 (0.001) |
| observed W | 0 | equal reliability | 0.9 | 0.0 | 36 | -0.089 (0.003) | 0.080 (0.001) | -0.169 (0.002) | 0.822 (0.001) |
| observed W | 0.5 | equal reliability | 0.9 | 0.0 | 36 | -0.089 (0.003) | 0.080 (0.001) | -0.169 (0.002) | 0.822 (0.001) |
| observed W | 1 | equal reliability | 0.9 | 0.0 | 36 | -0.089 (0.003) | 0.080 (0.001) | -0.169 (0.002) | 0.822 (0.001) |
| observed W | 0 | equal reliability | 0.9 | 0.5 | 36 | -0.113 (0.002) | 0.049 (0.001) | -0.162 (0.002) | 0.822 (0.001) |
| observed W | 0.5 | equal reliability | 0.9 | 0.5 | 36 | -0.120 (0.002) | 0.049 (0.001) | -0.168 (0.002) | 0.822 (0.001) |
| observed W | 1 | equal reliability | 0.9 | 0.5 | 36 | -0.126 (0.002) | 0.049 (0.001) | -0.175 (0.002) | 0.822 (0.001) |
| observed W | 0 | equal reliability | 0.8 | −0.5 | 36 | -0.256 (0.002) | -0.080 (0.001) | -0.176 (0.002) | 0.836 (0.001) |
| observed W | 0.5 | equal reliability | 0.8 | −0.5 | 36 | -0.261 (0.002) | -0.080 (0.001) | -0.181 (0.002) | 0.836 (0.001) |
| observed W | 1 | equal reliability | 0.8 | −0.5 | 36 | -0.266 (0.002) | -0.080 (0.001) | -0.186 (0.002) | 0.836 (0.001) |
| observed W | 0 | equal reliability | 0.8 | 0.0 | 36 | 0.036 (0.003) | 0.162 (0.002) | -0.126 (0.002) | 0.836 (0.001) |
| observed W | 0.5 | equal reliability | 0.8 | 0.0 | 36 | 0.036 (0.003) | 0.162 (0.002) | -0.126 (0.002) | 0.836 (0.001) |
| observed W | 1 | equal reliability | 0.8 | 0.0 | 36 | 0.036 (0.003) | 0.162 (0.002) | -0.126 (0.002) | 0.836 (0.001) |
| observed W | 0 | equal reliability | 0.8 | 0.5 | 36 | -0.018 (0.003) | 0.097 (0.001) | -0.115 (0.002) | 0.836 (0.001) |
| observed W | 0.5 | equal reliability | 0.8 | 0.5 | 36 | -0.028 (0.003) | 0.097 (0.001) | -0.126 (0.002) | 0.836 (0.001) |
| observed W | 1 | equal reliability | 0.8 | 0.5 | 36 | -0.040 (0.003) | 0.097 (0.001) | -0.137 (0.002) | 0.836 (0.001) |
| observed W | 0 | equal reliability | 0.7 | −0.5 | 36 | -0.281 (0.002) | -0.125 (0.001) | -0.156 (0.002) | 0.850 (0.001) |
| observed W | 0.5 | equal reliability | 0.7 | −0.5 | 36 | -0.288 (0.002) | -0.125 (0.001) | -0.163 (0.002) | 0.850 (0.001) |
| observed W | 1 | equal reliability | 0.7 | −0.5 | 36 | -0.294 (0.002) | -0.125 (0.001) | -0.169 (0.002) | 0.850 (0.001) |
| observed W | 0 | equal reliability | 0.7 | 0.0 | 36 | 0.161 (0.003) | 0.248 (0.003) | -0.088 (0.002) | 0.850 (0.001) |
| observed W | 0.5 | equal reliability | 0.7 | 0.0 | 36 | 0.161 (0.003) | 0.248 (0.003) | -0.088 (0.002) | 0.850 (0.001) |
| observed W | 1 | equal reliability | 0.7 | 0.0 | 36 | 0.161 (0.003) | 0.248 (0.003) | -0.088 (0.002) | 0.850 (0.001) |
| observed W | 0 | equal reliability | 0.7 | 0.5 | 36 | 0.072 (0.003) | 0.147 (0.002) | -0.075 (0.002) | 0.850 (0.001) |
| observed W | 0.5 | equal reliability | 0.7 | 0.5 | 36 | 0.059 (0.003) | 0.147 (0.002) | -0.088 (0.002) | 0.850 (0.001) |
| observed W | 1 | equal reliability | 0.7 | 0.5 | 36 | 0.044 (0.003) | 0.147 (0.002) | -0.103 (0.002) | 0.850 (0.001) |
| observed W | 0 | equal reliability | 0.6 | −0.5 | 36 | -0.310 (0.002) | -0.173 (0.002) | -0.137 (0.001) | 0.864 (0.001) |
| observed W | 0.5 | equal reliability | 0.6 | −0.5 | 36 | -0.317 (0.002) | -0.173 (0.002) | -0.145 (0.002) | 0.864 (0.001) |
| observed W | 1 | equal reliability | 0.6 | −0.5 | 36 | -0.324 (0.002) | -0.173 (0.002) | -0.151 (0.002) | 0.864 (0.001) |
| observed W | 0 | equal reliability | 0.6 | 0.0 | 36 | 0.283 (0.004) | 0.337 (0.003) | -0.054 (0.002) | 0.864 (0.001) |
| observed W | 0.5 | equal reliability | 0.6 | 0.0 | 36 | 0.283 (0.004) | 0.337 (0.003) | -0.054 (0.002) | 0.864 (0.001) |
| observed W | 1 | equal reliability | 0.6 | 0.0 | 36 | 0.283 (0.004) | 0.337 (0.003) | -0.054 (0.002) | 0.864 (0.001) |
| observed W | 0 | equal reliability | 0.6 | 0.5 | 36 | 0.157 (0.003) | 0.199 (0.002) | -0.042 (0.002) | 0.864 (0.001) |
| observed W | 0.5 | equal reliability | 0.6 | 0.5 | 36 | 0.143 (0.003) | 0.199 (0.002) | -0.056 (0.002) | 0.864 (0.001) |
| observed W | 1 | equal reliability | 0.6 | 0.5 | 36 | 0.127 (0.003) | 0.199 (0.002) | -0.072 (0.002) | 0.864 (0.001) |
| Kelley score | n/a | common error variance | 0.9 | −0.5 | 36 | -0.226 (0.002) | -0.002 (0.001) | -0.224 (0.002) | 0.788 (0.002) |
| Kelley score | n/a | common error variance | 0.9 | 0.0 | 36 | -0.220 (0.003) | 0.004 (0.001) | -0.224 (0.002) | 0.788 (0.002) |
| Kelley score | n/a | common error variance | 0.9 | 0.5 | 36 | -0.221 (0.003) | 0.002 (0.001) | -0.223 (0.002) | 0.788 (0.002) |
| Kelley score | n/a | common error variance | 0.8 | −0.5 | 36 | -0.236 (0.002) | -0.004 (0.001) | -0.232 (0.002) | 0.764 (0.002) |
| Kelley score | n/a | common error variance | 0.8 | 0.0 | 36 | -0.228 (0.004) | 0.004 (0.002) | -0.232 (0.003) | 0.764 (0.002) |
| Kelley score | n/a | common error variance | 0.8 | 0.5 | 36 | -0.232 (0.004) | -0.001 (0.001) | -0.232 (0.003) | 0.764 (0.002) |
| Kelley score | n/a | common error variance | 0.7 | −0.5 | 36 | -0.249 (0.002) | -0.007 (0.001) | -0.242 (0.002) | 0.736 (0.002) |
| Kelley score | n/a | common error variance | 0.7 | 0.0 | 36 | -0.236 (0.005) | 0.006 (0.003) | -0.243 (0.003) | 0.736 (0.002) |
| Kelley score | n/a | common error variance | 0.7 | 0.5 | 36 | -0.245 (0.004) | -0.003 (0.002) | -0.243 (0.003) | 0.736 (0.002) |
| Kelley score | n/a | common error variance | 0.6 | −0.5 | 36 | -0.261 (0.002) | -0.009 (0.002) | -0.252 (0.002) | 0.702 (0.002) |
| Kelley score | n/a | common error variance | 0.6 | 0.0 | 36 | -0.247 (0.006) | 0.008 (0.003) | -0.255 (0.004) | 0.702 (0.002) |
| Kelley score | n/a | common error variance | 0.6 | 0.5 | 36 | -0.259 (0.005) | -0.004 (0.002) | -0.255 (0.004) | 0.702 (0.002) |
| Kelley score | n/a | equal reliability | 0.9 | −0.5 | 36 | -0.222 (0.002) | -0.001 (0.001) | -0.221 (0.002) | 0.793 (0.002) |
| Kelley score | n/a | equal reliability | 0.9 | 0.0 | 36 | -0.217 (0.003) | 0.004 (0.001) | -0.221 (0.002) | 0.793 (0.002) |
| Kelley score | n/a | equal reliability | 0.9 | 0.5 | 36 | -0.216 (0.003) | 0.001 (0.001) | -0.218 (0.002) | 0.793 (0.002) |
| Kelley score | n/a | equal reliability | 0.8 | −0.5 | 36 | -0.228 (0.002) | -0.002 (0.001) | -0.226 (0.002) | 0.774 (0.002) |
| Kelley score | n/a | equal reliability | 0.8 | 0.0 | 36 | -0.222 (0.004) | 0.004 (0.002) | -0.227 (0.003) | 0.774 (0.002) |
| Kelley score | n/a | equal reliability | 0.8 | 0.5 | 36 | -0.221 (0.004) | -0.000 (0.001) | -0.221 (0.003) | 0.774 (0.002) |
| Kelley score | n/a | equal reliability | 0.7 | −0.5 | 36 | -0.235 (0.002) | -0.003 (0.001) | -0.232 (0.002) | 0.751 (0.002) |
| Kelley score | n/a | equal reliability | 0.7 | 0.0 | 36 | -0.229 (0.005) | 0.006 (0.003) | -0.235 (0.003) | 0.751 (0.002) |
| Kelley score | n/a | equal reliability | 0.7 | 0.5 | 36 | -0.228 (0.005) | -0.001 (0.002) | -0.227 (0.003) | 0.751 (0.002) |
| Kelley score | n/a | equal reliability | 0.6 | −0.5 | 36 | -0.243 (0.002) | -0.004 (0.002) | -0.238 (0.002) | 0.722 (0.002) |
| Kelley score | n/a | equal reliability | 0.6 | 0.0 | 36 | -0.237 (0.006) | 0.008 (0.003) | -0.245 (0.004) | 0.722 (0.002) |
| Kelley score | n/a | equal reliability | 0.6 | 0.5 | 36 | -0.237 (0.005) | -0.002 (0.002) | -0.235 (0.004) | 0.722 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.9 | −0.5 | 24 | -0.245 (0.002) | -0.002 (0.001) | -0.244 (0.002) | 0.764 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.9 | 0.0 | 24 | -0.239 (0.003) | 0.005 (0.001) | -0.244 (0.002) | 0.764 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.9 | 0.5 | 24 | -0.240 (0.003) | 0.003 (0.001) | -0.243 (0.002) | 0.764 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.8 | −0.5 | 24 | -0.254 (0.002) | -0.003 (0.001) | -0.251 (0.002) | 0.720 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.8 | 0.0 | 24 | -0.245 (0.004) | 0.007 (0.002) | -0.252 (0.003) | 0.720 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.8 | 0.5 | 24 | -0.246 (0.004) | 0.005 (0.001) | -0.251 (0.003) | 0.720 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.7 | −0.5 | 24 | -0.263 (0.003) | -0.008 (0.002) | -0.255 (0.002) | 0.599 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.7 | 0.0 | 24 | -0.245 (0.007) | 0.016 (0.003) | -0.261 (0.004) | 0.599 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.7 | 0.5 | 24 | -0.251 (0.005) | 0.009 (0.002) | -0.260 (0.004) | 0.599 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.6 | −0.5 | 12 | -0.528 (0.004) | -0.003 (0.001) | -0.525 (0.004) | 0.552 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.6 | 0.0 | 12 | -0.515 (0.007) | 0.009 (0.002) | -0.525 (0.006) | 0.552 (0.002) |
| noise-equalized Kelley score | n/a | common error variance | 0.6 | 0.5 | 12 | -0.516 (0.006) | 0.007 (0.001) | -0.523 (0.006) | 0.552 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.9 | −0.5 | 24 | -0.262 (0.002) | -0.002 (0.001) | -0.260 (0.002) | 0.743 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.9 | 0.0 | 24 | -0.255 (0.003) | 0.006 (0.002) | -0.260 (0.003) | 0.743 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.9 | 0.5 | 24 | -0.255 (0.003) | 0.004 (0.001) | -0.259 (0.003) | 0.743 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.8 | −0.5 | 24 | -0.296 (0.002) | -0.004 (0.001) | -0.292 (0.002) | 0.663 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.8 | 0.0 | 24 | -0.283 (0.005) | 0.009 (0.002) | -0.292 (0.004) | 0.663 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.8 | 0.5 | 24 | -0.286 (0.004) | 0.005 (0.001) | -0.292 (0.004) | 0.663 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.7 | −0.5 | 24 | -0.349 (0.003) | -0.010 (0.002) | -0.339 (0.003) | 0.464 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.7 | 0.0 | 24 | -0.326 (0.009) | 0.018 (0.003) | -0.344 (0.007) | 0.464 (0.002) |
| noise-equalized Kelley score | n/a | equal reliability | 0.7 | 0.5 | 24 | -0.334 (0.007) | 0.010 (0.002) | -0.344 (0.006) | 0.464 (0.002) |

