# T9. Secondary estimand: error of d at the C2 matches of treated units

Generated 2026-12-13 00:51 by analysis/analyze_full_v1.R (R 4.5.1) from results/full_v1 (13,284 conditions, 500 replications, J = 50, seed 2008).
Value (MCSE). A cell is a mean over conditions (B, s2t, Nc1/Nt; g2 for W; d1 = .5 and 1 in δ₁ > 0); its MCSE is a jackknife over the 500 replications (the conditions share random numbers). Unavailable and no added noise conditions are left out. Signed bias is never averaged over a. Benchmark (X) SE ratios and coverage are not interpreted.

d_err = mean imputed d minus the true d0 + d1 X averaged over the C2 matches of treated units (replications with no such match are skipped).

## δ₁ = 0, constant-d model

| method | error structure | ρ | a | conditions | d_err |
| --- | --- | --- | --- | --- | --- |
| true X (benchmark) | — | 1.0 | −0.5 | 18 | 0.000 (0.000) |
| true X (benchmark) | — | 1.0 | 0.0 | 18 | 0.000 (0.000) |
| true X (benchmark) | — | 1.0 | 0.5 | 18 | 0.000 (0.000) |
| observed W | common error variance | 0.9 | −0.5 | 54 | -0.025 (0.001) |
| observed W | common error variance | 0.9 | 0.0 | 54 | 0.051 (0.002) |
| observed W | common error variance | 0.9 | 0.5 | 54 | 0.030 (0.002) |
| observed W | common error variance | 0.8 | −0.5 | 54 | -0.050 (0.001) |
| observed W | common error variance | 0.8 | 0.0 | 54 | 0.100 (0.002) |
| observed W | common error variance | 0.8 | 0.5 | 54 | 0.060 (0.002) |
| observed W | common error variance | 0.7 | −0.5 | 54 | -0.078 (0.001) |
| observed W | common error variance | 0.7 | 0.0 | 54 | 0.150 (0.003) |
| observed W | common error variance | 0.7 | 0.5 | 54 | 0.090 (0.002) |
| observed W | common error variance | 0.6 | −0.5 | 54 | -0.105 (0.002) |
| observed W | common error variance | 0.6 | 0.0 | 54 | 0.201 (0.003) |
| observed W | common error variance | 0.6 | 0.5 | 54 | 0.119 (0.002) |
| observed W | equal reliability | 0.9 | −0.5 | 54 | -0.024 (0.001) |
| observed W | equal reliability | 0.9 | 0.0 | 54 | 0.049 (0.002) |
| observed W | equal reliability | 0.9 | 0.5 | 54 | 0.030 (0.001) |
| observed W | equal reliability | 0.8 | −0.5 | 54 | -0.051 (0.002) |
| observed W | equal reliability | 0.8 | 0.0 | 54 | 0.102 (0.003) |
| observed W | equal reliability | 0.8 | 0.5 | 54 | 0.062 (0.002) |
| observed W | equal reliability | 0.7 | −0.5 | 54 | -0.080 (0.002) |
| observed W | equal reliability | 0.7 | 0.0 | 54 | 0.155 (0.005) |
| observed W | equal reliability | 0.7 | 0.5 | 54 | 0.092 (0.003) |
| observed W | equal reliability | 0.6 | −0.5 | 54 | -0.106 (0.002) |
| observed W | equal reliability | 0.6 | 0.0 | 54 | 0.199 (0.006) |
| observed W | equal reliability | 0.6 | 0.5 | 54 | 0.116 (0.004) |
| Kelley score | common error variance | 0.9 | −0.5 | 18 | 0.000 (0.001) |
| Kelley score | common error variance | 0.9 | 0.0 | 18 | -0.001 (0.002) |
| Kelley score | common error variance | 0.9 | 0.5 | 18 | -0.001 (0.001) |
| Kelley score | common error variance | 0.8 | −0.5 | 18 | 0.002 (0.002) |
| Kelley score | common error variance | 0.8 | 0.0 | 18 | -0.003 (0.003) |
| Kelley score | common error variance | 0.8 | 0.5 | 18 | -0.003 (0.002) |
| Kelley score | common error variance | 0.7 | −0.5 | 18 | 0.001 (0.001) |
| Kelley score | common error variance | 0.7 | 0.0 | 18 | -0.003 (0.003) |
| Kelley score | common error variance | 0.7 | 0.5 | 18 | -0.002 (0.002) |
| Kelley score | common error variance | 0.6 | −0.5 | 18 | -0.001 (0.001) |
| Kelley score | common error variance | 0.6 | 0.0 | 18 | 0.001 (0.003) |
| Kelley score | common error variance | 0.6 | 0.5 | 18 | -0.000 (0.002) |
| Kelley score | equal reliability | 0.9 | −0.5 | 18 | -0.001 (0.001) |
| Kelley score | equal reliability | 0.9 | 0.0 | 18 | 0.000 (0.002) |
| Kelley score | equal reliability | 0.9 | 0.5 | 18 | -0.000 (0.001) |
| Kelley score | equal reliability | 0.8 | −0.5 | 18 | 0.000 (0.001) |
| Kelley score | equal reliability | 0.8 | 0.0 | 18 | -0.001 (0.002) |
| Kelley score | equal reliability | 0.8 | 0.5 | 18 | -0.002 (0.002) |
| Kelley score | equal reliability | 0.7 | −0.5 | 18 | 0.000 (0.002) |
| Kelley score | equal reliability | 0.7 | 0.0 | 18 | -0.002 (0.004) |
| Kelley score | equal reliability | 0.7 | 0.5 | 18 | -0.001 (0.003) |
| Kelley score | equal reliability | 0.6 | −0.5 | 18 | 0.001 (0.002) |
| Kelley score | equal reliability | 0.6 | 0.0 | 18 | -0.003 (0.004) |
| Kelley score | equal reliability | 0.6 | 0.5 | 18 | -0.002 (0.003) |
| noise-equalized Kelley score | common error variance | 0.9 | −0.5 | 12 | -0.002 (0.003) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | 12 | 0.003 (0.007) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | 12 | 0.001 (0.003) |
| noise-equalized Kelley score | common error variance | 0.8 | −0.5 | 12 | 0.001 (0.001) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | 12 | -0.001 (0.002) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | 12 | -0.001 (0.001) |
| noise-equalized Kelley score | common error variance | 0.7 | −0.5 | 12 | -0.000 (0.001) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | 12 | 0.001 (0.003) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | 12 | 0.001 (0.002) |
| noise-equalized Kelley score | common error variance | 0.6 | −0.5 | 6 | -0.000 (0.002) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | 6 | 0.002 (0.003) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | 6 | 0.001 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.9 | −0.5 | 12 | 0.001 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | 12 | -0.003 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | 12 | -0.001 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.8 | −0.5 | 12 | -0.001 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | 12 | 0.001 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | 12 | -0.000 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.7 | −0.5 | 12 | -0.002 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | 12 | 0.006 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | 12 | 0.003 (0.002) |

## δ₁ > 0, score-varying-d model

| method | error structure | ρ | a | conditions | d_err |
| --- | --- | --- | --- | --- | --- |
| true X (benchmark) | — | 1.0 | −0.5 | 36 | -0.000 (0.000) |
| true X (benchmark) | — | 1.0 | 0.0 | 36 | 0.000 (0.000) |
| true X (benchmark) | — | 1.0 | 0.5 | 36 | -0.000 (0.000) |
| observed W | common error variance | 0.9 | −0.5 | 108 | 0.008 (0.005) |
| observed W | common error variance | 0.9 | 0.0 | 108 | 0.057 (0.014) |
| observed W | common error variance | 0.9 | 0.5 | 108 | 0.059 (0.012) |
| observed W | common error variance | 0.8 | −0.5 | 108 | -0.004 (0.007) |
| observed W | common error variance | 0.8 | 0.0 | 108 | 0.106 (0.011) |
| observed W | common error variance | 0.8 | 0.5 | 108 | 0.107 (0.010) |
| observed W | common error variance | 0.7 | −0.5 | 108 | -0.019 (0.008) |
| observed W | common error variance | 0.7 | 0.0 | 108 | 0.151 (0.013) |
| observed W | common error variance | 0.7 | 0.5 | 108 | 0.150 (0.012) |
| observed W | common error variance | 0.6 | −0.5 | 108 | -0.021 (0.009) |
| observed W | common error variance | 0.6 | 0.0 | 108 | 0.215 (0.013) |
| observed W | common error variance | 0.6 | 0.5 | 108 | 0.205 (0.012) |
| observed W | equal reliability | 0.9 | −0.5 | 108 | -0.001 (0.010) |
| observed W | equal reliability | 0.9 | 0.0 | 108 | 0.051 (0.013) |
| observed W | equal reliability | 0.9 | 0.5 | 108 | 0.051 (0.011) |
| observed W | equal reliability | 0.8 | −0.5 | 108 | -0.003 (0.012) |
| observed W | equal reliability | 0.8 | 0.0 | 108 | 0.116 (0.019) |
| observed W | equal reliability | 0.8 | 0.5 | 108 | 0.112 (0.016) |
| observed W | equal reliability | 0.7 | −0.5 | 108 | -0.014 (0.017) |
| observed W | equal reliability | 0.7 | 0.0 | 108 | 0.158 (0.011) |
| observed W | equal reliability | 0.7 | 0.5 | 108 | 0.152 (0.011) |
| observed W | equal reliability | 0.6 | −0.5 | 108 | -0.020 (0.052) |
| observed W | equal reliability | 0.6 | 0.0 | 108 | 0.210 (0.047) |
| observed W | equal reliability | 0.6 | 0.5 | 108 | 0.195 (0.053) |
| Kelley score | common error variance | 0.9 | −0.5 | 36 | 0.008 (0.012) |
| Kelley score | common error variance | 0.9 | 0.0 | 36 | -0.000 (0.013) |
| Kelley score | common error variance | 0.9 | 0.5 | 36 | 0.000 (0.013) |
| Kelley score | common error variance | 0.8 | −0.5 | 36 | -0.010 (0.011) |
| Kelley score | common error variance | 0.8 | 0.0 | 36 | -0.015 (0.008) |
| Kelley score | common error variance | 0.8 | 0.5 | 36 | -0.017 (0.010) |
| Kelley score | common error variance | 0.7 | −0.5 | 36 | -0.004 (0.008) |
| Kelley score | common error variance | 0.7 | 0.0 | 36 | -0.015 (0.011) |
| Kelley score | common error variance | 0.7 | 0.5 | 36 | -0.012 (0.010) |
| Kelley score | common error variance | 0.6 | −0.5 | 36 | 0.002 (0.006) |
| Kelley score | common error variance | 0.6 | 0.0 | 36 | 0.002 (0.010) |
| Kelley score | common error variance | 0.6 | 0.5 | 36 | 0.001 (0.009) |
| Kelley score | equal reliability | 0.9 | −0.5 | 36 | 0.007 (0.009) |
| Kelley score | equal reliability | 0.9 | 0.0 | 36 | -0.009 (0.013) |
| Kelley score | equal reliability | 0.9 | 0.5 | 36 | -0.006 (0.012) |
| Kelley score | equal reliability | 0.8 | −0.5 | 36 | -0.002 (0.008) |
| Kelley score | equal reliability | 0.8 | 0.0 | 36 | -0.016 (0.015) |
| Kelley score | equal reliability | 0.8 | 0.5 | 36 | -0.015 (0.014) |
| Kelley score | equal reliability | 0.7 | −0.5 | 36 | 0.010 (0.008) |
| Kelley score | equal reliability | 0.7 | 0.0 | 36 | -0.007 (0.017) |
| Kelley score | equal reliability | 0.7 | 0.5 | 36 | -0.003 (0.016) |
| Kelley score | equal reliability | 0.6 | −0.5 | 36 | 0.015 (0.008) |
| Kelley score | equal reliability | 0.6 | 0.0 | 36 | 0.008 (0.014) |
| Kelley score | equal reliability | 0.6 | 0.5 | 36 | 0.008 (0.013) |
| noise-equalized Kelley score | common error variance | 0.9 | −0.5 | 24 | 0.014 (0.010) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | 24 | 0.009 (0.005) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | 24 | 0.010 (0.007) |
| noise-equalized Kelley score | common error variance | 0.8 | −0.5 | 24 | 0.003 (0.006) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | 24 | 0.001 (0.008) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | 24 | 0.001 (0.008) |
| noise-equalized Kelley score | common error variance | 0.7 | −0.5 | 24 | -0.002 (0.003) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | 24 | -0.001 (0.007) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | 24 | -0.001 (0.006) |
| noise-equalized Kelley score | common error variance | 0.6 | −0.5 | 12 | -0.003 (0.006) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | 12 | 0.007 (0.014) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | 12 | 0.005 (0.010) |
| noise-equalized Kelley score | equal reliability | 0.9 | −0.5 | 24 | 0.007 (0.012) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | 24 | 0.015 (0.019) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | 24 | 0.015 (0.016) |
| noise-equalized Kelley score | equal reliability | 0.8 | −0.5 | 24 | -0.007 (0.008) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | 24 | -0.011 (0.011) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | 24 | -0.010 (0.010) |
| noise-equalized Kelley score | equal reliability | 0.7 | −0.5 | 24 | -0.009 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | 24 | 0.030 (0.017) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | 24 | 0.018 (0.011) |

## δ₁ > 0, constant-d model

| method | error structure | ρ | a | conditions | d_err |
| --- | --- | --- | --- | --- | --- |
| true X (benchmark) | — | 1.0 | −0.5 | 36 | -1.122 (0.026) |
| true X (benchmark) | — | 1.0 | 0.0 | 36 | -1.122 (0.026) |
| true X (benchmark) | — | 1.0 | 0.5 | 36 | -1.122 (0.026) |
| observed W | common error variance | 0.9 | −0.5 | 108 | -1.135 (0.010) |
| observed W | common error variance | 0.9 | 0.0 | 108 | -1.059 (0.010) |
| observed W | common error variance | 0.9 | 0.5 | 108 | -1.079 (0.010) |
| observed W | common error variance | 0.8 | −0.5 | 108 | -1.133 (0.010) |
| observed W | common error variance | 0.8 | 0.0 | 108 | -0.983 (0.010) |
| observed W | common error variance | 0.8 | 0.5 | 108 | -1.023 (0.010) |
| observed W | common error variance | 0.7 | −0.5 | 108 | -1.112 (0.021) |
| observed W | common error variance | 0.7 | 0.0 | 108 | -0.884 (0.021) |
| observed W | common error variance | 0.7 | 0.5 | 108 | -0.945 (0.021) |
| observed W | common error variance | 0.6 | −0.5 | 108 | -1.096 (0.015) |
| observed W | common error variance | 0.6 | 0.0 | 108 | -0.790 (0.015) |
| observed W | common error variance | 0.6 | 0.5 | 108 | -0.871 (0.015) |
| observed W | equal reliability | 0.9 | −0.5 | 108 | -1.075 (0.023) |
| observed W | equal reliability | 0.9 | 0.0 | 108 | -1.001 (0.024) |
| observed W | equal reliability | 0.9 | 0.5 | 108 | -1.021 (0.024) |
| observed W | equal reliability | 0.8 | −0.5 | 108 | -1.039 (0.031) |
| observed W | equal reliability | 0.8 | 0.0 | 108 | -0.885 (0.032) |
| observed W | equal reliability | 0.8 | 0.5 | 108 | -0.926 (0.032) |
| observed W | equal reliability | 0.7 | −0.5 | 108 | -1.017 (0.017) |
| observed W | equal reliability | 0.7 | 0.0 | 108 | -0.782 (0.016) |
| observed W | equal reliability | 0.7 | 0.5 | 108 | -0.845 (0.016) |
| observed W | equal reliability | 0.6 | −0.5 | 108 | -0.946 (0.014) |
| observed W | equal reliability | 0.6 | 0.0 | 108 | -0.643 (0.019) |
| observed W | equal reliability | 0.6 | 0.5 | 108 | -0.724 (0.017) |
| Kelley score | common error variance | 0.9 | −0.5 | 36 | -0.995 (0.022) |
| Kelley score | common error variance | 0.9 | 0.0 | 36 | -0.996 (0.024) |
| Kelley score | common error variance | 0.9 | 0.5 | 36 | -0.996 (0.023) |
| Kelley score | common error variance | 0.8 | −0.5 | 36 | -0.907 (0.019) |
| Kelley score | common error variance | 0.8 | 0.0 | 36 | -0.912 (0.016) |
| Kelley score | common error variance | 0.8 | 0.5 | 36 | -0.911 (0.017) |
| Kelley score | common error variance | 0.7 | −0.5 | 36 | -0.849 (0.009) |
| Kelley score | common error variance | 0.7 | 0.0 | 36 | -0.852 (0.010) |
| Kelley score | common error variance | 0.7 | 0.5 | 36 | -0.852 (0.010) |
| Kelley score | common error variance | 0.6 | −0.5 | 36 | -0.778 (0.006) |
| Kelley score | common error variance | 0.6 | 0.0 | 36 | -0.777 (0.007) |
| Kelley score | common error variance | 0.6 | 0.5 | 36 | -0.777 (0.007) |
| Kelley score | equal reliability | 0.9 | −0.5 | 36 | -1.069 (0.012) |
| Kelley score | equal reliability | 0.9 | 0.0 | 36 | -1.068 (0.011) |
| Kelley score | equal reliability | 0.9 | 0.5 | 36 | -1.069 (0.012) |
| Kelley score | equal reliability | 0.8 | −0.5 | 36 | -1.010 (0.008) |
| Kelley score | equal reliability | 0.8 | 0.0 | 36 | -1.011 (0.008) |
| Kelley score | equal reliability | 0.8 | 0.5 | 36 | -1.011 (0.008) |
| Kelley score | equal reliability | 0.7 | −0.5 | 36 | -0.916 (0.009) |
| Kelley score | equal reliability | 0.7 | 0.0 | 36 | -0.918 (0.013) |
| Kelley score | equal reliability | 0.7 | 0.5 | 36 | -0.917 (0.011) |
| Kelley score | equal reliability | 0.6 | −0.5 | 36 | -0.836 (0.011) |
| Kelley score | equal reliability | 0.6 | 0.0 | 36 | -0.841 (0.014) |
| Kelley score | equal reliability | 0.6 | 0.5 | 36 | -0.840 (0.013) |
| noise-equalized Kelley score | common error variance | 0.9 | −0.5 | 24 | -0.835 (0.009) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | 24 | -0.831 (0.007) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | 24 | -0.832 (0.006) |
| noise-equalized Kelley score | common error variance | 0.8 | −0.5 | 24 | -0.711 (0.008) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | 24 | -0.713 (0.009) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | 24 | -0.712 (0.009) |
| noise-equalized Kelley score | common error variance | 0.7 | −0.5 | 24 | -0.625 (0.004) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | 24 | -0.623 (0.006) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | 24 | -0.624 (0.005) |
| noise-equalized Kelley score | common error variance | 0.6 | −0.5 | 12 | -1.125 (0.006) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | 12 | -1.122 (0.008) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | 12 | -1.122 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.9 | −0.5 | 24 | -0.878 (0.048) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | 24 | -0.882 (0.049) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | 24 | -0.881 (0.049) |
| noise-equalized Kelley score | equal reliability | 0.8 | −0.5 | 24 | -0.653 (0.008) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | 24 | -0.651 (0.009) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | 24 | -0.651 (0.009) |
| noise-equalized Kelley score | equal reliability | 0.7 | −0.5 | 24 | -0.500 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | 24 | -0.493 (0.008) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | 24 | -0.495 (0.006) |

