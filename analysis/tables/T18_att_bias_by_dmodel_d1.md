# T18. Mean |bias of the ATT estimate|, by d model and δ₁ (each method, benchmark included)

Generated 2026-12-13 17:23 by analysis/method_by_factor.R from results/full_v1.

Mean over the conditions of |bias of the ATT estimate| (true ATT = 0), with its MCSE (jackknife over the 500 replications) and the number of conditions. Letters with the cut-offs of T17: Y ≤ .02 < H ≤ .05 < N, assigned from the printed (3-digit) mean. The ATT bias includes the extrapolation bias of the constant d when δ₁ > 0, which no matching variable removes; there W's positive measurement-error bias offsets part of the negative extrapolation bias, so |bias| alone would favour W. T17 (excess over the benchmark) measures what the matching variable does. Not available and no-added-noise conditions of the noise-equalized Kelley score are left out; W: every C2 location g₂ is included.

Near a cut-off (within 2 MCSE): none.

| d model | δ₁ | true X (benchmark) | observed W | Kelley score | noise-equalized Kelley score |
|---|---|---|---|---|---|
| score-varying d | 0 | Y .003 (<.0001), n = 54 | N .180 (.0020), n = 1296 | Y .013 (.0012), n = 432 | Y .007 (.0027), n = 234 |
| score-varying d | 0.5 | Y .003 (<.0001), n = 54 | N .180 (.0020), n = 1296 | Y .013 (.0012), n = 432 | Y .008 (.0027), n = 234 |
| score-varying d | 1 | Y .003 (<.0001), n = 54 | N .180 (.0021), n = 1296 | Y .014 (.0011), n = 432 | Y .008 (.0027), n = 234 |
| constant d | 0 | Y .003 (<.0001), n = 54 | N .180 (.0019), n = 1296 | Y .014 (.0013), n = 432 | Y .006 (.0023), n = 234 |
| constant d | 0.5 | N .142 (.0013), n = 54 | N .169 (.0015), n = 1296 | N .155 (.0024), n = 432 | N .193 (.0022), n = 234 |
| constant d | 1 | N .286 (.0026), n = 54 | N .213 (.0015), n = 1296 | N .311 (.0037), n = 432 | N .388 (.0038), n = 234 |
