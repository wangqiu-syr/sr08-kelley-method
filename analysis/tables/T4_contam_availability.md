# T4. noise equalization: availability and no added noise, by err, rho and s2t

Each err x rho x s2t cell has 108 noise-equalized Kelley score conditions (the 54 SR08 bases with that s2t x 2 d models). nu2max = largest added error variance nu_g^2 over T, C1, C2 (Inf = not available: some group's true-score variance is below the target posterior variance). no added noise: all nu_g^2 = 0 (noise-equalized Kelley score = Kelley score exactly).

| error structure | ρ | σ² in T | conditions | not_available | no added noise | evidence | nu2max |
| --- | --- | --- | --- | --- | --- | --- | --- |
| common error variance | 0.9 | 0.5 | 108 | 0 | 0 | 108 | 0.048 |
| common error variance | 0.9 | 1.0 | 108 | 0 | 108 | 0 | 0.000 |
| common error variance | 0.9 | 1.5 | 108 | 0 | 0 | 108 | 0.004 |
| common error variance | 0.8 | 0.5 | 108 | 0 | 0 | 108 | 0.375 |
| common error variance | 0.8 | 1.0 | 108 | 0 | 108 | 0 | 0.000 |
| common error variance | 0.8 | 1.5 | 108 | 0 | 0 | 108 | 0.025 |
| common error variance | 0.7 | 0.5 | 108 | 0 | 0 | 108 | 3.857 |
| common error variance | 0.7 | 1.0 | 108 | 0 | 108 | 0 | 0.000 |
| common error variance | 0.7 | 1.5 | 108 | 0 | 0 | 108 | 0.086 |
| common error variance | 0.6 | 0.5 | 108 | 108 | 0 | 0 | Inf |
| common error variance | 0.6 | 1.0 | 108 | 0 | 108 | 0 | 0.000 |
| common error variance | 0.6 | 1.5 | 108 | 0 | 0 | 108 | 0.267 |
| equal reliability | 0.9 | 0.5 | 108 | 0 | 0 | 108 | 0.159 |
| equal reliability | 0.9 | 1.0 | 108 | 0 | 108 | 0 | 0.000 |
| equal reliability | 0.9 | 1.5 | 108 | 0 | 0 | 108 | 0.159 |
| equal reliability | 0.8 | 0.5 | 108 | 0 | 0 | 108 | 0.625 |
| equal reliability | 0.8 | 1.0 | 108 | 0 | 108 | 0 | 0.000 |
| equal reliability | 0.8 | 1.5 | 108 | 0 | 0 | 108 | 0.625 |
| equal reliability | 0.7 | 0.5 | 108 | 0 | 0 | 108 | 4.286 |
| equal reliability | 0.7 | 1.0 | 108 | 0 | 108 | 0 | 0.000 |
| equal reliability | 0.7 | 1.5 | 108 | 0 | 0 | 108 | 4.286 |
| equal reliability | 0.6 | 0.5 | 108 | 108 | 0 | 0 | Inf |
| equal reliability | 0.6 | 1.0 | 108 | 0 | 108 | 0 | 0.000 |
| equal reliability | 0.6 | 1.5 | 108 | 108 | 0 | 0 | Inf |

Totals: 2592 noise-equalized Kelley score conditions, 324 not available, 864 no added noise, 1404 evidence.
