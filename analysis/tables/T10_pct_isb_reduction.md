# T10. Percent reduction in ISB (comparability with Stuart & Rubin, 2008)

Generated 2026-12-13 00:51 by analysis/analyze_full_v1.R (R 4.5.1) from results/full_v1 (13,284 conditions, 500 replications, J = 50, seed 2008).
Value (MCSE). A cell is a mean over conditions (B, s2t, Nc1/Nt; g2 for W; d1 = .5 and 1 in δ₁ > 0); its MCSE is a jackknife over the 500 replications (the conditions share random numbers). Unavailable and no added noise conditions are left out. Signed bias is never averaged over a. Benchmark (X) SE ratios and coverage are not interpreted.

pct_red = 100 (1 - mean ISB / mean IISB) per condition, then averaged over the cell; MCSE by the jackknife. Not used for ranking: it can be high when biases offset (δ₁ > 0, constant-d model).

## δ₁ = 0, constant-d model

| method | error structure | ρ | a = -.5 | a = 0 | a = .5 |
| --- | --- | --- | --- | --- | --- |
| true X (benchmark) | — | 1.0 | 100.0 (0.0) | 100.0 (0.0) | 100.0 (0.0) |
| observed W | common error variance | 0.9 | 98.9 (0.0) | 98.6 (0.0) | 97.5 (0.1) |
| observed W | common error variance | 0.8 | 96.4 (0.1) | 95.2 (0.1) | 92.8 (0.2) |
| observed W | common error variance | 0.7 | 92.4 (0.2) | 89.9 (0.2) | 86.1 (0.3) |
| observed W | common error variance | 0.6 | 86.6 (0.2) | 82.6 (0.3) | 77.8 (0.4) |
| observed W | equal reliability | 0.9 | 98.7 (0.1) | 98.6 (0.0) | 97.7 (0.1) |
| observed W | equal reliability | 0.8 | 95.9 (0.1) | 95.2 (0.1) | 92.9 (0.2) |
| observed W | equal reliability | 0.7 | 91.4 (0.2) | 89.8 (0.2) | 86.2 (0.3) |
| observed W | equal reliability | 0.6 | 85.1 (0.3) | 82.5 (0.3) | 77.5 (0.4) |
| Kelley score | common error variance | 0.9 | 99.5 (0.0) | 99.6 (0.0) | 98.8 (0.1) |
| Kelley score | common error variance | 0.8 | 99.0 (0.0) | 99.1 (0.0) | 97.4 (0.1) |
| Kelley score | common error variance | 0.7 | 98.3 (0.1) | 98.4 (0.1) | 95.5 (0.2) |
| Kelley score | common error variance | 0.6 | 97.4 (0.1) | 97.6 (0.1) | 92.5 (0.4) |
| Kelley score | equal reliability | 0.9 | 99.3 (0.0) | 99.6 (0.0) | 98.9 (0.0) |
| Kelley score | equal reliability | 0.8 | 98.3 (0.1) | 99.1 (0.0) | 97.2 (0.1) |
| Kelley score | equal reliability | 0.7 | 97.1 (0.2) | 98.4 (0.1) | 95.1 (0.2) |
| Kelley score | equal reliability | 0.6 | 95.5 (0.2) | 97.6 (0.1) | 92.1 (0.3) |
| noise-equalized Kelley score | common error variance | 0.9 | 99.5 (0.0) | 99.5 (0.0) | 98.5 (0.1) |
| noise-equalized Kelley score | common error variance | 0.8 | 98.7 (0.1) | 98.7 (0.1) | 96.1 (0.2) |
| noise-equalized Kelley score | common error variance | 0.7 | 96.7 (0.2) | 94.8 (0.3) | 83.1 (1.1) |
| noise-equalized Kelley score | common error variance | 0.6 | 94.2 (0.4) | 98.0 (0.1) | 98.3 (0.1) |
| noise-equalized Kelley score | equal reliability | 0.9 | 98.5 (0.1) | 99.2 (0.0) | 98.3 (0.1) |
| noise-equalized Kelley score | equal reliability | 0.8 | 96.1 (0.2) | 97.9 (0.1) | 95.3 (0.2) |
| noise-equalized Kelley score | equal reliability | 0.7 | 86.9 (0.7) | 91.8 (0.4) | 81.2 (1.1) |

## δ₁ > 0, score-varying-d model

| method | error structure | ρ | a = -.5 | a = 0 | a = .5 |
| --- | --- | --- | --- | --- | --- |
| true X (benchmark) | — | 1.0 | 100.0 (0.0) | 100.0 (0.0) | 100.0 (0.0) |
| observed W | common error variance | 0.9 | 99.0 (0.0) | 98.5 (0.0) | 97.1 (0.1) |
| observed W | common error variance | 0.8 | 96.7 (0.1) | 95.0 (0.1) | 91.8 (0.2) |
| observed W | common error variance | 0.7 | 93.1 (0.1) | 89.6 (0.2) | 84.6 (0.3) |
| observed W | common error variance | 0.6 | 87.7 (0.2) | 82.3 (0.3) | 76.0 (0.4) |
| observed W | equal reliability | 0.9 | 98.8 (0.0) | 98.5 (0.0) | 97.3 (0.1) |
| observed W | equal reliability | 0.8 | 96.4 (0.1) | 95.0 (0.1) | 92.0 (0.2) |
| observed W | equal reliability | 0.7 | 92.4 (0.2) | 89.5 (0.2) | 84.8 (0.3) |
| observed W | equal reliability | 0.6 | 86.7 (0.3) | 82.2 (0.3) | 75.6 (0.4) |
| Kelley score | common error variance | 0.9 | 99.5 (0.0) | 99.4 (0.0) | 98.4 (0.1) |
| Kelley score | common error variance | 0.8 | 98.9 (0.0) | 98.7 (0.1) | 96.5 (0.2) |
| Kelley score | common error variance | 0.7 | 98.2 (0.1) | 97.7 (0.1) | 93.6 (0.3) |
| Kelley score | common error variance | 0.6 | 97.2 (0.1) | 96.2 (0.1) | 89.1 (0.5) |
| Kelley score | equal reliability | 0.9 | 99.2 (0.0) | 99.4 (0.0) | 98.4 (0.1) |
| Kelley score | equal reliability | 0.8 | 98.2 (0.1) | 98.7 (0.1) | 96.3 (0.2) |
| Kelley score | equal reliability | 0.7 | 96.9 (0.2) | 97.8 (0.1) | 93.4 (0.3) |
| Kelley score | equal reliability | 0.6 | 95.1 (0.3) | 96.4 (0.1) | 89.2 (0.4) |
| noise-equalized Kelley score | common error variance | 0.9 | 99.5 (0.0) | 99.3 (0.0) | 98.0 (0.1) |
| noise-equalized Kelley score | common error variance | 0.8 | 98.6 (0.1) | 98.2 (0.1) | 94.7 (0.3) |
| noise-equalized Kelley score | common error variance | 0.7 | 96.5 (0.1) | 93.3 (0.3) | 78.0 (1.3) |
| noise-equalized Kelley score | common error variance | 0.6 | 92.6 (0.3) | 94.1 (0.2) | 93.8 (0.3) |
| noise-equalized Kelley score | equal reliability | 0.9 | 98.4 (0.1) | 98.6 (0.1) | 97.2 (0.1) |
| noise-equalized Kelley score | equal reliability | 0.8 | 94.9 (0.2) | 95.2 (0.2) | 91.8 (0.4) |
| noise-equalized Kelley score | equal reliability | 0.7 | 69.6 (1.5) | 66.0 (1.4) | 56.7 (1.7) |

## δ₁ > 0, constant-d model

| method | error structure | ρ | a = -.5 | a = 0 | a = .5 |
| --- | --- | --- | --- | --- | --- |
| true X (benchmark) | — | 1.0 | 50.5 (1.1) | 92.1 (0.1) | 83.7 (0.2) |
| observed W | common error variance | 0.9 | 56.6 (0.8) | 96.0 (0.1) | 91.7 (0.2) |
| observed W | common error variance | 0.8 | 60.7 (0.7) | 96.7 (0.1) | 94.7 (0.1) |
| observed W | common error variance | 0.7 | 62.5 (0.5) | 94.3 (0.1) | 93.1 (0.2) |
| observed W | common error variance | 0.6 | 61.6 (0.5) | 88.6 (0.3) | 87.6 (0.3) |
| observed W | equal reliability | 0.9 | 51.1 (0.9) | 95.7 (0.1) | 90.8 (0.2) |
| observed W | equal reliability | 0.8 | 51.6 (0.8) | 96.3 (0.1) | 93.4 (0.1) |
| observed W | equal reliability | 0.7 | 50.5 (0.8) | 93.9 (0.1) | 91.7 (0.2) |
| observed W | equal reliability | 0.6 | 48.4 (0.7) | 88.5 (0.2) | 86.2 (0.3) |
| Kelley score | common error variance | 0.9 | 46.2 (1.1) | 90.9 (0.2) | 81.0 (0.3) |
| Kelley score | common error variance | 0.8 | 42.5 (1.1) | 89.6 (0.2) | 77.9 (0.5) |
| Kelley score | common error variance | 0.7 | 38.6 (1.1) | 88.0 (0.3) | 73.7 (0.7) |
| Kelley score | common error variance | 0.6 | 34.5 (1.1) | 86.0 (0.4) | 68.0 (1.1) |
| Kelley score | equal reliability | 0.9 | 52.4 (0.9) | 91.3 (0.2) | 82.5 (0.4) |
| Kelley score | equal reliability | 0.8 | 54.4 (0.8) | 90.3 (0.3) | 80.4 (0.5) |
| Kelley score | equal reliability | 0.7 | 55.8 (0.7) | 89.1 (0.3) | 77.5 (0.8) |
| Kelley score | equal reliability | 0.6 | 56.4 (0.7) | 87.6 (0.5) | 72.9 (1.0) |
| noise-equalized Kelley score | common error variance | 0.9 | 24.8 (1.6) | 88.4 (0.2) | 77.7 (0.3) |
| noise-equalized Kelley score | common error variance | 0.8 | 17.5 (1.7) | 86.4 (0.3) | 72.7 (0.5) |
| noise-equalized Kelley score | common error variance | 0.7 | 5.0 (1.8) | 80.4 (0.5) | 53.9 (1.5) |
| noise-equalized Kelley score | common error variance | 0.6 | -119.9 (4.1) | 65.8 (0.9) | 40.7 (1.4) |
| noise-equalized Kelley score | equal reliability | 0.9 | 12.7 (1.7) | 86.3 (0.3) | 74.3 (0.5) |
| noise-equalized Kelley score | equal reliability | 0.8 | -16.5 (2.1) | 80.2 (0.5) | 62.9 (0.9) |
| noise-equalized Kelley score | equal reliability | 0.7 | -72.2 (2.9) | 62.9 (1.2) | 28.7 (2.1) |

