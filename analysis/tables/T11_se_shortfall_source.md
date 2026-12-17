# T11. Source of the SE shortfall: variance missed by the model SE vs the predicted group-mean term

Generated 2026-12-13 00:51 by analysis/analyze_full_v1.R (R 4.5.1) from results/full_v1 (13,284 conditions, 500 replications, J = 50, seed 2008).
Value (MCSE). A cell is a mean over conditions (B, s2t, Nc1/Nt; g2 for W; d1 = .5 and 1 in δ₁ > 0); its MCSE is a jackknife over the 500 replications (the conditions share random numbers). Unavailable and no added noise conditions are left out. Signed bias is never averaged over a. Benchmark (X) SE ratios and coverage are not interpreted.

miss_var = EmpSE^2 - ModSE_cov^2 (variance of the estimate not covered by the model SE with the C1-reuse term). pred_var = sum over T and C1 of ee_g^2 / ((v_g + ee_g) N_g): the variance of the shift shared by all units of a group because Kelley scores shrink toward the SAMPLE group mean of W (exact for the linear outcome, a = 0; at a = -.5, .5 the outcome slope rescales it). W and X: pred_var = 0. Values x 1000.

## δ₁ = 0, constant-d model

| method | error structure | ρ | a | conditions | miss_var_x1000 | pred_var_x1000 | se_ratio_cov |
| --- | --- | --- | --- | --- | --- | --- | --- |
| observed W | common error variance | 0.9 | −0.5 | 54 | -0.045 (0.023) | 0.000 | 1.037 (0.019) |
| observed W | common error variance | 0.9 | 0.0 | 54 | 0.027 (0.111) | 0.000 | 0.994 (0.022) |
| observed W | common error variance | 0.9 | 0.5 | 54 | 0.062 (0.076) | 0.000 | 0.978 (0.024) |
| observed W | common error variance | 0.8 | −0.5 | 54 | -0.051 (0.046) | 0.000 | 1.020 (0.017) |
| observed W | common error variance | 0.8 | 0.0 | 54 | 0.033 (0.207) | 0.000 | 0.992 (0.022) |
| observed W | common error variance | 0.8 | 0.5 | 54 | 0.123 (0.156) | 0.000 | 0.978 (0.025) |
| observed W | common error variance | 0.7 | −0.5 | 54 | -0.095 (0.068) | 0.000 | 1.023 (0.017) |
| observed W | common error variance | 0.7 | 0.0 | 54 | 0.037 (0.308) | 0.000 | 0.997 (0.022) |
| observed W | common error variance | 0.7 | 0.5 | 54 | 0.232 (0.231) | 0.000 | 0.974 (0.026) |
| observed W | common error variance | 0.6 | −0.5 | 54 | -0.060 (0.102) | 0.000 | 1.009 (0.018) |
| observed W | common error variance | 0.6 | 0.0 | 54 | 0.113 (0.407) | 0.000 | 0.991 (0.022) |
| observed W | common error variance | 0.6 | 0.5 | 54 | 0.257 (0.295) | 0.000 | 0.978 (0.026) |
| observed W | equal reliability | 0.9 | −0.5 | 54 | -0.057 (0.025) | 0.000 | 1.041 (0.019) |
| observed W | equal reliability | 0.9 | 0.0 | 54 | 0.034 (0.111) | 0.000 | 0.997 (0.022) |
| observed W | equal reliability | 0.9 | 0.5 | 54 | 0.089 (0.083) | 0.000 | 0.980 (0.023) |
| observed W | equal reliability | 0.8 | −0.5 | 54 | -0.041 (0.050) | 0.000 | 1.018 (0.018) |
| observed W | equal reliability | 0.8 | 0.0 | 54 | 0.095 (0.212) | 0.000 | 0.993 (0.021) |
| observed W | equal reliability | 0.8 | 0.5 | 54 | 0.164 (0.164) | 0.000 | 0.981 (0.024) |
| observed W | equal reliability | 0.7 | −0.5 | 54 | -0.067 (0.075) | 0.000 | 1.018 (0.018) |
| observed W | equal reliability | 0.7 | 0.0 | 54 | 0.096 (0.318) | 0.000 | 0.997 (0.022) |
| observed W | equal reliability | 0.7 | 0.5 | 54 | 0.239 (0.244) | 0.000 | 0.982 (0.025) |
| observed W | equal reliability | 0.6 | −0.5 | 54 | -0.017 (0.112) | 0.000 | 1.008 (0.019) |
| observed W | equal reliability | 0.6 | 0.0 | 54 | 0.148 (0.429) | 0.000 | 0.995 (0.022) |
| observed W | equal reliability | 0.6 | 0.5 | 54 | 0.272 (0.307) | 0.000 | 0.984 (0.025) |
| Kelley score | common error variance | 0.9 | −0.5 | 18 | -0.012 (0.026) | 0.221 | 1.012 (0.019) |
| Kelley score | common error variance | 0.9 | 0.0 | 18 | 0.220 (0.129) | 0.221 | 0.967 (0.022) |
| Kelley score | common error variance | 0.9 | 0.5 | 18 | 0.134 (0.078) | 0.221 | 0.961 (0.022) |
| Kelley score | common error variance | 0.8 | −0.5 | 18 | 0.096 (0.052) | 0.909 | 0.970 (0.017) |
| Kelley score | common error variance | 0.8 | 0.0 | 18 | 0.776 (0.261) | 0.909 | 0.941 (0.020) |
| Kelley score | common error variance | 0.8 | 0.5 | 18 | 0.490 (0.167) | 0.909 | 0.931 (0.022) |
| Kelley score | common error variance | 0.7 | −0.5 | 18 | 0.316 (0.090) | 2.173 | 0.935 (0.017) |
| Kelley score | common error variance | 0.7 | 0.0 | 18 | 2.014 (0.463) | 2.173 | 0.905 (0.021) |
| Kelley score | common error variance | 0.7 | 0.5 | 18 | 1.176 (0.287) | 2.173 | 0.898 (0.022) |
| Kelley score | common error variance | 0.6 | −0.5 | 18 | 0.715 (0.153) | 4.246 | 0.905 (0.018) |
| Kelley score | common error variance | 0.6 | 0.0 | 18 | 3.977 (0.738) | 4.246 | 0.873 (0.020) |
| Kelley score | common error variance | 0.6 | 0.5 | 18 | 2.235 (0.435) | 4.246 | 0.868 (0.021) |
| Kelley score | equal reliability | 0.9 | −0.5 | 18 | -0.027 (0.027) | 0.150 | 1.017 (0.019) |
| Kelley score | equal reliability | 0.9 | 0.0 | 18 | 0.146 (0.121) | 0.150 | 0.973 (0.021) |
| Kelley score | equal reliability | 0.9 | 0.5 | 18 | 0.123 (0.083) | 0.150 | 0.969 (0.022) |
| Kelley score | equal reliability | 0.8 | −0.5 | 18 | 0.056 (0.056) | 0.675 | 0.981 (0.018) |
| Kelley score | equal reliability | 0.8 | 0.0 | 18 | 0.638 (0.259) | 0.675 | 0.944 (0.020) |
| Kelley score | equal reliability | 0.8 | 0.5 | 18 | 0.436 (0.184) | 0.675 | 0.943 (0.022) |
| Kelley score | equal reliability | 0.7 | −0.5 | 18 | 0.237 (0.094) | 1.736 | 0.948 (0.018) |
| Kelley score | equal reliability | 0.7 | 0.0 | 18 | 1.629 (0.461) | 1.736 | 0.912 (0.021) |
| Kelley score | equal reliability | 0.7 | 0.5 | 18 | 1.006 (0.310) | 1.736 | 0.914 (0.022) |
| Kelley score | equal reliability | 0.6 | −0.5 | 18 | 0.633 (0.147) | 3.600 | 0.911 (0.018) |
| Kelley score | equal reliability | 0.6 | 0.0 | 18 | 3.424 (0.692) | 3.600 | 0.877 (0.020) |
| Kelley score | equal reliability | 0.6 | 0.5 | 18 | 1.935 (0.442) | 3.600 | 0.883 (0.021) |
| noise-equalized Kelley score | common error variance | 0.9 | −0.5 | 12 | -0.003 (0.029) | 0.372 | 1.007 (0.020) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | 12 | 0.306 (0.135) | 0.372 | 0.955 (0.020) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | 12 | 0.173 (0.076) | 0.372 | 0.950 (0.021) |
| noise-equalized Kelley score | common error variance | 0.8 | −0.5 | 12 | 0.287 (0.070) | 2.490 | 0.930 (0.017) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | 12 | 2.021 (0.361) | 2.490 | 0.895 (0.018) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | 12 | 1.078 (0.199) | 2.490 | 0.884 (0.019) |
| noise-equalized Kelley score | common error variance | 0.7 | −0.5 | 12 | 3.470 (0.317) | 20.918 | 0.779 (0.014) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | 12 | 18.935 (1.590) | 20.918 | 0.753 (0.015) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | 12 | 8.970 (0.799) | 20.918 | 0.752 (0.016) |
| noise-equalized Kelley score | common error variance | 0.6 | −0.5 | 6 | 0.419 (0.197) | 1.752 | 0.956 (0.020) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | 6 | 2.256 (0.644) | 1.752 | 0.910 (0.022) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | 6 | 1.424 (0.428) | 1.752 | 0.898 (0.026) |
| noise-equalized Kelley score | equal reliability | 0.9 | −0.5 | 12 | 0.023 (0.045) | 0.546 | 0.986 (0.016) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | 12 | 0.410 (0.186) | 0.546 | 0.956 (0.018) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | 12 | 0.349 (0.128) | 0.546 | 0.941 (0.019) |
| noise-equalized Kelley score | equal reliability | 0.8 | −0.5 | 12 | 0.660 (0.134) | 3.544 | 0.887 (0.015) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | 12 | 3.234 (0.506) | 3.544 | 0.864 (0.016) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | 12 | 1.770 (0.303) | 3.544 | 0.861 (0.018) |
| noise-equalized Kelley score | equal reliability | 0.7 | −0.5 | 12 | 6.810 (0.592) | 28.639 | 0.697 (0.012) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | 12 | 26.943 (1.953) | 28.639 | 0.687 (0.012) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | 12 | 11.265 (0.925) | 28.639 | 0.709 (0.014) |

## δ₁ = 0, score-varying-d model

| method | error structure | ρ | a | conditions | miss_var_x1000 | pred_var_x1000 | se_ratio_cov |
| --- | --- | --- | --- | --- | --- | --- | --- |
| observed W | common error variance | 0.9 | −0.5 | 54 | -0.267 (0.024) | 0.000 | 1.162 (0.021) |
| observed W | common error variance | 0.9 | 0.0 | 54 | -0.049 (0.123) | 0.000 | 1.006 (0.021) |
| observed W | common error variance | 0.9 | 0.5 | 54 | 0.249 (0.094) | 0.000 | 0.945 (0.022) |
| observed W | common error variance | 0.8 | −0.5 | 54 | -0.357 (0.048) | 0.000 | 1.117 (0.020) |
| observed W | common error variance | 0.8 | 0.0 | 54 | -0.032 (0.239) | 0.000 | 0.999 (0.021) |
| observed W | common error variance | 0.8 | 0.5 | 54 | 0.497 (0.190) | 0.000 | 0.940 (0.024) |
| observed W | common error variance | 0.7 | −0.5 | 54 | -0.444 (0.071) | 0.000 | 1.102 (0.019) |
| observed W | common error variance | 0.7 | 0.0 | 54 | 0.056 (0.343) | 0.000 | 0.998 (0.022) |
| observed W | common error variance | 0.7 | 0.5 | 54 | 0.687 (0.269) | 0.000 | 0.942 (0.024) |
| observed W | common error variance | 0.6 | −0.5 | 54 | -0.458 (0.104) | 0.000 | 1.075 (0.020) |
| observed W | common error variance | 0.6 | 0.0 | 54 | 0.191 (0.441) | 0.000 | 0.990 (0.022) |
| observed W | common error variance | 0.6 | 0.5 | 54 | 0.751 (0.331) | 0.000 | 0.949 (0.024) |
| observed W | equal reliability | 0.9 | −0.5 | 54 | -0.264 (0.027) | 0.000 | 1.143 (0.021) |
| observed W | equal reliability | 0.9 | 0.0 | 54 | 0.010 (0.130) | 0.000 | 1.002 (0.021) |
| observed W | equal reliability | 0.9 | 0.5 | 54 | 0.290 (0.102) | 0.000 | 0.945 (0.021) |
| observed W | equal reliability | 0.8 | −0.5 | 54 | -0.357 (0.052) | 0.000 | 1.106 (0.019) |
| observed W | equal reliability | 0.8 | 0.0 | 54 | 0.093 (0.248) | 0.000 | 0.996 (0.021) |
| observed W | equal reliability | 0.8 | 0.5 | 54 | 0.562 (0.199) | 0.000 | 0.943 (0.022) |
| observed W | equal reliability | 0.7 | −0.5 | 54 | -0.446 (0.076) | 0.000 | 1.091 (0.019) |
| observed W | equal reliability | 0.7 | 0.0 | 54 | 0.054 (0.354) | 0.000 | 1.001 (0.021) |
| observed W | equal reliability | 0.7 | 0.5 | 54 | 0.674 (0.280) | 0.000 | 0.952 (0.024) |
| observed W | equal reliability | 0.6 | −0.5 | 54 | -0.458 (0.113) | 0.000 | 1.071 (0.020) |
| observed W | equal reliability | 0.6 | 0.0 | 54 | 0.147 (0.466) | 0.000 | 0.996 (0.022) |
| observed W | equal reliability | 0.6 | 0.5 | 54 | 0.738 (0.343) | 0.000 | 0.956 (0.024) |
| Kelley score | common error variance | 0.9 | −0.5 | 18 | -0.264 (0.029) | 0.221 | 1.132 (0.020) |
| Kelley score | common error variance | 0.9 | 0.0 | 18 | 0.139 (0.147) | 0.221 | 0.978 (0.021) |
| Kelley score | common error variance | 0.9 | 0.5 | 18 | 0.368 (0.107) | 0.221 | 0.927 (0.021) |
| Kelley score | common error variance | 0.8 | −0.5 | 18 | -0.333 (0.062) | 0.909 | 1.069 (0.019) |
| Kelley score | common error variance | 0.8 | 0.0 | 18 | 0.497 (0.344) | 0.909 | 0.960 (0.021) |
| Kelley score | common error variance | 0.8 | 0.5 | 18 | 1.141 (0.258) | 0.909 | 0.890 (0.022) |
| Kelley score | common error variance | 0.7 | −0.5 | 18 | -0.305 (0.111) | 2.173 | 1.029 (0.018) |
| Kelley score | common error variance | 0.7 | 0.0 | 18 | 1.430 (0.581) | 2.173 | 0.932 (0.020) |
| Kelley score | common error variance | 0.7 | 0.5 | 18 | 2.395 (0.451) | 2.173 | 0.858 (0.022) |
| Kelley score | common error variance | 0.6 | −0.5 | 18 | 0.019 (0.182) | 4.246 | 0.982 (0.017) |
| Kelley score | common error variance | 0.6 | 0.0 | 18 | 3.539 (0.990) | 4.246 | 0.899 (0.019) |
| Kelley score | common error variance | 0.6 | 0.5 | 18 | 4.488 (0.838) | 4.246 | 0.829 (0.023) |
| Kelley score | equal reliability | 0.9 | −0.5 | 18 | -0.282 (0.030) | 0.150 | 1.131 (0.020) |
| Kelley score | equal reliability | 0.9 | 0.0 | 18 | 0.063 (0.145) | 0.150 | 0.987 (0.021) |
| Kelley score | equal reliability | 0.9 | 0.5 | 18 | 0.392 (0.115) | 0.150 | 0.931 (0.020) |
| Kelley score | equal reliability | 0.8 | −0.5 | 18 | -0.297 (0.074) | 0.675 | 1.070 (0.020) |
| Kelley score | equal reliability | 0.8 | 0.0 | 18 | 0.470 (0.371) | 0.675 | 0.962 (0.022) |
| Kelley score | equal reliability | 0.8 | 0.5 | 18 | 1.140 (0.291) | 0.675 | 0.899 (0.022) |
| Kelley score | equal reliability | 0.7 | −0.5 | 18 | -0.331 (0.118) | 1.736 | 1.035 (0.018) |
| Kelley score | equal reliability | 0.7 | 0.0 | 18 | 1.137 (0.628) | 1.736 | 0.939 (0.021) |
| Kelley score | equal reliability | 0.7 | 0.5 | 18 | 2.393 (0.564) | 1.736 | 0.870 (0.024) |
| Kelley score | equal reliability | 0.6 | −0.5 | 18 | 0.019 (0.211) | 3.600 | 0.994 (0.017) |
| Kelley score | equal reliability | 0.6 | 0.0 | 18 | 3.124 (1.049) | 3.600 | 0.909 (0.020) |
| Kelley score | equal reliability | 0.6 | 0.5 | 18 | 4.419 (0.936) | 3.600 | 0.842 (0.024) |
| noise-equalized Kelley score | common error variance | 0.9 | −0.5 | 12 | -0.309 (0.035) | 0.372 | 1.124 (0.020) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | 12 | 0.208 (0.160) | 0.372 | 0.970 (0.020) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | 12 | 0.367 (0.103) | 0.372 | 0.924 (0.020) |
| noise-equalized Kelley score | common error variance | 0.8 | −0.5 | 12 | -0.078 (0.093) | 2.490 | 1.003 (0.017) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | 12 | 1.864 (0.423) | 2.490 | 0.906 (0.018) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | 12 | 1.656 (0.258) | 2.490 | 0.852 (0.019) |
| noise-equalized Kelley score | common error variance | 0.7 | −0.5 | 12 | 2.961 (0.361) | 20.918 | 0.840 (0.015) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | 12 | 18.444 (1.689) | 20.918 | 0.774 (0.016) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | 12 | 9.820 (0.858) | 20.918 | 0.731 (0.017) |
| noise-equalized Kelley score | common error variance | 0.6 | −0.5 | 6 | -0.492 (0.604) | 1.752 | 1.058 (0.019) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | 6 | -0.801 (1.515) | 1.752 | 0.980 (0.021) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | 6 | 3.093 (1.047) | 1.752 | 0.874 (0.028) |
| noise-equalized Kelley score | equal reliability | 0.9 | −0.5 | 12 | -0.259 (0.107) | 0.546 | 1.061 (0.018) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | 12 | 0.411 (0.391) | 0.546 | 0.965 (0.019) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | 12 | 0.938 (0.231) | 0.546 | 0.902 (0.019) |
| noise-equalized Kelley score | equal reliability | 0.8 | −0.5 | 12 | 0.806 (0.529) | 3.544 | 0.955 (0.016) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | 12 | 2.120 (1.600) | 3.544 | 0.901 (0.019) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | 12 | 2.813 (0.762) | 3.544 | 0.848 (0.021) |
| noise-equalized Kelley score | equal reliability | 0.7 | −0.5 | 12 | 5.672 (5.912) | 28.639 | 0.810 (0.014) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | 12 | 3.280 (9.252) | 28.639 | 0.800 (0.013) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | 12 | 9.771 (2.440) | 28.639 | 0.773 (0.014) |

## δ₁ > 0, score-varying-d model

| method | error structure | ρ | a | conditions | miss_var_x1000 | pred_var_x1000 | se_ratio_cov |
| --- | --- | --- | --- | --- | --- | --- | --- |
| observed W | common error variance | 0.9 | −0.5 | 108 | -0.213 (0.024) | 0.000 | 1.138 (0.019) |
| observed W | common error variance | 0.9 | 0.0 | 108 | -0.371 (0.155) | 0.000 | 1.038 (0.021) |
| observed W | common error variance | 0.9 | 0.5 | 108 | 0.104 (0.128) | 0.000 | 0.986 (0.021) |
| observed W | common error variance | 0.8 | −0.5 | 108 | -0.255 (0.048) | 0.000 | 1.086 (0.019) |
| observed W | common error variance | 0.8 | 0.0 | 108 | -0.602 (0.293) | 0.000 | 1.032 (0.021) |
| observed W | common error variance | 0.8 | 0.5 | 108 | 0.239 (0.249) | 0.000 | 0.981 (0.023) |
| observed W | common error variance | 0.7 | −0.5 | 108 | -0.333 (0.074) | 0.000 | 1.076 (0.019) |
| observed W | common error variance | 0.7 | 0.0 | 108 | -0.625 (0.394) | 0.000 | 1.029 (0.021) |
| observed W | common error variance | 0.7 | 0.5 | 108 | 0.371 (0.331) | 0.000 | 0.979 (0.023) |
| observed W | common error variance | 0.6 | −0.5 | 108 | -0.366 (0.106) | 0.000 | 1.062 (0.020) |
| observed W | common error variance | 0.6 | 0.0 | 108 | -0.550 (0.498) | 0.000 | 1.018 (0.021) |
| observed W | common error variance | 0.6 | 0.5 | 108 | 0.398 (0.398) | 0.000 | 0.983 (0.023) |
| observed W | equal reliability | 0.9 | −0.5 | 108 | -0.226 (0.025) | 0.000 | 1.127 (0.019) |
| observed W | equal reliability | 0.9 | 0.0 | 108 | -0.283 (0.165) | 0.000 | 1.034 (0.020) |
| observed W | equal reliability | 0.9 | 0.5 | 108 | 0.157 (0.138) | 0.000 | 0.986 (0.020) |
| observed W | equal reliability | 0.8 | −0.5 | 108 | -0.243 (0.051) | 0.000 | 1.077 (0.018) |
| observed W | equal reliability | 0.8 | 0.0 | 108 | -0.445 (0.305) | 0.000 | 1.029 (0.020) |
| observed W | equal reliability | 0.8 | 0.5 | 108 | 0.345 (0.260) | 0.000 | 0.984 (0.021) |
| observed W | equal reliability | 0.7 | −0.5 | 108 | -0.323 (0.077) | 0.000 | 1.067 (0.019) |
| observed W | equal reliability | 0.7 | 0.0 | 108 | -0.726 (0.410) | 0.000 | 1.034 (0.020) |
| observed W | equal reliability | 0.7 | 0.5 | 108 | 0.292 (0.342) | 0.000 | 0.993 (0.022) |
| observed W | equal reliability | 0.6 | −0.5 | 108 | -0.345 (0.111) | 0.000 | 1.057 (0.020) |
| observed W | equal reliability | 0.6 | 0.0 | 108 | -0.702 (0.532) | 0.000 | 1.025 (0.021) |
| observed W | equal reliability | 0.6 | 0.5 | 108 | 0.292 (0.414) | 0.000 | 0.993 (0.022) |
| Kelley score | common error variance | 0.9 | −0.5 | 36 | -0.205 (0.028) | 0.221 | 1.107 (0.019) |
| Kelley score | common error variance | 0.9 | 0.0 | 36 | -0.260 (0.192) | 0.221 | 1.016 (0.020) |
| Kelley score | common error variance | 0.9 | 0.5 | 36 | 0.180 (0.154) | 0.221 | 0.976 (0.020) |
| Kelley score | common error variance | 0.8 | −0.5 | 36 | -0.123 (0.065) | 0.909 | 1.029 (0.018) |
| Kelley score | common error variance | 0.8 | 0.0 | 36 | -0.651 (0.439) | 0.909 | 1.006 (0.020) |
| Kelley score | common error variance | 0.8 | 0.5 | 36 | 0.545 (0.355) | 0.909 | 0.957 (0.021) |
| Kelley score | common error variance | 0.7 | −0.5 | 36 | 0.003 (0.116) | 2.173 | 0.988 (0.018) |
| Kelley score | common error variance | 0.7 | 0.0 | 36 | -0.790 (0.730) | 2.173 | 0.985 (0.019) |
| Kelley score | common error variance | 0.7 | 0.5 | 36 | 1.133 (0.565) | 2.173 | 0.938 (0.019) |
| Kelley score | common error variance | 0.6 | −0.5 | 36 | 0.430 (0.204) | 4.246 | 0.943 (0.019) |
| Kelley score | common error variance | 0.6 | 0.0 | 36 | 0.212 (1.303) | 4.246 | 0.958 (0.018) |
| Kelley score | common error variance | 0.6 | 0.5 | 36 | 2.590 (1.009) | 4.246 | 0.918 (0.019) |
| Kelley score | equal reliability | 0.9 | −0.5 | 36 | -0.198 (0.029) | 0.150 | 1.091 (0.018) |
| Kelley score | equal reliability | 0.9 | 0.0 | 36 | -0.369 (0.192) | 0.150 | 1.026 (0.020) |
| Kelley score | equal reliability | 0.9 | 0.5 | 36 | 0.184 (0.163) | 0.150 | 0.980 (0.020) |
| Kelley score | equal reliability | 0.8 | −0.5 | 36 | -0.116 (0.070) | 0.675 | 1.025 (0.018) |
| Kelley score | equal reliability | 0.8 | 0.0 | 36 | -0.670 (0.477) | 0.675 | 1.010 (0.021) |
| Kelley score | equal reliability | 0.8 | 0.5 | 36 | 0.564 (0.394) | 0.675 | 0.963 (0.022) |
| Kelley score | equal reliability | 0.7 | −0.5 | 36 | 0.015 (0.129) | 1.736 | 0.989 (0.018) |
| Kelley score | equal reliability | 0.7 | 0.0 | 36 | -1.080 (0.776) | 1.736 | 0.993 (0.019) |
| Kelley score | equal reliability | 0.7 | 0.5 | 36 | 1.282 (0.681) | 1.736 | 0.945 (0.021) |
| Kelley score | equal reliability | 0.6 | −0.5 | 36 | 0.507 (0.228) | 3.600 | 0.947 (0.019) |
| Kelley score | equal reliability | 0.6 | 0.0 | 36 | 0.171 (1.396) | 3.600 | 0.966 (0.018) |
| Kelley score | equal reliability | 0.6 | 0.5 | 36 | 2.789 (1.133) | 3.600 | 0.927 (0.020) |
| noise-equalized Kelley score | common error variance | 0.9 | −0.5 | 24 | -0.245 (0.029) | 0.372 | 1.108 (0.018) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.0 | 24 | -0.275 (0.211) | 0.372 | 1.009 (0.019) |
| noise-equalized Kelley score | common error variance | 0.9 | 0.5 | 24 | 0.118 (0.151) | 0.372 | 0.974 (0.019) |
| noise-equalized Kelley score | common error variance | 0.8 | −0.5 | 24 | 0.082 (0.079) | 2.490 | 0.980 (0.016) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.0 | 24 | 0.466 (0.526) | 2.490 | 0.957 (0.018) |
| noise-equalized Kelley score | common error variance | 0.8 | 0.5 | 24 | 0.873 (0.355) | 2.490 | 0.926 (0.017) |
| noise-equalized Kelley score | common error variance | 0.7 | −0.5 | 24 | 3.241 (0.321) | 20.918 | 0.817 (0.013) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.0 | 24 | 14.545 (2.000) | 20.918 | 0.852 (0.016) |
| noise-equalized Kelley score | common error variance | 0.7 | 0.5 | 24 | 7.460 (1.147) | 20.918 | 0.843 (0.016) |
| noise-equalized Kelley score | common error variance | 0.6 | −0.5 | 12 | 0.056 (0.446) | 1.752 | 1.013 (0.019) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.0 | 12 | -4.838 (2.602) | 1.752 | 1.023 (0.019) |
| noise-equalized Kelley score | common error variance | 0.6 | 0.5 | 12 | 1.136 (1.594) | 1.752 | 0.964 (0.021) |
| noise-equalized Kelley score | equal reliability | 0.9 | −0.5 | 24 | -0.109 (0.084) | 0.546 | 1.026 (0.015) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.0 | 24 | -0.489 (0.621) | 0.546 | 1.009 (0.019) |
| noise-equalized Kelley score | equal reliability | 0.9 | 0.5 | 24 | 0.588 (0.412) | 0.546 | 0.967 (0.019) |
| noise-equalized Kelley score | equal reliability | 0.8 | −0.5 | 24 | 1.100 (0.376) | 3.544 | 0.912 (0.014) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.0 | 24 | -0.966 (2.412) | 3.544 | 0.957 (0.017) |
| noise-equalized Kelley score | equal reliability | 0.8 | 0.5 | 24 | 1.274 (1.334) | 3.544 | 0.932 (0.018) |
| noise-equalized Kelley score | equal reliability | 0.7 | −0.5 | 24 | 10.061 (4.093) | 28.639 | 0.781 (0.012) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.0 | 24 | -30.557 (21.996) | 28.639 | 0.870 (0.015) |
| noise-equalized Kelley score | equal reliability | 0.7 | 0.5 | 24 | -12.851 (8.982) | 28.639 | 0.886 (0.015) |

## Fit at a = 0, δ₁ = 0 (linear outcome), per condition

slope_obs_on_pred: least-squares slope of miss_var on pred_var through the origin (1 = the group-mean term accounts for the missed variance).

| method | d model | conditions | mean_miss_x1000 | mean_pred_x1000 | slope_obs_on_pred | cor |
| --- | --- | --- | --- | --- | --- | --- |
| Kelley score | score-varying d | 144 | 1.300 | 1.714 | 0.858 | 0.889 |
| noise-equalized Kelley score | score-varying d | 78 | 3.989 | 8.828 | 0.700 | 0.571 |
| Kelley score | constant d | 144 | 1.603 | 1.714 | 0.940 | 0.975 |
| noise-equalized Kelley score | constant d | 78 | 8.150 | 8.828 | 0.908 | 0.996 |

