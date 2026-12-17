# T15. 90% intervals for coefficient alpha: the module and two R packages

Generated 2026-12-12 11:22 by analysis/reliability_ci_packages.R (R version 4.5.1 (2025-06-13 ucrt); MBESS 5.0.1, Cronbach 0.4). One data set per row group: parallel items, population alpha = 0.80, seed 2026.
max |diff|: largest absolute difference in either bound from the module interval with the same formula (MBESS parallel vs vanzyl; MBESS icc vs vanzyl_log; MBESS feldt vs feldt; MBESS ml and Cronbach zyl vs alpha_ci_cov). Cronbach logit has no counterpart in the module.

MBESS parallel and MBESS feldt equal the module to rounding. MBESS icc and Cronbach zyl use n = N where the module uses n = N - 1 (van Zyl et al.); with n = N the module reproduces them to 1e-9. The differences shrink as N grows. MBESS ml gets the normal-theory SE from a model fitted in lavaan; on the p = 6, N = 100 data it is 0.4% smaller than the module's.

| p | N | method | alpha_hat | lower | upper | width | max abs diff vs module |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 6 | 100 | alpha_ci, vanzyl (eq. 22) | 0.7929 | 0.7399 | 0.8460 | 0.1061 |  |
| 6 | 100 | MBESS parallel | 0.7929 | 0.7399 | 0.8460 | 0.1061 | 0.00000 |
| 6 | 100 | alpha_ci, vanzyl_log (eq. 14) | 0.7929 | 0.7325 | 0.8397 | 0.1072 |  |
| 6 | 100 | MBESS icc | 0.7929 | 0.7328 | 0.8395 | 0.1067 | 0.00034 |
| 6 | 100 | alpha_ci, feldt | 0.7929 | 0.7356 | 0.8419 | 0.1063 |  |
| 6 | 100 | MBESS feldt | 0.7929 | 0.7356 | 0.8419 | 0.1063 | 0.00000 |
| 6 | 100 | alpha_ci_cov (eqs. 20-21) | 0.7929 | 0.7402 | 0.8457 | 0.1055 |  |
| 6 | 100 | MBESS ml | 0.7929 | 0.7404 | 0.8455 | 0.1050 | 0.00021 |
| 6 | 100 | Cronbach zyl | 0.7929 | 0.7405 | 0.8454 | 0.1049 | 0.00026 |
| 6 | 100 | Cronbach logit | 0.7929 | 0.7356 | 0.8405 | 0.1050 |  |
| 6 | 300 | alpha_ci, vanzyl (eq. 22) | 0.8104 | 0.7824 | 0.8383 | 0.0559 |  |
| 6 | 300 | MBESS parallel | 0.8104 | 0.7824 | 0.8383 | 0.0559 | 0.00000 |
| 6 | 300 | alpha_ci, vanzyl_log (eq. 14) | 0.8104 | 0.7803 | 0.8364 | 0.0561 |  |
| 6 | 300 | MBESS icc | 0.8104 | 0.7803 | 0.8363 | 0.0560 | 0.00005 |
| 6 | 300 | alpha_ci, feldt | 0.8104 | 0.7812 | 0.8371 | 0.0559 |  |
| 6 | 300 | MBESS feldt | 0.8104 | 0.7812 | 0.8371 | 0.0559 | 0.00000 |
| 6 | 300 | alpha_ci_cov (eqs. 20-21) | 0.8104 | 0.7824 | 0.8384 | 0.0560 |  |
| 6 | 300 | MBESS ml | 0.8104 | 0.7826 | 0.8382 | 0.0556 | 0.00020 |
| 6 | 300 | Cronbach zyl | 0.8104 | 0.7824 | 0.8383 | 0.0559 | 0.00005 |
| 6 | 300 | Cronbach logit | 0.8104 | 0.7809 | 0.8368 | 0.0559 |  |
| 10 | 100 | alpha_ci, vanzyl (eq. 22) | 0.8133 | 0.7673 | 0.8593 | 0.0920 |  |
| 10 | 100 | MBESS parallel | 0.8133 | 0.7673 | 0.8593 | 0.0920 | 0.00000 |
| 10 | 100 | alpha_ci, vanzyl_log (eq. 14) | 0.8133 | 0.7611 | 0.8541 | 0.0930 |  |
| 10 | 100 | MBESS icc | 0.8133 | 0.7614 | 0.8539 | 0.0925 | 0.00029 |
| 10 | 100 | alpha_ci, feldt | 0.8133 | 0.7642 | 0.8563 | 0.0920 |  |
| 10 | 100 | MBESS feldt | 0.8133 | 0.7642 | 0.8563 | 0.0920 | 0.00000 |
| 10 | 100 | alpha_ci_cov (eqs. 20-21) | 0.8133 | 0.7676 | 0.8590 | 0.0914 |  |
| 10 | 100 | MBESS ml | 0.8133 | 0.7672 | 0.8594 | 0.0922 | 0.00039 |
| 10 | 100 | Cronbach zyl | 0.8133 | 0.7678 | 0.8588 | 0.0909 | 0.00023 |
| 10 | 100 | Cronbach logit | 0.8133 | 0.7635 | 0.8546 | 0.0911 |  |
| 10 | 300 | alpha_ci, vanzyl (eq. 22) | 0.7536 | 0.7186 | 0.7885 | 0.0699 |  |
| 10 | 300 | MBESS parallel | 0.7536 | 0.7186 | 0.7885 | 0.0699 | 0.00000 |
| 10 | 300 | alpha_ci, vanzyl_log (eq. 14) | 0.7536 | 0.7160 | 0.7861 | 0.0701 |  |
| 10 | 300 | MBESS icc | 0.7536 | 0.7161 | 0.7861 | 0.0700 | 0.00007 |
| 10 | 300 | alpha_ci, feldt | 0.7536 | 0.7173 | 0.7872 | 0.0699 |  |
| 10 | 300 | MBESS feldt | 0.7536 | 0.7173 | 0.7872 | 0.0699 | 0.00000 |
| 10 | 300 | alpha_ci_cov (eqs. 20-21) | 0.7536 | 0.7187 | 0.7885 | 0.0698 |  |
| 10 | 300 | MBESS ml | 0.7536 | 0.7186 | 0.7885 | 0.0699 | 0.00006 |
| 10 | 300 | Cronbach zyl | 0.7536 | 0.7187 | 0.7884 | 0.0697 | 0.00006 |
| 10 | 300 | Cronbach logit | 0.7536 | 0.7171 | 0.7867 | 0.0697 |  |

