# T14. Sensitivity to misjudged reliability (δ₁ = 0)

The Kelley score uses λ_g computed from the reliability the analyst assumes; the noise-equalized Kelley score also computes its added noise from it. The data keep the true ρ. Assumed reliability: the lower or upper bound of the 90% Feldt interval for coefficient alpha with 10 items and 100 persons, or the true ρ (known). C2 location g₂ = 0 (at C1) and 1 (at T); with ρ known the C2 location does not matter (g₂ = any). Value (MCSE); a cell is a mean over conditions (B, σ² in T, C1 : T size), its MCSE a jackknife over the 500 replications. bias_vs_known: paired difference from the same condition with ρ known, over the conditions that also have noise equalization at the true ρ (paired). SE ratios and coverage with three model SEs: with the C1-reuse term (cov); plus the group-mean term (corr); plus the group-mean term scaled by the squared score slope of the d model (slope). Conditions where noise equalization is impossible at the assumed ρ, or adds no noise, are left out.

Assumed reliability (90% Feldt bounds, p = 10, N = 100):

| rho | lower | upper |
| --- | --- | --- |
| 0.900 | 0.874 | 0.923 |
| 0.800 | 0.747 | 0.846 |
| 0.700 | 0.621 | 0.769 |
| 0.600 | 0.495 | 0.692 |

## constant d model: bias and RMSE

| method | err | ρ | a | assumed | g₂ | conditions | paired | bias | bias_vs_known | rmse |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | lower | 0 | 12 | 12 | 0.010 (0.001) | 0.012 (0.000) | 0.030 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | lower | 1 | 12 | 12 | 0.012 (0.001) | 0.014 (0.000) | 0.031 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | known | any | 12 | 12 | -0.002 (0.001) | 0.000 (0.000) | 0.026 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | upper | 0 | 12 | 12 | -0.011 (0.001) | -0.009 (0.000) | 0.028 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | upper | 1 | 12 | 12 | -0.013 (0.001) | -0.011 (0.000) | 0.029 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | lower | 0 | 12 | 12 | -0.025 (0.002) | -0.030 (0.001) | 0.062 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | lower | 1 | 12 | 12 | -0.025 (0.002) | -0.030 (0.001) | 0.062 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | known | any | 12 | 12 | 0.005 (0.002) | 0.000 (0.000) | 0.054 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | upper | 0 | 12 | 12 | 0.029 (0.002) | 0.024 (0.000) | 0.060 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | upper | 1 | 12 | 12 | 0.029 (0.002) | 0.024 (0.000) | 0.060 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | lower | 0 | 12 | 12 | -0.021 (0.002) | -0.025 (0.000) | 0.050 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | lower | 1 | 12 | 12 | -0.016 (0.002) | -0.020 (0.000) | 0.047 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | known | any | 12 | 12 | 0.004 (0.002) | 0.000 (0.000) | 0.041 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | upper | 0 | 12 | 12 | 0.024 (0.001) | 0.020 (0.000) | 0.048 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | upper | 1 | 12 | 12 | 0.020 (0.001) | 0.016 (0.000) | 0.045 (0.001) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | lower | 0 | 12 | 12 | 0.021 (0.002) | 0.023 (0.001) | 0.056 (0.001) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | lower | 1 | 12 | 12 | 0.026 (0.002) | 0.028 (0.001) | 0.059 (0.001) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | known | any | 12 | 12 | -0.003 (0.001) | 0.000 (0.000) | 0.042 (0.001) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | upper | 0 | 12 | 12 | -0.023 (0.001) | -0.020 (0.000) | 0.046 (0.001) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | upper | 1 | 12 | 12 | -0.026 (0.001) | -0.024 (0.000) | 0.048 (0.001) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | lower | 0 | 12 | 12 | -0.059 (0.004) | -0.065 (0.001) | 0.127 (0.003) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | lower | 1 | 12 | 12 | -0.059 (0.004) | -0.065 (0.001) | 0.127 (0.003) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | known | any | 12 | 12 | 0.006 (0.003) | 0.000 (0.000) | 0.087 (0.002) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | upper | 0 | 12 | 12 | 0.059 (0.003) | 0.052 (0.001) | 0.099 (0.002) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | upper | 1 | 12 | 12 | 0.059 (0.003) | 0.052 (0.001) | 0.099 (0.002) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | lower | 0 | 12 | 12 | -0.053 (0.003) | -0.058 (0.001) | 0.103 (0.002) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | lower | 1 | 12 | 12 | -0.041 (0.003) | -0.046 (0.001) | 0.094 (0.002) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | known | any | 12 | 12 | 0.005 (0.002) | 0.000 (0.000) | 0.065 (0.001) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | upper | 0 | 12 | 12 | 0.048 (0.002) | 0.044 (0.001) | 0.079 (0.002) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | upper | 1 | 12 | 12 | 0.040 (0.002) | 0.036 (0.001) | 0.073 (0.002) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | lower | 0 | 6 | 6 | 0.023 (0.002) | 0.026 (0.001) | 0.065 (0.001) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | lower | 1 | 6 | 6 | 0.040 (0.002) | 0.043 (0.001) | 0.076 (0.001) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | known | any | 12 | 12 | -0.007 (0.003) | 0.000 (0.000) | 0.076 (0.002) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | upper | 0 | 12 | 12 | -0.038 (0.002) | -0.031 (0.001) | 0.067 (0.001) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | upper | 1 | 12 | 12 | -0.043 (0.002) | -0.036 (0.001) | 0.070 (0.001) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | lower | 0 | 6 | 6 | -0.089 (0.004) | -0.098 (0.002) | 0.137 (0.003) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | lower | 1 | 6 | 6 | -0.089 (0.004) | -0.098 (0.002) | 0.137 (0.003) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | known | any | 12 | 12 | 0.011 (0.006) | 0.000 (0.000) | 0.162 (0.004) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | upper | 0 | 12 | 12 | 0.094 (0.004) | 0.083 (0.003) | 0.145 (0.003) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | upper | 1 | 12 | 12 | 0.094 (0.004) | 0.083 (0.003) | 0.145 (0.003) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | lower | 0 | 6 | 6 | -0.105 (0.003) | -0.114 (0.001) | 0.135 (0.003) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | lower | 1 | 6 | 6 | -0.069 (0.003) | -0.077 (0.001) | 0.105 (0.003) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | known | any | 12 | 12 | 0.005 (0.004) | 0.000 (0.000) | 0.117 (0.003) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | upper | 0 | 12 | 12 | 0.075 (0.003) | 0.071 (0.002) | 0.113 (0.002) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | upper | 1 | 12 | 12 | 0.063 (0.003) | 0.059 (0.002) | 0.104 (0.002) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | lower | 0 | 6 | 6 | 0.026 (0.003) | 0.030 (0.002) | 0.101 (0.002) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | lower | 1 | 6 | 6 | 0.045 (0.003) | 0.049 (0.002) | 0.111 (0.002) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | known | any | 6 | 6 | -0.004 (0.002) | 0.000 (0.000) | 0.067 (0.001) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | upper | 0 | 12 | 6 | -0.058 (0.003) | -0.031 (0.001) | 0.106 (0.002) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | upper | 1 | 12 | 6 | -0.066 (0.003) | -0.046 (0.001) | 0.111 (0.002) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | lower | 0 | 6 | 6 | -0.081 (0.005) | -0.090 (0.003) | 0.177 (0.004) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | lower | 1 | 6 | 6 | -0.081 (0.005) | -0.090 (0.003) | 0.177 (0.004) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | known | any | 6 | 6 | 0.009 (0.004) | 0.000 (0.000) | 0.114 (0.003) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | upper | 0 | 12 | 6 | 0.135 (0.006) | 0.117 (0.002) | 0.228 (0.005) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | upper | 1 | 12 | 6 | 0.135 (0.006) | 0.117 (0.002) | 0.228 (0.005) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | lower | 0 | 6 | 6 | -0.086 (0.004) | -0.094 (0.002) | 0.141 (0.004) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | lower | 1 | 6 | 6 | -0.050 (0.004) | -0.059 (0.002) | 0.116 (0.004) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | known | any | 6 | 6 | 0.008 (0.004) | 0.000 (0.000) | 0.086 (0.002) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | upper | 0 | 12 | 6 | 0.102 (0.004) | 0.127 (0.001) | 0.171 (0.003) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | upper | 1 | 12 | 6 | 0.086 (0.004) | 0.096 (0.001) | 0.159 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | lower | 0 | 12 | 12 | 0.009 (0.001) | 0.011 (0.000) | 0.041 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | lower | 1 | 12 | 12 | 0.011 (0.001) | 0.013 (0.000) | 0.042 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | known | any | 12 | 12 | -0.002 (0.001) | 0.000 (0.000) | 0.036 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | upper | 0 | 12 | 12 | -0.011 (0.001) | -0.009 (0.000) | 0.036 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | upper | 1 | 12 | 12 | -0.013 (0.001) | -0.011 (0.000) | 0.036 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | lower | 0 | 12 | 12 | -0.020 (0.002) | -0.025 (0.001) | 0.080 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | lower | 1 | 12 | 12 | -0.020 (0.002) | -0.025 (0.001) | 0.080 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | known | any | 12 | 12 | 0.005 (0.002) | 0.000 (0.000) | 0.069 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | upper | 0 | 12 | 12 | 0.028 (0.002) | 0.022 (0.001) | 0.071 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | upper | 1 | 12 | 12 | 0.028 (0.002) | 0.022 (0.001) | 0.071 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | lower | 0 | 12 | 12 | -0.013 (0.002) | -0.018 (0.000) | 0.061 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | lower | 1 | 12 | 12 | -0.009 (0.002) | -0.014 (0.000) | 0.060 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | known | any | 12 | 12 | 0.005 (0.002) | 0.000 (0.000) | 0.053 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | upper | 0 | 12 | 12 | 0.021 (0.002) | 0.017 (0.000) | 0.055 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | upper | 1 | 12 | 12 | 0.018 (0.002) | 0.013 (0.000) | 0.054 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | lower | 0 | 12 | 12 | 0.018 (0.002) | 0.022 (0.001) | 0.083 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | lower | 1 | 12 | 12 | 0.020 (0.002) | 0.025 (0.001) | 0.084 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | known | any | 12 | 12 | -0.004 (0.002) | 0.000 (0.000) | 0.061 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | upper | 0 | 12 | 12 | -0.025 (0.001) | -0.021 (0.001) | 0.058 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | upper | 1 | 12 | 12 | -0.028 (0.001) | -0.024 (0.001) | 0.059 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | lower | 0 | 12 | 12 | -0.035 (0.005) | -0.043 (0.002) | 0.160 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | lower | 1 | 12 | 12 | -0.035 (0.005) | -0.043 (0.002) | 0.160 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | known | any | 12 | 12 | 0.008 (0.004) | 0.000 (0.000) | 0.116 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | upper | 0 | 12 | 12 | 0.053 (0.003) | 0.045 (0.001) | 0.112 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | upper | 1 | 12 | 12 | 0.053 (0.003) | 0.045 (0.001) | 0.112 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | lower | 0 | 12 | 12 | -0.020 (0.003) | -0.025 (0.001) | 0.111 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | lower | 1 | 12 | 12 | -0.015 (0.003) | -0.020 (0.001) | 0.109 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | known | any | 12 | 12 | 0.005 (0.003) | 0.000 (0.000) | 0.085 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | upper | 0 | 12 | 12 | 0.036 (0.002) | 0.031 (0.001) | 0.081 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | upper | 1 | 12 | 12 | 0.030 (0.002) | 0.025 (0.001) | 0.079 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.7 | -0.5 | known | any | 12 | 12 | -0.009 (0.003) | 0.000 (0.000) | 0.123 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.7 | -0.5 | upper | 0 | 12 | 12 | -0.037 (0.002) | -0.029 (0.002) | 0.085 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.7 | -0.5 | upper | 1 | 12 | 12 | -0.041 (0.002) | -0.032 (0.002) | 0.086 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | known | any | 12 | 12 | 0.015 (0.007) | 0.000 (0.000) | 0.229 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | upper | 0 | 12 | 12 | 0.071 (0.004) | 0.057 (0.004) | 0.158 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | upper | 1 | 12 | 12 | 0.071 (0.004) | 0.057 (0.004) | 0.158 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | known | any | 12 | 12 | 0.006 (0.005) | 0.000 (0.000) | 0.149 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | upper | 0 | 12 | 12 | 0.042 (0.003) | 0.036 (0.002) | 0.108 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | upper | 1 | 12 | 12 | 0.035 (0.003) | 0.029 (0.002) | 0.106 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.6 | -0.5 | upper | 0 | 12 | 0 | -0.054 (0.004) |  | 0.154 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.6 | -0.5 | upper | 1 | 12 | 0 | -0.056 (0.004) |  | 0.154 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.6 | 0.0 | upper | 0 | 12 | 0 | 0.087 (0.007) |  | 0.272 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.6 | 0.0 | upper | 1 | 12 | 0 | 0.087 (0.007) |  | 0.272 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.6 | 0.5 | upper | 0 | 12 | 0 | 0.035 (0.005) |  | 0.167 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.6 | 0.5 | upper | 1 | 12 | 0 | 0.031 (0.005) |  | 0.169 (0.003) |
| Kelley score | common error variance | 0.9 | -0.5 | lower | 0 | 18 | 18 | 0.010 (0.001) | 0.011 (0.000) | 0.028 (0.001) |
| Kelley score | common error variance | 0.9 | -0.5 | lower | 1 | 18 | 18 | 0.012 (0.001) | 0.013 (0.000) | 0.029 (0.001) |
| Kelley score | common error variance | 0.9 | -0.5 | known | any | 18 | 18 | -0.002 (0.001) | 0.000 (0.000) | 0.026 (0.001) |
| Kelley score | common error variance | 0.9 | -0.5 | upper | 0 | 18 | 18 | -0.012 (0.001) | -0.010 (0.000) | 0.028 (0.001) |
| Kelley score | common error variance | 0.9 | -0.5 | upper | 1 | 18 | 18 | -0.013 (0.001) | -0.011 (0.000) | 0.029 (0.001) |
| Kelley score | common error variance | 0.9 | 0.0 | lower | 0 | 18 | 18 | -0.026 (0.002) | -0.030 (0.000) | 0.059 (0.001) |
| Kelley score | common error variance | 0.9 | 0.0 | lower | 1 | 18 | 18 | -0.026 (0.002) | -0.030 (0.000) | 0.059 (0.001) |
| Kelley score | common error variance | 0.9 | 0.0 | known | any | 18 | 18 | 0.004 (0.002) | 0.000 (0.000) | 0.052 (0.001) |
| Kelley score | common error variance | 0.9 | 0.0 | upper | 0 | 18 | 18 | 0.028 (0.002) | 0.025 (0.000) | 0.058 (0.001) |
| Kelley score | common error variance | 0.9 | 0.0 | upper | 1 | 18 | 18 | 0.028 (0.002) | 0.025 (0.000) | 0.058 (0.001) |
| Kelley score | common error variance | 0.9 | 0.5 | lower | 0 | 18 | 18 | -0.022 (0.002) | -0.025 (0.000) | 0.048 (0.001) |
| Kelley score | common error variance | 0.9 | 0.5 | lower | 1 | 18 | 18 | -0.018 (0.002) | -0.020 (0.000) | 0.045 (0.001) |
| Kelley score | common error variance | 0.9 | 0.5 | known | any | 18 | 18 | 0.003 (0.002) | 0.000 (0.000) | 0.040 (0.001) |
| Kelley score | common error variance | 0.9 | 0.5 | upper | 0 | 18 | 18 | 0.022 (0.001) | 0.020 (0.000) | 0.047 (0.001) |
| Kelley score | common error variance | 0.9 | 0.5 | upper | 1 | 18 | 18 | 0.019 (0.001) | 0.016 (0.000) | 0.045 (0.001) |
| Kelley score | common error variance | 0.8 | -0.5 | lower | 0 | 18 | 18 | 0.022 (0.001) | 0.026 (0.000) | 0.046 (0.001) |
| Kelley score | common error variance | 0.8 | -0.5 | lower | 1 | 18 | 18 | 0.027 (0.001) | 0.031 (0.000) | 0.050 (0.001) |
| Kelley score | common error variance | 0.8 | -0.5 | known | any | 18 | 18 | -0.004 (0.001) | 0.000 (0.000) | 0.038 (0.001) |
| Kelley score | common error variance | 0.8 | -0.5 | upper | 0 | 18 | 18 | -0.025 (0.001) | -0.021 (0.000) | 0.045 (0.001) |
| Kelley score | common error variance | 0.8 | -0.5 | upper | 1 | 18 | 18 | -0.028 (0.001) | -0.025 (0.000) | 0.047 (0.001) |
| Kelley score | common error variance | 0.8 | 0.0 | lower | 0 | 18 | 18 | -0.066 (0.003) | -0.070 (0.001) | 0.107 (0.002) |
| Kelley score | common error variance | 0.8 | 0.0 | lower | 1 | 18 | 18 | -0.066 (0.003) | -0.070 (0.001) | 0.107 (0.002) |
| Kelley score | common error variance | 0.8 | 0.0 | known | any | 18 | 18 | 0.004 (0.003) | 0.000 (0.000) | 0.076 (0.002) |
| Kelley score | common error variance | 0.8 | 0.0 | upper | 0 | 18 | 18 | 0.058 (0.003) | 0.054 (0.001) | 0.094 (0.002) |
| Kelley score | common error variance | 0.8 | 0.0 | upper | 1 | 18 | 18 | 0.058 (0.003) | 0.054 (0.001) | 0.094 (0.002) |
| Kelley score | common error variance | 0.8 | 0.5 | lower | 0 | 18 | 18 | -0.061 (0.002) | -0.061 (0.001) | 0.090 (0.002) |
| Kelley score | common error variance | 0.8 | 0.5 | lower | 1 | 18 | 18 | -0.049 (0.002) | -0.048 (0.000) | 0.080 (0.002) |
| Kelley score | common error variance | 0.8 | 0.5 | known | any | 18 | 18 | -0.000 (0.002) | 0.000 (0.000) | 0.060 (0.001) |
| Kelley score | common error variance | 0.8 | 0.5 | upper | 0 | 18 | 18 | 0.044 (0.002) | 0.044 (0.000) | 0.075 (0.002) |
| Kelley score | common error variance | 0.8 | 0.5 | upper | 1 | 18 | 18 | 0.036 (0.002) | 0.036 (0.000) | 0.069 (0.002) |
| Kelley score | common error variance | 0.7 | -0.5 | lower | 0 | 18 | 18 | 0.040 (0.002) | 0.047 (0.000) | 0.068 (0.001) |
| Kelley score | common error variance | 0.7 | -0.5 | lower | 1 | 18 | 18 | 0.051 (0.002) | 0.058 (0.001) | 0.077 (0.001) |
| Kelley score | common error variance | 0.7 | -0.5 | known | any | 18 | 18 | -0.007 (0.002) | 0.000 (0.000) | 0.050 (0.001) |
| Kelley score | common error variance | 0.7 | -0.5 | upper | 0 | 18 | 18 | -0.042 (0.002) | -0.034 (0.000) | 0.064 (0.001) |
| Kelley score | common error variance | 0.7 | -0.5 | upper | 1 | 18 | 18 | -0.047 (0.002) | -0.040 (0.000) | 0.068 (0.001) |
| Kelley score | common error variance | 0.7 | 0.0 | lower | 0 | 18 | 18 | -0.123 (0.004) | -0.128 (0.001) | 0.169 (0.004) |
| Kelley score | common error variance | 0.7 | 0.0 | lower | 1 | 18 | 18 | -0.123 (0.004) | -0.128 (0.001) | 0.169 (0.004) |
| Kelley score | common error variance | 0.7 | 0.0 | known | any | 18 | 18 | 0.005 (0.004) | 0.000 (0.000) | 0.099 (0.002) |
| Kelley score | common error variance | 0.7 | 0.0 | upper | 0 | 18 | 18 | 0.094 (0.003) | 0.089 (0.001) | 0.134 (0.003) |
| Kelley score | common error variance | 0.7 | 0.0 | upper | 1 | 18 | 18 | 0.094 (0.003) | 0.089 (0.001) | 0.134 (0.003) |
| Kelley score | common error variance | 0.7 | 0.5 | lower | 0 | 18 | 18 | -0.116 (0.003) | -0.113 (0.001) | 0.150 (0.003) |
| Kelley score | common error variance | 0.7 | 0.5 | lower | 1 | 18 | 18 | -0.091 (0.003) | -0.088 (0.001) | 0.127 (0.003) |
| Kelley score | common error variance | 0.7 | 0.5 | known | any | 18 | 18 | -0.004 (0.003) | 0.000 (0.000) | 0.078 (0.002) |
| Kelley score | common error variance | 0.7 | 0.5 | upper | 0 | 18 | 18 | 0.069 (0.003) | 0.073 (0.001) | 0.104 (0.002) |
| Kelley score | common error variance | 0.7 | 0.5 | upper | 1 | 18 | 18 | 0.057 (0.003) | 0.061 (0.001) | 0.095 (0.002) |
| Kelley score | common error variance | 0.6 | -0.5 | lower | 0 | 18 | 18 | 0.067 (0.002) | 0.076 (0.001) | 0.099 (0.002) |
| Kelley score | common error variance | 0.6 | -0.5 | lower | 1 | 18 | 18 | 0.089 (0.003) | 0.098 (0.001) | 0.119 (0.002) |
| Kelley score | common error variance | 0.6 | -0.5 | known | any | 18 | 18 | -0.010 (0.002) | 0.000 (0.000) | 0.063 (0.001) |
| Kelley score | common error variance | 0.6 | -0.5 | upper | 0 | 18 | 18 | -0.062 (0.002) | -0.052 (0.001) | 0.086 (0.002) |
| Kelley score | common error variance | 0.6 | -0.5 | upper | 1 | 18 | 18 | -0.070 (0.002) | -0.061 (0.001) | 0.092 (0.002) |
| Kelley score | common error variance | 0.6 | 0.0 | lower | 0 | 18 | 18 | -0.207 (0.006) | -0.211 (0.002) | 0.260 (0.005) |
| Kelley score | common error variance | 0.6 | 0.0 | lower | 1 | 18 | 18 | -0.207 (0.006) | -0.211 (0.002) | 0.260 (0.005) |
| Kelley score | common error variance | 0.6 | 0.0 | known | any | 18 | 18 | 0.005 (0.005) | 0.000 (0.000) | 0.123 (0.003) |
| Kelley score | common error variance | 0.6 | 0.0 | upper | 0 | 18 | 18 | 0.137 (0.004) | 0.132 (0.001) | 0.178 (0.003) |
| Kelley score | common error variance | 0.6 | 0.0 | upper | 1 | 18 | 18 | 0.137 (0.004) | 0.132 (0.001) | 0.178 (0.003) |
| Kelley score | common error variance | 0.6 | 0.5 | lower | 0 | 18 | 18 | -0.200 (0.005) | -0.192 (0.002) | 0.239 (0.005) |
| Kelley score | common error variance | 0.6 | 0.5 | lower | 1 | 18 | 18 | -0.152 (0.005) | -0.145 (0.002) | 0.194 (0.005) |
| Kelley score | common error variance | 0.6 | 0.5 | known | any | 18 | 18 | -0.008 (0.004) | 0.000 (0.000) | 0.097 (0.002) |
| Kelley score | common error variance | 0.6 | 0.5 | upper | 0 | 18 | 18 | 0.099 (0.003) | 0.107 (0.001) | 0.136 (0.002) |
| Kelley score | common error variance | 0.6 | 0.5 | upper | 1 | 18 | 18 | 0.082 (0.003) | 0.090 (0.001) | 0.123 (0.002) |
| Kelley score | equal reliability | 0.9 | -0.5 | lower | 0 | 18 | 18 | 0.012 (0.001) | 0.013 (0.000) | 0.030 (0.001) |
| Kelley score | equal reliability | 0.9 | -0.5 | lower | 1 | 18 | 18 | 0.014 (0.001) | 0.015 (0.000) | 0.031 (0.001) |
| Kelley score | equal reliability | 0.9 | -0.5 | known | any | 18 | 18 | -0.001 (0.001) | 0.000 (0.000) | 0.027 (0.000) |
| Kelley score | equal reliability | 0.9 | -0.5 | upper | 0 | 18 | 18 | -0.012 (0.001) | -0.011 (0.000) | 0.030 (0.001) |
| Kelley score | equal reliability | 0.9 | -0.5 | upper | 1 | 18 | 18 | -0.013 (0.001) | -0.012 (0.000) | 0.030 (0.001) |
| Kelley score | equal reliability | 0.9 | 0.0 | lower | 0 | 18 | 18 | -0.026 (0.002) | -0.030 (0.000) | 0.060 (0.001) |
| Kelley score | equal reliability | 0.9 | 0.0 | lower | 1 | 18 | 18 | -0.026 (0.002) | -0.030 (0.000) | 0.060 (0.001) |
| Kelley score | equal reliability | 0.9 | 0.0 | known | any | 18 | 18 | 0.004 (0.002) | 0.000 (0.000) | 0.052 (0.001) |
| Kelley score | equal reliability | 0.9 | 0.0 | upper | 0 | 18 | 18 | 0.029 (0.002) | 0.025 (0.000) | 0.059 (0.001) |
| Kelley score | equal reliability | 0.9 | 0.0 | upper | 1 | 18 | 18 | 0.029 (0.002) | 0.025 (0.000) | 0.059 (0.001) |
| Kelley score | equal reliability | 0.9 | 0.5 | lower | 0 | 18 | 18 | -0.019 (0.002) | -0.023 (0.000) | 0.050 (0.001) |
| Kelley score | equal reliability | 0.9 | 0.5 | lower | 1 | 18 | 18 | -0.014 (0.002) | -0.019 (0.000) | 0.049 (0.001) |
| Kelley score | equal reliability | 0.9 | 0.5 | known | any | 18 | 18 | 0.005 (0.002) | 0.000 (0.000) | 0.045 (0.001) |
| Kelley score | equal reliability | 0.9 | 0.5 | upper | 0 | 18 | 18 | 0.024 (0.002) | 0.019 (0.000) | 0.049 (0.001) |
| Kelley score | equal reliability | 0.9 | 0.5 | upper | 1 | 18 | 18 | 0.020 (0.002) | 0.015 (0.000) | 0.047 (0.001) |
| Kelley score | equal reliability | 0.8 | -0.5 | lower | 0 | 18 | 18 | 0.028 (0.001) | 0.029 (0.000) | 0.051 (0.001) |
| Kelley score | equal reliability | 0.8 | -0.5 | lower | 1 | 18 | 18 | 0.034 (0.001) | 0.035 (0.000) | 0.055 (0.001) |
| Kelley score | equal reliability | 0.8 | -0.5 | known | any | 18 | 18 | -0.001 (0.001) | 0.000 (0.000) | 0.042 (0.001) |
| Kelley score | equal reliability | 0.8 | -0.5 | upper | 0 | 18 | 18 | -0.024 (0.001) | -0.023 (0.000) | 0.048 (0.001) |
| Kelley score | equal reliability | 0.8 | -0.5 | upper | 1 | 18 | 18 | -0.028 (0.001) | -0.027 (0.000) | 0.050 (0.001) |
| Kelley score | equal reliability | 0.8 | 0.0 | lower | 0 | 18 | 18 | -0.067 (0.003) | -0.071 (0.001) | 0.106 (0.002) |
| Kelley score | equal reliability | 0.8 | 0.0 | lower | 1 | 18 | 18 | -0.067 (0.003) | -0.071 (0.001) | 0.106 (0.002) |
| Kelley score | equal reliability | 0.8 | 0.0 | known | any | 18 | 18 | 0.004 (0.003) | 0.000 (0.000) | 0.077 (0.002) |
| Kelley score | equal reliability | 0.8 | 0.0 | upper | 0 | 18 | 18 | 0.058 (0.003) | 0.054 (0.001) | 0.095 (0.002) |
| Kelley score | equal reliability | 0.8 | 0.0 | upper | 1 | 18 | 18 | 0.058 (0.003) | 0.054 (0.001) | 0.095 (0.002) |
| Kelley score | equal reliability | 0.8 | 0.5 | lower | 0 | 18 | 18 | -0.050 (0.003) | -0.055 (0.001) | 0.089 (0.002) |
| Kelley score | equal reliability | 0.8 | 0.5 | lower | 1 | 18 | 18 | -0.038 (0.002) | -0.043 (0.000) | 0.083 (0.002) |
| Kelley score | equal reliability | 0.8 | 0.5 | known | any | 18 | 18 | 0.005 (0.002) | 0.000 (0.000) | 0.068 (0.001) |
| Kelley score | equal reliability | 0.8 | 0.5 | upper | 0 | 18 | 18 | 0.046 (0.002) | 0.041 (0.000) | 0.078 (0.002) |
| Kelley score | equal reliability | 0.8 | 0.5 | upper | 1 | 18 | 18 | 0.038 (0.002) | 0.033 (0.000) | 0.074 (0.002) |
| Kelley score | equal reliability | 0.7 | -0.5 | lower | 0 | 18 | 18 | 0.050 (0.002) | 0.051 (0.000) | 0.076 (0.001) |
| Kelley score | equal reliability | 0.7 | -0.5 | lower | 1 | 18 | 18 | 0.061 (0.002) | 0.062 (0.001) | 0.085 (0.001) |
| Kelley score | equal reliability | 0.7 | -0.5 | known | any | 18 | 18 | -0.001 (0.002) | 0.000 (0.000) | 0.056 (0.001) |
| Kelley score | equal reliability | 0.7 | -0.5 | upper | 0 | 18 | 18 | -0.040 (0.002) | -0.039 (0.000) | 0.068 (0.001) |
| Kelley score | equal reliability | 0.7 | -0.5 | upper | 1 | 18 | 18 | -0.046 (0.002) | -0.044 (0.000) | 0.071 (0.001) |
| Kelley score | equal reliability | 0.7 | 0.0 | lower | 0 | 18 | 18 | -0.122 (0.004) | -0.126 (0.001) | 0.167 (0.004) |
| Kelley score | equal reliability | 0.7 | 0.0 | lower | 1 | 18 | 18 | -0.122 (0.004) | -0.126 (0.001) | 0.167 (0.004) |
| Kelley score | equal reliability | 0.7 | 0.0 | known | any | 18 | 18 | 0.005 (0.004) | 0.000 (0.000) | 0.099 (0.002) |
| Kelley score | equal reliability | 0.7 | 0.0 | upper | 0 | 18 | 18 | 0.094 (0.003) | 0.089 (0.001) | 0.134 (0.003) |
| Kelley score | equal reliability | 0.7 | 0.0 | upper | 1 | 18 | 18 | 0.094 (0.003) | 0.089 (0.001) | 0.134 (0.003) |
| Kelley score | equal reliability | 0.7 | 0.5 | lower | 0 | 18 | 18 | -0.095 (0.004) | -0.101 (0.001) | 0.139 (0.003) |
| Kelley score | equal reliability | 0.7 | 0.5 | lower | 1 | 18 | 18 | -0.072 (0.003) | -0.078 (0.001) | 0.124 (0.003) |
| Kelley score | equal reliability | 0.7 | 0.5 | known | any | 18 | 18 | 0.005 (0.003) | 0.000 (0.000) | 0.090 (0.002) |
| Kelley score | equal reliability | 0.7 | 0.5 | upper | 0 | 18 | 18 | 0.072 (0.003) | 0.066 (0.001) | 0.108 (0.002) |
| Kelley score | equal reliability | 0.7 | 0.5 | upper | 1 | 18 | 18 | 0.060 (0.003) | 0.055 (0.001) | 0.100 (0.002) |
| Kelley score | equal reliability | 0.6 | -0.5 | lower | 0 | 18 | 18 | 0.082 (0.002) | 0.084 (0.001) | 0.111 (0.002) |
| Kelley score | equal reliability | 0.6 | -0.5 | lower | 1 | 18 | 18 | 0.103 (0.003) | 0.105 (0.001) | 0.131 (0.002) |
| Kelley score | equal reliability | 0.6 | -0.5 | known | any | 18 | 18 | -0.001 (0.002) | 0.000 (0.000) | 0.070 (0.001) |
| Kelley score | equal reliability | 0.6 | -0.5 | upper | 0 | 18 | 18 | -0.059 (0.002) | -0.058 (0.001) | 0.089 (0.001) |
| Kelley score | equal reliability | 0.6 | -0.5 | upper | 1 | 18 | 18 | -0.067 (0.002) | -0.066 (0.001) | 0.094 (0.001) |
| Kelley score | equal reliability | 0.6 | 0.0 | lower | 0 | 18 | 18 | -0.207 (0.006) | -0.211 (0.002) | 0.259 (0.005) |
| Kelley score | equal reliability | 0.6 | 0.0 | lower | 1 | 18 | 18 | -0.207 (0.006) | -0.211 (0.002) | 0.259 (0.005) |
| Kelley score | equal reliability | 0.6 | 0.0 | known | any | 18 | 18 | 0.004 (0.005) | 0.000 (0.000) | 0.123 (0.003) |
| Kelley score | equal reliability | 0.6 | 0.0 | upper | 0 | 18 | 18 | 0.136 (0.004) | 0.132 (0.001) | 0.177 (0.003) |
| Kelley score | equal reliability | 0.6 | 0.0 | upper | 1 | 18 | 18 | 0.136 (0.004) | 0.132 (0.001) | 0.177 (0.003) |
| Kelley score | equal reliability | 0.6 | 0.5 | lower | 0 | 18 | 18 | -0.169 (0.005) | -0.173 (0.002) | 0.218 (0.005) |
| Kelley score | equal reliability | 0.6 | 0.5 | lower | 1 | 18 | 18 | -0.125 (0.005) | -0.130 (0.001) | 0.182 (0.004) |
| Kelley score | equal reliability | 0.6 | 0.5 | known | any | 18 | 18 | 0.005 (0.004) | 0.000 (0.000) | 0.111 (0.002) |
| Kelley score | equal reliability | 0.6 | 0.5 | upper | 0 | 18 | 18 | 0.102 (0.003) | 0.097 (0.001) | 0.140 (0.002) |
| Kelley score | equal reliability | 0.6 | 0.5 | upper | 1 | 18 | 18 | 0.085 (0.003) | 0.081 (0.001) | 0.127 (0.002) |

## constant d model: SE ratio and coverage

| method | err | ρ | a | assumed | g₂ | se_ratio_cov | se_ratio_corr | se_ratio_slope | coverage_cov | coverage_corr | coverage_slope |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | lower | 0 | 0.998 (0.019) | 1.307 (0.026) | 1.072 (0.021) | 0.924 (0.006) | 0.979 (0.003) | 0.948 (0.005) |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | lower | 1 | 0.997 (0.019) | 1.306 (0.026) | 1.072 (0.021) | 0.919 (0.006) | 0.973 (0.003) | 0.942 (0.005) |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | known | any | 1.007 (0.020) | 1.220 (0.024) | 1.055 (0.021) | 0.949 (0.005) | 0.979 (0.003) | 0.959 (0.005) |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | upper | 0 | 1.009 (0.020) | 1.145 (0.023) | 1.038 (0.020) | 0.925 (0.006) | 0.955 (0.005) | 0.933 (0.006) |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | upper | 1 | 1.009 (0.020) | 1.145 (0.023) | 1.037 (0.020) | 0.917 (0.006) | 0.949 (0.005) | 0.925 (0.006) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | lower | 0 | 0.942 (0.021) | 1.015 (0.022) | 1.020 (0.023) | 0.900 (0.008) | 0.923 (0.007) | 0.924 (0.006) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | lower | 1 | 0.942 (0.021) | 1.015 (0.022) | 1.020 (0.023) | 0.900 (0.008) | 0.923 (0.007) | 0.924 (0.006) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | known | any | 0.955 (0.020) | 1.005 (0.021) | 1.005 (0.021) | 0.934 (0.006) | 0.947 (0.005) | 0.947 (0.005) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | upper | 0 | 0.967 (0.021) | 0.998 (0.022) | 0.996 (0.022) | 0.892 (0.008) | 0.902 (0.007) | 0.901 (0.007) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | upper | 1 | 0.967 (0.021) | 0.998 (0.022) | 0.996 (0.022) | 0.892 (0.008) | 0.902 (0.007) | 0.901 (0.007) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | lower | 0 | 0.934 (0.021) | 1.069 (0.024) | 0.998 (0.023) | 0.885 (0.008) | 0.921 (0.007) | 0.906 (0.008) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | lower | 1 | 0.935 (0.021) | 1.071 (0.024) | 0.999 (0.023) | 0.909 (0.008) | 0.943 (0.006) | 0.928 (0.007) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | known | any | 0.950 (0.021) | 1.044 (0.023) | 0.991 (0.022) | 0.935 (0.006) | 0.954 (0.005) | 0.945 (0.006) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | upper | 0 | 0.961 (0.022) | 1.020 (0.023) | 0.985 (0.022) | 0.866 (0.009) | 0.882 (0.008) | 0.873 (0.009) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | upper | 1 | 0.961 (0.022) | 1.020 (0.023) | 0.985 (0.022) | 0.891 (0.008) | 0.907 (0.007) | 0.898 (0.008) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | lower | 0 | 0.842 (0.015) | 1.498 (0.030) | 1.040 (0.019) | 0.845 (0.008) | 0.981 (0.002) | 0.936 (0.005) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | lower | 1 | 0.843 (0.015) | 1.492 (0.030) | 1.044 (0.019) | 0.829 (0.008) | 0.966 (0.003) | 0.920 (0.006) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | known | any | 0.930 (0.017) | 1.397 (0.027) | 1.050 (0.019) | 0.924 (0.006) | 0.981 (0.002) | 0.956 (0.005) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | upper | 0 | 0.962 (0.019) | 1.269 (0.025) | 1.031 (0.020) | 0.881 (0.008) | 0.959 (0.004) | 0.912 (0.007) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | upper | 1 | 0.962 (0.019) | 1.270 (0.025) | 1.030 (0.020) | 0.865 (0.008) | 0.946 (0.005) | 0.898 (0.007) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | lower | 0 | 0.801 (0.017) | 0.981 (0.021) | 1.004 (0.022) | 0.804 (0.010) | 0.896 (0.007) | 0.905 (0.006) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | lower | 1 | 0.801 (0.017) | 0.981 (0.021) | 1.004 (0.022) | 0.804 (0.010) | 0.896 (0.007) | 0.905 (0.006) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | known | any | 0.895 (0.018) | 1.018 (0.021) | 1.019 (0.021) | 0.919 (0.006) | 0.953 (0.005) | 0.953 (0.005) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | upper | 0 | 0.937 (0.020) | 1.016 (0.022) | 1.008 (0.022) | 0.838 (0.010) | 0.870 (0.009) | 0.866 (0.009) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | upper | 1 | 0.937 (0.020) | 1.016 (0.022) | 1.008 (0.022) | 0.838 (0.010) | 0.870 (0.009) | 0.866 (0.009) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | lower | 0 | 0.792 (0.018) | 1.105 (0.025) | 0.975 (0.022) | 0.765 (0.010) | 0.880 (0.007) | 0.854 (0.008) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | lower | 1 | 0.794 (0.018) | 1.111 (0.025) | 0.974 (0.022) | 0.814 (0.010) | 0.928 (0.006) | 0.902 (0.007) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | known | any | 0.884 (0.019) | 1.112 (0.024) | 0.992 (0.021) | 0.913 (0.007) | 0.965 (0.004) | 0.946 (0.006) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | upper | 0 | 0.930 (0.021) | 1.079 (0.024) | 0.989 (0.022) | 0.790 (0.011) | 0.839 (0.009) | 0.811 (0.010) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | upper | 1 | 0.928 (0.021) | 1.077 (0.024) | 0.989 (0.022) | 0.837 (0.010) | 0.884 (0.008) | 0.859 (0.009) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | lower | 0 | 0.978 (0.018) | 1.156 (0.021) | 1.072 (0.020) | 0.922 (0.006) | 0.964 (0.004) | 0.947 (0.005) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | lower | 1 | 0.977 (0.018) | 1.147 (0.021) | 1.070 (0.020) | 0.877 (0.008) | 0.932 (0.006) | 0.910 (0.006) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | known | any | 0.779 (0.014) | 1.595 (0.035) | 1.044 (0.020) | 0.843 (0.008) | 0.986 (0.002) | 0.951 (0.004) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | upper | 0 | 0.901 (0.016) | 1.424 (0.028) | 1.030 (0.019) | 0.830 (0.009) | 0.960 (0.004) | 0.894 (0.007) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | upper | 1 | 0.900 (0.016) | 1.429 (0.028) | 1.025 (0.019) | 0.799 (0.010) | 0.936 (0.005) | 0.864 (0.008) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | lower | 0 | 0.923 (0.022) | 0.992 (0.023) | 1.006 (0.024) | 0.830 (0.011) | 0.861 (0.010) | 0.866 (0.009) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | lower | 1 | 0.923 (0.022) | 0.992 (0.023) | 1.006 (0.024) | 0.830 (0.011) | 0.861 (0.010) | 0.866 (0.009) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | known | any | 0.753 (0.015) | 1.011 (0.020) | 1.022 (0.021) | 0.827 (0.009) | 0.950 (0.005) | 0.945 (0.005) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | upper | 0 | 0.882 (0.017) | 1.035 (0.021) | 1.013 (0.020) | 0.766 (0.011) | 0.832 (0.010) | 0.823 (0.010) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | upper | 1 | 0.882 (0.017) | 1.035 (0.021) | 1.013 (0.020) | 0.766 (0.011) | 0.832 (0.010) | 0.823 (0.010) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | lower | 0 | 0.877 (0.027) | 0.986 (0.031) | 0.907 (0.028) | 0.683 (0.015) | 0.758 (0.014) | 0.705 (0.015) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | lower | 1 | 0.887 (0.027) | 1.003 (0.031) | 0.917 (0.028) | 0.826 (0.013) | 0.877 (0.011) | 0.836 (0.013) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | known | any | 0.752 (0.016) | 1.200 (0.026) | 1.003 (0.022) | 0.826 (0.009) | 0.971 (0.004) | 0.932 (0.006) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | upper | 0 | 0.883 (0.019) | 1.173 (0.025) | 0.999 (0.022) | 0.703 (0.012) | 0.800 (0.009) | 0.749 (0.011) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | upper | 1 | 0.882 (0.019) | 1.168 (0.025) | 1.000 (0.021) | 0.773 (0.012) | 0.861 (0.009) | 0.818 (0.011) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | lower | 0 | 0.889 (0.017) | 1.164 (0.022) | 1.043 (0.020) | 0.902 (0.007) | 0.973 (0.004) | 0.953 (0.005) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | lower | 1 | 0.886 (0.017) | 1.152 (0.022) | 1.041 (0.020) | 0.881 (0.008) | 0.959 (0.004) | 0.937 (0.006) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | known | any | 0.956 (0.020) | 1.144 (0.024) | 1.040 (0.022) | 0.939 (0.006) | 0.975 (0.004) | 0.956 (0.005) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | upper | 0 | 0.801 (0.014) | 1.634 (0.035) | 1.057 (0.019) | 0.785 (0.010) | 0.960 (0.003) | 0.900 (0.006) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | upper | 1 | 0.796 (0.014) | 1.642 (0.035) | 1.045 (0.019) | 0.743 (0.010) | 0.936 (0.004) | 0.860 (0.007) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | lower | 0 | 0.871 (0.019) | 0.988 (0.021) | 1.013 (0.022) | 0.871 (0.009) | 0.919 (0.007) | 0.921 (0.007) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | lower | 1 | 0.871 (0.019) | 0.988 (0.021) | 1.013 (0.022) | 0.871 (0.009) | 0.919 (0.007) | 0.921 (0.007) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | known | any | 0.910 (0.022) | 0.983 (0.024) | 0.983 (0.024) | 0.920 (0.007) | 0.944 (0.006) | 0.944 (0.006) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | upper | 0 | 0.787 (0.015) | 1.077 (0.021) | 1.044 (0.020) | 0.690 (0.012) | 0.830 (0.008) | 0.803 (0.009) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | upper | 1 | 0.787 (0.015) | 1.077 (0.021) | 1.044 (0.020) | 0.690 (0.012) | 0.830 (0.008) | 0.803 (0.009) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | lower | 0 | 0.856 (0.025) | 1.083 (0.032) | 0.918 (0.027) | 0.816 (0.013) | 0.912 (0.009) | 0.848 (0.012) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | lower | 1 | 0.867 (0.025) | 1.106 (0.032) | 0.929 (0.027) | 0.890 (0.011) | 0.949 (0.007) | 0.910 (0.010) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | known | any | 0.898 (0.026) | 1.025 (0.029) | 0.926 (0.026) | 0.913 (0.009) | 0.955 (0.007) | 0.923 (0.009) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | upper | 0 | 0.797 (0.017) | 1.319 (0.027) | 1.038 (0.021) | 0.611 (0.012) | 0.785 (0.008) | 0.704 (0.010) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | upper | 1 | 0.797 (0.017) | 1.310 (0.027) | 1.045 (0.021) | 0.695 (0.013) | 0.857 (0.008) | 0.788 (0.011) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | lower | 0 | 0.957 (0.015) | 1.305 (0.022) | 1.050 (0.017) | 0.919 (0.006) | 0.983 (0.002) | 0.950 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | lower | 1 | 0.957 (0.015) | 1.304 (0.022) | 1.050 (0.017) | 0.915 (0.006) | 0.981 (0.002) | 0.949 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | known | any | 0.986 (0.016) | 1.235 (0.021) | 1.048 (0.017) | 0.942 (0.005) | 0.981 (0.002) | 0.959 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | upper | 0 | 0.976 (0.016) | 1.135 (0.019) | 1.014 (0.017) | 0.921 (0.006) | 0.960 (0.004) | 0.933 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | upper | 1 | 0.976 (0.016) | 1.135 (0.019) | 1.013 (0.017) | 0.920 (0.006) | 0.957 (0.004) | 0.930 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | lower | 0 | 0.922 (0.017) | 1.011 (0.019) | 1.016 (0.019) | 0.916 (0.006) | 0.942 (0.005) | 0.944 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | lower | 1 | 0.922 (0.017) | 1.011 (0.019) | 1.016 (0.019) | 0.916 (0.006) | 0.942 (0.005) | 0.944 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | known | any | 0.956 (0.018) | 1.019 (0.020) | 1.019 (0.020) | 0.938 (0.006) | 0.953 (0.005) | 0.953 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | upper | 0 | 0.949 (0.018) | 0.988 (0.019) | 0.987 (0.018) | 0.913 (0.007) | 0.926 (0.006) | 0.926 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | upper | 1 | 0.949 (0.018) | 0.988 (0.019) | 0.987 (0.018) | 0.913 (0.007) | 0.926 (0.006) | 0.926 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | lower | 0 | 0.906 (0.019) | 1.067 (0.022) | 0.977 (0.020) | 0.919 (0.006) | 0.958 (0.005) | 0.941 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | lower | 1 | 0.908 (0.019) | 1.070 (0.022) | 0.978 (0.020) | 0.922 (0.006) | 0.961 (0.005) | 0.944 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | known | any | 0.941 (0.019) | 1.056 (0.022) | 0.987 (0.020) | 0.933 (0.006) | 0.960 (0.005) | 0.944 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | upper | 0 | 0.943 (0.019) | 1.017 (0.020) | 0.970 (0.019) | 0.914 (0.008) | 0.934 (0.007) | 0.922 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | upper | 1 | 0.943 (0.019) | 1.016 (0.020) | 0.970 (0.019) | 0.920 (0.007) | 0.940 (0.006) | 0.928 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | lower | 0 | 0.784 (0.013) | 1.531 (0.029) | 1.031 (0.018) | 0.839 (0.008) | 0.987 (0.002) | 0.941 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | lower | 1 | 0.785 (0.013) | 1.526 (0.029) | 1.035 (0.018) | 0.839 (0.008) | 0.988 (0.002) | 0.940 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | known | any | 0.887 (0.015) | 1.417 (0.025) | 1.038 (0.017) | 0.912 (0.006) | 0.986 (0.002) | 0.954 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | upper | 0 | 0.947 (0.016) | 1.305 (0.021) | 1.037 (0.017) | 0.883 (0.007) | 0.972 (0.003) | 0.920 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | upper | 1 | 0.946 (0.016) | 1.307 (0.021) | 1.036 (0.017) | 0.879 (0.007) | 0.968 (0.003) | 0.912 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | lower | 0 | 0.762 (0.014) | 0.983 (0.018) | 1.009 (0.018) | 0.838 (0.008) | 0.937 (0.005) | 0.942 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | lower | 1 | 0.762 (0.014) | 0.983 (0.018) | 1.009 (0.018) | 0.838 (0.008) | 0.937 (0.005) | 0.942 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | known | any | 0.864 (0.016) | 1.014 (0.019) | 1.015 (0.019) | 0.906 (0.006) | 0.952 (0.005) | 0.951 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | upper | 0 | 0.927 (0.017) | 1.025 (0.019) | 1.017 (0.019) | 0.881 (0.008) | 0.914 (0.006) | 0.911 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | upper | 1 | 0.927 (0.017) | 1.025 (0.019) | 1.017 (0.019) | 0.881 (0.008) | 0.914 (0.006) | 0.911 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | lower | 0 | 0.771 (0.016) | 1.178 (0.024) | 0.977 (0.020) | 0.846 (0.008) | 0.975 (0.003) | 0.942 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | lower | 1 | 0.772 (0.015) | 1.182 (0.024) | 0.975 (0.020) | 0.849 (0.008) | 0.976 (0.003) | 0.942 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | known | any | 0.861 (0.018) | 1.138 (0.023) | 0.978 (0.020) | 0.907 (0.007) | 0.969 (0.004) | 0.940 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | upper | 0 | 0.925 (0.019) | 1.109 (0.022) | 0.992 (0.020) | 0.883 (0.008) | 0.939 (0.005) | 0.907 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | upper | 1 | 0.924 (0.019) | 1.106 (0.022) | 0.992 (0.020) | 0.893 (0.008) | 0.946 (0.005) | 0.918 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.7 | -0.5 | known | any | 0.697 (0.012) | 1.651 (0.034) | 1.044 (0.019) | 0.809 (0.008) | 0.989 (0.002) | 0.948 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.7 | -0.5 | upper | 0 | 0.871 (0.014) | 1.472 (0.026) | 1.038 (0.017) | 0.843 (0.008) | 0.981 (0.003) | 0.913 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.7 | -0.5 | upper | 1 | 0.870 (0.014) | 1.477 (0.026) | 1.034 (0.017) | 0.838 (0.008) | 0.980 (0.003) | 0.906 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | known | any | 0.687 (0.012) | 1.014 (0.019) | 1.032 (0.019) | 0.800 (0.009) | 0.951 (0.005) | 0.943 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | upper | 0 | 0.856 (0.016) | 1.041 (0.019) | 1.020 (0.019) | 0.844 (0.009) | 0.917 (0.007) | 0.910 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | upper | 1 | 0.856 (0.016) | 1.041 (0.019) | 1.020 (0.019) | 0.844 (0.009) | 0.917 (0.007) | 0.910 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | known | any | 0.709 (0.014) | 1.334 (0.027) | 1.002 (0.020) | 0.814 (0.009) | 0.991 (0.002) | 0.934 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | upper | 0 | 0.861 (0.017) | 1.214 (0.024) | 0.988 (0.020) | 0.862 (0.009) | 0.961 (0.004) | 0.905 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | upper | 1 | 0.861 (0.018) | 1.208 (0.024) | 0.990 (0.020) | 0.869 (0.008) | 0.962 (0.004) | 0.911 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.6 | -0.5 | upper | 0 | 0.707 (0.013) | 1.681 (0.034) | 1.057 (0.019) | 0.778 (0.010) | 0.989 (0.002) | 0.917 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.6 | -0.5 | upper | 1 | 0.703 (0.013) | 1.689 (0.034) | 1.046 (0.019) | 0.771 (0.010) | 0.989 (0.002) | 0.914 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.6 | 0.0 | upper | 0 | 0.698 (0.013) | 1.062 (0.020) | 1.042 (0.019) | 0.775 (0.010) | 0.937 (0.006) | 0.912 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.6 | 0.0 | upper | 1 | 0.698 (0.013) | 1.062 (0.020) | 1.042 (0.019) | 0.775 (0.010) | 0.937 (0.006) | 0.912 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.6 | 0.5 | upper | 0 | 0.723 (0.014) | 1.434 (0.029) | 1.011 (0.020) | 0.797 (0.009) | 0.992 (0.002) | 0.909 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.6 | 0.5 | upper | 1 | 0.727 (0.014) | 1.427 (0.029) | 1.021 (0.020) | 0.801 (0.009) | 0.992 (0.002) | 0.913 (0.006) |
| Kelley score | common error variance | 0.9 | -0.5 | lower | 0 | 1.010 (0.019) | 1.220 (0.023) | 1.063 (0.020) | 0.930 (0.006) | 0.973 (0.003) | 0.944 (0.005) |
| Kelley score | common error variance | 0.9 | -0.5 | lower | 1 | 1.009 (0.019) | 1.218 (0.023) | 1.063 (0.020) | 0.923 (0.006) | 0.968 (0.003) | 0.937 (0.005) |
| Kelley score | common error variance | 0.9 | -0.5 | known | any | 1.012 (0.019) | 1.157 (0.022) | 1.046 (0.020) | 0.950 (0.005) | 0.976 (0.003) | 0.959 (0.004) |
| Kelley score | common error variance | 0.9 | -0.5 | upper | 0 | 1.041 (0.019) | 1.137 (0.021) | 1.062 (0.019) | 0.924 (0.006) | 0.951 (0.005) | 0.931 (0.006) |
| Kelley score | common error variance | 0.9 | -0.5 | upper | 1 | 1.041 (0.019) | 1.137 (0.021) | 1.062 (0.019) | 0.918 (0.006) | 0.945 (0.005) | 0.925 (0.006) |
| Kelley score | common error variance | 0.9 | 0.0 | lower | 0 | 0.960 (0.021) | 1.011 (0.023) | 1.014 (0.023) | 0.901 (0.008) | 0.917 (0.007) | 0.919 (0.007) |
| Kelley score | common error variance | 0.9 | 0.0 | lower | 1 | 0.960 (0.021) | 1.011 (0.023) | 1.014 (0.023) | 0.901 (0.008) | 0.917 (0.007) | 0.919 (0.007) |
| Kelley score | common error variance | 0.9 | 0.0 | known | any | 0.967 (0.022) | 1.002 (0.023) | 1.002 (0.023) | 0.942 (0.006) | 0.950 (0.006) | 0.951 (0.006) |
| Kelley score | common error variance | 0.9 | 0.0 | upper | 0 | 1.000 (0.022) | 1.023 (0.023) | 1.022 (0.023) | 0.902 (0.007) | 0.909 (0.007) | 0.909 (0.007) |
| Kelley score | common error variance | 0.9 | 0.0 | upper | 1 | 1.000 (0.022) | 1.023 (0.023) | 1.022 (0.023) | 0.902 (0.007) | 0.909 (0.007) | 0.909 (0.007) |
| Kelley score | common error variance | 0.9 | 0.5 | lower | 0 | 0.947 (0.022) | 1.038 (0.024) | 0.987 (0.023) | 0.888 (0.009) | 0.918 (0.007) | 0.903 (0.008) |
| Kelley score | common error variance | 0.9 | 0.5 | lower | 1 | 0.949 (0.022) | 1.040 (0.024) | 0.989 (0.023) | 0.909 (0.008) | 0.937 (0.007) | 0.923 (0.008) |
| Kelley score | common error variance | 0.9 | 0.5 | known | any | 0.961 (0.022) | 1.025 (0.024) | 0.988 (0.023) | 0.939 (0.007) | 0.955 (0.006) | 0.946 (0.006) |
| Kelley score | common error variance | 0.9 | 0.5 | upper | 0 | 0.980 (0.023) | 1.022 (0.024) | 0.996 (0.024) | 0.884 (0.008) | 0.896 (0.008) | 0.888 (0.008) |
| Kelley score | common error variance | 0.9 | 0.5 | upper | 1 | 0.980 (0.023) | 1.021 (0.024) | 0.996 (0.024) | 0.905 (0.008) | 0.916 (0.007) | 0.909 (0.007) |
| Kelley score | common error variance | 0.8 | -0.5 | lower | 0 | 0.954 (0.017) | 1.312 (0.024) | 1.059 (0.019) | 0.877 (0.007) | 0.966 (0.003) | 0.915 (0.006) |
| Kelley score | common error variance | 0.8 | -0.5 | lower | 1 | 0.952 (0.018) | 1.305 (0.025) | 1.059 (0.020) | 0.852 (0.008) | 0.950 (0.004) | 0.894 (0.007) |
| Kelley score | common error variance | 0.8 | -0.5 | known | any | 0.970 (0.017) | 1.235 (0.022) | 1.038 (0.019) | 0.937 (0.005) | 0.979 (0.003) | 0.956 (0.004) |
| Kelley score | common error variance | 0.8 | -0.5 | upper | 0 | 0.993 (0.018) | 1.178 (0.022) | 1.035 (0.019) | 0.875 (0.008) | 0.941 (0.006) | 0.895 (0.007) |
| Kelley score | common error variance | 0.8 | -0.5 | upper | 1 | 0.993 (0.018) | 1.179 (0.022) | 1.035 (0.019) | 0.854 (0.009) | 0.926 (0.006) | 0.876 (0.008) |
| Kelley score | common error variance | 0.8 | 0.0 | lower | 0 | 0.905 (0.021) | 0.998 (0.023) | 1.011 (0.023) | 0.813 (0.011) | 0.858 (0.009) | 0.863 (0.009) |
| Kelley score | common error variance | 0.8 | 0.0 | lower | 1 | 0.905 (0.021) | 0.998 (0.023) | 1.011 (0.023) | 0.813 (0.011) | 0.858 (0.009) | 0.863 (0.009) |
| Kelley score | common error variance | 0.8 | 0.0 | known | any | 0.941 (0.020) | 1.010 (0.022) | 1.010 (0.022) | 0.931 (0.006) | 0.950 (0.005) | 0.950 (0.005) |
| Kelley score | common error variance | 0.8 | 0.0 | upper | 0 | 0.969 (0.021) | 1.016 (0.022) | 1.012 (0.022) | 0.841 (0.010) | 0.861 (0.009) | 0.860 (0.009) |
| Kelley score | common error variance | 0.8 | 0.0 | upper | 1 | 0.969 (0.021) | 1.016 (0.022) | 1.012 (0.022) | 0.841 (0.010) | 0.861 (0.009) | 0.860 (0.009) |
| Kelley score | common error variance | 0.8 | 0.5 | lower | 0 | 0.889 (0.022) | 1.046 (0.026) | 0.967 (0.024) | 0.777 (0.012) | 0.842 (0.010) | 0.813 (0.011) |
| Kelley score | common error variance | 0.8 | 0.5 | lower | 1 | 0.895 (0.022) | 1.054 (0.026) | 0.972 (0.024) | 0.833 (0.011) | 0.894 (0.009) | 0.868 (0.010) |
| Kelley score | common error variance | 0.8 | 0.5 | known | any | 0.931 (0.022) | 1.054 (0.024) | 0.983 (0.023) | 0.926 (0.007) | 0.957 (0.005) | 0.942 (0.006) |
| Kelley score | common error variance | 0.8 | 0.5 | upper | 0 | 0.957 (0.023) | 1.044 (0.025) | 0.989 (0.024) | 0.813 (0.010) | 0.842 (0.009) | 0.823 (0.010) |
| Kelley score | common error variance | 0.8 | 0.5 | upper | 1 | 0.955 (0.023) | 1.041 (0.025) | 0.987 (0.023) | 0.852 (0.009) | 0.881 (0.008) | 0.863 (0.009) |
| Kelley score | common error variance | 0.7 | -0.5 | lower | 0 | 0.898 (0.018) | 1.356 (0.027) | 1.054 (0.021) | 0.812 (0.009) | 0.954 (0.004) | 0.879 (0.007) |
| Kelley score | common error variance | 0.7 | -0.5 | lower | 1 | 0.896 (0.018) | 1.341 (0.027) | 1.057 (0.021) | 0.751 (0.010) | 0.913 (0.005) | 0.831 (0.008) |
| Kelley score | common error variance | 0.7 | -0.5 | known | any | 0.935 (0.017) | 1.300 (0.024) | 1.037 (0.019) | 0.923 (0.006) | 0.985 (0.002) | 0.954 (0.004) |
| Kelley score | common error variance | 0.7 | -0.5 | upper | 0 | 0.967 (0.017) | 1.232 (0.022) | 1.030 (0.018) | 0.815 (0.009) | 0.925 (0.006) | 0.850 (0.008) |
| Kelley score | common error variance | 0.7 | -0.5 | upper | 1 | 0.967 (0.017) | 1.235 (0.022) | 1.028 (0.018) | 0.782 (0.010) | 0.899 (0.007) | 0.817 (0.009) |
| Kelley score | common error variance | 0.7 | 0.0 | lower | 0 | 0.847 (0.021) | 0.970 (0.024) | 1.002 (0.025) | 0.699 (0.013) | 0.771 (0.011) | 0.784 (0.011) |
| Kelley score | common error variance | 0.7 | 0.0 | lower | 1 | 0.847 (0.021) | 0.970 (0.024) | 1.002 (0.025) | 0.699 (0.013) | 0.771 (0.011) | 0.784 (0.011) |
| Kelley score | common error variance | 0.7 | 0.0 | known | any | 0.905 (0.021) | 1.005 (0.023) | 1.006 (0.023) | 0.918 (0.007) | 0.949 (0.006) | 0.949 (0.006) |
| Kelley score | common error variance | 0.7 | 0.0 | upper | 0 | 0.942 (0.020) | 1.015 (0.022) | 1.004 (0.022) | 0.769 (0.011) | 0.807 (0.010) | 0.801 (0.010) |
| Kelley score | common error variance | 0.7 | 0.0 | upper | 1 | 0.942 (0.020) | 1.015 (0.022) | 1.004 (0.022) | 0.769 (0.011) | 0.807 (0.010) | 0.801 (0.010) |
| Kelley score | common error variance | 0.7 | 0.5 | lower | 0 | 0.826 (0.022) | 1.026 (0.027) | 0.940 (0.024) | 0.637 (0.014) | 0.750 (0.011) | 0.709 (0.012) |
| Kelley score | common error variance | 0.7 | 0.5 | lower | 1 | 0.835 (0.022) | 1.043 (0.027) | 0.947 (0.024) | 0.728 (0.014) | 0.838 (0.011) | 0.795 (0.012) |
| Kelley score | common error variance | 0.7 | 0.5 | known | any | 0.898 (0.022) | 1.075 (0.026) | 0.975 (0.023) | 0.913 (0.008) | 0.959 (0.005) | 0.939 (0.007) |
| Kelley score | common error variance | 0.7 | 0.5 | upper | 0 | 0.934 (0.022) | 1.069 (0.025) | 0.980 (0.023) | 0.733 (0.011) | 0.784 (0.009) | 0.751 (0.010) |
| Kelley score | common error variance | 0.7 | 0.5 | upper | 1 | 0.931 (0.022) | 1.064 (0.025) | 0.978 (0.023) | 0.797 (0.011) | 0.845 (0.009) | 0.816 (0.010) |
| Kelley score | common error variance | 0.6 | -0.5 | lower | 0 | 0.849 (0.016) | 1.381 (0.028) | 1.066 (0.021) | 0.720 (0.011) | 0.930 (0.005) | 0.834 (0.009) |
| Kelley score | common error variance | 0.6 | -0.5 | lower | 1 | 0.846 (0.016) | 1.348 (0.027) | 1.069 (0.021) | 0.626 (0.011) | 0.853 (0.006) | 0.753 (0.009) |
| Kelley score | common error variance | 0.6 | -0.5 | known | any | 0.905 (0.018) | 1.360 (0.028) | 1.043 (0.021) | 0.910 (0.006) | 0.987 (0.002) | 0.952 (0.005) |
| Kelley score | common error variance | 0.6 | -0.5 | upper | 0 | 0.941 (0.017) | 1.286 (0.025) | 1.022 (0.019) | 0.745 (0.011) | 0.912 (0.007) | 0.791 (0.010) |
| Kelley score | common error variance | 0.6 | -0.5 | upper | 1 | 0.940 (0.017) | 1.292 (0.025) | 1.019 (0.019) | 0.696 (0.011) | 0.875 (0.008) | 0.744 (0.011) |
| Kelley score | common error variance | 0.6 | 0.0 | lower | 0 | 0.792 (0.020) | 0.937 (0.023) | 1.000 (0.025) | 0.558 (0.013) | 0.663 (0.012) | 0.700 (0.011) |
| Kelley score | common error variance | 0.6 | 0.0 | lower | 1 | 0.792 (0.020) | 0.937 (0.023) | 1.000 (0.025) | 0.558 (0.013) | 0.663 (0.012) | 0.700 (0.011) |
| Kelley score | common error variance | 0.6 | 0.0 | known | any | 0.873 (0.020) | 1.006 (0.023) | 1.008 (0.023) | 0.907 (0.008) | 0.948 (0.006) | 0.950 (0.005) |
| Kelley score | common error variance | 0.6 | 0.0 | upper | 0 | 0.927 (0.020) | 1.031 (0.023) | 1.007 (0.022) | 0.681 (0.013) | 0.740 (0.012) | 0.728 (0.012) |
| Kelley score | common error variance | 0.6 | 0.0 | upper | 1 | 0.927 (0.020) | 1.031 (0.023) | 1.007 (0.022) | 0.681 (0.013) | 0.740 (0.012) | 0.728 (0.012) |
| Kelley score | common error variance | 0.6 | 0.5 | lower | 0 | 0.762 (0.022) | 0.985 (0.028) | 0.913 (0.025) | 0.486 (0.013) | 0.635 (0.012) | 0.596 (0.012) |
| Kelley score | common error variance | 0.6 | 0.5 | lower | 1 | 0.775 (0.022) | 1.016 (0.029) | 0.925 (0.025) | 0.603 (0.015) | 0.767 (0.012) | 0.709 (0.013) |
| Kelley score | common error variance | 0.6 | 0.5 | known | any | 0.868 (0.021) | 1.099 (0.026) | 0.970 (0.023) | 0.895 (0.008) | 0.961 (0.005) | 0.933 (0.007) |
| Kelley score | common error variance | 0.6 | 0.5 | upper | 0 | 0.927 (0.022) | 1.118 (0.027) | 0.987 (0.024) | 0.649 (0.011) | 0.732 (0.009) | 0.674 (0.011) |
| Kelley score | common error variance | 0.6 | 0.5 | upper | 1 | 0.922 (0.022) | 1.109 (0.026) | 0.984 (0.023) | 0.728 (0.012) | 0.804 (0.010) | 0.754 (0.011) |
| Kelley score | equal reliability | 0.9 | -0.5 | lower | 0 | 1.008 (0.019) | 1.166 (0.022) | 1.055 (0.020) | 0.918 (0.006) | 0.957 (0.004) | 0.932 (0.005) |
| Kelley score | equal reliability | 0.9 | -0.5 | lower | 1 | 1.006 (0.019) | 1.164 (0.022) | 1.055 (0.020) | 0.906 (0.006) | 0.951 (0.004) | 0.922 (0.006) |
| Kelley score | equal reliability | 0.9 | -0.5 | known | any | 1.017 (0.019) | 1.120 (0.021) | 1.046 (0.020) | 0.942 (0.005) | 0.964 (0.004) | 0.950 (0.004) |
| Kelley score | equal reliability | 0.9 | -0.5 | upper | 0 | 1.028 (0.019) | 1.091 (0.021) | 1.045 (0.020) | 0.909 (0.006) | 0.927 (0.005) | 0.914 (0.006) |
| Kelley score | equal reliability | 0.9 | -0.5 | upper | 1 | 1.029 (0.019) | 1.092 (0.021) | 1.046 (0.020) | 0.901 (0.006) | 0.922 (0.006) | 0.907 (0.006) |
| Kelley score | equal reliability | 0.9 | 0.0 | lower | 0 | 0.961 (0.022) | 1.005 (0.023) | 1.008 (0.023) | 0.902 (0.008) | 0.916 (0.007) | 0.917 (0.007) |
| Kelley score | equal reliability | 0.9 | 0.0 | lower | 1 | 0.961 (0.022) | 1.005 (0.023) | 1.008 (0.023) | 0.902 (0.008) | 0.916 (0.007) | 0.917 (0.007) |
| Kelley score | equal reliability | 0.9 | 0.0 | known | any | 0.973 (0.021) | 1.001 (0.022) | 1.001 (0.022) | 0.942 (0.006) | 0.950 (0.005) | 0.950 (0.005) |
| Kelley score | equal reliability | 0.9 | 0.0 | upper | 0 | 0.992 (0.022) | 1.009 (0.023) | 1.008 (0.023) | 0.903 (0.007) | 0.910 (0.007) | 0.910 (0.007) |
| Kelley score | equal reliability | 0.9 | 0.0 | upper | 1 | 0.992 (0.022) | 1.009 (0.023) | 1.008 (0.023) | 0.903 (0.007) | 0.910 (0.007) | 0.910 (0.007) |
| Kelley score | equal reliability | 0.9 | 0.5 | lower | 0 | 0.952 (0.022) | 1.021 (0.023) | 0.978 (0.022) | 0.886 (0.008) | 0.910 (0.007) | 0.897 (0.008) |
| Kelley score | equal reliability | 0.9 | 0.5 | lower | 1 | 0.955 (0.022) | 1.025 (0.023) | 0.981 (0.022) | 0.892 (0.008) | 0.917 (0.007) | 0.903 (0.007) |
| Kelley score | equal reliability | 0.9 | 0.5 | known | any | 0.969 (0.022) | 1.015 (0.023) | 0.985 (0.022) | 0.922 (0.006) | 0.936 (0.006) | 0.927 (0.006) |
| Kelley score | equal reliability | 0.9 | 0.5 | upper | 0 | 0.982 (0.023) | 1.010 (0.023) | 0.991 (0.023) | 0.891 (0.008) | 0.902 (0.008) | 0.894 (0.008) |
| Kelley score | equal reliability | 0.9 | 0.5 | upper | 1 | 0.981 (0.022) | 1.009 (0.023) | 0.990 (0.023) | 0.907 (0.008) | 0.917 (0.007) | 0.910 (0.007) |
| Kelley score | equal reliability | 0.8 | -0.5 | lower | 0 | 0.968 (0.017) | 1.280 (0.023) | 1.074 (0.019) | 0.850 (0.008) | 0.955 (0.004) | 0.894 (0.007) |
| Kelley score | equal reliability | 0.8 | -0.5 | lower | 1 | 0.965 (0.018) | 1.273 (0.023) | 1.073 (0.020) | 0.813 (0.009) | 0.934 (0.005) | 0.869 (0.007) |
| Kelley score | equal reliability | 0.8 | -0.5 | known | any | 0.981 (0.018) | 1.191 (0.022) | 1.044 (0.019) | 0.915 (0.005) | 0.967 (0.003) | 0.934 (0.005) |
| Kelley score | equal reliability | 0.8 | -0.5 | upper | 0 | 1.009 (0.017) | 1.142 (0.020) | 1.045 (0.018) | 0.849 (0.008) | 0.903 (0.006) | 0.863 (0.007) |
| Kelley score | equal reliability | 0.8 | -0.5 | upper | 1 | 1.009 (0.017) | 1.144 (0.020) | 1.045 (0.018) | 0.831 (0.008) | 0.891 (0.006) | 0.849 (0.008) |
| Kelley score | equal reliability | 0.8 | 0.0 | lower | 0 | 0.918 (0.021) | 1.005 (0.023) | 1.017 (0.023) | 0.823 (0.010) | 0.864 (0.009) | 0.868 (0.009) |
| Kelley score | equal reliability | 0.8 | 0.0 | lower | 1 | 0.918 (0.021) | 1.005 (0.023) | 1.017 (0.023) | 0.823 (0.010) | 0.864 (0.009) | 0.868 (0.009) |
| Kelley score | equal reliability | 0.8 | 0.0 | known | any | 0.944 (0.020) | 1.003 (0.022) | 1.003 (0.022) | 0.933 (0.006) | 0.948 (0.005) | 0.949 (0.005) |
| Kelley score | equal reliability | 0.8 | 0.0 | upper | 0 | 0.981 (0.021) | 1.019 (0.021) | 1.015 (0.021) | 0.853 (0.009) | 0.869 (0.009) | 0.867 (0.009) |
| Kelley score | equal reliability | 0.8 | 0.0 | upper | 1 | 0.981 (0.021) | 1.019 (0.021) | 1.015 (0.021) | 0.853 (0.009) | 0.869 (0.009) | 0.867 (0.009) |
| Kelley score | equal reliability | 0.8 | 0.5 | lower | 0 | 0.904 (0.022) | 1.041 (0.025) | 0.962 (0.023) | 0.794 (0.010) | 0.858 (0.009) | 0.825 (0.010) |
| Kelley score | equal reliability | 0.8 | 0.5 | lower | 1 | 0.912 (0.022) | 1.051 (0.026) | 0.969 (0.023) | 0.816 (0.009) | 0.879 (0.007) | 0.847 (0.009) |
| Kelley score | equal reliability | 0.8 | 0.5 | known | any | 0.943 (0.022) | 1.039 (0.024) | 0.976 (0.022) | 0.899 (0.007) | 0.933 (0.006) | 0.911 (0.007) |
| Kelley score | equal reliability | 0.8 | 0.5 | upper | 0 | 0.973 (0.023) | 1.036 (0.024) | 0.992 (0.023) | 0.829 (0.009) | 0.856 (0.009) | 0.835 (0.009) |
| Kelley score | equal reliability | 0.8 | 0.5 | upper | 1 | 0.970 (0.023) | 1.032 (0.024) | 0.989 (0.023) | 0.858 (0.009) | 0.888 (0.008) | 0.866 (0.009) |
| Kelley score | equal reliability | 0.7 | -0.5 | lower | 0 | 0.916 (0.018) | 1.362 (0.026) | 1.087 (0.021) | 0.759 (0.010) | 0.941 (0.005) | 0.850 (0.009) |
| Kelley score | equal reliability | 0.7 | -0.5 | lower | 1 | 0.911 (0.018) | 1.344 (0.026) | 1.087 (0.021) | 0.698 (0.010) | 0.898 (0.006) | 0.801 (0.009) |
| Kelley score | equal reliability | 0.7 | -0.5 | known | any | 0.948 (0.018) | 1.268 (0.024) | 1.050 (0.020) | 0.895 (0.006) | 0.972 (0.003) | 0.928 (0.005) |
| Kelley score | equal reliability | 0.7 | -0.5 | upper | 0 | 0.970 (0.017) | 1.177 (0.021) | 1.025 (0.018) | 0.782 (0.009) | 0.868 (0.007) | 0.806 (0.008) |
| Kelley score | equal reliability | 0.7 | -0.5 | upper | 1 | 0.970 (0.017) | 1.181 (0.021) | 1.024 (0.018) | 0.756 (0.009) | 0.851 (0.008) | 0.781 (0.009) |
| Kelley score | equal reliability | 0.7 | 0.0 | lower | 0 | 0.854 (0.020) | 0.978 (0.023) | 1.010 (0.024) | 0.715 (0.013) | 0.784 (0.011) | 0.801 (0.011) |
| Kelley score | equal reliability | 0.7 | 0.0 | lower | 1 | 0.854 (0.020) | 0.978 (0.023) | 1.010 (0.024) | 0.715 (0.013) | 0.784 (0.011) | 0.801 (0.011) |
| Kelley score | equal reliability | 0.7 | 0.0 | known | any | 0.912 (0.021) | 1.005 (0.023) | 1.005 (0.023) | 0.921 (0.007) | 0.946 (0.006) | 0.947 (0.006) |
| Kelley score | equal reliability | 0.7 | 0.0 | upper | 0 | 0.946 (0.020) | 1.007 (0.021) | 0.997 (0.021) | 0.783 (0.011) | 0.816 (0.010) | 0.812 (0.010) |
| Kelley score | equal reliability | 0.7 | 0.0 | upper | 1 | 0.946 (0.020) | 1.007 (0.021) | 0.997 (0.021) | 0.783 (0.011) | 0.816 (0.010) | 0.812 (0.010) |
| Kelley score | equal reliability | 0.7 | 0.5 | lower | 0 | 0.839 (0.021) | 1.033 (0.026) | 0.933 (0.023) | 0.686 (0.012) | 0.792 (0.010) | 0.747 (0.011) |
| Kelley score | equal reliability | 0.7 | 0.5 | lower | 1 | 0.852 (0.021) | 1.054 (0.026) | 0.945 (0.023) | 0.735 (0.011) | 0.831 (0.009) | 0.788 (0.010) |
| Kelley score | equal reliability | 0.7 | 0.5 | known | any | 0.914 (0.022) | 1.066 (0.026) | 0.969 (0.023) | 0.876 (0.008) | 0.933 (0.006) | 0.901 (0.007) |
| Kelley score | equal reliability | 0.7 | 0.5 | upper | 0 | 0.952 (0.022) | 1.056 (0.024) | 0.981 (0.022) | 0.753 (0.010) | 0.809 (0.010) | 0.769 (0.010) |
| Kelley score | equal reliability | 0.7 | 0.5 | upper | 1 | 0.947 (0.022) | 1.049 (0.024) | 0.977 (0.022) | 0.806 (0.010) | 0.857 (0.009) | 0.819 (0.010) |
| Kelley score | equal reliability | 0.6 | -0.5 | lower | 0 | 0.853 (0.017) | 1.400 (0.029) | 1.097 (0.022) | 0.648 (0.011) | 0.924 (0.006) | 0.797 (0.010) |
| Kelley score | equal reliability | 0.6 | -0.5 | lower | 1 | 0.847 (0.017) | 1.363 (0.028) | 1.098 (0.023) | 0.565 (0.011) | 0.850 (0.007) | 0.725 (0.010) |
| Kelley score | equal reliability | 0.6 | -0.5 | known | any | 0.911 (0.018) | 1.341 (0.026) | 1.054 (0.021) | 0.877 (0.006) | 0.977 (0.003) | 0.928 (0.005) |
| Kelley score | equal reliability | 0.6 | -0.5 | upper | 0 | 0.961 (0.019) | 1.257 (0.025) | 1.038 (0.020) | 0.716 (0.010) | 0.850 (0.007) | 0.754 (0.009) |
| Kelley score | equal reliability | 0.6 | -0.5 | upper | 1 | 0.962 (0.019) | 1.265 (0.025) | 1.036 (0.020) | 0.679 (0.010) | 0.829 (0.008) | 0.717 (0.010) |
| Kelley score | equal reliability | 0.6 | 0.0 | lower | 0 | 0.784 (0.020) | 0.938 (0.024) | 1.004 (0.025) | 0.567 (0.014) | 0.681 (0.013) | 0.718 (0.012) |
| Kelley score | equal reliability | 0.6 | 0.0 | lower | 1 | 0.784 (0.020) | 0.938 (0.024) | 1.004 (0.025) | 0.567 (0.014) | 0.681 (0.013) | 0.718 (0.012) |
| Kelley score | equal reliability | 0.6 | 0.0 | known | any | 0.877 (0.020) | 1.006 (0.023) | 1.007 (0.023) | 0.911 (0.008) | 0.949 (0.006) | 0.950 (0.006) |
| Kelley score | equal reliability | 0.6 | 0.0 | upper | 0 | 0.941 (0.021) | 1.032 (0.023) | 1.011 (0.023) | 0.705 (0.013) | 0.759 (0.012) | 0.749 (0.012) |
| Kelley score | equal reliability | 0.6 | 0.0 | upper | 1 | 0.941 (0.021) | 1.032 (0.023) | 1.011 (0.023) | 0.705 (0.013) | 0.759 (0.012) | 0.749 (0.012) |
| Kelley score | equal reliability | 0.6 | 0.5 | lower | 0 | 0.764 (0.021) | 0.999 (0.028) | 0.902 (0.025) | 0.549 (0.013) | 0.694 (0.011) | 0.645 (0.012) |
| Kelley score | equal reliability | 0.6 | 0.5 | lower | 1 | 0.784 (0.022) | 1.037 (0.029) | 0.921 (0.025) | 0.630 (0.012) | 0.771 (0.010) | 0.718 (0.011) |
| Kelley score | equal reliability | 0.6 | 0.5 | known | any | 0.883 (0.021) | 1.099 (0.026) | 0.963 (0.022) | 0.853 (0.008) | 0.937 (0.005) | 0.891 (0.007) |
| Kelley score | equal reliability | 0.6 | 0.5 | upper | 0 | 0.950 (0.023) | 1.108 (0.027) | 0.991 (0.024) | 0.675 (0.011) | 0.769 (0.010) | 0.701 (0.011) |
| Kelley score | equal reliability | 0.6 | 0.5 | upper | 1 | 0.943 (0.023) | 1.096 (0.026) | 0.985 (0.023) | 0.742 (0.011) | 0.829 (0.010) | 0.767 (0.011) |

## score-varying d model: bias and RMSE

| method | err | ρ | a | assumed | g₂ | conditions | paired | bias | bias_vs_known | rmse |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | lower | 0 | 12 | 12 | 0.010 (0.001) | 0.012 (0.000) | 0.034 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | lower | 1 | 12 | 12 | 0.009 (0.001) | 0.010 (0.000) | 0.034 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | known | any | 12 | 12 | -0.001 (0.001) | 0.000 (0.000) | 0.030 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | upper | 0 | 12 | 12 | -0.011 (0.001) | -0.009 (0.000) | 0.031 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | upper | 1 | 12 | 12 | -0.010 (0.001) | -0.008 (0.000) | 0.031 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | lower | 0 | 12 | 12 | -0.026 (0.002) | -0.030 (0.001) | 0.070 (0.002) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | lower | 1 | 12 | 12 | -0.026 (0.002) | -0.030 (0.001) | 0.070 (0.002) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | known | any | 12 | 12 | 0.004 (0.002) | 0.000 (0.000) | 0.061 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | upper | 0 | 12 | 12 | 0.028 (0.002) | 0.024 (0.000) | 0.065 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | upper | 1 | 12 | 12 | 0.028 (0.002) | 0.024 (0.000) | 0.065 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | lower | 0 | 12 | 12 | -0.022 (0.002) | -0.025 (0.000) | 0.056 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | lower | 1 | 12 | 12 | -0.019 (0.002) | -0.023 (0.000) | 0.054 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | known | any | 12 | 12 | 0.003 (0.002) | 0.000 (0.000) | 0.047 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | upper | 0 | 12 | 12 | 0.023 (0.002) | 0.020 (0.000) | 0.052 (0.001) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | upper | 1 | 12 | 12 | 0.021 (0.002) | 0.018 (0.000) | 0.051 (0.001) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | lower | 0 | 12 | 12 | 0.020 (0.002) | 0.023 (0.001) | 0.066 (0.001) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | lower | 1 | 12 | 12 | 0.016 (0.002) | 0.019 (0.001) | 0.066 (0.001) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | known | any | 12 | 12 | -0.003 (0.001) | 0.000 (0.000) | 0.049 (0.001) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | upper | 0 | 12 | 12 | -0.023 (0.001) | -0.020 (0.001) | 0.051 (0.001) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | upper | 1 | 12 | 12 | -0.021 (0.001) | -0.018 (0.001) | 0.050 (0.001) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | lower | 0 | 12 | 12 | -0.058 (0.004) | -0.064 (0.002) | 0.141 (0.003) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | lower | 1 | 12 | 12 | -0.058 (0.004) | -0.064 (0.002) | 0.141 (0.003) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | known | any | 12 | 12 | 0.006 (0.003) | 0.000 (0.000) | 0.100 (0.002) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | upper | 0 | 12 | 12 | 0.059 (0.003) | 0.052 (0.001) | 0.106 (0.002) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | upper | 1 | 12 | 12 | 0.059 (0.003) | 0.052 (0.001) | 0.106 (0.002) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | lower | 0 | 12 | 12 | -0.053 (0.003) | -0.057 (0.001) | 0.112 (0.003) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | lower | 1 | 12 | 12 | -0.048 (0.003) | -0.052 (0.001) | 0.107 (0.003) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | known | any | 12 | 12 | 0.004 (0.003) | 0.000 (0.000) | 0.075 (0.002) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | upper | 0 | 12 | 12 | 0.048 (0.002) | 0.043 (0.001) | 0.084 (0.002) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | upper | 1 | 12 | 12 | 0.044 (0.002) | 0.040 (0.001) | 0.082 (0.002) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | lower | 0 | 6 | 6 | 0.018 (0.003) | 0.021 (0.002) | 0.107 (0.002) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | lower | 1 | 6 | 6 | 0.004 (0.003) | 0.008 (0.002) | 0.109 (0.002) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | known | any | 12 | 12 | -0.007 (0.003) | 0.000 (0.000) | 0.089 (0.002) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | upper | 0 | 12 | 12 | -0.038 (0.002) | -0.031 (0.001) | 0.073 (0.001) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | upper | 1 | 12 | 12 | -0.034 (0.002) | -0.027 (0.001) | 0.071 (0.001) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | lower | 0 | 6 | 6 | -0.084 (0.006) | -0.092 (0.003) | 0.185 (0.005) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | lower | 1 | 6 | 6 | -0.084 (0.006) | -0.092 (0.003) | 0.185 (0.005) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | known | any | 12 | 12 | 0.011 (0.006) | 0.000 (0.000) | 0.183 (0.004) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | upper | 0 | 12 | 12 | 0.095 (0.004) | 0.084 (0.003) | 0.155 (0.003) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | upper | 1 | 12 | 12 | 0.095 (0.004) | 0.084 (0.003) | 0.155 (0.003) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | lower | 0 | 6 | 6 | -0.104 (0.005) | -0.112 (0.002) | 0.157 (0.005) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | lower | 1 | 6 | 6 | -0.086 (0.004) | -0.094 (0.002) | 0.143 (0.005) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | known | any | 12 | 12 | 0.004 (0.004) | 0.000 (0.000) | 0.131 (0.003) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | upper | 0 | 12 | 12 | 0.075 (0.003) | 0.071 (0.002) | 0.120 (0.002) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | upper | 1 | 12 | 12 | 0.070 (0.003) | 0.066 (0.002) | 0.116 (0.002) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | lower | 0 | 6 | 6 | 0.018 (0.006) | 0.025 (0.005) | 0.215 (0.005) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | lower | 1 | 6 | 6 | 0.004 (0.007) | 0.010 (0.005) | 0.221 (0.005) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | known | any | 6 | 6 | -0.007 (0.003) | 0.000 (0.000) | 0.112 (0.002) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | upper | 0 | 12 | 6 | -0.059 (0.003) | -0.030 (0.002) | 0.116 (0.002) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | upper | 1 | 12 | 6 | -0.054 (0.003) | -0.020 (0.002) | 0.113 (0.002) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | lower | 0 | 6 | 6 | -0.074 (0.010) | -0.086 (0.007) | 0.324 (0.011) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | lower | 1 | 6 | 6 | -0.074 (0.010) | -0.086 (0.007) | 0.324 (0.011) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | known | any | 6 | 6 | 0.013 (0.006) | 0.000 (0.000) | 0.178 (0.004) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | upper | 0 | 12 | 6 | 0.136 (0.006) | 0.115 (0.003) | 0.242 (0.005) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | upper | 1 | 12 | 6 | 0.136 (0.006) | 0.115 (0.003) | 0.242 (0.005) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | lower | 0 | 6 | 6 | -0.085 (0.007) | -0.094 (0.004) | 0.206 (0.011) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | lower | 1 | 6 | 6 | -0.068 (0.007) | -0.077 (0.004) | 0.195 (0.011) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | known | any | 6 | 6 | 0.009 (0.005) | 0.000 (0.000) | 0.121 (0.004) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | upper | 0 | 12 | 6 | 0.102 (0.005) | 0.126 (0.002) | 0.178 (0.003) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | upper | 1 | 12 | 6 | 0.096 (0.005) | 0.113 (0.002) | 0.175 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | lower | 0 | 12 | 12 | 0.009 (0.001) | 0.011 (0.001) | 0.054 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | lower | 1 | 12 | 12 | 0.008 (0.001) | 0.010 (0.001) | 0.054 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | known | any | 12 | 12 | -0.002 (0.001) | 0.000 (0.000) | 0.045 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | upper | 0 | 12 | 12 | -0.013 (0.001) | -0.011 (0.001) | 0.042 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | upper | 1 | 12 | 12 | -0.012 (0.001) | -0.010 (0.001) | 0.042 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | lower | 0 | 12 | 12 | -0.020 (0.003) | -0.025 (0.001) | 0.100 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | lower | 1 | 12 | 12 | -0.020 (0.003) | -0.025 (0.001) | 0.100 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | known | any | 12 | 12 | 0.005 (0.003) | 0.000 (0.000) | 0.086 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | upper | 0 | 12 | 12 | 0.028 (0.002) | 0.023 (0.001) | 0.082 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | upper | 1 | 12 | 12 | 0.028 (0.002) | 0.023 (0.001) | 0.082 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | lower | 0 | 12 | 12 | -0.013 (0.002) | -0.018 (0.001) | 0.073 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | lower | 1 | 12 | 12 | -0.012 (0.002) | -0.016 (0.001) | 0.073 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | known | any | 12 | 12 | 0.004 (0.002) | 0.000 (0.000) | 0.064 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | upper | 0 | 12 | 12 | 0.021 (0.002) | 0.017 (0.001) | 0.063 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | upper | 1 | 12 | 12 | 0.020 (0.002) | 0.015 (0.001) | 0.062 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | lower | 0 | 12 | 12 | 0.014 (0.004) | 0.017 (0.003) | 0.140 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | lower | 1 | 12 | 12 | 0.012 (0.004) | 0.016 (0.003) | 0.141 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | known | any | 12 | 12 | -0.003 (0.002) | 0.000 (0.000) | 0.089 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | upper | 0 | 12 | 12 | -0.024 (0.002) | -0.021 (0.001) | 0.073 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | upper | 1 | 12 | 12 | -0.022 (0.002) | -0.019 (0.001) | 0.072 (0.001) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | lower | 0 | 12 | 12 | -0.031 (0.006) | -0.037 (0.004) | 0.238 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | lower | 1 | 12 | 12 | -0.031 (0.006) | -0.037 (0.004) | 0.238 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | known | any | 12 | 12 | 0.007 (0.005) | 0.000 (0.000) | 0.157 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | upper | 0 | 12 | 12 | 0.052 (0.004) | 0.045 (0.002) | 0.134 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | upper | 1 | 12 | 12 | 0.052 (0.004) | 0.045 (0.002) | 0.134 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | lower | 0 | 12 | 12 | -0.019 (0.004) | -0.023 (0.002) | 0.149 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | lower | 1 | 12 | 12 | -0.017 (0.004) | -0.022 (0.002) | 0.148 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | known | any | 12 | 12 | 0.004 (0.003) | 0.000 (0.000) | 0.106 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | upper | 0 | 12 | 12 | 0.035 (0.003) | 0.031 (0.001) | 0.095 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | upper | 1 | 12 | 12 | 0.033 (0.003) | 0.029 (0.001) | 0.095 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.7 | -0.5 | known | any | 12 | 12 | -0.023 (0.007) | 0.000 (0.000) | 0.254 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.7 | -0.5 | upper | 0 | 12 | 12 | -0.040 (0.003) | -0.017 (0.005) | 0.121 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.7 | -0.5 | upper | 1 | 12 | 12 | -0.038 (0.003) | -0.015 (0.005) | 0.119 (0.002) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | known | any | 12 | 12 | 0.027 (0.011) | 0.000 (0.000) | 0.400 (0.008) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | upper | 0 | 12 | 12 | 0.075 (0.005) | 0.048 (0.007) | 0.206 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | upper | 1 | 12 | 12 | 0.075 (0.005) | 0.048 (0.007) | 0.206 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | known | any | 12 | 12 | 0.008 (0.006) | 0.000 (0.000) | 0.224 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | upper | 0 | 12 | 12 | 0.043 (0.004) | 0.035 (0.004) | 0.132 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | upper | 1 | 12 | 12 | 0.040 (0.004) | 0.032 (0.004) | 0.132 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.6 | -0.5 | upper | 0 | 12 | 0 | -0.071 (0.008) |  | 0.309 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.6 | -0.5 | upper | 1 | 12 | 0 | -0.070 (0.008) |  | 0.307 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.6 | 0.0 | upper | 0 | 12 | 0 | 0.103 (0.012) |  | 0.477 (0.010) |
| noise-equalized Kelley score | equal reliability | 0.6 | 0.0 | upper | 1 | 12 | 0 | 0.103 (0.012) |  | 0.477 (0.010) |
| noise-equalized Kelley score | equal reliability | 0.6 | 0.5 | upper | 0 | 12 | 0 | 0.039 (0.007) |  | 0.253 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.6 | 0.5 | upper | 1 | 12 | 0 | 0.037 (0.007) |  | 0.255 (0.005) |
| Kelley score | common error variance | 0.9 | -0.5 | lower | 0 | 18 | 18 | 0.010 (0.001) | 0.012 (0.000) | 0.031 (0.001) |
| Kelley score | common error variance | 0.9 | -0.5 | lower | 1 | 18 | 18 | 0.009 (0.001) | 0.010 (0.000) | 0.031 (0.001) |
| Kelley score | common error variance | 0.9 | -0.5 | known | any | 18 | 18 | -0.002 (0.001) | 0.000 (0.000) | 0.028 (0.001) |
| Kelley score | common error variance | 0.9 | -0.5 | upper | 0 | 18 | 18 | -0.011 (0.001) | -0.010 (0.000) | 0.030 (0.001) |
| Kelley score | common error variance | 0.9 | -0.5 | upper | 1 | 18 | 18 | -0.010 (0.001) | -0.009 (0.000) | 0.030 (0.001) |
| Kelley score | common error variance | 0.9 | 0.0 | lower | 0 | 18 | 18 | -0.027 (0.002) | -0.030 (0.000) | 0.066 (0.002) |
| Kelley score | common error variance | 0.9 | 0.0 | lower | 1 | 18 | 18 | -0.027 (0.002) | -0.030 (0.000) | 0.066 (0.002) |
| Kelley score | common error variance | 0.9 | 0.0 | known | any | 18 | 18 | 0.003 (0.002) | 0.000 (0.000) | 0.058 (0.001) |
| Kelley score | common error variance | 0.9 | 0.0 | upper | 0 | 18 | 18 | 0.027 (0.002) | 0.024 (0.000) | 0.063 (0.001) |
| Kelley score | common error variance | 0.9 | 0.0 | upper | 1 | 18 | 18 | 0.027 (0.002) | 0.024 (0.000) | 0.063 (0.001) |
| Kelley score | common error variance | 0.9 | 0.5 | lower | 0 | 18 | 18 | -0.023 (0.002) | -0.025 (0.000) | 0.054 (0.001) |
| Kelley score | common error variance | 0.9 | 0.5 | lower | 1 | 18 | 18 | -0.021 (0.002) | -0.023 (0.000) | 0.053 (0.001) |
| Kelley score | common error variance | 0.9 | 0.5 | known | any | 18 | 18 | 0.002 (0.002) | 0.000 (0.000) | 0.046 (0.001) |
| Kelley score | common error variance | 0.9 | 0.5 | upper | 0 | 18 | 18 | 0.022 (0.002) | 0.020 (0.000) | 0.051 (0.001) |
| Kelley score | common error variance | 0.9 | 0.5 | upper | 1 | 18 | 18 | 0.020 (0.002) | 0.018 (0.000) | 0.050 (0.001) |
| Kelley score | common error variance | 0.8 | -0.5 | lower | 0 | 18 | 18 | 0.022 (0.001) | 0.026 (0.000) | 0.051 (0.001) |
| Kelley score | common error variance | 0.8 | -0.5 | lower | 1 | 18 | 18 | 0.019 (0.001) | 0.023 (0.000) | 0.050 (0.001) |
| Kelley score | common error variance | 0.8 | -0.5 | known | any | 18 | 18 | -0.004 (0.001) | 0.000 (0.000) | 0.042 (0.001) |
| Kelley score | common error variance | 0.8 | -0.5 | upper | 0 | 18 | 18 | -0.025 (0.001) | -0.021 (0.000) | 0.048 (0.001) |
| Kelley score | common error variance | 0.8 | -0.5 | upper | 1 | 18 | 18 | -0.023 (0.001) | -0.019 (0.000) | 0.048 (0.001) |
| Kelley score | common error variance | 0.8 | 0.0 | lower | 0 | 18 | 18 | -0.067 (0.003) | -0.070 (0.001) | 0.116 (0.003) |
| Kelley score | common error variance | 0.8 | 0.0 | lower | 1 | 18 | 18 | -0.067 (0.003) | -0.070 (0.001) | 0.116 (0.003) |
| Kelley score | common error variance | 0.8 | 0.0 | known | any | 18 | 18 | 0.003 (0.003) | 0.000 (0.000) | 0.086 (0.002) |
| Kelley score | common error variance | 0.8 | 0.0 | upper | 0 | 18 | 18 | 0.057 (0.003) | 0.054 (0.001) | 0.100 (0.002) |
| Kelley score | common error variance | 0.8 | 0.0 | upper | 1 | 18 | 18 | 0.057 (0.003) | 0.054 (0.001) | 0.100 (0.002) |
| Kelley score | common error variance | 0.8 | 0.5 | lower | 0 | 18 | 18 | -0.062 (0.003) | -0.061 (0.001) | 0.099 (0.003) |
| Kelley score | common error variance | 0.8 | 0.5 | lower | 1 | 18 | 18 | -0.057 (0.003) | -0.056 (0.001) | 0.095 (0.003) |
| Kelley score | common error variance | 0.8 | 0.5 | known | any | 18 | 18 | -0.001 (0.003) | 0.000 (0.000) | 0.069 (0.002) |
| Kelley score | common error variance | 0.8 | 0.5 | upper | 0 | 18 | 18 | 0.043 (0.002) | 0.044 (0.000) | 0.080 (0.002) |
| Kelley score | common error variance | 0.8 | 0.5 | upper | 1 | 18 | 18 | 0.040 (0.002) | 0.041 (0.000) | 0.079 (0.002) |
| Kelley score | common error variance | 0.7 | -0.5 | lower | 0 | 18 | 18 | 0.039 (0.002) | 0.045 (0.001) | 0.076 (0.001) |
| Kelley score | common error variance | 0.7 | -0.5 | lower | 1 | 18 | 18 | 0.032 (0.002) | 0.039 (0.001) | 0.075 (0.001) |
| Kelley score | common error variance | 0.7 | -0.5 | known | any | 18 | 18 | -0.007 (0.002) | 0.000 (0.000) | 0.057 (0.001) |
| Kelley score | common error variance | 0.7 | -0.5 | upper | 0 | 18 | 18 | -0.042 (0.002) | -0.035 (0.000) | 0.069 (0.001) |
| Kelley score | common error variance | 0.7 | -0.5 | upper | 1 | 18 | 18 | -0.039 (0.002) | -0.032 (0.000) | 0.067 (0.001) |
| Kelley score | common error variance | 0.7 | 0.0 | lower | 0 | 18 | 18 | -0.123 (0.005) | -0.126 (0.001) | 0.183 (0.004) |
| Kelley score | common error variance | 0.7 | 0.0 | lower | 1 | 18 | 18 | -0.123 (0.005) | -0.126 (0.001) | 0.183 (0.004) |
| Kelley score | common error variance | 0.7 | 0.0 | known | any | 18 | 18 | 0.004 (0.004) | 0.000 (0.000) | 0.114 (0.003) |
| Kelley score | common error variance | 0.7 | 0.0 | upper | 0 | 18 | 18 | 0.094 (0.004) | 0.090 (0.001) | 0.141 (0.003) |
| Kelley score | common error variance | 0.7 | 0.0 | upper | 1 | 18 | 18 | 0.094 (0.004) | 0.090 (0.001) | 0.141 (0.003) |
| Kelley score | common error variance | 0.7 | 0.5 | lower | 0 | 18 | 18 | -0.117 (0.004) | -0.112 (0.001) | 0.162 (0.004) |
| Kelley score | common error variance | 0.7 | 0.5 | lower | 1 | 18 | 18 | -0.108 (0.004) | -0.103 (0.001) | 0.153 (0.004) |
| Kelley score | common error variance | 0.7 | 0.5 | known | any | 18 | 18 | -0.005 (0.003) | 0.000 (0.000) | 0.092 (0.002) |
| Kelley score | common error variance | 0.7 | 0.5 | upper | 0 | 18 | 18 | 0.069 (0.003) | 0.074 (0.001) | 0.110 (0.002) |
| Kelley score | common error variance | 0.7 | 0.5 | upper | 1 | 18 | 18 | 0.064 (0.003) | 0.069 (0.001) | 0.108 (0.002) |
| Kelley score | common error variance | 0.6 | -0.5 | lower | 0 | 18 | 18 | 0.065 (0.003) | 0.074 (0.001) | 0.114 (0.002) |
| Kelley score | common error variance | 0.6 | -0.5 | lower | 1 | 18 | 18 | 0.051 (0.003) | 0.061 (0.001) | 0.112 (0.002) |
| Kelley score | common error variance | 0.6 | -0.5 | known | any | 18 | 18 | -0.010 (0.002) | 0.000 (0.000) | 0.075 (0.001) |
| Kelley score | common error variance | 0.6 | -0.5 | upper | 0 | 18 | 18 | -0.062 (0.002) | -0.052 (0.001) | 0.091 (0.002) |
| Kelley score | common error variance | 0.6 | -0.5 | upper | 1 | 18 | 18 | -0.058 (0.002) | -0.048 (0.001) | 0.089 (0.001) |
| Kelley score | common error variance | 0.6 | 0.0 | lower | 0 | 18 | 18 | -0.205 (0.007) | -0.210 (0.002) | 0.283 (0.007) |
| Kelley score | common error variance | 0.6 | 0.0 | lower | 1 | 18 | 18 | -0.205 (0.007) | -0.210 (0.002) | 0.283 (0.007) |
| Kelley score | common error variance | 0.6 | 0.0 | known | any | 18 | 18 | 0.005 (0.005) | 0.000 (0.000) | 0.147 (0.003) |
| Kelley score | common error variance | 0.6 | 0.0 | upper | 0 | 18 | 18 | 0.137 (0.004) | 0.132 (0.001) | 0.187 (0.004) |
| Kelley score | common error variance | 0.6 | 0.0 | upper | 1 | 18 | 18 | 0.137 (0.004) | 0.132 (0.001) | 0.187 (0.004) |
| Kelley score | common error variance | 0.6 | 0.5 | lower | 0 | 18 | 18 | -0.202 (0.006) | -0.194 (0.003) | 0.264 (0.009) |
| Kelley score | common error variance | 0.6 | 0.5 | lower | 1 | 18 | 18 | -0.183 (0.006) | -0.175 (0.002) | 0.245 (0.010) |
| Kelley score | common error variance | 0.6 | 0.5 | known | any | 18 | 18 | -0.009 (0.004) | 0.000 (0.000) | 0.117 (0.004) |
| Kelley score | common error variance | 0.6 | 0.5 | upper | 0 | 18 | 18 | 0.099 (0.003) | 0.107 (0.001) | 0.143 (0.003) |
| Kelley score | common error variance | 0.6 | 0.5 | upper | 1 | 18 | 18 | 0.093 (0.004) | 0.101 (0.001) | 0.139 (0.003) |
| Kelley score | equal reliability | 0.9 | -0.5 | lower | 0 | 18 | 18 | 0.012 (0.001) | 0.013 (0.000) | 0.032 (0.001) |
| Kelley score | equal reliability | 0.9 | -0.5 | lower | 1 | 18 | 18 | 0.011 (0.001) | 0.012 (0.000) | 0.032 (0.001) |
| Kelley score | equal reliability | 0.9 | -0.5 | known | any | 18 | 18 | -0.000 (0.001) | 0.000 (0.000) | 0.029 (0.000) |
| Kelley score | equal reliability | 0.9 | -0.5 | upper | 0 | 18 | 18 | -0.011 (0.001) | -0.010 (0.000) | 0.031 (0.001) |
| Kelley score | equal reliability | 0.9 | -0.5 | upper | 1 | 18 | 18 | -0.010 (0.001) | -0.010 (0.000) | 0.031 (0.001) |
| Kelley score | equal reliability | 0.9 | 0.0 | lower | 0 | 18 | 18 | -0.028 (0.002) | -0.031 (0.000) | 0.066 (0.002) |
| Kelley score | equal reliability | 0.9 | 0.0 | lower | 1 | 18 | 18 | -0.028 (0.002) | -0.031 (0.000) | 0.066 (0.002) |
| Kelley score | equal reliability | 0.9 | 0.0 | known | any | 18 | 18 | 0.003 (0.002) | 0.000 (0.000) | 0.058 (0.001) |
| Kelley score | equal reliability | 0.9 | 0.0 | upper | 0 | 18 | 18 | 0.028 (0.002) | 0.025 (0.000) | 0.063 (0.001) |
| Kelley score | equal reliability | 0.9 | 0.0 | upper | 1 | 18 | 18 | 0.028 (0.002) | 0.025 (0.000) | 0.063 (0.001) |
| Kelley score | equal reliability | 0.9 | 0.5 | lower | 0 | 18 | 18 | -0.020 (0.002) | -0.024 (0.000) | 0.056 (0.001) |
| Kelley score | equal reliability | 0.9 | 0.5 | lower | 1 | 18 | 18 | -0.018 (0.002) | -0.022 (0.000) | 0.056 (0.001) |
| Kelley score | equal reliability | 0.9 | 0.5 | known | any | 18 | 18 | 0.004 (0.002) | 0.000 (0.000) | 0.051 (0.001) |
| Kelley score | equal reliability | 0.9 | 0.5 | upper | 0 | 18 | 18 | 0.023 (0.002) | 0.019 (0.000) | 0.054 (0.001) |
| Kelley score | equal reliability | 0.9 | 0.5 | upper | 1 | 18 | 18 | 0.021 (0.002) | 0.017 (0.000) | 0.053 (0.001) |
| Kelley score | equal reliability | 0.8 | -0.5 | lower | 0 | 18 | 18 | 0.029 (0.001) | 0.029 (0.000) | 0.055 (0.001) |
| Kelley score | equal reliability | 0.8 | -0.5 | lower | 1 | 18 | 18 | 0.026 (0.001) | 0.026 (0.000) | 0.054 (0.001) |
| Kelley score | equal reliability | 0.8 | -0.5 | known | any | 18 | 18 | -0.001 (0.001) | 0.000 (0.000) | 0.046 (0.001) |
| Kelley score | equal reliability | 0.8 | -0.5 | upper | 0 | 18 | 18 | -0.024 (0.001) | -0.024 (0.000) | 0.051 (0.001) |
| Kelley score | equal reliability | 0.8 | -0.5 | upper | 1 | 18 | 18 | -0.022 (0.001) | -0.022 (0.000) | 0.050 (0.001) |
| Kelley score | equal reliability | 0.8 | 0.0 | lower | 0 | 18 | 18 | -0.067 (0.003) | -0.070 (0.001) | 0.116 (0.003) |
| Kelley score | equal reliability | 0.8 | 0.0 | lower | 1 | 18 | 18 | -0.067 (0.003) | -0.070 (0.001) | 0.116 (0.003) |
| Kelley score | equal reliability | 0.8 | 0.0 | known | any | 18 | 18 | 0.003 (0.003) | 0.000 (0.000) | 0.087 (0.002) |
| Kelley score | equal reliability | 0.8 | 0.0 | upper | 0 | 18 | 18 | 0.057 (0.003) | 0.054 (0.001) | 0.100 (0.002) |
| Kelley score | equal reliability | 0.8 | 0.0 | upper | 1 | 18 | 18 | 0.057 (0.003) | 0.054 (0.001) | 0.100 (0.002) |
| Kelley score | equal reliability | 0.8 | 0.5 | lower | 0 | 18 | 18 | -0.051 (0.003) | -0.055 (0.001) | 0.099 (0.003) |
| Kelley score | equal reliability | 0.8 | 0.5 | lower | 1 | 18 | 18 | -0.047 (0.003) | -0.051 (0.001) | 0.096 (0.003) |
| Kelley score | equal reliability | 0.8 | 0.5 | known | any | 18 | 18 | 0.004 (0.003) | 0.000 (0.000) | 0.077 (0.002) |
| Kelley score | equal reliability | 0.8 | 0.5 | upper | 0 | 18 | 18 | 0.045 (0.002) | 0.041 (0.000) | 0.084 (0.002) |
| Kelley score | equal reliability | 0.8 | 0.5 | upper | 1 | 18 | 18 | 0.042 (0.002) | 0.038 (0.000) | 0.082 (0.002) |
| Kelley score | equal reliability | 0.7 | -0.5 | lower | 0 | 18 | 18 | 0.051 (0.002) | 0.053 (0.001) | 0.084 (0.002) |
| Kelley score | equal reliability | 0.7 | -0.5 | lower | 1 | 18 | 18 | 0.046 (0.002) | 0.047 (0.001) | 0.081 (0.002) |
| Kelley score | equal reliability | 0.7 | -0.5 | known | any | 18 | 18 | -0.002 (0.002) | 0.000 (0.000) | 0.062 (0.001) |
| Kelley score | equal reliability | 0.7 | -0.5 | upper | 0 | 18 | 18 | -0.041 (0.002) | -0.039 (0.001) | 0.072 (0.001) |
| Kelley score | equal reliability | 0.7 | -0.5 | upper | 1 | 18 | 18 | -0.038 (0.002) | -0.036 (0.001) | 0.071 (0.001) |
| Kelley score | equal reliability | 0.7 | 0.0 | lower | 0 | 18 | 18 | -0.123 (0.005) | -0.128 (0.001) | 0.184 (0.005) |
| Kelley score | equal reliability | 0.7 | 0.0 | lower | 1 | 18 | 18 | -0.123 (0.005) | -0.128 (0.001) | 0.184 (0.005) |
| Kelley score | equal reliability | 0.7 | 0.0 | known | any | 18 | 18 | 0.005 (0.004) | 0.000 (0.000) | 0.114 (0.003) |
| Kelley score | equal reliability | 0.7 | 0.0 | upper | 0 | 18 | 18 | 0.094 (0.004) | 0.090 (0.001) | 0.142 (0.003) |
| Kelley score | equal reliability | 0.7 | 0.0 | upper | 1 | 18 | 18 | 0.094 (0.004) | 0.090 (0.001) | 0.142 (0.003) |
| Kelley score | equal reliability | 0.7 | 0.5 | lower | 0 | 18 | 18 | -0.097 (0.004) | -0.101 (0.001) | 0.155 (0.004) |
| Kelley score | equal reliability | 0.7 | 0.5 | lower | 1 | 18 | 18 | -0.089 (0.004) | -0.093 (0.001) | 0.149 (0.004) |
| Kelley score | equal reliability | 0.7 | 0.5 | known | any | 18 | 18 | 0.005 (0.003) | 0.000 (0.000) | 0.103 (0.003) |
| Kelley score | equal reliability | 0.7 | 0.5 | upper | 0 | 18 | 18 | 0.072 (0.003) | 0.067 (0.001) | 0.115 (0.002) |
| Kelley score | equal reliability | 0.7 | 0.5 | upper | 1 | 18 | 18 | 0.067 (0.003) | 0.063 (0.001) | 0.113 (0.002) |
| Kelley score | equal reliability | 0.6 | -0.5 | lower | 0 | 18 | 18 | 0.081 (0.003) | 0.082 (0.001) | 0.123 (0.002) |
| Kelley score | equal reliability | 0.6 | -0.5 | lower | 1 | 18 | 18 | 0.071 (0.003) | 0.072 (0.001) | 0.120 (0.002) |
| Kelley score | equal reliability | 0.6 | -0.5 | known | any | 18 | 18 | -0.001 (0.002) | 0.000 (0.000) | 0.081 (0.001) |
| Kelley score | equal reliability | 0.6 | -0.5 | upper | 0 | 18 | 18 | -0.059 (0.002) | -0.059 (0.001) | 0.094 (0.001) |
| Kelley score | equal reliability | 0.6 | -0.5 | upper | 1 | 18 | 18 | -0.056 (0.002) | -0.055 (0.001) | 0.092 (0.001) |
| Kelley score | equal reliability | 0.6 | 0.0 | lower | 0 | 18 | 18 | -0.206 (0.007) | -0.210 (0.002) | 0.285 (0.007) |
| Kelley score | equal reliability | 0.6 | 0.0 | lower | 1 | 18 | 18 | -0.206 (0.007) | -0.210 (0.002) | 0.285 (0.007) |
| Kelley score | equal reliability | 0.6 | 0.0 | known | any | 18 | 18 | 0.004 (0.005) | 0.000 (0.000) | 0.146 (0.003) |
| Kelley score | equal reliability | 0.6 | 0.0 | upper | 0 | 18 | 18 | 0.136 (0.004) | 0.133 (0.001) | 0.186 (0.003) |
| Kelley score | equal reliability | 0.6 | 0.0 | upper | 1 | 18 | 18 | 0.136 (0.004) | 0.133 (0.001) | 0.186 (0.003) |
| Kelley score | equal reliability | 0.6 | 0.5 | lower | 0 | 18 | 18 | -0.171 (0.006) | -0.174 (0.003) | 0.246 (0.010) |
| Kelley score | equal reliability | 0.6 | 0.5 | lower | 1 | 18 | 18 | -0.156 (0.006) | -0.160 (0.002) | 0.233 (0.010) |
| Kelley score | equal reliability | 0.6 | 0.5 | known | any | 18 | 18 | 0.004 (0.004) | 0.000 (0.000) | 0.130 (0.003) |
| Kelley score | equal reliability | 0.6 | 0.5 | upper | 0 | 18 | 18 | 0.101 (0.004) | 0.098 (0.001) | 0.147 (0.003) |
| Kelley score | equal reliability | 0.6 | 0.5 | upper | 1 | 18 | 18 | 0.096 (0.004) | 0.092 (0.001) | 0.144 (0.003) |

## score-varying d model: SE ratio and coverage

| method | err | ρ | a | assumed | g₂ | se_ratio_cov | se_ratio_corr | se_ratio_slope | coverage_cov | coverage_corr | coverage_slope |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | lower | 0 | 1.103 (0.020) | 1.402 (0.027) | 1.173 (0.021) | 0.943 (0.005) | 0.989 (0.002) | 0.963 (0.004) |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | lower | 1 | 1.104 (0.020) | 1.402 (0.027) | 1.173 (0.021) | 0.944 (0.005) | 0.989 (0.002) | 0.963 (0.004) |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | known | any | 1.124 (0.020) | 1.331 (0.024) | 1.169 (0.021) | 0.964 (0.004) | 0.988 (0.002) | 0.970 (0.004) |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | upper | 0 | 1.131 (0.020) | 1.263 (0.023) | 1.158 (0.021) | 0.945 (0.005) | 0.973 (0.004) | 0.953 (0.005) |
| noise-equalized Kelley score | common error variance | 0.9 | -0.5 | upper | 1 | 1.130 (0.020) | 1.262 (0.023) | 1.157 (0.021) | 0.945 (0.005) | 0.973 (0.004) | 0.953 (0.005) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | lower | 0 | 0.954 (0.021) | 1.022 (0.022) | 1.027 (0.022) | 0.915 (0.007) | 0.937 (0.005) | 0.938 (0.005) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | lower | 1 | 0.954 (0.021) | 1.022 (0.022) | 1.027 (0.022) | 0.915 (0.007) | 0.937 (0.005) | 0.938 (0.005) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | known | any | 0.970 (0.020) | 1.017 (0.021) | 1.017 (0.021) | 0.938 (0.006) | 0.949 (0.005) | 0.950 (0.005) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | upper | 0 | 0.976 (0.021) | 1.006 (0.022) | 1.004 (0.022) | 0.911 (0.007) | 0.920 (0.007) | 0.920 (0.007) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | upper | 1 | 0.976 (0.021) | 1.006 (0.022) | 1.004 (0.022) | 0.911 (0.007) | 0.920 (0.007) | 0.920 (0.007) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | lower | 0 | 0.907 (0.021) | 1.033 (0.024) | 0.968 (0.022) | 0.896 (0.007) | 0.927 (0.006) | 0.915 (0.007) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | lower | 1 | 0.906 (0.021) | 1.033 (0.024) | 0.967 (0.022) | 0.903 (0.007) | 0.932 (0.006) | 0.921 (0.007) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | known | any | 0.924 (0.020) | 1.011 (0.022) | 0.962 (0.021) | 0.929 (0.006) | 0.948 (0.005) | 0.939 (0.006) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | upper | 0 | 0.930 (0.021) | 0.985 (0.022) | 0.952 (0.021) | 0.885 (0.008) | 0.902 (0.008) | 0.892 (0.008) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | upper | 1 | 0.930 (0.021) | 0.986 (0.022) | 0.953 (0.021) | 0.891 (0.008) | 0.908 (0.007) | 0.898 (0.008) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | lower | 0 | 0.918 (0.016) | 1.548 (0.030) | 1.106 (0.019) | 0.869 (0.007) | 0.988 (0.002) | 0.951 (0.005) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | lower | 1 | 0.921 (0.016) | 1.547 (0.030) | 1.107 (0.019) | 0.872 (0.007) | 0.988 (0.002) | 0.952 (0.004) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | known | any | 1.003 (0.017) | 1.456 (0.028) | 1.118 (0.020) | 0.941 (0.005) | 0.989 (0.001) | 0.970 (0.004) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | upper | 0 | 1.047 (0.019) | 1.347 (0.025) | 1.114 (0.020) | 0.907 (0.007) | 0.978 (0.003) | 0.936 (0.005) |
| noise-equalized Kelley score | common error variance | 0.8 | -0.5 | upper | 1 | 1.046 (0.019) | 1.346 (0.025) | 1.113 (0.020) | 0.909 (0.007) | 0.980 (0.003) | 0.938 (0.005) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | lower | 0 | 0.828 (0.016) | 0.996 (0.020) | 1.021 (0.020) | 0.842 (0.008) | 0.927 (0.006) | 0.936 (0.005) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | lower | 1 | 0.828 (0.016) | 0.996 (0.020) | 1.021 (0.020) | 0.842 (0.008) | 0.927 (0.006) | 0.936 (0.005) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | known | any | 0.906 (0.018) | 1.021 (0.021) | 1.023 (0.021) | 0.923 (0.006) | 0.955 (0.005) | 0.954 (0.005) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | upper | 0 | 0.948 (0.020) | 1.023 (0.021) | 1.016 (0.021) | 0.870 (0.009) | 0.898 (0.007) | 0.895 (0.008) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | upper | 1 | 0.948 (0.020) | 1.023 (0.021) | 1.016 (0.021) | 0.870 (0.009) | 0.898 (0.007) | 0.895 (0.008) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | lower | 0 | 0.776 (0.018) | 1.070 (0.024) | 0.953 (0.021) | 0.795 (0.010) | 0.905 (0.007) | 0.883 (0.007) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | lower | 1 | 0.773 (0.018) | 1.070 (0.024) | 0.951 (0.021) | 0.806 (0.010) | 0.915 (0.006) | 0.895 (0.007) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | known | any | 0.852 (0.019) | 1.065 (0.023) | 0.955 (0.021) | 0.905 (0.007) | 0.956 (0.005) | 0.938 (0.006) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | upper | 0 | 0.892 (0.019) | 1.032 (0.022) | 0.949 (0.020) | 0.821 (0.010) | 0.863 (0.009) | 0.839 (0.010) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | upper | 1 | 0.893 (0.019) | 1.033 (0.022) | 0.949 (0.020) | 0.834 (0.010) | 0.878 (0.008) | 0.853 (0.009) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | lower | 0 | 1.043 (0.019) | 1.135 (0.021) | 1.088 (0.020) | 0.954 (0.005) | 0.966 (0.004) | 0.962 (0.004) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | lower | 1 | 1.043 (0.019) | 1.132 (0.021) | 1.086 (0.019) | 0.958 (0.004) | 0.969 (0.004) | 0.963 (0.004) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | known | any | 0.840 (0.015) | 1.625 (0.035) | 1.104 (0.021) | 0.858 (0.008) | 0.988 (0.002) | 0.957 (0.004) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | upper | 0 | 0.978 (0.017) | 1.487 (0.028) | 1.104 (0.019) | 0.864 (0.008) | 0.979 (0.003) | 0.925 (0.006) |
| noise-equalized Kelley score | common error variance | 0.7 | -0.5 | upper | 1 | 0.975 (0.017) | 1.488 (0.029) | 1.102 (0.019) | 0.865 (0.008) | 0.982 (0.002) | 0.926 (0.006) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | lower | 0 | 0.965 (0.023) | 1.000 (0.024) | 1.007 (0.025) | 0.916 (0.008) | 0.928 (0.007) | 0.932 (0.007) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | lower | 1 | 0.965 (0.023) | 1.000 (0.024) | 1.007 (0.025) | 0.916 (0.008) | 0.928 (0.007) | 0.932 (0.007) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | known | any | 0.774 (0.016) | 1.017 (0.021) | 1.039 (0.022) | 0.834 (0.009) | 0.952 (0.005) | 0.942 (0.005) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | upper | 0 | 0.896 (0.018) | 1.041 (0.021) | 1.023 (0.021) | 0.819 (0.010) | 0.881 (0.008) | 0.872 (0.008) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | upper | 1 | 0.896 (0.018) | 1.041 (0.021) | 1.023 (0.021) | 0.819 (0.010) | 0.881 (0.008) | 0.872 (0.008) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | lower | 0 | 0.856 (0.030) | 0.922 (0.032) | 0.874 (0.030) | 0.811 (0.013) | 0.847 (0.011) | 0.825 (0.012) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | lower | 1 | 0.854 (0.030) | 0.923 (0.033) | 0.873 (0.031) | 0.842 (0.012) | 0.873 (0.011) | 0.852 (0.011) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | known | any | 0.731 (0.017) | 1.154 (0.026) | 0.983 (0.022) | 0.822 (0.009) | 0.961 (0.004) | 0.923 (0.006) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | upper | 0 | 0.848 (0.019) | 1.122 (0.025) | 0.961 (0.021) | 0.751 (0.012) | 0.837 (0.009) | 0.792 (0.010) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | upper | 1 | 0.850 (0.019) | 1.122 (0.025) | 0.962 (0.021) | 0.774 (0.011) | 0.858 (0.008) | 0.814 (0.010) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | lower | 0 | 1.027 (0.019) | 1.143 (0.021) | 1.086 (0.020) | 0.955 (0.004) | 0.970 (0.003) | 0.964 (0.004) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | lower | 1 | 1.028 (0.019) | 1.142 (0.021) | 1.086 (0.020) | 0.956 (0.004) | 0.967 (0.004) | 0.963 (0.004) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | known | any | 1.058 (0.019) | 1.159 (0.022) | 1.100 (0.020) | 0.960 (0.004) | 0.975 (0.003) | 0.965 (0.004) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | upper | 0 | 0.862 (0.014) | 1.666 (0.034) | 1.133 (0.020) | 0.816 (0.008) | 0.979 (0.002) | 0.923 (0.005) |
| noise-equalized Kelley score | common error variance | 0.6 | -0.5 | upper | 1 | 0.856 (0.014) | 1.671 (0.034) | 1.131 (0.020) | 0.817 (0.008) | 0.983 (0.002) | 0.926 (0.005) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | lower | 0 | 0.991 (0.026) | 1.035 (0.028) | 1.045 (0.028) | 0.941 (0.006) | 0.953 (0.005) | 0.955 (0.005) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | lower | 1 | 0.991 (0.026) | 1.035 (0.028) | 1.045 (0.028) | 0.941 (0.006) | 0.953 (0.005) | 0.955 (0.005) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | known | any | 0.980 (0.021) | 1.017 (0.022) | 1.018 (0.022) | 0.943 (0.006) | 0.952 (0.005) | 0.951 (0.006) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | upper | 0 | 0.806 (0.014) | 1.082 (0.020) | 1.078 (0.020) | 0.755 (0.011) | 0.887 (0.007) | 0.859 (0.008) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | upper | 1 | 0.806 (0.014) | 1.082 (0.020) | 1.078 (0.020) | 0.755 (0.011) | 0.887 (0.007) | 0.859 (0.008) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | lower | 0 | 0.888 (0.039) | 0.994 (0.044) | 0.918 (0.040) | 0.901 (0.009) | 0.940 (0.007) | 0.914 (0.008) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | lower | 1 | 0.887 (0.040) | 0.996 (0.045) | 0.917 (0.041) | 0.907 (0.009) | 0.946 (0.007) | 0.921 (0.008) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | known | any | 0.874 (0.028) | 0.952 (0.031) | 0.892 (0.029) | 0.914 (0.009) | 0.940 (0.007) | 0.919 (0.008) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | upper | 0 | 0.769 (0.015) | 1.268 (0.026) | 1.031 (0.020) | 0.671 (0.012) | 0.833 (0.008) | 0.757 (0.011) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | upper | 1 | 0.775 (0.015) | 1.265 (0.026) | 1.031 (0.020) | 0.702 (0.012) | 0.859 (0.008) | 0.786 (0.010) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | lower | 0 | 1.027 (0.016) | 1.349 (0.023) | 1.107 (0.018) | 0.936 (0.005) | 0.985 (0.002) | 0.959 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | lower | 1 | 1.028 (0.016) | 1.349 (0.023) | 1.108 (0.018) | 0.936 (0.005) | 0.985 (0.002) | 0.959 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | known | any | 1.061 (0.018) | 1.292 (0.022) | 1.115 (0.019) | 0.958 (0.004) | 0.985 (0.002) | 0.969 (0.003) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | upper | 0 | 1.067 (0.017) | 1.215 (0.020) | 1.100 (0.018) | 0.942 (0.005) | 0.974 (0.003) | 0.952 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.9 | -0.5 | upper | 1 | 1.066 (0.017) | 1.215 (0.020) | 1.099 (0.018) | 0.943 (0.005) | 0.974 (0.003) | 0.953 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | lower | 0 | 0.947 (0.017) | 1.024 (0.019) | 1.028 (0.019) | 0.925 (0.006) | 0.952 (0.004) | 0.951 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | lower | 1 | 0.947 (0.017) | 1.024 (0.019) | 1.028 (0.019) | 0.925 (0.006) | 0.952 (0.004) | 0.951 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | known | any | 0.965 (0.019) | 1.020 (0.021) | 1.020 (0.021) | 0.944 (0.005) | 0.955 (0.005) | 0.956 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | upper | 0 | 0.971 (0.017) | 1.006 (0.018) | 1.004 (0.018) | 0.926 (0.006) | 0.935 (0.005) | 0.935 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | upper | 1 | 0.971 (0.017) | 1.006 (0.018) | 1.004 (0.018) | 0.926 (0.006) | 0.935 (0.005) | 0.935 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | lower | 0 | 0.880 (0.018) | 1.022 (0.021) | 0.944 (0.020) | 0.911 (0.006) | 0.949 (0.005) | 0.933 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | lower | 1 | 0.879 (0.018) | 1.022 (0.021) | 0.944 (0.020) | 0.911 (0.006) | 0.950 (0.005) | 0.933 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | known | any | 0.902 (0.019) | 1.004 (0.021) | 0.944 (0.020) | 0.924 (0.006) | 0.949 (0.005) | 0.937 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | upper | 0 | 0.908 (0.017) | 0.974 (0.019) | 0.933 (0.018) | 0.911 (0.007) | 0.929 (0.006) | 0.919 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | upper | 1 | 0.909 (0.017) | 0.974 (0.019) | 0.934 (0.018) | 0.913 (0.007) | 0.931 (0.006) | 0.920 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | lower | 0 | 0.856 (0.013) | 1.518 (0.029) | 1.061 (0.017) | 0.864 (0.007) | 0.984 (0.002) | 0.946 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | lower | 1 | 0.858 (0.013) | 1.517 (0.028) | 1.062 (0.017) | 0.865 (0.007) | 0.984 (0.002) | 0.947 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | known | any | 0.955 (0.016) | 1.437 (0.026) | 1.084 (0.019) | 0.935 (0.005) | 0.986 (0.002) | 0.966 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | upper | 0 | 1.021 (0.017) | 1.350 (0.023) | 1.099 (0.018) | 0.905 (0.006) | 0.978 (0.003) | 0.934 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.8 | -0.5 | upper | 1 | 1.019 (0.017) | 1.350 (0.023) | 1.098 (0.018) | 0.906 (0.006) | 0.979 (0.003) | 0.936 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | lower | 0 | 0.819 (0.014) | 1.000 (0.018) | 1.026 (0.019) | 0.857 (0.007) | 0.939 (0.005) | 0.946 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | lower | 1 | 0.819 (0.014) | 1.000 (0.018) | 1.026 (0.019) | 0.857 (0.007) | 0.939 (0.005) | 0.946 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | known | any | 0.901 (0.019) | 1.028 (0.022) | 1.031 (0.022) | 0.922 (0.006) | 0.958 (0.004) | 0.956 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | upper | 0 | 0.955 (0.018) | 1.040 (0.020) | 1.034 (0.020) | 0.896 (0.007) | 0.925 (0.006) | 0.923 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | upper | 1 | 0.955 (0.018) | 1.040 (0.020) | 1.034 (0.020) | 0.896 (0.007) | 0.925 (0.006) | 0.923 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | lower | 0 | 0.779 (0.019) | 1.111 (0.026) | 0.967 (0.023) | 0.851 (0.008) | 0.965 (0.004) | 0.938 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | lower | 1 | 0.777 (0.019) | 1.111 (0.027) | 0.966 (0.023) | 0.850 (0.008) | 0.964 (0.004) | 0.938 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | known | any | 0.848 (0.021) | 1.088 (0.026) | 0.956 (0.023) | 0.903 (0.007) | 0.960 (0.004) | 0.936 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | upper | 0 | 0.894 (0.019) | 1.058 (0.022) | 0.957 (0.020) | 0.882 (0.008) | 0.933 (0.006) | 0.904 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | upper | 1 | 0.895 (0.019) | 1.058 (0.022) | 0.957 (0.020) | 0.885 (0.008) | 0.935 (0.006) | 0.906 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.7 | -0.5 | known | any | 0.810 (0.014) | 1.618 (0.033) | 1.086 (0.020) | 0.846 (0.008) | 0.984 (0.002) | 0.949 (0.004) |
| noise-equalized Kelley score | equal reliability | 0.7 | -0.5 | upper | 0 | 0.947 (0.014) | 1.483 (0.025) | 1.086 (0.017) | 0.865 (0.008) | 0.983 (0.002) | 0.924 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.7 | -0.5 | upper | 1 | 0.944 (0.014) | 1.484 (0.025) | 1.084 (0.017) | 0.864 (0.008) | 0.983 (0.002) | 0.923 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | known | any | 0.800 (0.013) | 1.054 (0.018) | 1.078 (0.018) | 0.831 (0.008) | 0.955 (0.004) | 0.941 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | upper | 0 | 0.911 (0.016) | 1.066 (0.019) | 1.050 (0.018) | 0.865 (0.008) | 0.923 (0.006) | 0.917 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | upper | 1 | 0.911 (0.016) | 1.066 (0.019) | 1.050 (0.018) | 0.865 (0.008) | 0.923 (0.006) | 0.917 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | known | any | 0.773 (0.014) | 1.244 (0.023) | 1.036 (0.019) | 0.830 (0.009) | 0.982 (0.002) | 0.931 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | upper | 0 | 0.862 (0.018) | 1.165 (0.024) | 0.979 (0.021) | 0.868 (0.008) | 0.953 (0.005) | 0.906 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | upper | 1 | 0.864 (0.018) | 1.164 (0.024) | 0.980 (0.021) | 0.870 (0.008) | 0.955 (0.004) | 0.908 (0.007) |
| noise-equalized Kelley score | equal reliability | 0.6 | -0.5 | upper | 0 | 0.827 (0.014) | 1.633 (0.032) | 1.109 (0.019) | 0.815 (0.009) | 0.984 (0.002) | 0.925 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.6 | -0.5 | upper | 1 | 0.821 (0.014) | 1.639 (0.032) | 1.109 (0.019) | 0.811 (0.008) | 0.984 (0.002) | 0.923 (0.005) |
| noise-equalized Kelley score | equal reliability | 0.6 | 0.0 | upper | 0 | 0.813 (0.014) | 1.092 (0.019) | 1.097 (0.019) | 0.807 (0.009) | 0.938 (0.005) | 0.913 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.6 | 0.0 | upper | 1 | 0.813 (0.014) | 1.092 (0.019) | 1.097 (0.019) | 0.807 (0.009) | 0.938 (0.005) | 0.913 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.6 | 0.5 | upper | 0 | 0.794 (0.014) | 1.329 (0.025) | 1.065 (0.019) | 0.815 (0.009) | 0.982 (0.002) | 0.908 (0.006) |
| noise-equalized Kelley score | equal reliability | 0.6 | 0.5 | upper | 1 | 0.799 (0.014) | 1.326 (0.025) | 1.065 (0.019) | 0.819 (0.009) | 0.982 (0.002) | 0.909 (0.006) |
| Kelley score | common error variance | 0.9 | -0.5 | lower | 0 | 1.126 (0.020) | 1.324 (0.025) | 1.174 (0.021) | 0.949 (0.005) | 0.984 (0.002) | 0.962 (0.004) |
| Kelley score | common error variance | 0.9 | -0.5 | lower | 1 | 1.127 (0.020) | 1.324 (0.024) | 1.175 (0.021) | 0.950 (0.005) | 0.985 (0.002) | 0.963 (0.004) |
| Kelley score | common error variance | 0.9 | -0.5 | known | any | 1.132 (0.020) | 1.271 (0.023) | 1.164 (0.021) | 0.965 (0.004) | 0.985 (0.003) | 0.971 (0.004) |
| Kelley score | common error variance | 0.9 | -0.5 | upper | 0 | 1.155 (0.020) | 1.247 (0.022) | 1.175 (0.021) | 0.950 (0.005) | 0.971 (0.004) | 0.955 (0.004) |
| Kelley score | common error variance | 0.9 | -0.5 | upper | 1 | 1.154 (0.020) | 1.246 (0.022) | 1.174 (0.021) | 0.951 (0.005) | 0.971 (0.004) | 0.955 (0.004) |
| Kelley score | common error variance | 0.9 | 0.0 | lower | 0 | 0.969 (0.022) | 1.015 (0.023) | 1.018 (0.023) | 0.914 (0.007) | 0.929 (0.007) | 0.931 (0.007) |
| Kelley score | common error variance | 0.9 | 0.0 | lower | 1 | 0.969 (0.022) | 1.015 (0.023) | 1.018 (0.023) | 0.914 (0.007) | 0.929 (0.007) | 0.931 (0.007) |
| Kelley score | common error variance | 0.9 | 0.0 | known | any | 0.978 (0.021) | 1.010 (0.022) | 1.011 (0.022) | 0.945 (0.006) | 0.953 (0.005) | 0.953 (0.005) |
| Kelley score | common error variance | 0.9 | 0.0 | upper | 0 | 0.996 (0.022) | 1.017 (0.022) | 1.016 (0.022) | 0.918 (0.007) | 0.924 (0.007) | 0.923 (0.007) |
| Kelley score | common error variance | 0.9 | 0.0 | upper | 1 | 0.996 (0.022) | 1.017 (0.022) | 1.016 (0.022) | 0.918 (0.007) | 0.924 (0.007) | 0.923 (0.007) |
| Kelley score | common error variance | 0.9 | 0.5 | lower | 0 | 0.914 (0.022) | 0.996 (0.023) | 0.951 (0.022) | 0.891 (0.008) | 0.920 (0.007) | 0.905 (0.008) |
| Kelley score | common error variance | 0.9 | 0.5 | lower | 1 | 0.914 (0.022) | 0.996 (0.023) | 0.951 (0.022) | 0.897 (0.008) | 0.925 (0.007) | 0.911 (0.008) |
| Kelley score | common error variance | 0.9 | 0.5 | known | any | 0.927 (0.021) | 0.986 (0.022) | 0.952 (0.022) | 0.932 (0.007) | 0.946 (0.006) | 0.939 (0.006) |
| Kelley score | common error variance | 0.9 | 0.5 | upper | 0 | 0.936 (0.022) | 0.975 (0.023) | 0.951 (0.022) | 0.897 (0.008) | 0.907 (0.008) | 0.901 (0.008) |
| Kelley score | common error variance | 0.9 | 0.5 | upper | 1 | 0.937 (0.022) | 0.975 (0.023) | 0.952 (0.022) | 0.903 (0.008) | 0.915 (0.007) | 0.908 (0.008) |
| Kelley score | common error variance | 0.8 | -0.5 | lower | 0 | 1.045 (0.018) | 1.373 (0.025) | 1.138 (0.020) | 0.917 (0.006) | 0.982 (0.002) | 0.945 (0.005) |
| Kelley score | common error variance | 0.8 | -0.5 | lower | 1 | 1.048 (0.018) | 1.373 (0.025) | 1.140 (0.020) | 0.922 (0.006) | 0.986 (0.002) | 0.950 (0.004) |
| Kelley score | common error variance | 0.8 | -0.5 | known | any | 1.069 (0.019) | 1.318 (0.024) | 1.131 (0.020) | 0.957 (0.004) | 0.988 (0.002) | 0.972 (0.003) |
| Kelley score | common error variance | 0.8 | -0.5 | upper | 0 | 1.084 (0.019) | 1.259 (0.023) | 1.124 (0.020) | 0.904 (0.007) | 0.961 (0.004) | 0.921 (0.006) |
| Kelley score | common error variance | 0.8 | -0.5 | upper | 1 | 1.082 (0.019) | 1.258 (0.023) | 1.122 (0.020) | 0.905 (0.007) | 0.963 (0.004) | 0.922 (0.006) |
| Kelley score | common error variance | 0.8 | 0.0 | lower | 0 | 0.930 (0.022) | 1.011 (0.024) | 1.023 (0.024) | 0.861 (0.009) | 0.895 (0.008) | 0.900 (0.008) |
| Kelley score | common error variance | 0.8 | 0.0 | lower | 1 | 0.930 (0.022) | 1.011 (0.024) | 1.023 (0.024) | 0.861 (0.009) | 0.895 (0.008) | 0.900 (0.008) |
| Kelley score | common error variance | 0.8 | 0.0 | known | any | 0.960 (0.021) | 1.021 (0.023) | 1.022 (0.023) | 0.936 (0.006) | 0.955 (0.005) | 0.955 (0.005) |
| Kelley score | common error variance | 0.8 | 0.0 | upper | 0 | 0.980 (0.021) | 1.023 (0.022) | 1.019 (0.022) | 0.873 (0.009) | 0.891 (0.008) | 0.889 (0.008) |
| Kelley score | common error variance | 0.8 | 0.0 | upper | 1 | 0.980 (0.021) | 1.023 (0.022) | 1.019 (0.022) | 0.873 (0.009) | 0.891 (0.008) | 0.889 (0.008) |
| Kelley score | common error variance | 0.8 | 0.5 | lower | 0 | 0.856 (0.024) | 0.994 (0.028) | 0.927 (0.026) | 0.804 (0.011) | 0.861 (0.009) | 0.839 (0.010) |
| Kelley score | common error variance | 0.8 | 0.5 | lower | 1 | 0.854 (0.024) | 0.994 (0.028) | 0.926 (0.026) | 0.819 (0.011) | 0.877 (0.009) | 0.855 (0.010) |
| Kelley score | common error variance | 0.8 | 0.5 | known | any | 0.890 (0.022) | 1.000 (0.025) | 0.938 (0.023) | 0.919 (0.007) | 0.948 (0.006) | 0.935 (0.006) |
| Kelley score | common error variance | 0.8 | 0.5 | upper | 0 | 0.912 (0.022) | 0.991 (0.024) | 0.942 (0.023) | 0.836 (0.010) | 0.864 (0.009) | 0.846 (0.009) |
| Kelley score | common error variance | 0.8 | 0.5 | upper | 1 | 0.913 (0.022) | 0.992 (0.024) | 0.942 (0.022) | 0.850 (0.010) | 0.877 (0.009) | 0.861 (0.009) |
| Kelley score | common error variance | 0.7 | -0.5 | lower | 0 | 0.992 (0.017) | 1.398 (0.025) | 1.127 (0.020) | 0.877 (0.007) | 0.975 (0.002) | 0.924 (0.005) |
| Kelley score | common error variance | 0.7 | -0.5 | lower | 1 | 0.998 (0.017) | 1.395 (0.025) | 1.129 (0.019) | 0.890 (0.007) | 0.982 (0.002) | 0.935 (0.005) |
| Kelley score | common error variance | 0.7 | -0.5 | known | any | 1.029 (0.018) | 1.365 (0.025) | 1.122 (0.020) | 0.941 (0.005) | 0.989 (0.002) | 0.965 (0.004) |
| Kelley score | common error variance | 0.7 | -0.5 | upper | 0 | 1.040 (0.019) | 1.289 (0.023) | 1.098 (0.020) | 0.850 (0.008) | 0.945 (0.005) | 0.879 (0.007) |
| Kelley score | common error variance | 0.7 | -0.5 | upper | 1 | 1.037 (0.019) | 1.288 (0.024) | 1.095 (0.020) | 0.853 (0.008) | 0.950 (0.005) | 0.883 (0.007) |
| Kelley score | common error variance | 0.7 | 0.0 | lower | 0 | 0.892 (0.021) | 0.995 (0.023) | 1.023 (0.024) | 0.794 (0.011) | 0.850 (0.010) | 0.861 (0.009) |
| Kelley score | common error variance | 0.7 | 0.0 | lower | 1 | 0.892 (0.021) | 0.995 (0.023) | 1.023 (0.024) | 0.794 (0.011) | 0.850 (0.010) | 0.861 (0.009) |
| Kelley score | common error variance | 0.7 | 0.0 | known | any | 0.932 (0.020) | 1.020 (0.022) | 1.023 (0.022) | 0.928 (0.006) | 0.954 (0.005) | 0.955 (0.005) |
| Kelley score | common error variance | 0.7 | 0.0 | upper | 0 | 0.951 (0.021) | 1.017 (0.022) | 1.007 (0.022) | 0.819 (0.010) | 0.851 (0.009) | 0.846 (0.010) |
| Kelley score | common error variance | 0.7 | 0.0 | upper | 1 | 0.951 (0.021) | 1.017 (0.022) | 1.007 (0.022) | 0.819 (0.010) | 0.851 (0.009) | 0.846 (0.010) |
| Kelley score | common error variance | 0.7 | 0.5 | lower | 0 | 0.806 (0.025) | 0.976 (0.029) | 0.906 (0.027) | 0.700 (0.013) | 0.802 (0.011) | 0.768 (0.012) |
| Kelley score | common error variance | 0.7 | 0.5 | lower | 1 | 0.801 (0.025) | 0.976 (0.030) | 0.904 (0.028) | 0.723 (0.013) | 0.822 (0.011) | 0.792 (0.011) |
| Kelley score | common error variance | 0.7 | 0.5 | known | any | 0.858 (0.022) | 1.014 (0.025) | 0.928 (0.023) | 0.904 (0.008) | 0.950 (0.006) | 0.931 (0.007) |
| Kelley score | common error variance | 0.7 | 0.5 | upper | 0 | 0.888 (0.021) | 1.011 (0.024) | 0.931 (0.022) | 0.774 (0.011) | 0.819 (0.009) | 0.789 (0.010) |
| Kelley score | common error variance | 0.7 | 0.5 | upper | 1 | 0.890 (0.021) | 1.011 (0.024) | 0.933 (0.022) | 0.795 (0.011) | 0.839 (0.009) | 0.811 (0.010) |
| Kelley score | common error variance | 0.6 | -0.5 | lower | 0 | 0.956 (0.016) | 1.392 (0.026) | 1.129 (0.020) | 0.838 (0.008) | 0.966 (0.003) | 0.913 (0.006) |
| Kelley score | common error variance | 0.6 | -0.5 | lower | 1 | 0.968 (0.015) | 1.387 (0.025) | 1.134 (0.019) | 0.861 (0.007) | 0.977 (0.002) | 0.929 (0.005) |
| Kelley score | common error variance | 0.6 | -0.5 | known | any | 0.982 (0.017) | 1.383 (0.025) | 1.101 (0.019) | 0.926 (0.005) | 0.987 (0.002) | 0.961 (0.004) |
| Kelley score | common error variance | 0.6 | -0.5 | upper | 0 | 1.019 (0.019) | 1.341 (0.026) | 1.095 (0.020) | 0.792 (0.009) | 0.940 (0.006) | 0.837 (0.009) |
| Kelley score | common error variance | 0.6 | -0.5 | upper | 1 | 1.013 (0.019) | 1.340 (0.026) | 1.090 (0.021) | 0.796 (0.009) | 0.943 (0.005) | 0.838 (0.008) |
| Kelley score | common error variance | 0.6 | 0.0 | lower | 0 | 0.862 (0.021) | 0.975 (0.024) | 1.028 (0.025) | 0.731 (0.012) | 0.802 (0.010) | 0.831 (0.010) |
| Kelley score | common error variance | 0.6 | 0.0 | lower | 1 | 0.862 (0.021) | 0.975 (0.024) | 1.028 (0.025) | 0.731 (0.012) | 0.802 (0.010) | 0.831 (0.010) |
| Kelley score | common error variance | 0.6 | 0.0 | known | any | 0.899 (0.019) | 1.011 (0.022) | 1.015 (0.022) | 0.918 (0.007) | 0.953 (0.005) | 0.954 (0.005) |
| Kelley score | common error variance | 0.6 | 0.0 | upper | 0 | 0.940 (0.020) | 1.033 (0.022) | 1.013 (0.022) | 0.747 (0.012) | 0.801 (0.011) | 0.789 (0.011) |
| Kelley score | common error variance | 0.6 | 0.0 | upper | 1 | 0.940 (0.020) | 1.033 (0.022) | 1.013 (0.022) | 0.747 (0.012) | 0.801 (0.011) | 0.789 (0.011) |
| Kelley score | common error variance | 0.6 | 0.5 | lower | 0 | 0.752 (0.037) | 0.931 (0.044) | 0.877 (0.041) | 0.601 (0.013) | 0.727 (0.012) | 0.699 (0.012) |
| Kelley score | common error variance | 0.6 | 0.5 | lower | 1 | 0.743 (0.040) | 0.929 (0.047) | 0.873 (0.044) | 0.631 (0.014) | 0.760 (0.012) | 0.730 (0.012) |
| Kelley score | common error variance | 0.6 | 0.5 | known | any | 0.829 (0.023) | 1.025 (0.029) | 0.919 (0.025) | 0.890 (0.008) | 0.952 (0.005) | 0.928 (0.006) |
| Kelley score | common error variance | 0.6 | 0.5 | upper | 0 | 0.881 (0.021) | 1.054 (0.025) | 0.938 (0.022) | 0.693 (0.012) | 0.770 (0.010) | 0.718 (0.011) |
| Kelley score | common error variance | 0.6 | 0.5 | upper | 1 | 0.884 (0.021) | 1.053 (0.025) | 0.939 (0.022) | 0.727 (0.012) | 0.798 (0.010) | 0.752 (0.011) |
| Kelley score | equal reliability | 0.9 | -0.5 | lower | 0 | 1.114 (0.020) | 1.251 (0.022) | 1.153 (0.020) | 0.948 (0.005) | 0.975 (0.003) | 0.958 (0.004) |
| Kelley score | equal reliability | 0.9 | -0.5 | lower | 1 | 1.116 (0.020) | 1.253 (0.022) | 1.155 (0.020) | 0.951 (0.004) | 0.978 (0.003) | 0.961 (0.004) |
| Kelley score | equal reliability | 0.9 | -0.5 | known | any | 1.131 (0.020) | 1.222 (0.022) | 1.156 (0.020) | 0.961 (0.004) | 0.976 (0.003) | 0.966 (0.004) |
| Kelley score | equal reliability | 0.9 | -0.5 | upper | 0 | 1.141 (0.020) | 1.197 (0.021) | 1.155 (0.020) | 0.933 (0.005) | 0.948 (0.004) | 0.937 (0.005) |
| Kelley score | equal reliability | 0.9 | -0.5 | upper | 1 | 1.140 (0.020) | 1.196 (0.021) | 1.154 (0.020) | 0.934 (0.005) | 0.949 (0.004) | 0.937 (0.004) |
| Kelley score | equal reliability | 0.9 | 0.0 | lower | 0 | 0.973 (0.021) | 1.009 (0.022) | 1.012 (0.022) | 0.913 (0.007) | 0.923 (0.007) | 0.924 (0.007) |
| Kelley score | equal reliability | 0.9 | 0.0 | lower | 1 | 0.973 (0.021) | 1.009 (0.022) | 1.012 (0.022) | 0.913 (0.007) | 0.923 (0.007) | 0.924 (0.007) |
| Kelley score | equal reliability | 0.9 | 0.0 | known | any | 0.987 (0.021) | 1.011 (0.021) | 1.011 (0.021) | 0.945 (0.005) | 0.953 (0.005) | 0.952 (0.005) |
| Kelley score | equal reliability | 0.9 | 0.0 | upper | 0 | 1.000 (0.022) | 1.015 (0.022) | 1.014 (0.022) | 0.919 (0.006) | 0.923 (0.006) | 0.923 (0.006) |
| Kelley score | equal reliability | 0.9 | 0.0 | upper | 1 | 1.000 (0.022) | 1.015 (0.022) | 1.014 (0.022) | 0.919 (0.006) | 0.923 (0.006) | 0.923 (0.006) |
| Kelley score | equal reliability | 0.9 | 0.5 | lower | 0 | 0.914 (0.021) | 0.974 (0.022) | 0.937 (0.022) | 0.881 (0.008) | 0.903 (0.007) | 0.890 (0.008) |
| Kelley score | equal reliability | 0.9 | 0.5 | lower | 1 | 0.914 (0.021) | 0.974 (0.023) | 0.937 (0.022) | 0.882 (0.008) | 0.904 (0.007) | 0.890 (0.008) |
| Kelley score | equal reliability | 0.9 | 0.5 | known | any | 0.931 (0.020) | 0.971 (0.021) | 0.945 (0.021) | 0.916 (0.006) | 0.929 (0.006) | 0.921 (0.006) |
| Kelley score | equal reliability | 0.9 | 0.5 | upper | 0 | 0.942 (0.021) | 0.966 (0.022) | 0.950 (0.022) | 0.895 (0.008) | 0.905 (0.007) | 0.898 (0.008) |
| Kelley score | equal reliability | 0.9 | 0.5 | upper | 1 | 0.942 (0.021) | 0.966 (0.022) | 0.950 (0.022) | 0.900 (0.008) | 0.910 (0.007) | 0.904 (0.007) |
| Kelley score | equal reliability | 0.8 | -0.5 | lower | 0 | 1.049 (0.019) | 1.312 (0.024) | 1.133 (0.020) | 0.905 (0.006) | 0.969 (0.003) | 0.931 (0.005) |
| Kelley score | equal reliability | 0.8 | -0.5 | lower | 1 | 1.054 (0.019) | 1.314 (0.023) | 1.137 (0.020) | 0.914 (0.006) | 0.974 (0.003) | 0.938 (0.005) |
| Kelley score | equal reliability | 0.8 | -0.5 | known | any | 1.070 (0.020) | 1.252 (0.023) | 1.122 (0.021) | 0.938 (0.004) | 0.973 (0.003) | 0.950 (0.004) |
| Kelley score | equal reliability | 0.8 | -0.5 | upper | 0 | 1.097 (0.019) | 1.214 (0.021) | 1.127 (0.020) | 0.879 (0.006) | 0.921 (0.005) | 0.892 (0.006) |
| Kelley score | equal reliability | 0.8 | -0.5 | upper | 1 | 1.094 (0.019) | 1.212 (0.021) | 1.125 (0.020) | 0.879 (0.006) | 0.921 (0.005) | 0.891 (0.006) |
| Kelley score | equal reliability | 0.8 | 0.0 | lower | 0 | 0.939 (0.022) | 1.009 (0.024) | 1.020 (0.024) | 0.861 (0.009) | 0.889 (0.008) | 0.893 (0.008) |
| Kelley score | equal reliability | 0.8 | 0.0 | lower | 1 | 0.939 (0.022) | 1.009 (0.024) | 1.020 (0.024) | 0.861 (0.009) | 0.889 (0.008) | 0.893 (0.008) |
| Kelley score | equal reliability | 0.8 | 0.0 | known | any | 0.962 (0.022) | 1.011 (0.023) | 1.011 (0.023) | 0.936 (0.006) | 0.949 (0.005) | 0.950 (0.005) |
| Kelley score | equal reliability | 0.8 | 0.0 | upper | 0 | 0.993 (0.022) | 1.025 (0.022) | 1.022 (0.022) | 0.878 (0.008) | 0.891 (0.008) | 0.890 (0.008) |
| Kelley score | equal reliability | 0.8 | 0.0 | upper | 1 | 0.993 (0.022) | 1.025 (0.022) | 1.022 (0.022) | 0.878 (0.008) | 0.891 (0.008) | 0.890 (0.008) |
| Kelley score | equal reliability | 0.8 | 0.5 | lower | 0 | 0.866 (0.024) | 0.981 (0.027) | 0.915 (0.025) | 0.804 (0.010) | 0.859 (0.008) | 0.834 (0.009) |
| Kelley score | equal reliability | 0.8 | 0.5 | lower | 1 | 0.865 (0.024) | 0.982 (0.027) | 0.915 (0.025) | 0.806 (0.009) | 0.862 (0.008) | 0.838 (0.009) |
| Kelley score | equal reliability | 0.8 | 0.5 | known | any | 0.899 (0.022) | 0.982 (0.025) | 0.929 (0.023) | 0.892 (0.007) | 0.923 (0.006) | 0.903 (0.007) |
| Kelley score | equal reliability | 0.8 | 0.5 | upper | 0 | 0.927 (0.022) | 0.981 (0.023) | 0.944 (0.022) | 0.841 (0.009) | 0.866 (0.009) | 0.848 (0.009) |
| Kelley score | equal reliability | 0.8 | 0.5 | upper | 1 | 0.927 (0.022) | 0.981 (0.023) | 0.944 (0.022) | 0.851 (0.009) | 0.877 (0.009) | 0.858 (0.009) |
| Kelley score | equal reliability | 0.7 | -0.5 | lower | 0 | 1.004 (0.018) | 1.366 (0.025) | 1.136 (0.020) | 0.852 (0.008) | 0.959 (0.004) | 0.909 (0.006) |
| Kelley score | equal reliability | 0.7 | -0.5 | lower | 1 | 1.012 (0.017) | 1.367 (0.024) | 1.141 (0.020) | 0.873 (0.007) | 0.967 (0.003) | 0.922 (0.006) |
| Kelley score | equal reliability | 0.7 | -0.5 | known | any | 1.035 (0.018) | 1.305 (0.023) | 1.116 (0.020) | 0.925 (0.005) | 0.977 (0.002) | 0.945 (0.004) |
| Kelley score | equal reliability | 0.7 | -0.5 | upper | 0 | 1.047 (0.018) | 1.228 (0.021) | 1.093 (0.019) | 0.817 (0.007) | 0.883 (0.006) | 0.833 (0.007) |
| Kelley score | equal reliability | 0.7 | -0.5 | upper | 1 | 1.043 (0.018) | 1.226 (0.021) | 1.090 (0.019) | 0.817 (0.007) | 0.885 (0.006) | 0.833 (0.007) |
| Kelley score | equal reliability | 0.7 | 0.0 | lower | 0 | 0.893 (0.021) | 0.990 (0.024) | 1.015 (0.024) | 0.793 (0.011) | 0.843 (0.009) | 0.856 (0.009) |
| Kelley score | equal reliability | 0.7 | 0.0 | lower | 1 | 0.893 (0.021) | 0.990 (0.024) | 1.015 (0.024) | 0.793 (0.011) | 0.843 (0.009) | 0.856 (0.009) |
| Kelley score | equal reliability | 0.7 | 0.0 | known | any | 0.939 (0.021) | 1.015 (0.023) | 1.016 (0.023) | 0.932 (0.006) | 0.951 (0.005) | 0.951 (0.005) |
| Kelley score | equal reliability | 0.7 | 0.0 | upper | 0 | 0.959 (0.020) | 1.011 (0.021) | 1.002 (0.021) | 0.817 (0.010) | 0.842 (0.010) | 0.839 (0.010) |
| Kelley score | equal reliability | 0.7 | 0.0 | upper | 1 | 0.959 (0.020) | 1.011 (0.021) | 1.002 (0.021) | 0.817 (0.010) | 0.842 (0.010) | 0.839 (0.010) |
| Kelley score | equal reliability | 0.7 | 0.5 | lower | 0 | 0.809 (0.024) | 0.967 (0.029) | 0.887 (0.026) | 0.729 (0.011) | 0.812 (0.009) | 0.776 (0.010) |
| Kelley score | equal reliability | 0.7 | 0.5 | lower | 1 | 0.807 (0.025) | 0.969 (0.030) | 0.887 (0.027) | 0.732 (0.011) | 0.816 (0.009) | 0.782 (0.010) |
| Kelley score | equal reliability | 0.7 | 0.5 | known | any | 0.870 (0.024) | 0.999 (0.027) | 0.918 (0.025) | 0.870 (0.008) | 0.922 (0.006) | 0.893 (0.007) |
| Kelley score | equal reliability | 0.7 | 0.5 | upper | 0 | 0.907 (0.021) | 0.997 (0.023) | 0.933 (0.022) | 0.780 (0.011) | 0.824 (0.010) | 0.793 (0.010) |
| Kelley score | equal reliability | 0.7 | 0.5 | upper | 1 | 0.908 (0.021) | 0.996 (0.023) | 0.933 (0.022) | 0.797 (0.010) | 0.842 (0.009) | 0.808 (0.010) |
| Kelley score | equal reliability | 0.6 | -0.5 | lower | 0 | 0.970 (0.016) | 1.381 (0.024) | 1.146 (0.019) | 0.802 (0.008) | 0.955 (0.003) | 0.893 (0.006) |
| Kelley score | equal reliability | 0.6 | -0.5 | lower | 1 | 0.981 (0.015) | 1.378 (0.023) | 1.151 (0.019) | 0.831 (0.008) | 0.965 (0.003) | 0.913 (0.006) |
| Kelley score | equal reliability | 0.6 | -0.5 | known | any | 0.994 (0.017) | 1.345 (0.024) | 1.105 (0.019) | 0.906 (0.005) | 0.979 (0.002) | 0.940 (0.004) |
| Kelley score | equal reliability | 0.6 | -0.5 | upper | 0 | 1.040 (0.019) | 1.295 (0.024) | 1.103 (0.020) | 0.756 (0.009) | 0.871 (0.006) | 0.786 (0.008) |
| Kelley score | equal reliability | 0.6 | -0.5 | upper | 1 | 1.033 (0.019) | 1.293 (0.024) | 1.097 (0.020) | 0.757 (0.008) | 0.872 (0.006) | 0.785 (0.008) |
| Kelley score | equal reliability | 0.6 | 0.0 | lower | 0 | 0.865 (0.022) | 0.976 (0.025) | 1.027 (0.026) | 0.725 (0.011) | 0.798 (0.010) | 0.826 (0.009) |
| Kelley score | equal reliability | 0.6 | 0.0 | lower | 1 | 0.865 (0.022) | 0.976 (0.025) | 1.027 (0.026) | 0.725 (0.011) | 0.798 (0.010) | 0.826 (0.009) |
| Kelley score | equal reliability | 0.6 | 0.0 | known | any | 0.909 (0.020) | 1.011 (0.022) | 1.012 (0.022) | 0.924 (0.006) | 0.954 (0.005) | 0.954 (0.005) |
| Kelley score | equal reliability | 0.6 | 0.0 | upper | 0 | 0.956 (0.021) | 1.032 (0.023) | 1.014 (0.023) | 0.757 (0.012) | 0.798 (0.011) | 0.790 (0.011) |
| Kelley score | equal reliability | 0.6 | 0.0 | upper | 1 | 0.956 (0.021) | 1.032 (0.023) | 1.014 (0.023) | 0.757 (0.012) | 0.798 (0.011) | 0.790 (0.011) |
| Kelley score | equal reliability | 0.6 | 0.5 | lower | 0 | 0.749 (0.039) | 0.928 (0.047) | 0.857 (0.043) | 0.655 (0.011) | 0.765 (0.010) | 0.732 (0.011) |
| Kelley score | equal reliability | 0.6 | 0.5 | lower | 1 | 0.742 (0.042) | 0.928 (0.051) | 0.854 (0.046) | 0.659 (0.011) | 0.771 (0.009) | 0.738 (0.010) |
| Kelley score | equal reliability | 0.6 | 0.5 | known | any | 0.842 (0.024) | 1.018 (0.029) | 0.908 (0.026) | 0.851 (0.008) | 0.924 (0.006) | 0.885 (0.007) |
| Kelley score | equal reliability | 0.6 | 0.5 | upper | 0 | 0.902 (0.023) | 1.037 (0.027) | 0.937 (0.024) | 0.705 (0.011) | 0.787 (0.010) | 0.728 (0.011) |
| Kelley score | equal reliability | 0.6 | 0.5 | upper | 1 | 0.903 (0.023) | 1.036 (0.026) | 0.938 (0.024) | 0.733 (0.011) | 0.808 (0.010) | 0.754 (0.011) |

