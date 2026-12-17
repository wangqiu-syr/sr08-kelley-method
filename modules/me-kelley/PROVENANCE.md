# Provenance of the me-kelley module

`R/me_kelley.R` is ported and extended from the pilot code `R/sr08_me.R` in the pilot study,
sr08-kelley-pilot (Wang, 2026a; v1.0.0: https://doi.org/10.5281/zenodo.25312326). The pilot code builds only on
the rebuild of the engine (sr08-replication v1.1.0); it contains no code from the 2009 program.

Kept from the pilot: the design, the random-number scheme (engine X draws and imputation streams;
ME draws from seed + 1 in the same order), the twin construction, the outputs.
Changed or added: engine sourced from engines/sr08 (v1.1.0); error structure factor (common vs
equal reliability); graded C2 location g2 and C2 variance v2; pooled Kelley (check); selective
contamination (Lockwood & McCaffrey, 2016); the dx d model; MCSEs in the summary.
pilots/P0_tests.R T8 checks that the equal-reliability W and Kelley settings reproduce the pilot code.
