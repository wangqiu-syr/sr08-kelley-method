# T17. Bias beyond the benchmark, by design factor (each matching method)

Generated 2026-12-14 16:41 by analysis/method_by_factor.R from results/full_v1.

Excess bias of a condition = |bias of the method − bias of the true-X benchmark|, the benchmark in the same Stuart–Rubin condition with the same d model, so the extrapolation bias that the benchmark shares cancels.

- Excess: for each level of the factor, the letter, the mean excess over all conditions at that level and, in brackets, the maximum. Y (removed): mean ≤ .02; H (partly removed): .02 < mean ≤ .05; N (not removed): mean > .05.
- % removed: 100 × (1 − mean excess of the method / mean excess of W), W in the same Stuart–Rubin conditions, d model, ρ and error structure, averaged over the C2 locations g₂ (W is the reference, 0%). Y: ≥ 90%; H: 75% to < 90%; N: < 75%. A percentage does not depend on the size of W's bias; the absolute excess is the bias a user is left with.
- Letters are assigned from the printed value (the mean to 3 digits, the percentage to a whole number).
- Not available and no-added-noise conditions of the noise-equalized Kelley score are left out (at σ²_T = 1 it adds no noise and equals the Kelley score). W: every C2 location g₂ is included in each mean.
- MCSEs (jackknife over the 500 replications) are in the second table.
- Near a cut-off (within 2 MCSE), excess: noise-equalized Kelley score, δ₁ = 0.5 (.022, MCSE .0012); Kelley score, B = 1.5 (.022, MCSE .0017); noise-equalized Kelley score, B = 1 (.022, MCSE .0016); Kelley score, σ²_T = 1.5 (.020, MCSE .0005); noise-equalized Kelley score, a = −0.5 (.022, MCSE .0011); noise-equalized Kelley score, a = 0 (.023, MCSE .0024); noise-equalized Kelley score, a = 0.5 (.021, MCSE .0007); noise-equalized Kelley score, N_C1/N_T = 2 (.021, MCSE .0015); Kelley score, ρ = 0.7 (.020, MCSE .0006); Kelley score, constant d (.022, MCSE .0011).
- Near a cut-off (within 2 MCSE), % removed: Kelley score, σ²_T = 1.5 (90%, MCSE 0.2 points); noise-equalized Kelley score, a = −0.5 (74%, MCSE 1.1 points); noise-equalized Kelley score, a = 0 (90%, MCSE 1.0 points); Kelley score, N_C1/N_T = 5 (90%, MCSE 0.5 points); Kelley score, ρ = 0.6 (90%, MCSE 0.3 points); noise-equalized Kelley score, ρ = 0.9 (90%, MCSE 0.7 points); noise-equalized Kelley score, ρ = 0.8 (89%, MCSE 0.8 points); Kelley score, constant d (89%, MCSE 0.7 points).

| factor | observed W: excess | Kelley score: excess | Kelley score: % removed | noise-equalized Kelley score: excess | noise-equalized Kelley score: % removed |
|---|---|---|---|---|---|
| **Stuart–Rubin factors** | | | | | |
| δ₁ = 0 / 0.5 / 1 | N .177 (.60) / N .185 (.82) / N .200 (1.04) | Y .012 (.08) / Y .017 (.13) / H .023 (.18) | Y 93% / Y 91% / H 89% | Y .004 (.06) / H .022 (.26) / H .040 (.52) | Y 97% / H 87% / H 78% |
| B = 0.5 / 1 / 1.5 | N .094 (.38) / N .186 (.70) / N .282 (1.04) | Y .013 (.07) / Y .016 (.11) / H .022 (.18) | H 86% / Y 91% / Y 92% | Y .013 (.21) / H .022 (.39) / H .032 (.52) | H 85% / H 87% / H 87% |
| σ²_T = 0.5 / 1 / 1.5 | N .172 (.74) / N .184 (.86) / N .207 (1.04) | H .023 (.18) / Y .009 (.11) / Y .020 (.14) | H 87% / Y 95% / Y 90% | Y .008 (.18) / — (no added noise = Kelley score) / H .034 (.52) | Y 94% / — (no added noise = Kelley score) / H 82% |
| a = −0.5 / 0 / 0.5 | N .104 (.36) / N .269 (1.04) / N .189 (1.00) | Y .018 (.14) / Y .008 (.14) / H .025 (.18) | H 83% / Y 97% / H 87% | H .022 (.52) / H .023 (.52) / H .021 (.52) | N 74% / Y 90% / H 88% |
| N_C1/N_T = 2 / 5 | N .189 (1.04) / N .186 (.99) | Y .016 (.16) / Y .018 (.18) | Y 91% / Y 90% | H .021 (.39) / H .023 (.52) | H 87% / H 86% |
| **factors added in this study** | | | | | |
| ρ = 0.9 / 0.8 / 0.7 / 0.6 | N .075 (.28) / N .150 (.54) / N .225 (.79) / N .300 (1.04) | Y .006 (.04) / Y .013 (.08) / Y .020 (.12) / H .029 (.18) | Y 91% / Y 91% / Y 91% / Y 90% | Y .007 (.11) / Y .017 (.26) / H .038 (.52) / H .038 (.23) | Y 90% / H 89% / H 83% / H 89% |
| error structure: common error variance / equal reliability | N .189 (1.04) / N .186 (.97) | Y .013 (.14) / H .021 (.18) | Y 93% / H 89% | Y .015 (.23) / H .030 (.52) | Y 92% / H 80% |
| d model: score-varying d / constant d | N .177 (.60) / N .198 (1.04) | Y .012 (.09) / H .022 (.18) | Y 93% / H 89% | Y .006 (.09) / H .038 (.52) | Y 96% / H 78% |
| C2 location g₂ (W only) = 0 / 0.5 / 1 | N .190 (1.04) / N .188 (1.04) / N .185 (1.04) | — | — | — | — |

## Every level: conditions, mean excess (MCSE), maximum, % removed (MCSE)

| factor | level | method | conditions | mean excess (MCSE) | maximum | letter | % removed (MCSE) | letter |
|---|---|---|---|---|---|---|---|---|
| δ₁ | 0 | observed W | 2592 | .177 (.0019) | .600 | N | reference | — |
| δ₁ | 0.5 | observed W | 2592 | .185 (.0020) | .818 | N | reference | — |
| δ₁ | 1 | observed W | 2592 | .200 (.0023) | 1.039 | N | reference | — |
| δ₁ | 0 | Kelley score | 864 | .012 (.0003) | .083 | Y | 93% (0.2) | Y |
| δ₁ | 0.5 | Kelley score | 864 | .017 (.0007) | .127 | Y | 91% (0.5) | Y |
| δ₁ | 1 | Kelley score | 864 | .023 (.0009) | .177 | H | 89% (0.6) | H |
| δ₁ | 0 | noise-equalized Kelley score | 468 | .004 (.0017) | .060 | Y | 97% (1.1) | Y |
| δ₁ | 0.5 | noise-equalized Kelley score | 468 | .022 (.0012) | .262 | H | 87% (0.7) | H |
| δ₁ | 1 | noise-equalized Kelley score | 468 | .040 (.0014) | .521 | H | 78% (0.8) | H |
| B | 0.5 | observed W | 2592 | .094 (.0019) | .384 | N | reference | — |
| B | 1 | observed W | 2592 | .186 (.0021) | .704 | N | reference | — |
| B | 1.5 | observed W | 2592 | .282 (.0024) | 1.039 | N | reference | — |
| B | 0.5 | Kelley score | 864 | .013 (.0004) | .070 | Y | 86% (0.3) | H |
| B | 1 | Kelley score | 864 | .016 (.0004) | .110 | Y | 91% (0.3) | Y |
| B | 1.5 | Kelley score | 864 | .022 (.0017) | .177 | H | 92% (0.7) | Y |
| B | 0.5 | noise-equalized Kelley score | 468 | .013 (.0016) | .208 | Y | 85% (1.8) | H |
| B | 1 | noise-equalized Kelley score | 468 | .022 (.0016) | .390 | H | 87% (0.9) | H |
| B | 1.5 | noise-equalized Kelley score | 468 | .032 (.0012) | .521 | H | 87% (0.5) | H |
| σ²_T | 0.5 | observed W | 2592 | .172 (.0019) | .738 | N | reference | — |
| σ²_T | 1 | observed W | 2592 | .184 (.0021) | .855 | N | reference | — |
| σ²_T | 1.5 | observed W | 2592 | .207 (.0025) | 1.039 | N | reference | — |
| σ²_T | 0.5 | Kelley score | 864 | .023 (.0010) | .177 | H | 87% (0.7) | H |
| σ²_T | 1 | Kelley score | 864 | .009 (.0009) | .107 | Y | 95% (0.5) | Y |
| σ²_T | 1.5 | Kelley score | 864 | .020 (.0005) | .141 | Y | 90% (0.2) | Y |
| σ²_T | 0.5 | noise-equalized Kelley score | 648 | .008 (.0024) | .175 | Y | 94% (1.7) | Y |
| σ²_T | 1 | noise-equalized Kelley score | 0 | — | — | — | — | — |
| σ²_T | 1.5 | noise-equalized Kelley score | 756 | .034 (.0011) | .521 | H | 82% (0.7) | H |
| a | −0.5 | observed W | 2592 | .104 (.0010) | .357 | N | reference | — |
| a | 0 | observed W | 2592 | .269 (.0030) | 1.039 | N | reference | — |
| a | 0.5 | observed W | 2592 | .189 (.0027) | .995 | N | reference | — |
| a | −0.5 | Kelley score | 864 | .018 (.0004) | .137 | Y | 83% (0.3) | H |
| a | 0 | Kelley score | 864 | .008 (.0011) | .141 | Y | 97% (0.4) | Y |
| a | 0.5 | Kelley score | 864 | .025 (.0007) | .177 | H | 87% (0.5) | H |
| a | −0.5 | noise-equalized Kelley score | 468 | .022 (.0011) | .518 | H | 74% (1.1) | N |
| a | 0 | noise-equalized Kelley score | 468 | .023 (.0024) | .521 | H | 90% (1.0) | Y |
| a | 0.5 | noise-equalized Kelley score | 468 | .021 (.0007) | .518 | H | 88% (0.4) | H |
| N_C1/N_T | 2 | observed W | 3888 | .189 (.0024) | 1.039 | N | reference | — |
| N_C1/N_T | 5 | observed W | 3888 | .186 (.0020) | .993 | N | reference | — |
| N_C1/N_T | 2 | Kelley score | 1296 | .016 (.0005) | .158 | Y | 91% (0.3) | Y |
| N_C1/N_T | 5 | Kelley score | 1296 | .018 (.0008) | .177 | Y | 90% (0.5) | Y |
| N_C1/N_T | 2 | noise-equalized Kelley score | 702 | .021 (.0015) | .394 | H | 87% (0.8) | H |
| N_C1/N_T | 5 | noise-equalized Kelley score | 702 | .023 (.0012) | .521 | H | 86% (0.7) | H |
| ρ | 0.9 | observed W | 1944 | .075 (.0014) | .276 | N | reference | — |
| ρ | 0.8 | observed W | 1944 | .150 (.0020) | .537 | N | reference | — |
| ρ | 0.7 | observed W | 1944 | .225 (.0024) | .786 | N | reference | — |
| ρ | 0.6 | observed W | 1944 | .300 (.0027) | 1.039 | N | reference | — |
| ρ | 0.9 | Kelley score | 648 | .006 (.0004) | .038 | Y | 91% (0.7) | Y |
| ρ | 0.8 | Kelley score | 648 | .013 (.0006) | .076 | Y | 91% (0.5) | Y |
| ρ | 0.7 | Kelley score | 648 | .020 (.0006) | .119 | Y | 91% (0.3) | Y |
| ρ | 0.6 | Kelley score | 648 | .029 (.0008) | .177 | H | 90% (0.3) | Y |
| ρ | 0.9 | noise-equalized Kelley score | 432 | .007 (.0005) | .109 | Y | 90% (0.7) | Y |
| ρ | 0.8 | noise-equalized Kelley score | 432 | .017 (.0012) | .261 | Y | 89% (0.8) | H |
| ρ | 0.7 | noise-equalized Kelley score | 432 | .038 (.0027) | .521 | H | 83% (1.1) | H |
| ρ | 0.6 | noise-equalized Kelley score | 108 | .038 (.0017) | .232 | H | 89% (0.5) | H |
| error structure | common error variance | observed W | 3888 | .189 (.0021) | 1.039 | N | reference | — |
| error structure | equal reliability | observed W | 3888 | .186 (.0021) | .970 | N | reference | — |
| error structure | common error variance | Kelley score | 1296 | .013 (.0008) | .141 | Y | 93% (0.5) | Y |
| error structure | equal reliability | Kelley score | 1296 | .021 (.0004) | .177 | H | 89% (0.3) | H |
| error structure | common error variance | noise-equalized Kelley score | 756 | .015 (.0011) | .232 | Y | 92% (0.6) | Y |
| error structure | equal reliability | noise-equalized Kelley score | 648 | .030 (.0017) | .521 | H | 80% (1.1) | H |
| d model | score-varying d | observed W | 3888 | .177 (.0020) | .603 | N | reference | — |
| d model | constant d | observed W | 3888 | .198 (.0022) | 1.039 | N | reference | — |
| d model | score-varying d | Kelley score | 1296 | .012 (.0003) | .093 | Y | 93% (0.2) | Y |
| d model | constant d | Kelley score | 1296 | .022 (.0011) | .177 | H | 89% (0.7) | H |
| d model | score-varying d | noise-equalized Kelley score | 702 | .006 (.0019) | .089 | Y | 96% (1.2) | Y |
| d model | constant d | noise-equalized Kelley score | 702 | .038 (.0014) | .521 | H | 78% (0.8) | H |
| C2 location g₂ (W only) | 0 | observed W | 2592 | .190 (.0021) | 1.039 | N | reference | — |
| C2 location g₂ (W only) | 0.5 | observed W | 2592 | .188 (.0021) | 1.039 | N | reference | — |
| C2 location g₂ (W only) | 1 | observed W | 2592 | .185 (.0021) | 1.039 | N | reference | — |
