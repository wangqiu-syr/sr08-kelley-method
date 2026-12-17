# P0 tests

Run 2026-12-11 16:16, R 4.4.1, reps = 20, J = 10 (T9: 500, 50).
T10: 500 reps, J = 50, report only.

| Test | Value | Pass |
| --- | --- | --- |
| T1 oracle = engine(a0 = linear) (per rep: q, se, pct_c1; summary), base 1249 (a = 0.5) | 0.00e+00 | yes |
| T1 oracle = engine(a0 = linear) (per rep: q, se, pct_c1; summary), base 1421 (a = 0.5) | 0.00e+00 | yes |
| T1 oracle = engine(a0 = linear) (per rep: q, se, pct_c1; summary), base 375 (a = -0.5) | 0.00e+00 | yes |
| T1 oracle = engine(a0 = linear) (per rep: q, se, pct_c1; summary), base 889 (a = 0) | 0.00e+00 | yes |
| T1 oracle = engine(a0 = linear) (per rep: q, se, pct_c1; summary), base 1013 (a = 0) | 0.00e+00 | yes |
| T2 W(rho=1) = oracle, base 1249 | 4.42e-17 | yes |
| T2 W(rho=1) = oracle, base 1421 | 1.11e-16 | yes |
| T2 W(rho=1) = oracle, base 375 | 0.00e+00 | yes |
| T2 W(rho=1) = oracle, base 889 | 5.64e-18 | yes |
| T2 W(rho=1) = oracle, base 1013 | 1.11e-16 | yes |
| T3 kpool = W, common | 1.11e-16 | yes |
| T3 kpool = W, equal | 1.11e-16 | yes |
| T4 W equal base 1249 (s2t 1.0) | C1 - theory 0.0068 (limit 0.0452); C2:T - theory 0.0492 (limit 0.1496); C1:C2 - theory -0.0164 (limit 0.0643) | yes |
| T4 kelley equal base 1249 (s2t 1.0) | C1 - score gap -0.0106 (limit 0.0743); C2:T 0.0284 (limit 0.1234); C1:C2 -0.0308 (limit 0.0781) | yes |
| T4 W equal base 1421 (s2t 1.5) | C1 - theory -0.0265 (limit 0.0598); C2:T - theory 0.0101 (limit 0.0818); C1:C2 - theory -0.0047 (limit 0.0490) | yes |
| T4 kelley equal base 1421 (s2t 1.5) | C1 - score gap -0.0001 (limit 0.0671); C2:T 0.0016 (limit 0.0837); C1:C2 -0.0045 (limit 0.0475) | yes |
| T4 contam equal base 1421 (s2t 1.5) | C1 - score gap 0.0709 (limit 0.1552); C2:T -0.0108 (limit 0.0969); C1:C2 0.0013 (limit 0.1855) | yes |
| T4 W common base 1421 (s2t 1.5) | C1:C2 - theory -0.0057 (limit 0.0549); report only: C1 0.305 (score gap 0.020), C2:T 0.432 | yes |
| T4 kelley common base 1421 (s2t 1.5) | C1 - score gap 0.0005 (limit 0.0604); C2:T 0.0033 (limit 0.0624); C1:C2 -0.0241 (limit 0.0617) | yes |
| T4 contam common base 1421 (s2t 1.5) | C1 - score gap -0.0165 (limit 0.0684); C2:T 0.0048 (limit 0.0675); C1:C2 0.0076 (limit 0.0910) | yes |
| T4 W equal base 375 (s2t 0.5) | C1 - theory 0.0169 (limit 0.0477); C2:T - theory n/a (0 reps with this leg); C1:C2 - theory -0.0182 (limit 0.0507) | yes |
| T4 kelley equal base 375 (s2t 0.5) | C1 - score gap 0.0267 (limit 0.0540); C2:T n/a (0 reps with this leg); C1:C2 -0.0274 (limit 0.0624) | yes |
| T4 contam equal base 375 (s2t 0.5) | C1 - score gap 0.0104 (limit 0.1657); C2:T 0.0639 (limit 0.4011); C1:C2 -0.0212 (limit 0.0749) | yes |
| T4 W common base 375 (s2t 0.5) | C1:C2 - theory -0.0105 (limit 0.0556); report only: C1 0.165 (score gap 0.000), C2:T -1.034 | yes |
| T4 kelley common base 375 (s2t 0.5) | C1 - score gap 0.0102 (limit 0.0670); C2:T n/a (0 reps with this leg); C1:C2 0.0054 (limit 0.0841) | yes |
| T4 contam common base 375 (s2t 0.5) | C1 - score gap 0.0032 (limit 0.1470); C2:T -0.1615 (limit 0.4454); C1:C2 -0.0022 (limit 0.0816) | yes |
| T5 contam post var equal, common, s2t=0.5 | 0.4500 / 0.4500 / 0.4500 | yes |
| T5 simulated Var(X - K), common, s2t=0.5 | 0.4494 / 0.4478 / 0.4495 (target 0.4500) | yes |
| T5 contam post var equal, common, s2t=1.5 | 0.1875 / 0.1875 / 0.1875 | yes |
| T5 simulated Var(X - K), common, s2t=1.5 | 0.1878 / 0.1867 / 0.1877 (target 0.1875) | yes |
| T5 contam post var equal, equal, s2t=0.5 | 0.4500 / 0.4500 / 0.4500 | yes |
| T5 simulated Var(X - K), equal, s2t=0.5 | 0.4493 / 0.4478 / 0.4495 (target 0.4500) | yes |
| T5 contam post var equal, equal, s2t=1.5 | 0.4500 / 0.4500 / 0.4500 | yes |
| T5 simulated Var(X - K), equal, s2t=1.5 | 0.4505 / 0.4483 / 0.4489 (target 0.4500) | yes |
| T6 |d_err| dx < sr08 (d1 = 1) | sr08 -1.921, dx -0.002 | yes |
| T7 bias_c1 + bias_c2 = estimate | 1.11e-16 | yes |
| T8 = pilot code per rep (19 columns), mu_C2 C1, W | 1.40e-16 | yes |
| T8 = pilot code per rep (19 columns), mu_C2 C1, kelley | 1.13e-14 | yes |
| T8 = pilot code per rep (19 columns), mu_C2 T, W | 5.26e-15 | yes |
| T8 = pilot code per rep (19 columns), mu_C2 T, kelley | 3.43e-15 | yes |
| T9 seconds for one slow setting; grid size | 2.0 s; 13284 settings | yes |
| T10 true X, d1 = 0, sr08, a = .5 (term = 0) | max |se_cov - Rubin SE| 0.0e+00; s2_pair 0.0e+00 (s2hat 2.2e-02); se_ratio 1.561 = 1.561 | yes |
| T10 true X, d1 = 1, dx, a = .5 (term = 0) | max |se_cov - Rubin SE| 0.0e+00; s2_pair 6.0e-32 (s2hat 2.2e-02); se_ratio 2.562 = 2.562 | yes |
| T10 kelley rho .7 common, d1 = 0, sr08, a = .5 | emp SE 0.0772; s2_pair 0.1247 vs s2hat 0.1332; Rubin se_ratio 0.847 (MCSE 0.027), cover 0.904; with cov term 0.913, cover 0.918 | yes |
| T10 kelley rho .7 common, d1 = 0, sr08, a = 0 (linear) | emp SE 0.0998; s2_pair 0.3007 vs s2hat 0.3012; Rubin se_ratio 0.827 (MCSE 0.026), cover 0.890; with cov term 0.922, cover 0.926 | yes |
| T10 W rho .7 equal g2 .5, d1 = 0, sr08, a = .5 | emp SE 0.0658; s2_pair 0.1198 vs s2hat 0.1296; Rubin se_ratio 0.918 (MCSE 0.030), cover 0.110; with cov term 0.962, cover 0.128 | yes |
| T12 a = 0 linear: iisb = xgap_init^2 per rep; emp SE > 0 | max diff 0.0e+00; emp SE 0.0998 | yes |
| T11 kelley sr08 identical for g2 = 0, 1, NA | identical | yes |
| T11 kelley dx identical for g2 = 0, 1, NA | identical | yes |
| T11 contam sr08 identical for g2 = 0, 1, NA | identical | yes |
| T11 contam dx identical for g2 = 0, 1, NA | identical | yes |
| T11 contam_noop at s2t = 1 (contam = kelley exactly); not flagged at s2t = 1.5 | flag TRUE; identical to kelley TRUE | yes |
| T11 default grid (ADEMP final draft): 13,284 settings; kelley/contam rows with g2 = NA; a0 = linear | 13284; 5184 of 5184; a0 linear | yes |
