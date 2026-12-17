# T5. Conditions whose bias is indistinguishable from the benchmark's

Per SR08 condition and d model: |bias_method - bias_benchmark| <= 2 MCSE of the paired difference method - benchmark over the 500 replications. Count of such conditions / conditions (noise-equalized Kelley score: available conditions with added noise only). Main d models: sr08 at δ₁ = 0, dx at δ₁ > 0.

## δ₁ = 0, constant-d model

| method | error structure | ρ | a = -.5 | a = 0 | a = .5 |
| --- | --- | --- | --- | --- | --- |
| observed W | common error variance | 0.9 | 2/54 | 0/54 | 6/54 |
| observed W | common error variance | 0.8 | 0/54 | 0/54 | 0/54 |
| observed W | common error variance | 0.7 | 0/54 | 0/54 | 0/54 |
| observed W | common error variance | 0.6 | 0/54 | 0/54 | 0/54 |
| observed W | equal reliability | 0.9 | 0/54 | 0/54 | 0/54 |
| observed W | equal reliability | 0.8 | 0/54 | 0/54 | 0/54 |
| observed W | equal reliability | 0.7 | 0/54 | 0/54 | 0/54 |
| observed W | equal reliability | 0.6 | 0/54 | 0/54 | 0/54 |
| Kelley score | common error variance | 0.9 | 12/18 | 17/18 | 13/18 |
| Kelley score | common error variance | 0.8 | 11/18 | 17/18 | 9/18 |
| Kelley score | common error variance | 0.7 | 11/18 | 18/18 | 6/18 |
| Kelley score | common error variance | 0.6 | 6/18 | 18/18 | 6/18 |
| Kelley score | equal reliability | 0.9 | 6/18 | 18/18 | 6/18 |
| Kelley score | equal reliability | 0.8 | 6/18 | 18/18 | 6/18 |
| Kelley score | equal reliability | 0.7 | 6/18 | 18/18 | 6/18 |
| Kelley score | equal reliability | 0.6 | 6/18 | 18/18 | 6/18 |
| noise-equalized Kelley score | common error variance | 0.9 | 12/12 | 12/12 | 12/12 |
| noise-equalized Kelley score | common error variance | 0.8 | 12/12 | 12/12 | 12/12 |
| noise-equalized Kelley score | common error variance | 0.7 | 8/12 | 12/12 | 12/12 |
| noise-equalized Kelley score | common error variance | 0.6 | 6/6 | 6/6 | 6/6 |
| noise-equalized Kelley score | equal reliability | 0.9 | 12/12 | 12/12 | 12/12 |
| noise-equalized Kelley score | equal reliability | 0.8 | 11/12 | 12/12 | 12/12 |
| noise-equalized Kelley score | equal reliability | 0.7 | 9/12 | 12/12 | 12/12 |

## δ₁ > 0, score-varying-d model

| method | error structure | ρ | a = -.5 | a = 0 | a = .5 |
| --- | --- | --- | --- | --- | --- |
| observed W | common error variance | 0.9 | 11/108 | 0/108 | 12/108 |
| observed W | common error variance | 0.8 | 5/108 | 0/108 | 0/108 |
| observed W | common error variance | 0.7 | 0/108 | 0/108 | 0/108 |
| observed W | common error variance | 0.6 | 0/108 | 0/108 | 0/108 |
| observed W | equal reliability | 0.9 | 0/108 | 0/108 | 0/108 |
| observed W | equal reliability | 0.8 | 0/108 | 0/108 | 0/108 |
| observed W | equal reliability | 0.7 | 0/108 | 0/108 | 0/108 |
| observed W | equal reliability | 0.6 | 0/108 | 0/108 | 0/108 |
| Kelley score | common error variance | 0.9 | 26/36 | 36/36 | 29/36 |
| Kelley score | common error variance | 0.8 | 24/36 | 36/36 | 20/36 |
| Kelley score | common error variance | 0.7 | 20/36 | 36/36 | 20/36 |
| Kelley score | common error variance | 0.6 | 17/36 | 36/36 | 15/36 |
| Kelley score | equal reliability | 0.9 | 12/36 | 36/36 | 12/36 |
| Kelley score | equal reliability | 0.8 | 12/36 | 36/36 | 12/36 |
| Kelley score | equal reliability | 0.7 | 12/36 | 36/36 | 12/36 |
| Kelley score | equal reliability | 0.6 | 12/36 | 36/36 | 12/36 |
| noise-equalized Kelley score | common error variance | 0.9 | 24/24 | 24/24 | 24/24 |
| noise-equalized Kelley score | common error variance | 0.8 | 24/24 | 24/24 | 24/24 |
| noise-equalized Kelley score | common error variance | 0.7 | 15/24 | 22/24 | 24/24 |
| noise-equalized Kelley score | common error variance | 0.6 | 11/12 | 12/12 | 12/12 |
| noise-equalized Kelley score | equal reliability | 0.9 | 24/24 | 24/24 | 24/24 |
| noise-equalized Kelley score | equal reliability | 0.8 | 22/24 | 24/24 | 24/24 |
| noise-equalized Kelley score | equal reliability | 0.7 | 12/24 | 22/24 | 24/24 |

## δ₁ = 0, score-varying-d model

| method | error structure | ρ | a = -.5 | a = 0 | a = .5 |
| --- | --- | --- | --- | --- | --- |
| observed W | common error variance | 0.9 | 5/54 | 0/54 | 6/54 |
| observed W | common error variance | 0.8 | 2/54 | 0/54 | 0/54 |
| observed W | common error variance | 0.7 | 0/54 | 0/54 | 0/54 |
| observed W | common error variance | 0.6 | 0/54 | 0/54 | 0/54 |
| observed W | equal reliability | 0.9 | 0/54 | 0/54 | 0/54 |
| observed W | equal reliability | 0.8 | 0/54 | 0/54 | 0/54 |
| observed W | equal reliability | 0.7 | 0/54 | 0/54 | 0/54 |
| observed W | equal reliability | 0.6 | 0/54 | 0/54 | 0/54 |
| Kelley score | common error variance | 0.9 | 13/18 | 18/18 | 13/18 |
| Kelley score | common error variance | 0.8 | 12/18 | 18/18 | 10/18 |
| Kelley score | common error variance | 0.7 | 11/18 | 18/18 | 10/18 |
| Kelley score | common error variance | 0.6 | 9/18 | 18/18 | 7/18 |
| Kelley score | equal reliability | 0.9 | 6/18 | 18/18 | 6/18 |
| Kelley score | equal reliability | 0.8 | 6/18 | 18/18 | 6/18 |
| Kelley score | equal reliability | 0.7 | 6/18 | 18/18 | 6/18 |
| Kelley score | equal reliability | 0.6 | 6/18 | 18/18 | 6/18 |
| noise-equalized Kelley score | common error variance | 0.9 | 12/12 | 12/12 | 12/12 |
| noise-equalized Kelley score | common error variance | 0.8 | 12/12 | 12/12 | 12/12 |
| noise-equalized Kelley score | common error variance | 0.7 | 8/12 | 11/12 | 12/12 |
| noise-equalized Kelley score | common error variance | 0.6 | 6/6 | 6/6 | 6/6 |
| noise-equalized Kelley score | equal reliability | 0.9 | 12/12 | 12/12 | 12/12 |
| noise-equalized Kelley score | equal reliability | 0.8 | 11/12 | 12/12 | 12/12 |
| noise-equalized Kelley score | equal reliability | 0.7 | 4/12 | 10/12 | 12/12 |

## δ₁ > 0, constant-d model

| method | error structure | ρ | a = -.5 | a = 0 | a = .5 |
| --- | --- | --- | --- | --- | --- |
| observed W | common error variance | 0.9 | 4/108 | 0/108 | 12/108 |
| observed W | common error variance | 0.8 | 2/108 | 0/108 | 0/108 |
| observed W | common error variance | 0.7 | 2/108 | 0/108 | 0/108 |
| observed W | common error variance | 0.6 | 2/108 | 0/108 | 0/108 |
| observed W | equal reliability | 0.9 | 5/108 | 0/108 | 0/108 |
| observed W | equal reliability | 0.8 | 3/108 | 0/108 | 0/108 |
| observed W | equal reliability | 0.7 | 2/108 | 0/108 | 0/108 |
| observed W | equal reliability | 0.6 | 1/108 | 0/108 | 0/108 |
| Kelley score | common error variance | 0.9 | 5/36 | 17/36 | 11/36 |
| Kelley score | common error variance | 0.8 | 3/36 | 15/36 | 6/36 |
| Kelley score | common error variance | 0.7 | 1/36 | 13/36 | 4/36 |
| Kelley score | common error variance | 0.6 | 1/36 | 13/36 | 4/36 |
| Kelley score | equal reliability | 0.9 | 4/36 | 25/36 | 5/36 |
| Kelley score | equal reliability | 0.8 | 3/36 | 22/36 | 4/36 |
| Kelley score | equal reliability | 0.7 | 1/36 | 19/36 | 3/36 |
| Kelley score | equal reliability | 0.6 | 1/36 | 18/36 | 3/36 |
| noise-equalized Kelley score | common error variance | 0.9 | 8/24 | 10/24 | 10/24 |
| noise-equalized Kelley score | common error variance | 0.8 | 4/24 | 9/24 | 9/24 |
| noise-equalized Kelley score | common error variance | 0.7 | 3/24 | 8/24 | 8/24 |
| noise-equalized Kelley score | common error variance | 0.6 | 0/12 | 0/12 | 0/12 |
| noise-equalized Kelley score | equal reliability | 0.9 | 9/24 | 10/24 | 10/24 |
| noise-equalized Kelley score | equal reliability | 0.8 | 4/24 | 8/24 | 8/24 |
| noise-equalized Kelley score | equal reliability | 0.7 | 2/24 | 8/24 | 8/24 |

## Overall, main d models

| method | error structure | conditions | within 2 MCSE of benchmark | share |
| --- | --- | --- | --- | --- |
| observed W | common error variance | 1944 | 36 | 0.019 |
| observed W | equal reliability | 1944 | 0 | 0.000 |
| Kelley score | common error variance | 648 | 459 | 0.708 |
| Kelley score | equal reliability | 648 | 360 | 0.556 |
| noise-equalized Kelley score | common error variance | 378 | 362 | 0.958 |
| noise-equalized Kelley score | equal reliability | 324 | 304 | 0.938 |

