# T16. Meta-model of the design factors: partial η² per term
Generated 2026-12-13 00:46 by analysis/meta_model_anova.R (R 4.5.1) from results/full_v1/settings_summary.csv.gz.

One row per condition (ρ = .9, .8, .7, .6; unavailable and no added noise conditions of the noise-equalized Kelley score left out). Each measure is regressed, separately per method, on the design factors as categorical factors: ρ, error structure, δ₁, B, σ²<sub>T</sub>, a, C1 : T size, d model, and the C2 location g₂ (observed W only). Two-way model: all main effects and two-way interactions; three-way model: also all three-way interactions (observed W and Kelley score only: the noise-equalized Kelley score is unbalanced). Type II sums of squares (each term added to the model of all terms that do not contain it); partial η² = SS_term / (SS_term + SS_residual). Monte Carlo noise is small, so the residual of the two-way model is mostly the higher-order interactions; read the order of the terms more than their size. Signed bias is analysed as it is, so terms with effects of opposite sign (for example a) can be large. Coverage uses the corrected SE (Rubin's total variance + the C1-reuse term + the group-mean term scaled by the squared score slope of the d model; for observed W the group-mean term is 0). % reduction in ISB follows Stuart and Rubin (2008, Appendix B).

## bias

Conditions: observed W 7,776, Kelley score 2,592, noise-equalized Kelley score 1,404. R², two-way model: observed W 0.939, Kelley score 0.863, noise-equalized Kelley score 0.843. R², three-way model: observed W 0.995, Kelley score 0.990.

Two-way model, sorted by the largest partial η² over the methods:

| term | observed W | Kelley score | noise-equalized Kelley score |
| --- | --- | --- | --- |
| a | 0.886 | 0.002 | 0.005 |
| ρ × a | 0.611 | 0.000 | 0.001 |
| d model | 0.466 | 0.595 | 0.537 |
| B × a | 0.553 | 0.000 | 0.000 |
| δ₁ × d model | 0.346 | 0.496 | 0.437 |
| δ₁ | 0.345 | 0.496 | 0.432 |
| ρ | 0.458 | 0.004 | 0.006 |
| σ²<sub>T</sub> × d model | 0.310 | 0.398 | 0.407 |
| σ²<sub>T</sub> | 0.042 | 0.262 | 0.388 |
| δ₁ × σ²<sub>T</sub> | 0.215 | 0.307 | 0.307 |
| B | 0.106 | 0.289 | 0.180 |
| B × d model | 0.197 | 0.283 | 0.178 |
| δ₁ × B | 0.125 | 0.212 | 0.126 |
| ρ × B | 0.151 | 0.001 | 0.000 |
| σ²<sub>T</sub> × a | 0.104 | 0.025 | 0.000 |
| B × σ²<sub>T</sub> | 0.058 | 0.075 | 0.088 |
| ρ × σ²<sub>T</sub> | 0.080 | 0.009 | 0.008 |
| C1 : T size × d model | 0.055 | 0.055 | 0.012 |
| C1 : T size | 0.050 | 0.049 | 0.011 |
| δ₁ × C1 : T size | 0.032 | 0.035 | 0.007 |
| error structure × σ²<sub>T</sub> | 0.029 | 0.024 | 0.006 |
| ρ × d model | 0.023 | 0.002 | 0.007 |
| ρ × δ₁ | 0.018 | 0.001 | 0.003 |
| B × C1 : T size | 0.011 | 0.007 | 0.001 |
| error structure × d model | 0.000 | 0.000 | 0.008 |
| error structure | 0.000 | 0.002 | 0.005 |
| error structure × δ₁ | 0.000 | 0.000 | 0.004 |
| a × C2 location g₂ | 0.002 | — | — |
| C2 location g₂ | 0.002 | — | — |
| σ²<sub>T</sub> × C1 : T size | 0.002 | 0.002 | 0.000 |
| ρ × error structure | 0.000 | 0.001 | 0.002 |
| ρ × C1 : T size | 0.001 | 0.000 | 0.001 |
| C2 location g₂ × d model | 0.001 | — | — |
| B × C2 location g₂ | 0.001 | — | — |
| a × d model | 0.001 | 0.000 | 0.000 |
| σ²<sub>T</sub> × C2 location g₂ | 0.001 | — | — |
| error structure × B | 0.000 | 0.000 | 0.001 |
| error structure × a | 0.000 | 0.001 | 0.000 |
| error structure × C1 : T size | 0.000 | 0.000 | 0.000 |
| a × C1 : T size | 0.000 | 0.000 | 0.000 |
| ρ × C2 location g₂ | 0.000 | — | — |
| C1 : T size × C2 location g₂ | 0.000 | — | — |
| δ₁ × a | 0.000 | 0.000 | 0.000 |
| error structure × C2 location g₂ | 0.000 | — | — |
| δ₁ × C2 location g₂ | 0.000 | — | — |

Three-way model (observed W and Kelley score): number of three-way terms with partial η² ≥ .5 for either method: 4.

| term | observed W | Kelley score |
| --- | --- | --- |
| δ₁ × σ²<sub>T</sub> × d model | 0.786 | 0.862 |
| δ₁ × B × d model | 0.656 | 0.789 |
| ρ × B × a | 0.771 | 0.001 |
| B × σ²<sub>T</sub> × d model | 0.468 | 0.534 |

## |bias|

Conditions: observed W 7,776, Kelley score 2,592, noise-equalized Kelley score 1,404. R², two-way model: observed W 0.753, Kelley score 0.862, noise-equalized Kelley score 0.845. R², three-way model: observed W 0.925, Kelley score 0.988.

Two-way model, sorted by the largest partial η² over the methods:

| term | observed W | Kelley score | noise-equalized Kelley score |
| --- | --- | --- | --- |
| d model | 0.003 | 0.577 | 0.526 |
| B | 0.523 | 0.297 | 0.185 |
| δ₁ | 0.016 | 0.485 | 0.435 |
| δ₁ × d model | 0.016 | 0.484 | 0.432 |
| ρ | 0.433 | 0.013 | 0.014 |
| σ²<sub>T</sub> | 0.044 | 0.372 | 0.418 |
| σ²<sub>T</sub> × d model | 0.016 | 0.363 | 0.399 |
| δ₁ × σ²<sub>T</sub> | 0.027 | 0.286 | 0.315 |
| B × d model | 0.001 | 0.295 | 0.181 |
| δ₁ × B | 0.005 | 0.217 | 0.131 |
| a × d model | 0.195 | 0.002 | 0.001 |
| a | 0.166 | 0.008 | 0.000 |
| δ₁ × a | 0.105 | 0.001 | 0.000 |
| ρ × B | 0.099 | 0.001 | 0.001 |
| B × σ²<sub>T</sub> | 0.009 | 0.078 | 0.098 |
| ρ × a | 0.082 | 0.002 | 0.000 |
| σ²<sub>T</sub> × a | 0.077 | 0.008 | 0.000 |
| C1 : T size | 0.002 | 0.058 | 0.012 |
| ρ × d model | 0.053 | 0.000 | 0.004 |
| C1 : T size × d model | 0.002 | 0.052 | 0.011 |
| ρ × δ₁ | 0.048 | 0.001 | 0.004 |
| ρ × σ²<sub>T</sub> | 0.039 | 0.003 | 0.012 |
| δ₁ × C1 : T size | 0.003 | 0.037 | 0.008 |
| B × a | 0.020 | 0.000 | 0.000 |
| a × C1 : T size | 0.010 | 0.000 | 0.000 |
| error structure | 0.000 | 0.001 | 0.010 |
| error structure × σ²<sub>T</sub> | 0.000 | 0.004 | 0.009 |
| B × C1 : T size | 0.000 | 0.009 | 0.002 |
| ρ × C1 : T size | 0.006 | 0.000 | 0.001 |
| error structure × d model | 0.000 | 0.003 | 0.005 |
| error structure × δ₁ | 0.000 | 0.002 | 0.005 |
| ρ × error structure | 0.000 | 0.000 | 0.004 |
| σ²<sub>T</sub> × C1 : T size | 0.003 | 0.002 | 0.001 |
| error structure × B | 0.000 | 0.000 | 0.001 |
| error structure × a | 0.000 | 0.001 | 0.000 |
| a × C2 location g₂ | 0.001 | — | — |
| error structure × C1 : T size | 0.000 | 0.000 | 0.000 |
| C2 location g₂ × d model | 0.000 | — | — |
| δ₁ × C2 location g₂ | 0.000 | — | — |
| C2 location g₂ | 0.000 | — | — |
| ρ × C2 location g₂ | 0.000 | — | — |
| σ²<sub>T</sub> × C2 location g₂ | 0.000 | — | — |
| B × C2 location g₂ | 0.000 | — | — |
| C1 : T size × C2 location g₂ | 0.000 | — | — |
| error structure × C2 location g₂ | 0.000 | — | — |

Three-way model (observed W and Kelley score): number of three-way terms with partial η² ≥ .5 for either method: 2.

| term | observed W | Kelley score |
| --- | --- | --- |
| δ₁ × σ²<sub>T</sub> × d model | 0.084 | 0.816 |
| δ₁ × B × d model | 0.018 | 0.756 |

## RMSE

Conditions: observed W 7,776, Kelley score 2,592, noise-equalized Kelley score 1,404. R², two-way model: observed W 0.773, Kelley score 0.866, noise-equalized Kelley score 0.832. R², three-way model: observed W 0.934, Kelley score 0.987.

Two-way model, sorted by the largest partial η² over the methods:

| term | observed W | Kelley score | noise-equalized Kelley score |
| --- | --- | --- | --- |
| B | 0.541 | 0.427 | 0.313 |
| δ₁ | 0.034 | 0.515 | 0.415 |
| d model | 0.010 | 0.485 | 0.286 |
| ρ | 0.470 | 0.155 | 0.300 |
| δ₁ × d model | 0.027 | 0.451 | 0.320 |
| σ²<sub>T</sub> | 0.062 | 0.390 | 0.406 |
| σ²<sub>T</sub> × d model | 0.021 | 0.338 | 0.201 |
| δ₁ × σ²<sub>T</sub> | 0.036 | 0.315 | 0.292 |
| δ₁ × B | 0.008 | 0.247 | 0.126 |
| a | 0.208 | 0.101 | 0.099 |
| B × d model | 0.001 | 0.200 | 0.047 |
| a × d model | 0.196 | 0.012 | 0.014 |
| B × σ²<sub>T</sub> | 0.011 | 0.103 | 0.161 |
| C1 : T size | 0.007 | 0.108 | 0.038 |
| ρ × B | 0.107 | 0.012 | 0.030 |
| error structure × σ²<sub>T</sub> | 0.002 | 0.000 | 0.105 |
| error structure | 0.000 | 0.000 | 0.104 |
| δ₁ × a | 0.098 | 0.000 | 0.003 |
| ρ × a | 0.090 | 0.014 | 0.035 |
| σ²<sub>T</sub> × a | 0.073 | 0.002 | 0.002 |
| ρ × error structure | 0.000 | 0.000 | 0.062 |
| ρ × d model | 0.057 | 0.006 | 0.022 |
| ρ × δ₁ | 0.050 | 0.001 | 0.007 |
| δ₁ × C1 : T size | 0.005 | 0.045 | 0.009 |
| ρ × σ²<sub>T</sub> | 0.036 | 0.002 | 0.012 |
| C1 : T size × d model | 0.002 | 0.030 | 0.001 |
| B × C1 : T size | 0.001 | 0.024 | 0.007 |
| B × a | 0.023 | 0.009 | 0.006 |
| error structure × B | 0.000 | 0.000 | 0.021 |
| error structure × d model | 0.000 | 0.002 | 0.011 |
| a × C1 : T size | 0.008 | 0.001 | 0.001 |
| error structure × a | 0.000 | 0.000 | 0.007 |
| error structure × δ₁ | 0.000 | 0.002 | 0.006 |
| ρ × C1 : T size | 0.006 | 0.001 | 0.001 |
| σ²<sub>T</sub> × C1 : T size | 0.002 | 0.001 | 0.002 |
| a × C2 location g₂ | 0.001 | — | — |
| error structure × C1 : T size | 0.000 | 0.000 | 0.000 |
| C2 location g₂ × d model | 0.000 | — | — |
| δ₁ × C2 location g₂ | 0.000 | — | — |
| ρ × C2 location g₂ | 0.000 | — | — |
| C2 location g₂ | 0.000 | — | — |
| σ²<sub>T</sub> × C2 location g₂ | 0.000 | — | — |
| B × C2 location g₂ | 0.000 | — | — |
| C1 : T size × C2 location g₂ | 0.000 | — | — |
| error structure × C2 location g₂ | 0.000 | — | — |

Three-way model (observed W and Kelley score): number of three-way terms with partial η² ≥ .5 for either method: 2.

| term | observed W | Kelley score |
| --- | --- | --- |
| δ₁ × σ²<sub>T</sub> × d model | 0.107 | 0.810 |
| δ₁ × B × d model | 0.021 | 0.703 |

## coverage (corrected SE)

Conditions: observed W 7,776, Kelley score 2,592, noise-equalized Kelley score 1,404. R², two-way model: observed W 0.760, Kelley score 0.859, noise-equalized Kelley score 0.874. R², three-way model: observed W 0.900, Kelley score 0.965.

Two-way model, sorted by the largest partial η² over the methods:

| term | observed W | Kelley score | noise-equalized Kelley score |
| --- | --- | --- | --- |
| d model | 0.005 | 0.635 | 0.644 |
| B | 0.553 | 0.230 | 0.106 |
| σ²<sub>T</sub> × d model | 0.010 | 0.357 | 0.514 |
| σ²<sub>T</sub> | 0.003 | 0.342 | 0.505 |
| δ₁ × d model | 0.018 | 0.471 | 0.478 |
| δ₁ | 0.076 | 0.452 | 0.463 |
| ρ | 0.349 | 0.009 | 0.008 |
| δ₁ × σ²<sub>T</sub> | 0.005 | 0.211 | 0.341 |
| σ²<sub>T</sub> × a | 0.271 | 0.018 | 0.006 |
| B × d model | 0.001 | 0.251 | 0.102 |
| a × d model | 0.191 | 0.082 | 0.056 |
| a | 0.156 | 0.071 | 0.041 |
| δ₁ × B | 0.020 | 0.142 | 0.056 |
| δ₁ × a | 0.126 | 0.049 | 0.034 |
| ρ × d model | 0.069 | 0.018 | 0.017 |
| B × σ²<sub>T</sub> | 0.010 | 0.053 | 0.034 |
| ρ × σ²<sub>T</sub> | 0.047 | 0.006 | 0.003 |
| C1 : T size × d model | 0.002 | 0.043 | 0.006 |
| C1 : T size | 0.041 | 0.032 | 0.005 |
| ρ × δ₁ | 0.028 | 0.011 | 0.008 |
| error structure × σ²<sub>T</sub> | 0.026 | 0.014 | 0.003 |
| δ₁ × C1 : T size | 0.003 | 0.022 | 0.003 |
| B × C1 : T size | 0.016 | 0.003 | 0.001 |
| ρ × a | 0.011 | 0.008 | 0.004 |
| a × C1 : T size | 0.010 | 0.001 | 0.001 |
| ρ × B | 0.009 | 0.001 | 0.002 |
| σ²<sub>T</sub> × C1 : T size | 0.009 | 0.007 | 0.001 |
| B × a | 0.008 | 0.006 | 0.002 |
| ρ × C1 : T size | 0.003 | 0.003 | 0.005 |
| error structure × d model | 0.000 | 0.001 | 0.004 |
| error structure | 0.000 | 0.002 | 0.004 |
| error structure × a | 0.000 | 0.003 | 0.003 |
| error structure × δ₁ | 0.000 | 0.001 | 0.003 |
| error structure × B | 0.002 | 0.002 | 0.000 |
| a × C2 location g₂ | 0.001 | — | — |
| ρ × error structure | 0.000 | 0.000 | 0.001 |
| C2 location g₂ | 0.001 | — | — |
| B × C2 location g₂ | 0.000 | — | — |
| C2 location g₂ × d model | 0.000 | — | — |
| σ²<sub>T</sub> × C2 location g₂ | 0.000 | — | — |
| error structure × C1 : T size | 0.000 | 0.000 | 0.000 |
| δ₁ × C2 location g₂ | 0.000 | — | — |
| ρ × C2 location g₂ | 0.000 | — | — |
| C1 : T size × C2 location g₂ | 0.000 | — | — |
| error structure × C2 location g₂ | 0.000 | — | — |

Three-way model (observed W and Kelley score): number of three-way terms with partial η² ≥ .5 for either method: 1.

| term | observed W | Kelley score |
| --- | --- | --- |
| δ₁ × σ²<sub>T</sub> × d model | 0.013 | 0.529 |

## % reduction in ISB

Conditions: observed W 7,776, Kelley score 2,592, noise-equalized Kelley score 1,404. R², two-way model: observed W 0.520, Kelley score 0.581, noise-equalized Kelley score 0.613. R², three-way model: observed W 0.840, Kelley score 0.857.

Two-way model, sorted by the largest partial η² over the methods:

| term | observed W | Kelley score | noise-equalized Kelley score |
| --- | --- | --- | --- |
| δ₁ | 0.051 | 0.137 | 0.163 |
| δ₁ × σ²<sub>T</sub> | 0.076 | 0.148 | 0.121 |
| δ₁ × d model | 0.048 | 0.129 | 0.144 |
| σ²<sub>T</sub> × a | 0.138 | 0.134 | 0.113 |
| σ²<sub>T</sub> × d model | 0.072 | 0.135 | 0.091 |
| σ²<sub>T</sub> | 0.081 | 0.131 | 0.112 |
| a × d model | 0.130 | 0.061 | 0.092 |
| d model | 0.042 | 0.118 | 0.120 |
| δ₁ × a | 0.100 | 0.064 | 0.089 |
| a | 0.071 | 0.058 | 0.089 |
| ρ | 0.069 | 0.007 | 0.052 |
| B | 0.014 | 0.016 | 0.037 |
| B × a | 0.009 | 0.010 | 0.023 |
| error structure | 0.002 | 0.001 | 0.018 |
| error structure × σ²<sub>T</sub> | 0.003 | 0.002 | 0.017 |
| C1 : T size | 0.006 | 0.014 | 0.008 |
| B × d model | 0.003 | 0.002 | 0.014 |
| B × σ²<sub>T</sub> | 0.008 | 0.013 | 0.001 |
| ρ × error structure | 0.000 | 0.000 | 0.013 |
| δ₁ × C1 : T size | 0.006 | 0.013 | 0.005 |
| δ₁ × B | 0.003 | 0.002 | 0.012 |
| a × C1 : T size | 0.010 | 0.004 | 0.002 |
| C1 : T size × d model | 0.005 | 0.010 | 0.002 |
| ρ × B | 0.000 | 0.002 | 0.010 |
| ρ × δ₁ | 0.009 | 0.000 | 0.010 |
| ρ × d model | 0.009 | 0.000 | 0.002 |
| ρ × σ²<sub>T</sub> | 0.008 | 0.001 | 0.005 |
| error structure × δ₁ | 0.001 | 0.002 | 0.007 |
| σ²<sub>T</sub> × C1 : T size | 0.006 | 0.005 | 0.003 |
| ρ × a | 0.005 | 0.002 | 0.004 |
| error structure × a | 0.002 | 0.001 | 0.005 |
| error structure × d model | 0.001 | 0.002 | 0.001 |
| ρ × C1 : T size | 0.001 | 0.000 | 0.000 |
| B × C1 : T size | 0.000 | 0.001 | 0.001 |
| error structure × B | 0.000 | 0.000 | 0.001 |
| a × C2 location g₂ | 0.000 | — | — |
| C2 location g₂ × d model | 0.000 | — | — |
| δ₁ × C2 location g₂ | 0.000 | — | — |
| σ²<sub>T</sub> × C2 location g₂ | 0.000 | — | — |
| error structure × C1 : T size | 0.000 | 0.000 | 0.000 |
| ρ × C2 location g₂ | 0.000 | — | — |
| C2 location g₂ | 0.000 | — | — |
| C1 : T size × C2 location g₂ | 0.000 | — | — |
| error structure × C2 location g₂ | 0.000 | — | — |
| B × C2 location g₂ | 0.000 | — | — |

Three-way model (observed W and Kelley score): number of three-way terms with partial η² ≥ .5 for either method: 0.

