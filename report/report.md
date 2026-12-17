# Measurement Error and Local/Non-Local Matching on Group-Specific Kelley Scores: The Stuart–Rubin–Kelley Method

[Qiu Wang](https://orcid.org/0000-0003-1635-8050) (Syracuse University) · Version 1.0.0 · December 2026 · Code and data: https://github.com/wangqiu-syr/sr08-kelley-method (v1.0.0: https://doi.org/10.5281/zenodo.25315818)

Text and figures: [CC BY 4.0](../LICENSE-report). Code: [MIT](../LICENSE). How to reproduce every number: the [README](../README.md).

## Abstract

Matching estimators remove bias only on the covariates they match, and the covariates that matter most in
education are often measured with error. Stuart and Rubin (2008) proposed matching treated units first to
local controls and then, for units without a close local match, to a non-local pool, with an adjustment for
the difference between local and non-local controls. I extend their estimator to an error-prone covariate
and evaluate matching on group-specific Kelley scores, the Stuart–Rubin–Kelley (SRK) method, and on a
noise-equalized Kelley score based on Lockwood and McCaffrey's (2016) selective contamination. A simulation
with 13,284 conditions and 500 replications each crosses Stuart and Rubin's design factors with
reliabilities from 0.6 to 0.9, two error structures, three locations of the non-local pool and two models
for the local/non-local difference. Matching on the observed covariate leaves a bias of one minus the reliability times the initial bias, the
classical attenuation, in every matched comparison, and the adjustment for the local/non-local difference
leaves it unchanged. Matching on Kelley scores removes about 90% of this bias at every reliability. A
standard error proposed in this study and checked by simulation, which adds the variance of the estimated group means and a covariance from the
reuse of local controls, gives coverage of 94.7% to 95.1% for the Kelley score with a linear outcome, and close to 95% wherever the
estimate is unbiased. The noise-equalized Kelley score removes more of the remaining bias only in the easier parts of the design
(for example, 94% against 87% when the treated group's variance is small); elsewhere it removes less than the
Kelley score, it is not available at low reliabilities, and it loses up to 83% of the precision near the edge
of its working range.
Two corrections to the Stuart–Rubin estimator are used as tools throughout: a covariate-varying adjustment
for the local/non-local difference and a covariance term in the standard error. Without the first, a
constant adjustment biases every method, including matching on the true covariate, when the difference
changes with the covariate. When the reliability is misjudged by the width of a 90% interval for coefficient alpha in an illustrative case (10 items, 100 persons), the Kelley score keeps a
quarter to a half of the observed covariate's bias. For a single normal covariate with known or precisely estimated
reliabilities, I recommend Kelley scores as the default matching variable.

*Keywords:* matching, measurement error, Kelley score, non-local controls, reliability, simulation

## 1. Introduction

Matching estimators of a treatment effect remove bias only on the covariates they match. In education and
the social sciences, the covariates that matter most, such as prior achievement, ability and family
background, are measured with error. Units matched on an observed score $W = X + u$ are balanced on $W$, but
their true covariate $X$ still differs between groups. This leftover difference biases the estimate even when
every treated unit finds an exact match.

The size of this bias has been known for a long time. With one treated group and one control group,
Cochran (1968a, p. 295) showed that error in the matching variable attenuates the bias that matching removes. With
$h = \sigma^2_u/\sigma^2_X$, the share of the initial bias that matching on $W$ removes is $1/(1 + h)$, which equals the
reliability $\rho$ of $W$ (Cochran, 1968a, 1968b; Rubin, 2006, p. 20). Matching on $W$ therefore removes at most $100\rho\%$ of
the initial bias $B$ and leaves $(1 - \rho)B$. Wang (2010) examined matching for bias reduction in hierarchically
structured data and the role of latent covariates. Wang et al. (2017) studied the same attenuation for
latent-variable matching in multilevel data, and Steiner et al. (2011) showed that unreliable covariates leave bias after
propensity-score adjustment. The attenuation result is the starting point and first motivation of this study.

Many evaluations face a second problem: the local control group is too small or too different from the
treated group to supply a close match for every treated unit. Stuart and Rubin (2008) proposed matching
treated units first to local controls (C1) and then, for treated units without a local match, to a larger
non-local pool (C2). Because non-local controls differ from local ones in ways other than the covariate,
the C2 outcomes are adjusted by an estimated local/non-local difference $d$, which is itself estimated from
local controls matched to non-local ones. The estimator therefore involves matching in three places, which I call
legs: treated units with local controls (T:C1), treated units with non-local controls (T:C2), and local controls with
non-local controls (C1:C2). I rebuilt Stuart and Rubin's simulation and corrected the matching loop (Wang, 2026b).
When the covariate is measured with error, each of the three legs can be imbalanced on $X$, and the
adjustment by $d$ may cancel part of the imbalance or add to it.

A natural remedy is to match on an estimate of the true covariate rather than on $W$. Kelley (1947, p. 409)
estimated a person's true score as a weighted sum of the observed score and the mean of the group to which
the person belongs, $K = \rho W + (1 - \rho)\bar W_g$, with the reliability as the weight (see also Lord & Novick, 1968,
p. 65). Within each group, $K$ is the regression of $X$ on $W$, so units with the same $K$ have the same expected $X$
whatever their group. Lockwood and McCaffrey (2016) showed that no single function of $W$ balances $X$ in
general, but that group-specific functions can. A group-specific Kelley score aligns the conditional mean of
$X$. When the groups' true-score variances differ, it does not align the conditional spread. Lockwood and
McCaffrey's selective contamination adds noise to $W$ in some groups so that the spreads are equal; I call
such a score the noise-equalized Kelley score.

A pilot study applied group-specific Kelley scores to the Stuart–Rubin design under equal reliability
(Wang, 2026a). It found that the Kelley score removes the gap in true $X$ in every leg, but that bias remains
when the outcome is curved and the groups' true-score variances differ, that a constant $d$ is biased when $d$
changes with $X$, and that Rubin's rules understate the variance. The present study addresses these issues.

This study extends the Stuart–Rubin estimator to an error-prone covariate and evaluates matching on
group-specific Kelley scores, which I call the Stuart–Rubin–Kelley (SRK) method. It has four aims:
1. to quantify how measurement error biases the matching estimator, leg by leg;
2. to test whether the adjustment by $d$ cancels that bias or adds to it, across error structures and C2
   locations;
3. to compare matching on $W$, on the Kelley score and on the noise-equalized Kelley score with matching on
   the true covariate;
4. to separate the bias caused by measurement error from the bias caused by extrapolating $d$ from where it
   is estimated to where it is applied.

Two corrections to the Stuart–Rubin estimator are used throughout as tools, so that measurement error can be
judged on its own: a score-varying $d$, which allows the C1 and C2 response surfaces to be non-parallel
(Rubin, 1973a), and a C1-reuse term in the standard error. Both apply with or without measurement error.

Section 2 states the estimator, the bias of matching on $W$, and the two remedies. Section 3 describes the
simulation by the ADEMP structure (Morris et al., 2019). Section 4 reports the results, Section 5 discusses
them and their limits, and Section 6 states what is established.

## 2. The Stuart–Rubin Estimator Under Measurement Error

### 2.1 The estimator and its three legs

The design has three groups: treated units (T), local controls (C1) and an unlimited non-local pool (C2).
Each unit has a true covariate $X$ and an outcome $Y$. A non-local control's outcome differs from a local
control's at the same $X$ by $d$, the local/non-local difference. The estimator of the average treatment effect
on the treated (ATT) has three steps (Stuart & Rubin, 2008, Appendix A; Wang, 2026b).

1. Each treated unit is matched to the nearest local control on the matching variable, one to one, in random
   order, within a caliper of 0.2 standard deviations of the matching variable in T (Cochran & Rubin, 1973).
2. Each treated unit left without a local match receives an exact match from C2. Each local control that was
   matched also receives an exact match from C2.
3. The local controls and their C2 matches estimate the $d$ by regression. The outcome of each treated unit's C2
   match is then shifted by the estimated $d$, so that it becomes a proxy for a local control.

The ATT estimate is the mean difference between treated outcomes and their matched, adjusted control
outcomes. Uncertainty in $d$ is carried through $J = 50$ draws of $d$ from its estimated sampling distribution (Stuart & Rubin, 2008, p. 300):
in each draw, $\sigma^2$ is drawn from a scaled inverse $\chi^2$ distribution on the residual degrees of freedom, and $d$ from a normal
distribution centred on $\hat d$ with variance $[(X^\top X)^{-1}]_{DD}\,\sigma^2$ (Stuart & Rubin, 2008, Appendix A, step 5). The draws are combined by Rubin's rules (Rubin, 1987). The estimator thus rests on three matched
comparisons, the legs of Figure 1C:
- leg 1, treated units and their C1 matches;
- leg 2, treated units without a C1 match and their C2 matches;
- leg 3, matched C1 units and their own C2 matches, which estimate $d$.

### 2.2 Why matching on $W$ leaves a gap in every leg

The analyst observes $W = X + u$, where $u$ is independent measurement error with variance $\sigma^2_{u,g}$ in group $g$ (T, C1 or C2).
Let $\mu_g$ and $\sigma^2_g$ be the mean and variance of $X$ in group $g$. When $X$ and $u$ are normal, the expected true
covariate given $W$ within group $g$ is

$$E(X \mid W, g) = \mu_g + \lambda_g (W - \mu_g), \qquad \lambda_g = \frac{\sigma^2_g}{\sigma^2_g + \sigma^2_{u,g}}, \tag{1}$$

where $\lambda_g$ is the reliability of $W$ in group $g$ (Lord & Novick, 1968, p. 65, Eq. 3.7.2a). Two units with the
same $W$ from groups with different means therefore differ in expected $X$. That is, when the reliability is the same in
every group ($\lambda_g = \rho$), the difference at any $W$ is

$$E(X \mid W, g) - E(X \mid W, g') = (1 - \rho)(\mu_g - \mu_{g'}) \tag{2}$$

for any two groups $g$ and $g'$ (T, C1 or C2); it is zero only when $g$ and $g'$ have the same mean.

Equation 2 gives a gap in each leg. That is, with $\mu_{C2}$ the mean of $X$ in C2 and $B = \mu_T - \mu_{C1}$ the initial difference
between treated units and local controls, leg 1 leaves $(1 - \rho)B$, leg 2 leaves $(1 - \rho)(\mu_T - \mu_{C2})$, and leg 3
leaves $(1 - \rho)(\mu_{C1} - \mu_{C2})$. The adjustment by $d$ subtracts the leg 3 gap from the leg 2 gap, so the net gap
carried by treated units matched in C2 is

$$(1 - \rho)(\mu_T - \mu_{C2}) - (1 - \rho)(\mu_{C1} - \mu_{C2}) = (1 - \rho)B. \tag{3}$$

The C2 location $\mu_{C2}$ cancels, and every treated unit carries the same gap, $(1 - \rho)B$, whichever leg it is in.
With a linear outcome, the bias of the ATT estimate is therefore $(1 - \rho)B$, and matching on $W$ removes $100\rho\%$
of the initial bias, the attenuation Cochran (1968a) found with one control group (Figure 1B–D). When the
groups share one error variance instead of one reliability, $\lambda_g$ differs between groups whose true-score
variances differ, and the gaps depend on $W$ as well as on the group means.

### 2.3 The Kelley score

The Kelley score replaces $W$ by the estimate of $X$ in Equation 1, computed within each group:

$$K_g = \lambda_g W + (1 - \lambda_g) \bar W_g, \tag{4}$$

where $\bar W_g$ is the group's mean of $W$ (Kelley, 1947, p. 409, Eq. 11:20). Because $E(X \mid K, g) = K$ in every
group, units matched on $K$ have the same expected $X$ whatever their group, and the gap of Equation 2 vanishes
in all three legs (Figure 1E). The Kelley score aligns the conditional mean of $X$ across groups, but it does not align the conditional
variance of $X$, and that variance describes how widely the true $X$ of units with the same score are spread
around their mean. Within group $g$ this
conditional variance is $P_g = \mathrm{Var}(X \mid K, g) = \sigma^2_g(1 - \lambda_g)$. Under equal reliability, $P_g = (1 - \rho)\sigma^2_g$, so
$P_g$ differs between groups whose true-score variances differ: at $\rho = 0.7$, $P_g = 0.45$ in a group with
$\sigma^2_g = 1.5$ and 0.15 in a group with $\sigma^2_g = 0.5$. A linear outcome depends only on the conditional mean, so the
difference in $P_g$ does not matter. A curved outcome depends on $P_g$ too. For the curved response surface
$f_a(X) = \exp(aX)$ of Stuart and Rubin (2008),
$E[f(X) \mid K, g] = \exp(aK + a^2 P_g/2)$, so units matched on $K$ differ in expected outcome when $P_g$ differs
(Figure 1F). Lockwood and McCaffrey (2016) showed that a group-specific function of $W$ makes the whole
conditional distribution of $X$ equal across groups only when the groups' true-score variances are equal.

### 2.4 The noise-equalized Kelley score

Selective contamination (Lockwood & McCaffrey, 2016, Section 5) makes the conditional variances equal by
adding independent noise $N(0, \nu^2_g)$ to $W$ in every group whose $P_g$ is below the largest one, $P^* = \max P_g$.
The Kelley score is then computed from the contaminated $W$. The added variance that brings group $g$ to $P^*$ is

$$\nu^2_g = \frac{P^* \sigma^2_g}{\sigma^2_g - P^*} - \sigma^2_{u,g}, \tag{5}$$

which is finite and non-negative only when every group's true-score variance exceeds $P^*$. Let $\kappa$ be the ratio
of the smallest to the largest true-score variance. Under equal reliability the condition is $\rho > 1 - \kappa$;
under a common error variance it is $\rho_{\min} > (1 - \kappa)/(2 - \kappa)$, where $\rho_{\min}$ is the reliability of the group
with the smallest true-score variance. I call the result the noise-equalized Kelley score. It removes the
difference in $P_g$ between groups, which arises in the design whenever $\sigma^2_T \neq 1$, at a cost in precision that
grows with the noise added.

### 2.5 Two models for $d$

The true local/non-local difference may change with $X$: $d(X) = \delta_0 + \delta_1 X$. When $\delta_1 \neq 0$, $d$ is not the same at
every $X$, and a value of $d$ estimated in one part of the $X$ range has to be extrapolated to another (Rubin, 1979,
p. 319). The
constant-d model of Stuart and Rubin (2008) regresses $Y$ on the matching score and the non-local indicator $D$
($D = 1$ for C2 and $D = 0$ for T and C1, as in their Equation 4) and estimates one $d$ for all units. It is correct when $\delta_1 = 0$. When
$\delta_1 > 0$, the constant $d$ is estimated where the local controls are, at lower $X$, and applied to the treated units
matched in C2, at higher $X$, where the true $d$ is larger. The C2 outcomes are then under-adjusted, and the ATT
estimate is biased downward. I call this the extrapolation bias. Its size is approximately

$$\text{bias} \approx -\delta_1 \times \Delta x \times \varphi, \tag{6}$$

where $\Delta x$ is the mean difference in $X$ between the treated units matched in C2 and the C1 units used to
estimate $d$, and $\varphi$ is the share of treated units matched in C2. In the illustration of Figure 1G ($\delta_1 = 1$,
$\Delta x = 1.97$, $\varphi = 0.58$), the extrapolation bias is about −1.14. Equation 6 is the slope-difference term of
Rubin's (1973a, p. 168) bias for non-parallel linear response surfaces, applied to the C2 and C1 surfaces:
their slopes differ by $\delta_1$, and $d$ is estimated at one mean of $X$ and applied at another. Stuart and Rubin (2008, p. 294) noted that the basic version of their method assumes no interaction between $D$
and $X$. The score-varying $d$ model relaxes that assumption by adding a score × $D$ term. This fits the linear difference $\delta_0 + \delta_1 X$ that Stuart and Rubin's own outcome model
contains (Stuart & Rubin, 2008, p. 293, Eq. 2; cf. Rubin, 1973a, Section 2; 1973b, p. 187), so the estimated $d$
follows $d(X)$ along the score and the extrapolation bias disappears when $d$ is linear in $X$. The extrapolation
bias does not depend on the matching variable: it arises from the $d$ model alone, so matching on the true $X$
has it too (Table 3).

### 2.6 Missing variance and covariance in the standard error

Rubin's rules combine the within- and between-imputation variances, and the result is only as complete as
the within-imputation variance they are given. For local/non-local matching on Kelley scores, the
within-imputation variance must include two terms in addition to the sampling variance of the matched
differences. The first is a C1-reuse covariance, which arises from the local/non-local design: a C1 unit's
outcome enters both leg 1 and the estimate of $d$. The second is a group-mean variance, which arises because
each Kelley score depends on the estimated group mean $\bar W_g$; it is the two-step problem described by Murphy
and Topel (1985). The group-mean term is zero when matching on $X$ or $W$. With the true $X$, the C1-reuse term is
zero when $\delta_1 = 0$ or when the score-varying $d$ is used. Both terms are derived in Appendix A. The group-mean term is a first-order correction scaled by the
squared slope of the $d$ model, so its adequacy rests on the simulation checks in Section 4.5.

The group-mean term comes from the sample mean $\bar W_g$, which varies from sample to sample and shifts the
scores of all units in group $g$ together. The variance of that shift is

$$(1 - \lambda_g)^2 \, \mathrm{Var}(\bar W_g) = \frac{\sigma^4_{u,g}}{(\sigma^2_g + \sigma^2_{u,g}) N_g}, \tag{7}$$

summed over T and C1. It moves the estimate through the outcome's slope on the score, so it is multiplied by
the squared slope estimated from the $d$ model. Abadie and Imbens (2016) make a correction of the same kind for
matching on an estimated propensity score. Both terms are constant over the imputations, so adding them to
each within-imputation variance gives the same total variance as adding them after the imputations are
combined (Appendix A). 

### 2.7 Assumptions

The estimand is defined under the stable unit treatment value assumption (SUTVA: no interference between units and
one version of the treatment; Rubin, 1980), which holds by construction in the simulation. Three
assumptions drive the results. The first is unconfoundedness given the true covariate $X$, whereas the matching methods
observe only $W$, so matching on $W$ cannot meet it exactly. The second is overlap: every treated unit has
comparison units at its covariate value, which the local controls provide only in part and the unlimited
non-local pool completes (Figure 1A). The third is a correct model for $d$. The second and third assumptions are
linked. The non-local pool gives every treated unit a comparison unit, but a C2 outcome is usable only after it
is adjusted by $d$. For treated units outside the range of the local controls, the accuracy of the estimate
therefore rests entirely on the $d$ model. This is a dilemma: $d$ is estimated where local controls exist and
applied where they do not, so the third assumption cannot be checked from the data at the covariate values
where it is used.

**Figure 1**

*How Measurement Error Biases the Stuart–Rubin Estimator, and How the Kelley Score, the Noise-Equalized Kelley Score and a Score-Varying $d$ Remove It*

![Figure 1](../analysis/figures/F00b_anatomy.png)

*Note.* (A) Densities of the true covariate in T (N(0.5, 1.5), 100 units) and C1 (N(−0.5, 0.5), 200 units); the C2 pool is
drawn as a wide, tall normal curve (an illustration, not to scale) because it is unlimited and covers the whole
range of T and C1, so an exact match exists at every $X$ (compare Stuart & Rubin, 2008, Figure 1). Shading marks the treated units with few C1 neighbours: it starts where the T density curve crosses above the C1 curve ($X$ ≈ 0.25), because beyond that point C1 thins out and matches become hard to find: T and C1
lack common support in that region, and the C2 pool supplies it, so a comparison unit exists at every $X$ (positivity). Panels B–F use the equal-reliability case with $\rho = 0.7$ and $B = 1$ (treated mean $\mu_T = 0.5$, local-control
mean $\mu_{C1} = -0.5$); panel G uses panel A's set-up with $\delta_1 = 1$. T = treated group; C1 = local controls; C2 = non-local controls;
$X$ = true covariate; $W$ = observed covariate; $K$ = Kelley score. A leg is one of the three matched comparisons in
the estimator (panel C). (B) Within each group the expected true covariate given $W$ regresses toward the group
mean $\mu_g$ ($\bar W_g$ in a sample), $E(X \mid W, g) = \mu_g + \rho(W - \mu_g)$, so units matched at the same $W$ differ in expected $X$ by $(1 - \rho)B$.
(C) The three legs and their expected true-X gaps when matching on $W$; leg 2 is corrected by the estimate $\hat d$
from leg 3. (D) Bias of the ATT estimate with a linear outcome (left axis) and the corresponding bias reduction,
$100(1 - \text{bias}/B)$ (right axis). Lines: theory; points: simulated means over 54 conditions (mean $B = 1$) with ±2 Monte
Carlo SE bars. With one control group, measurement error with error-to-true variance ratio $h$ attenuates bias
reduction by $1/(1 + h) = \rho$ (Cochran, 1968a, p. 295; Rubin, 2006, p. 20; see also Wang et al., 2017). (E) On the Kelley scale,
$E(X \mid K, g) = K$ in every group (Kelley, 1947): the T line (solid) and the C1 line (dashed) coincide; shaded bands
are ±1 SD of the true covariate given $K$, $\sqrt{0.45} = 0.67$ in T and $\sqrt{0.15} = 0.39$ in C1. (F) Spread of the true covariate among units matched at the same $K$:
$\mathrm{Var}(X \mid K, g) = \sigma^2_g(1 - \rho)$, 0.45 in T and 0.15 in C1 when $\sigma^2_T = 1.5$; adding noise to $W$ in C1 raises it to 0.45
(selective contamination; Lockwood & McCaffrey, 2016). (G) True C2–C1 outcome difference $d(X) = \delta_1 X$ ($\delta_1 = 1$) and its two estimates. The grey band is the middle 80% of
the C1 units used to estimate $d$ (the treated units below the crossing in panel A are matched to them; mean
−0.64). The pink band is the middle 80% of the treated units matched in C2 (above the crossing; mean 1.33; 58% of
the treated units). The dashed line is the constant $d$ estimate (−0.64); the thin line marks 0.

## 3. Simulation Design

The simulation follows the ADEMP structure: aims, data-generating mechanism, estimand, methods and
performance measures (Morris et al., 2019; Siepe et al., 2024); Figure 2 shows its structure. It is based on the rebuilt Stuart–Rubin
engine (Wang, 2026b), which is used unchanged. The measurement-error step and the remedies are added as a
separate module.

**Figure 2**

*Structure of the Simulation Study: Aims, Data-Generating Mechanism, Estimands, Methods and Performance Measures*

![Figure 2](../analysis/figures/F0_simulation_flowchart.png)

*Note.* The chart follows the ADEMP structure for simulation studies (aims, data-generating mechanism,
estimands, methods, performance measures; Morris et al., 2019), from top to bottom. T = treated group
($N_T = 100$); C1 = local control group ($N_{C1}/N_T = 2$ or 5); C2 = non-local control group, an unlimited
pool from which an exact match can always be drawn (Stuart & Rubin, 2008). $X$ = true covariate;
$W = X + u$ = observed covariate with measurement error $u$; $\rho$ = reliability of $W$, the share of the variance of $W$
that is true-score variance. $D = 1$ for C2 units and 0 otherwise. $\delta_0 + \delta_1 X$ = true outcome difference between C2
and C1 units at covariate value $X$ ($\delta_0 = 0$ throughout); $d$ = its estimate. $B$ = difference between the covariate
means of T and C1; $a$ = curvature of the outcome ($a = 0$ gives a linear outcome). The estimator makes three
matched comparisons, called legs: (1) treated units and their C1 matches; (2) treated units without a C1 match
and their C2 matches; (3) the matched C1 units and their own C2 matches, which are used to estimate $d$.
SD = standard deviation of the matching variable in T. MCSE = Monte Carlo standard error.

### 3.1 Aims

The aims are the four stated in Section 1. Each is examined against matching on the true covariate $X$ in the
same simulated data. This benchmark separates the bias caused by measurement error from the bias the
estimator would have with a perfectly measured covariate.

### 3.2 Data-generating mechanism

**Covariate and groups.** As in Stuart and Rubin (2008), the true covariate is normal in each group:
$X_T \sim N(B/2, \sigma^2_T)$ and $X_{C1} \sim N(-B/2, 2 - \sigma^2_T)$. The initial difference between treated units and local
controls is therefore $B$, and the two variances average to 1. The non-local pool C2 is unlimited, with
$X_{C2} \sim N(\mu_{C2}, 2 - \sigma^2_T)$ and $\mu_{C2} = -B/2 + g_2 B$. The C2 location $g_2$ places C2 at the local-control mean
(with $g_2 = 0$), halfway (with $g_2 = 0.5$) or at the treated mean (with $g_2 = 1$).

**Outcome.** The outcome depends on the true $X$ and on the group: $E(Y \mid X, D) = f_a(X) + (\delta_0 + \delta_1 X)D$,
where $D = 1$ for non-local units. The function is $f_a(X) = \exp(aX)$ for $a \neq 0$, which is curved (Rubin, 1973b, 1979; Stuart & Rubin, 2008, p. 301), and
$f_0(X) = X$ at $a = 0$, the linear case of Rubin (1979). Stuart and Rubin (2008, p. 303, note 1) instead kept the
constant $\exp(0 \cdot X) = 1$ at $a = 0$, as the companion pilot study does (Wang, 2026a); with the linear case, $a = 0$ is
informative. The true ATT is 0, and the outcome has no residual
variance (Stuart & Rubin, 2008).

**Measurement error.** The matching methods observe $W = X + u$, with $u \sim N(0, \sigma^2_{u,g})$ independent of $X$ and of the
group. The error variance is set in one of two ways.
- *Common error variance:* $\sigma^2_u = (2 - \sigma^2_T)(1 - \rho)/\rho$ in every group. This represents one test
  (measuring instrument) given to all groups. The reliability is $\rho$ in C1, and it differs between groups when $\sigma^2_T \neq 1$ (Lockwood &
  McCaffrey, 2016).
- *Equal reliability:* $\sigma^2_{u,g} = \sigma^2_g(1 - \rho)/\rho$, so that every group has reliability $\rho$. This represents
  tests whose error grows with the spread of scores in the group.

**Factors.** Table 1 lists the factors. The Stuart–Rubin factors keep their levels from Stuart and
Rubin's (2008) grid, three for each factor except $N_{C1}/N_T$, which has two, which gives 162 conditions. The reliabilities 0.9 to 0.6 cover the quality range of test scores
used as matching covariates. Each of the 162 conditions is crossed with 82 combinations of method,
reliability, error structure, C2 location and $d$ model, for 13,284 (162 × 82) conditions in all.

**Table 1**

*Design Factors and Their Levels*

| Factor | Symbol | Levels | Source |
|---|---|---|---|
| Slope of $d$ in $X$ | $\delta_1$ | 0, 0.5, 1 | Stuart & Rubin (2008) |
| Initial difference in mean $X$ | $B$ | 0.5, 1, 1.5 | Stuart & Rubin (2008) |
| Variance of $X$ in T | $\sigma^2_T$ | 0.5, 1, 1.5 | Stuart & Rubin (2008) |
| Curvature of the outcome | $a$ | −0.5, 0 (linear), 0.5 | Stuart & Rubin (2008); Rubin (1979) |
| Local controls per treated unit | $N_{C1}/N_T$ | 2, 5 ($N_T = 100$) | Stuart & Rubin (2008) |
| Intercept of $d$ | $\delta_0$ | 0 | this study (Stuart and Rubin's program used 1) |
| Reliability (in C1) | $\rho$ | 0.9, 0.8, 0.7, 0.6 (benchmark: 1) | this study |
| Error structure | — | common error variance, equal reliability | this study; Lockwood & McCaffrey (2016) |
| C2 location | $g_2$ | 0, 0.5, 1 (matching on $W$ only) | this study |
| $d$ model | — | constant $d$, score-varying $d$ | Stuart & Rubin (2008); this study |

*Note.* The Stuart–Rubin levels are a subset of their grid ($N_T = 100$; $a = -0.5$, 0, 0.5; $\delta_1 = 0$, 0.5, 1). 162 Stuart–Rubin conditions × 82 combinations = 13,284 conditions, 500 replications each. The C2
location applies only to matching on $W$. For the Kelley scores, a C2 match's true $X$ is drawn around its own Kelley score, which equals its
partner's, with the conditional variance $P_{C2}$; it does not depend on $\mu_{C2}$. The results for the Kelley scores are therefore
identical across the three C2 locations, so each Kelley-score condition is run at one C2 location instead of
three, with 500 replications like every other condition. This invariance is a property of the design: the C2 pool is unlimited, its group mean is known, and
its matches are exact on the score. It breaks when the reliability is misjudged (Appendix B).

### 3.3 Estimand

The treatment effect estimand is the ATT, with true value 0, so every estimate equals its own error. A secondary target is $d$
at the treated units matched in C2.

### 3.4 Methods

Each condition applies one matching variable and one $d$ model to estimate the ATT with the same estimator (Section 2.1).
- **True $X$ (benchmark):** matching on $X$.
- **Observed $W$:** matching on $W$, at each C2 location.
- **Kelley score:** matching on $K_g$ (Equation 4), with the true reliabilities.
- **Noise-equalized Kelley score:** matching on $K_g$ after the noise of Equation 5 is added. Where the
  noise variance is not finite and non-negative, the method is not available, and these conditions are
  counted and located. Where no noise is needed ($\sigma^2_T = 1$), the score equals the Kelley score, and these
  conditions are flagged and not counted twice.

Treated units are matched one to one to C1 in random order, within a caliper of 0.2 standard deviations of
the matching variable in T, applied inside the matching loop (Stuart & Rubin, 2008). C2 matches are exact on the matching variable;
a C2 match's true $X$ is drawn from the distribution of $X$ given the matching variable in C2. Each $d$ model is
fitted to the matched C1 units ($D = 0$) and their C2 matches ($D = 1$). $J = 50$ draws of $d$ are combined by Rubin's rules to estimate ATT.

### 3.5 Performance measures

All measures are computed per condition from the 500 replications, each with its Monte Carlo standard error
(MCSE; Morris et al., 2019).
- **Bias** (the mean estimate), absolute bias and root mean squared error (RMSE).
- **Empirical standard error** (EmpSE), the standard deviation of the 500 estimates.
- **Model standard errors** (ModSE) from three variances: Rubin's rules; Rubin's rules with the C1-reuse
  term; and the corrected variance with the C1-reuse and group-mean terms (Section 2.6).
- **SE ratio** ModSE/EmpSE, with ModSE the root mean square of the model standard errors over replications, **coverage** of the nominal 95% interval, and bias-eliminated coverage (coverage
  of the interval centred on the mean estimate instead of the estimate), which separates a shortfall caused
  by bias from one caused by the standard error.
- **Excess bias**, |bias of the method − bias of the benchmark| in the same condition and $d$ model, and the
  **percent of $W$'s excess bias removed**. These isolate what the matching variable does.
- **True-X gaps** by leg, against the values from Equations 2–4.

The number of replications, 500, was chosen so that each condition's results are precise enough to compare
methods: the MCSE of a bias is EmpSE/$\sqrt{500}$, about 4.5% of the empirical standard error, and the MCSE of
coverage in one condition is at most 2.2 percentage points.

### 3.6 Sensitivity analysis, computation and availability

A sensitivity analysis sets the reliability used in the Kelley scores to the lower or upper bound of a 90%
interval for coefficient alpha, for an illustrative test of 10 items given to 100 persons (Feldt, 1965). The
bounds are computed by the repository's reliability-interval function (`reliability_ci.R`). Only the Kelley
weights use the misjudged reliability; the data are still generated with the true $\rho$, so the analysis shows the
cost of using a wrong reliability in the score. It covers the 54 Stuart–Rubin conditions with $\delta_1 = 0$, two
methods (Kelley and noise-equalized Kelley score), two error structures, two $d$ models, four reliabilities and
two bounds (54 × 64 = 3,456 conditions), each run at two C2 locations (6,912 conditions). A known-reliability arm
reruns the same conditions with the true $\rho$ on the same random draws, so each misjudged result is compared with
its correctly specified twin. The results are in Appendix B. The engine draws use seed 2008 and the
measurement-error draws seed 2009, so all methods share the same base data within a replication (common
random numbers). The main simulation ran in R 4.4.1, and the reruns and analyses in R 4.5.1 (R Core Team, 2025). Every replication's output is saved.
Code and data: https://github.com/wangqiu-syr/sr08-kelley-method (v1.0.0: https://doi.org/10.5281/zenodo.25315818).

## 4. Results

The results are reported in the order of the aims. Unless stated otherwise, values are means over
conditions. Report Figures 3–7 are repository Figures F01, F03, F04, F06 and F15. Supplementary Tables T1–T18 and Supplementary Figures F02–F19 are in the repository (analysis/tables/ and
analysis/figures/). Monte Carlo standard errors are given with every value in Supplementary Tables T1–T2; they are
small compared with the differences discussed (for bias, 0.002 to 0.006, and up to 0.011 for the noise-equalized Kelley score; for coverage, up to 0.012). The 324 conditions in which
the noise-equalized Kelley score is not available, and those in which it adds no noise ($\sigma^2_T = 1$), are left out
of its summaries.

### 4.1 Matching on $W$: the bias follows the attenuation result

With a linear outcome and a correct $d$ model ($a = 0$, $\delta_1 = 0$), matching on $W$ leaves an ATT bias of 0.103,
0.203, 0.302 and 0.401 at $\rho = 0.9$, 0.8, 0.7 and 0.6 under a common error variance, and 0.102, 0.202, 0.302
and 0.402 under equal reliability (Figure 3). The mean initial difference is $B = 1$, so these values match
$(1 - \rho)B$ from Equation 3 within 0.005, in every $\sigma^2_T$ cell under both error structures, and matching on $W$ removes
$100\rho\%$ of the initial bias, as Cochran (1968a) found for one control group. Under equal reliability the C1-pair
gap in true $X$ also equals $(1 - \rho)B$ in every $\sigma^2_T$ cell, apart from the caliper's leftover difference in $W$ (at
most 0.015). Under a common error variance it does so only on average: at $\rho = 0.7$ it is 0.32, 0.30 and 0.22 at
$\sigma^2_T = 0.5$, 1 and 1.5, because the reliability in T then varies with $\sigma^2_T$. The leg-by-leg gaps are close to
Equation 2 but not identical (for $W$'s C2 matches under equal reliability, 0.147 against 0.125; Supplementary
Table T13). Averaged over $\sigma^2_T$, the C1-pair gap grows from 0.096 (common error variance) and 0.103 (equal
reliability) at $\rho = 0.9$ to 0.375 and 0.402 at $\rho = 0.6$ (Supplementary Figure F09). The C2 location moves the gap between leg 2 and leg 3
without changing the total, so the bias of matching on $W$ does not depend on where C2 lies: in a factorial
analysis of the bias, the C2 location and all its interactions have a partial $\eta^2$ of at most
0.002 (Supplementary Table T16). The adjustment by $d$ neither cancels the measurement-error bias
nor adds to it. It carries Cochran's attenuation through all three legs unchanged. The pilot study, with a different grid and
equal reliability only, found the same gaps, for example 0.302 in the C1 pairs at $\rho = 0.7$ (Wang, 2026a).

**Figure 3**

*Bias of the ATT Estimate by Reliability, Matching Variable, Error Structure and Outcome Curvature ($\delta_1 = 0$)*

![Figure 3](../analysis/figures/F01_bias_d1eq0.png)

*Note.* Each point is the bias of the ATT estimate (the mean of 500 estimates minus the true value 0),
averaged over the Stuart–Rubin conditions with $\delta_1 = 0$: $B$, $\sigma^2_T$ and $N_{C1}/N_T$, and for $W$ also the three C2
locations. Bars are ±2 Monte Carlo SEs. Columns: error structure. Rows: outcome curvature $a$; $a = 0$ is the
linear outcome. Solid lines: score-varying $d$; dashed lines: constant $d$. The point at $\rho = 1$ is matching on
the true $X$ (benchmark). Points are offset horizontally for legibility. Hollow points: the noise-equalized
Kelley score at $\rho = 0.6$, which is available only in some conditions. The rows have different vertical
scales.

### 4.2 All conditions at a glance

Figure 4 shows the bias in every one of the 162 Stuart–Rubin conditions at $\rho = 0.7$. With the
score-varying $d$ (top row), matching on $W$ is biased in nearly every condition, from −0.25 to +0.46. Its
size grows with $B$, and the curvature $a$ moves it up or down. The Kelley score and the noise-equalized
Kelley score stay near zero under a common error variance. Under equal reliability the Kelley score
departs from zero, by up to 0.076, in the conditions with $\sigma^2_T \neq 1$ and $a \neq 0$. These are the conditions in
which the groups' conditional spreads of $X$ differ and the outcome is curved (Section 2.3). With the
constant $d$ (bottom row), every method, the benchmark included, gains a negative bias when $\delta_1 > 0$. It grows
with $\delta_1$, $B$ and $\sigma^2_T$, and it reaches −0.94 for the benchmark. The figure thus separates the two sources of
bias: 1) measurement error, which depends on the matching variable, and 2) extrapolation of $d$, which does not.

**Figure 4**

*Bias of the ATT Estimate in Every Stuart–Rubin Condition, by Matching Variable, Error Structure and $d$ Model ($\rho = 0.7$)*

![Figure 4](../analysis/figures/F03_nested_loop_rho07.png)

*Note.* Nested-loop plot (Rücker & Schwarzer, 2014).
- **Horizontal axis.** The 162 Stuart–Rubin conditions (3 × 3 × 3 × 3 × 2), nested from the outermost
  to the innermost factor:
  - $\delta_1$ (0, 0.5, 1);
  - $B$ (0.5, 1, 1.5);
  - $\sigma^2_T$ (0.5, 1, 1.5);
  - $a$ (−0.5, 0, 0.5);
  - $N_{C1}/N_T$ (2, 5).
- **Ladder.** The lines at the bottom of each panel show the levels in the same order, one line per
  factor. Each step down marks the next higher level, and a line returns to the top when the factor
  above it changes.
- **Lines.** The bias of the ATT estimate: the mean of 500 estimates minus the true ATT of 0. Shaded
  bands are ±2 Monte Carlo SEs.
- **Panels.** Columns are error structures; rows are $d$ models. Reliability $\rho = 0.7$ in C1; Supplementary
  Figures F03 repeat the plot for $\rho = 0.9$, 0.8 and 0.6. The two rows have different vertical scales.
- **Matching on $W$** is averaged over the three C2 locations.
- **Gaps in the green line** are conditions in which the noise-equalized Kelley score is not available,
  or in which it adds no noise ($\sigma^2_T = 1$, where it equals the Kelley score).

### 4.3 The Kelley scores remove the measurement-error bias

With a linear outcome and the constant $d$ at $\delta_1 = 0$, the Kelley score's bias is 0.004 or 0.005 at every
reliability under both error structures, against 0.10 to 0.40 for $W$ (Supplementary Table T1). Its RMSE is
0.052, 0.076, 0.099 and 0.123 at $\rho = 0.9$ to 0.6, less than half of $W$'s 0.116 to 0.414 at every $\rho$
(Figure 5). The noise-equalized Kelley score is also nearly unbiased (0.005 to 0.015), but it is less
precise: its RMSE is 0.054 to 0.162 under a common error variance and 0.069 to 0.229 under equal
reliability. Its RMSE is largest at $\rho = 0.7$ under equal reliability, the edge of its working range
(Section 4.6). With the score-varying $d$, the RMSE of the noise-equalized Kelley score in that condition rises to 0.400,
above $W$'s 0.317. In that case the noise goes into C1 and C2, whose scores then barely vary, and a $d$ slope
fitted on them is unstable.

**Figure 5**

*Root Mean Squared Error of the ATT Estimate by Reliability, Matching Variable, Error Structure and Outcome Curvature ($\delta_1 = 0$)*

![Figure 5](../analysis/figures/F04_rmse_d1eq0.png)

*Note.* RMSE combines bias and the spread of the 500 estimates. Points are means over conditions, as in
Figure 3, with ±2 Monte Carlo SE bars. Panels, lines and symbols are as in Figure 3. The rows have
different vertical scales.

Table 2 summarizes the excess bias over the benchmark by design factor. The Kelley score removes about
90% of $W$'s measurement-error bias at every reliability (91%, 91%, 91% and 90% at $\rho = 0.9$ to 0.6). It falls
below 90% only at a few single factor levels, each averaged over all other factors: $a = -0.5$ (83%), $B = 0.5$
(86%), $\sigma^2_T = 0.5$ (87%), $a = 0.5$ (87%), $\delta_1 = 1$ (89%), equal reliability (89%) and the constant $d$ (89%). The noise-equalized Kelley score removes more at the easiest
levels (97% at $\delta_1 = 0$; 96% with the score-varying $d$) but less at most others, with a lowest value of 74% at
$a = -0.5$. Its worst single condition also has a larger excess bias: 0.52, against 0.18 for the Kelley score. Between the two $d$ models, both Kelley
scores do better with the score-varying $d$, which makes the $d$ model the most important factor after the
matching variable itself (Supplementary Figure F18). The pilot study reported 62% to 67% removed (Wang, 2026a). The difference comes mainly from the grid,
not from the summary: the pilot includes $a = \pm 1$, where the Kelley score falls shortest, and its $a = 0$ is
constant. On this study's equal-reliability subset at $\rho = 0.7$ the pilot's summary gives 88% and this study's
91%; without $a = 0$ they give 81% and 83%. The Kelley score removes most of the measurement-error bias in every
part of the design, and the noise-equalized Kelley score removes it only where it can add little noise.

**Table 2**

*Measurement-Error Bias Removed by the Kelley Scores, by Design Factor*

| Factor | Level | Kelley score | Noise-equalized Kelley score |
| --- | --- | --- | --- |
| *Stuart–Rubin factors* | | | |
| $\delta_1$ | 0 | 93% | 97% |
| | 0.5 | 91% | 87% |
| | 1 | 89% | 78% |
| $B$ | 0.5 | 86% | 85% |
| | 1 | 91% | 87% |
| | 1.5 | 92% | 87% |
| $\sigma^2_T$ | 0.5 | 87% | 94% |
| | 1 | 95% | — |
| | 1.5 | 90% | 82% |
| $a$ | −0.5 | 83% | 74% |
| | 0 | 97% | 90% |
| | 0.5 | 87% | 88% |
| $N_{C1}/N_T$ | 2 | 91% | 87% |
| | 5 | 90% | 86% |
| *Factors added in this study* | | | |
| $\rho$ | 0.9 | 91% | 90% |
| | 0.8 | 91% | 89% |
| | 0.7 | 91% | 83% |
| | 0.6 | 90% | 89% |
| Error structure | common error variance | 93% | 92% |
| | equal reliability | 89% | 80% |
| $d$ model | score-varying $d$ | 93% | 96% |
| | constant $d$ | 89% | 78% |

*Note.* Percent of $W$'s measurement-error bias removed = 100 × (1 − mean excess bias of the method / mean excess bias of $W$), where the excess bias of a condition is |bias of the method − bias of the true-X benchmark| in the same Stuart–Rubin condition with the same $d$ model, and $W$ is taken in the same conditions, $d$ model, $\rho$ and error structure. Each level is averaged over all other factors. — = no added noise: at $\sigma^2_T = 1$ the noise-equalized Kelley score equals the Kelley score. Conditions in which the noise-equalized Kelley score is not available are left out. Monte Carlo SEs (jackknife over the 500 replications) are 0.2 to 1.8 percentage points; the mean excess bias of each level and its maximum are in Supplementary Table T17.

### 4.4 Extrapolation of $d$

When $\delta_1 > 0$ and the constant $d$ is used (Figure 4, bottom row; condition-level results in the repository), the benchmark's bias averages −0.06, −0.13 and −0.24 at $B = 0.5$, 1
and 1.5 when $\delta_1 = 0.5$, and about twice that (−0.11, −0.27, −0.48) when $\delta_1 = 1$. In each block the bias is
deepest at $\sigma^2_T = 1.5$ (down to −0.94), where more treated units lie outside the range of C1 and farther from
it. Table 3 shows that this bias belongs to the $d$ model. With the score-varying $d$, the mean absolute ATT bias
is 0.003 for the benchmark and 0.013 to 0.014 for the Kelley score at every $\delta_1$. With the constant $d$ it is 0.14
and 0.29 for the benchmark at $\delta_1 = 0.5$ and 1, and every method is biased.

Two features of Table 3 need attention. First, $W$ has a smaller absolute bias than the Kelley scores under the
constant $d$ at $\delta_1 = 1$ (0.21 against 0.31 and 0.39). This is not a merit of $W$: its positive measurement-error
bias offsets part of the negative extrapolation bias. For this reason the methods are compared on their
excess bias over the benchmark (Table 2), not on raw bias. Second, the noise-equalized Kelley score has a
larger extrapolation bias than the benchmark under equal reliability, down to −1.33. The distance between
the treated units matched in C2 and the local controls used for $d$ is not larger (1.67 against 1.88), but the
share of treated units matched in C2 is: 80% against 50% (condition-level results in the repository). The added noise narrows the C1 scores, so fewer
treated units find a local match within the caliper. The share matched in C1 differs by method throughout the
design: about 0.81 for true $X$, 0.82 to 0.88 for $W$, 0.70 to 0.79 for the Kelley score and 0.46 to 0.76 for the
noise-equalized Kelley score (means over settings, by reliability and error structure). The Kelley score
matches fewer units locally because it shrinks each group toward its own mean, so equal scores mean a control
further into its own tail; the noise-equalized score also narrows the caliper in $X$ units when the noise goes
into T. A constant $d$ fails whenever $d$ changes with $X$, and a
score-varying $d$ removes the failure for every matching variable.

**Table 3**

*Mean Absolute ATT Bias by $d$ Model and $\delta_1$*

| $d$ model | $\delta_1$ | True $X$ (benchmark) | Observed $W$ | Kelley score | Noise-equalized Kelley score |
| --- | --- | --- | --- | --- | --- |
| score-varying $d$ | 0 | .003 | .180 | .013 | .007 |
| | 0.5 | .003 | .180 | .013 | .008 |
| | 1 | .003 | .180 | .014 | .008 |
| constant $d$ | 0 | .003 | .180 | .014 | .006 |
| | 0.5 | .142 | .169 | .155 | .193 |
| | 1 | .286 | .213 | .311 | .388 |

*Note.* Mean over conditions of |bias of the ATT estimate| (true ATT = 0). Conditions per cell: 54 for the true $X$, 1,296 for $W$ (all three C2 locations), 432 for the Kelley score and 234 for the noise-equalized Kelley score (conditions in which it is not available or adds no noise are left out). Monte Carlo SEs (jackknife over the 500 replications) are at most .004 (Supplementary Table T18). The ATT bias includes the extrapolation bias of the constant $d$ when $\delta_1 > 0$.

### 4.5 Standard errors and coverage

Rubin's rules understate the variability of the Kelley scores. With a linear outcome and the constant $d$,
the SE ratio is 0.79 to 0.91 for the Kelley score and 0.62 to 0.88 for the noise-equalized Kelley score,
and for the Kelley score it falls as the reliability falls (Figure 6); for the noise-equalized Kelley score under a common error variance it does not (0.67 at $\rho = 0.7$, 0.80 at $\rho = 0.6$). For $W$ it is 0.93 to 0.95, and the C1-reuse term alone closes the gap, because $W$ has no group-mean
term. For the Kelley scores, the C1-reuse term closes part of the gap and the group-mean term closes the
rest; Table 4 shows the two steps at $\rho = 0.7$. With the corrected standard error the SE ratio is
1.00 to 1.01 for the Kelley score and 0.98 to 1.03 for the noise-equalized Kelley score, and coverage is
0.947 to 0.951 and 0.943 to 0.953. The correction matters most for the noise-equalized Kelley score,
because it shrinks most toward the sample group mean (Equation 7). With a curved outcome the corrected SE ratio of the Kelley score is 1.04 to 1.05 at $a = -0.5$ and 0.96 to 0.99 at
$a = 0.5$, and its coverage is 0.928 to 0.959 and 0.891 to 0.946. The shortfall comes from the Kelley score's bias
under equal reliability, not from the standard error: its bias-eliminated coverage is 0.957 to 0.960 at
$a = -0.5$ and 0.938 to 0.947 at $a = 0.5$. The noise-equalized Kelley score covers 0.948 to 0.959 at $a = -0.5$ and
0.923 to 0.946 at $a = 0.5$. With the score-varying $d$ the pattern is the same, but the corrected standard error is more conservative at
$a = -0.5$ (SE ratio 1.10 to 1.16). Matching on $W$ keeps coverage of 0.14 to 0.47 whatever standard error is used, because its
intervals are centred on a biased estimate. The corrected standard error gives nominal coverage, that is, coverage close to the stated 95% level (Morris et
al., 2019), wherever the estimate itself is unbiased.

**Figure 6**

*Ratio of the Model Standard Error to the Empirical Standard Error, for Three Standard Errors ($\delta_1 = 0$)*

![Figure 6](../analysis/figures/F06_se_ratio_d1eq0.png)

*Note.* SE ratio = ModSE / EmpSE, where ModSE is the root mean model variance and EmpSE the standard
deviation of the 500 estimates; 1 means the model standard error is right on average. Columns cross error
structure with three variances: Rubin's rules; Rubin's rules plus the C1-reuse term; and the corrected
variance, which also adds the group-mean term scaled by the squared slope of the $d$ model (Section 2.6).
Rows: outcome curvature. Lines and symbols as in Figure 3. The horizontal line marks 1. The true-X
benchmark is not shown, because with no outcome noise its SE ratio is not interpretable.

**Table 4**

*SE Ratio and Coverage at $\rho = 0.7$ Under Rubin's Rules, With the C1-Reuse Term, and With Both Terms*

| Error structure | Matching variable | Rubin's rules | With the C1-reuse term | Corrected (both terms) |
| --- | --- | --- | --- | --- |
| *SE ratio* | | | | |
| Common error variance | Observed $W$ | 0.95 | 1.00 | 1.00 |
| | Kelley score | 0.83 | 0.90 | 1.01 |
| | Noise-equalized Kelley score | 0.67 | 0.75 | 1.02 |
| Equal reliability | Observed $W$ | 0.95 | 1.00 | 1.00 |
| | Kelley score | 0.85 | 0.91 | 1.01 |
| | Noise-equalized Kelley score | 0.62 | 0.69 | 1.03 |
| *Coverage of the 95% interval* | | | | |
| Common error variance | Observed $W$ | .178 | .185 | .185 |
| | Kelley score | .887 | .918 | .949 |
| | Noise-equalized Kelley score | .789 | .827 | .945 |
| Equal reliability | Observed $W$ | .181 | .191 | .191 |
| | Kelley score | .899 | .921 | .947 |
| | Noise-equalized Kelley score | .756 | .800 | .943 |

*Note.* Linear outcome ($a = 0$), constant $d$, $\delta_1 = 0$, $\rho = 0.7$. SE ratio = ModSE/EmpSE, with ModSE the root mean square of the model standard errors over the 500 replications; values are means over conditions: 54 for $W$ (all three C2 locations), 18 for the Kelley score and 12 for the noise-equalized Kelley score ($\sigma^2_T = 0.5$ and 1.5; at $\sigma^2_T = 1$ it adds no noise). Rubin's rules: the multiple-imputation variance alone. With the C1-reuse term: plus the covariance that arises because a matched C1 unit's outcome enters both leg 1 and the estimate of $d$. Corrected: plus the group-mean term as well (Section 2.6). For $W$ the group-mean term is zero, so the last two columns are equal. Coverage of $W$ stays low under every standard error because its estimate is biased (bias 0.30). Monte Carlo SEs (jackknife over the 500 replications) are 0.011 to 0.023 for the SE ratio and .005 to .010 for coverage.

### 4.6 Where the noise-equalized Kelley score exists, and what it costs

Figure 7 maps the working range of the noise-equalized Kelley score. In this design $\kappa = 1/3$ when
$\sigma^2_T \neq 1$, so under equal reliability the score exists for $\rho > 0.667$ and is not available at $\rho = 0.6$; under
a common error variance it is not available at $\rho = 0.6$ when $\sigma^2_T = 0.5$. In all, it is not available in 324
conditions. Inside the range, its cost in precision relative to the Kelley score grows as the reliability
approaches the boundary. Under a common error variance it loses a median of 5%, 28% and 73% of the precision at
$\rho = 0.9$, 0.8 and 0.7 when $\sigma^2_T = 0.5$, and 5% to 33% when $\sigma^2_T = 1.5$. Under equal reliability, where the
conditional spreads differ most, the median loss is 32% to 83%. The noise-equalized Kelley score is affordable only
when the reliability is well inside its working range. Readers can check their own data with the repository's function
`noise_equalizer_range()`, which takes the groups' true-score variances and either their reliabilities or a common
error variance, and returns whether the noise-equalized Kelley score exists, the margin to the boundary of Figure 7
and the noise to be added in each group.

**Figure 7**

*Where the Noise-Equalized Kelley Score Exists, and the Precision It Loses Relative to the Kelley Score*

![Figure 7](../analysis/figures/F15_noise_equalizer_range.png)

*Note.* The vertical axis is $\kappa$, the ratio of the smallest to the largest true-score variance among the
groups. Shaded region: the noise-equalized Kelley score exists, because every group's true-score variance
exceeds the largest conditional variance $P^*$ (Equation 5).
- **Panel A, equal reliability.** The horizontal axis is $\rho$, and the boundary is $\rho = 1 - \kappa$.
- **Panel B, common error variance.** The horizontal axis is $\rho_{\min}$, the reliability of the group with the
  smallest true-score variance, and the boundary is $\rho_{\min} = (1 - \kappa)/(2 - \kappa)$. Each point is labelled with
  its design reliability $\rho$ (in C1).

Points are the design's conditions: circles $\sigma^2_T = 0.5$, triangles $\sigma^2_T = 1.5$ (both $\kappa = 1/3$, offset
vertically for legibility), crosses not available, open circles $\kappa = 1$ ($\sigma^2_T = 1$, no noise needed). Fill:
the median percent of precision lost relative to the Kelley score. $\kappa = 1/3$ arises for $\sigma^2_T = 0.5$ (T 0.5;
C1 and C2 1.5) and for $\sigma^2_T = 1.5$ (T 1.5; C1 and C2 0.5).

<!-- end of note -->

### 4.7 Summary

Across the 13,284 conditions, matching on $W$ leaves the bias that the attenuation result predicts,
and the adjustment by $d$ passes it on unchanged. The Kelley score removes about 90% of it at every
reliability, and its 95% intervals cover the true value close to 95% of the time once the standard error
includes the variance of the estimated group means (Section 2.6). The
noise-equalized Kelley score removes the remaining bias of curved outcomes only near the easy end of the
design, at a large cost in precision near the boundary of its working range (Figure 7). Extrapolating a constant $d$
biases every method when $d$ changes with $X$, and only the score-varying model can remove that bias.

## 5. Discussion and Limitations

The study asked what measurement error does to an estimator that matches in three places and adjusts one
of them. Matching on an error-prone covariate leaves a gap of $(1 - \rho)B$ in true $X$ in
every leg, and the adjustment by $d$ neither removes it nor enlarges it, whatever the location of the
non-local pool. Cochran's (1968a) attenuation result therefore holds for the Stuart–Rubin estimator as it
holds for one control group: matching on $W$ removes $100\rho\%$ of the initial bias. This continues the line of
Wang (2010) and Wang et al. (2017), who studied the same attenuation for matching in multilevel data and
for latent-variable matching. Matching on group-specific Kelley scores, the SRK method, removes about 90% of the measurement-error bias at every reliability in the design, and the
corrected standard error restores coverage close to the nominal 95% wherever the estimate is unbiased. The Kelley score
should be the default matching variable when the covariate is measured with error and its reliability in
each group is known or estimated precisely, for example from a large norming sample. This recommendation
rests on a single normal covariate with normal measurement error (Section 2.7).

Two mechanisms explain where the Kelley score falls short and where the noise-equalized Kelley score helps.
The Kelley score equalizes the conditional mean of $X$ across groups but not its conditional spread, which
under equal reliability is proportional to each group's true-score variance (Section 2.3). A curved outcome
turns a difference in spread into a difference in expected outcome, which is why the Kelley score's
remaining bias appears where $\sigma^2_T \neq 1$ and $a \neq 0$, and why it is largest under equal reliability. The
noise-equalized Kelley score removes this difference (Lockwood & McCaffrey, 2016), but only by lowering the
reliability of the score in some groups. Near the boundary of its working range this costs up to 83% of the
precision, and with a score-varying $d$ it also destabilizes the estimate of $d$. The Kelley score is the
posterior mean of $X$ given $W$ in each group; it aligns the mean of $X$ across groups but not the posterior spread
$P_g$. Imputing $X$ several times from its posterior, N($K_g$, $P_g$), and matching on the imputed values would carry
the spread as well. Multiple imputation of the true covariate has been used to correct measurement error in
regression, where the bias correction is sometimes outweighed by the added imprecision (Cole et al., 2006);
this study did not test it for matching, and it is the natural next comparison.
I therefore recommend the noise-equalized Kelley score only when three conditions hold together: the outcome
is clearly curved in the covariate, the groups' true-score variances differ, and the reliability lies well
inside the working range of Figure 7.

The second source of bias, the extrapolation of $d$, is a property of the design rather than of the matching
variable. The non-local pool supplies controls for treated units outside the range of the local controls,
but the local/non-local difference can only be estimated where local controls exist. If $d$ changes with $X$,
a constant $d$ is wrong exactly where it is used, and even perfect matching on the true covariate cannot
correct it. The score-varying $d$ model removes this bias in this design because the true $d$ is linear in $X$;
whether a linear $d$ is adequate in an application cannot be checked at the covariate values where it is
applied. The question is the same as in studies of measurement invariance and differential item
functioning: whether two groups relate to the same outcome in the same way at the same value of the
covariate (a uniform or a non-uniform difference). In practice, an analyst should report the share of
treated units matched in the non-local pool and how far they lie from the local controls, since both set
the size of the extrapolation bias. Extrapolating a regression adjustment beyond the range of the data is a
known risk of regression adjustment under weak overlap (Rubin, 1979; Imbens & Rubin, 2015, Ch. 14), and a
covariate-by-group interaction is the standard way to allow non-parallel response surfaces (Rubin, 1973a; 1973b, p. 187). The
score-varying $d$ model applies that idea to the local/non-local difference. Stuart and Rubin (2008) included $\delta_1$
in their own design and found their percent reduction in integrated squared bias not particularly sensitive to
it; on the scale of the ATT bias, which the present study reports, the extrapolation bias is clear.

The results have limits that follow from the design. The covariate is a single normal variable, the
measurement error is normal and independent of everything else, and the reliabilities are known. When
the reliability is misjudged by the width of a 90% interval for coefficient alpha in an illustrative case, a test
of 10 items given to 100 persons, the Kelley score's bias with a linear outcome is −0.026 to −0.21 at the lower bound and +0.028 to
+0.137 at the upper bound (Appendix B), so the gains depend on a good reliability estimate: at the worse bound the Kelley score keeps a quarter to a half of $W$'s bias. Two
cases are untested: a reliability estimated anew in each sample, and a standard error that carries the
sampling variance of that estimate. The outcome has
no residual noise and the non-local pool is unlimited, as in Stuart and Rubin (2008), so the precision of
the estimates and the cost of a finite pool are not represented. All standard-error checks were therefore run
without residual outcome noise. With residual noise the pair differences, and with them the C1-reuse term,
grow, and the relative size of the group-mean term changes, so the corrected standard error is untested in
that case. The local pool has two to five controls
per treated unit and the caliper is fixed at 0.2 standard deviations. Within these limits, the study
establishes that measurement error biases the Stuart–Rubin estimator by the classical attenuation, that
group-specific Kelley scores remove most of that bias with valid intervals once the standard error is
corrected, and that the extrapolation of $d$, which is already part of Stuart and Rubin's design through $\delta_1$, is a separate
bias that the matching variable cannot remove and the $d$ model must address.

## 6. Conclusion

Measurement error in the matching covariate biases the Stuart–Rubin local/non-local estimator by
$(1 - \rho)B$, the attenuation Cochran found for one control group, and the adjustment for local/non-local
differences passes this bias on unchanged in every leg and for every location of the non-local pool.
Matching on group-specific Kelley scores removes about 90% of the measurement-error bias at reliabilities
from 0.6 to 0.9, under a common error variance and under equal reliability, and a standard error proposed in this study, which
includes the variance of the estimated group means, gives coverage close to 95% in the simulation. The noise-equalized
Kelley score removes more of the remaining bias only in the easier parts of the design, removes less than the
Kelley score elsewhere, is not available at low reliabilities and loses up to 83% of the precision near the
edge of its working range. The two corrections used in this study as tools, a score-varying adjustment and a C1-reuse term in
the standard error, apply to the Stuart–Rubin estimator with or without measurement error: when the
local/non-local difference changes with the covariate, a constant adjustment biases every method,
including matching on the true covariate, and the score-varying adjustment removes that bias.

## Appendix A. Standard Errors

**Rubin's rules.** For imputation $j = 1, \ldots, J$ of $d$, let $Q_j$ be the ATT estimate and
$U_j = s^2(y_{T,i} - \hat y_{0,i})/N_T$ the within-imputation variance, where $s^2$ is the sample variance over the $N_T$
treated units of the difference between each treated outcome and its matched control outcome (for a
treated unit matched in C2, $\hat y_0 = y_{C2} - \hat d_j$). With $\bar U$ the mean of $U_j$ and $B_Q = s^2(Q_j)$, the total variance
is $V = \bar U + (1 + 1/J)B_Q$, the degrees of freedom are $\mathit{df} = (J - 1)[1 + \bar U/((1 + 1/J)B_Q)]^2$, and the interval
is $\bar Q \pm t_{0.975,\,\mathit{df}} \sqrt{V}$ (Rubin, 1987).

**C1-reuse term.** A matched C1 unit's outcome enters leg 1 directly and the estimate of $d$ through its C2
match. Let $n_2$ be the number of treated units matched in C2 and $n_1$ the number of C1:C2 pairs. The pair
differences (C2 match's outcome minus C1 unit's outcome) are regressed on 1 (constant $d$) or on the C1
unit's score (score-varying $d$), and $s^2_{\text{pair}} = \mathrm{RSS}/[2(n_1 - p)]$, with $p$ the number of coefficients. The
variance with the C1-reuse term is

$$V_{\text{cov}} = V + \frac{2 n_2 s^2_{\text{pair}}}{N_T^2}. \tag{A1}$$

Lack of fit in the score is shared by both members of a pair, cancels in $\hat d$ and adds no covariance, which
is why the pair differences and not the $d$ model's residual variance are used. With the true $X$ the term is
exactly zero when $\delta_1 = 0$ or the score-varying $d$ is used, because a C1 unit and its exact C2 match have the
same $X$; with the constant $d$ and $\delta_1 > 0$, the pair differences vary with $X$ and the term is small but not zero.

**Group-mean term.** Each Kelley score $K_g = \lambda_g W + (1 - \lambda_g)\bar W_g$ shrinks toward the sample mean $\bar W_g$,
which varies from sample to sample and moves every score in group $g$ together. Its variance is
$(1 - \lambda_g)^2 \, \mathrm{Var}(\bar W_g)$. Estimated with the sample variance $s^2(W_g)$, and summed over T and C1,

$$G = (1 - \lambda_T)^2 \frac{s^2(W_T)}{N_T} + (1 - \lambda_{C1})^2 \frac{s^2(W_{C1})}{N_{C1}}. \tag{A2}$$

In expectation each term equals Equation 7, $\sigma^4_{u,g}/[(\sigma^2_g + \sigma^2_{u,g})N_g]$. For the noise-equalized Kelley
score, $W$ includes the added noise and $\sigma^2_{u,g}$ is replaced by $\sigma^2_{u,g} + \nu^2_g$. G has no C2 term, because C2
matches are drawn without a sample mean. $G = 0$ for $W$ and for the true $X$. A shift in the score changes the
estimate through the outcome's slope on the score, so $G$ is scaled by $\hat{\beta}{}^2$, the coefficient of the score in
the $d$ model (for the score-varying $d$, its main effect, the slope among C1 units). The corrected variance is

$$V_{\text{corr}} = V_{\text{cov}} + \hat{\beta}{}^2 G, \tag{A3}$$

and the corrected interval uses $\sqrt{V_{\text{corr}}}$. Both added terms are constant over the $J$ imputations, so adding them
to each $U_j$ gives the same $V_{\text{corr}}$ as adding them after the imputations are combined (Equation A4, below). The degrees of freedom used in this study are those of Rubin's rules
computed from $\bar U$. Computing them from $\bar U$ plus the two terms, as the terms belong to the within-imputation
variance, would raise them slightly, so the interval used in this study is slightly conservative. Treating the group means as known
when they are estimated is the two-step problem described by Murphy and Topel (1985); Equation A3 adds the
first step's variance in the simplest form that fits this estimator. Written out in full,

$$V_{\text{corr}} = \bar U + (1 + 1/J) B_Q + \frac{2 n_2 s^2_{\text{pair}}}{N_T^2} + \hat{\beta}{}^2 G, \tag{A4}$$

where the first two terms are Rubin's rules (Rubin, 1987) and the last two are the C1-reuse and group-mean terms
derived in this appendix.

## Appendix B. Sensitivity to Misjudged Reliability

The Kelley scores use the reliability as a weight, and in practice it is estimated. To see how much an
error in that estimate matters, the Kelley score and the noise-equalized Kelley score were computed with
the reliability set to the lower or upper bound of a 90% interval for coefficient alpha for an illustrative test of 10 items given to
100 persons (Feldt, 1965), while the data kept the true $\rho$. The bounds were 0.874 and 0.923 at $\rho = 0.9$,
0.747 and 0.846 at 0.8, 0.621 and 0.769 at 0.7, and 0.495 and 0.692 at 0.6 (Supplementary Table T14). The analysis
covered $\delta_1 = 0$, both error structures, both $d$ models and two C2 locations, with a known-reliability arm
on the same draws.

With a linear outcome and the constant $d$, an underestimated reliability gives the Kelley score a bias of
−0.026, −0.066, −0.12 and −0.21 at $\rho = 0.9$ to 0.6, and an overestimated one +0.028, +0.058, +0.094 and
+0.137; the two error structures agree to the second decimal. An underestimated reliability shrinks the
scores too far toward their group means, which reintroduces part of the gap between groups with the
opposite sign; an overestimate shrinks them too little and leaves part of $W$'s gap. The corrected standard
error stays close to right (SE ratios 0.997 to 1.022), so the loss of coverage, to 0.70–0.92 at the lower
bound, comes from the bias, not from the standard error. The C2 location matters only when the reliability
is misjudged, because the misjudged scores no longer equalize the groups' expected $X$. The noise-equalized
Kelley score is slightly less sensitive (for example −0.059 against −0.066 at $\rho = 0.8$ under a common error
variance); the reason was not tested. With a reliability estimate as precise as alpha in this illustrative case (10 items, 100
persons), the Kelley score's bias at the worse bound is about a quarter of $W$'s at $\rho = 0.9$ and about half of
$W$'s at $\rho = 0.6$.

## Acknowledgment

The design follows Stuart and Rubin (2008). The engine is the independent rebuild in sr08-replication (Wang,
2026b), used unchanged; the pilot study is in sr08-kelley-pilot (Wang, 2026a). My 2009 revisions of Elizabeth
A. Stuart's original program, which first added measurement error, are described in words only; neither
her program nor my revisions of it are redistributed, since they were shared on a do-not-distribute basis.

## AI assistance

Code, documentation and analyses were developed with Claude (Anthropic) as a coding assistant, under the author's direction. The author designed the study, checked the results and is responsible for the content.

## References

- Abadie, A., & Imbens, G. W. (2016). Matching on the estimated propensity score. *Econometrica, 84*(2), 781–807. https://doi.org/10.3982/ECTA11293
- Cochran, W. G. (1968a). The effectiveness of adjustment by subclassification in removing bias in observational studies. *Biometrics, 24*(2), 295–313.
- Cochran, W. G. (1968b). Errors of measurement in statistics. *Technometrics, 10*(4), 637–666.
- Cochran, W. G., & Rubin, D. B. (1973). Controlling bias in observational studies: A review. *Sankhyā: The Indian Journal of Statistics, Series A, 35*(4), 417–446.
- Cole, S. R., Chu, H., & Greenland, S. (2006). Multiple-imputation for measurement-error correction. *International Journal of Epidemiology, 35*(4), 1074–1081. https://doi.org/10.1093/ije/dyl097
- Feldt, L. S. (1965). The approximate sampling distribution of Kuder-Richardson reliability coefficient twenty. *Psychometrika, 30*(3), 357–370.
- Imbens, G. W., & Rubin, D. B. (2015). *Causal inference for statistics, social, and biomedical sciences: An introduction*. Cambridge University Press.
- Kelley, T. L. (1947). *Fundamentals of statistics*. Harvard University Press.
- Lockwood, J. R., & McCaffrey, D. F. (2016). Matching and weighting with functions of error-prone covariates for causal inference. *Journal of the American Statistical Association, 111*(516), 1831–1839. https://doi.org/10.1080/01621459.2015.1122601
- Lord, F. M., & Novick, M. R. (1968). *Statistical theories of mental test scores*. Addison-Wesley.
- Morris, T. P., White, I. R., & Crowther, M. J. (2019). Using simulation studies to evaluate statistical methods. *Statistics in Medicine, 38*(11), 2074–2102. https://doi.org/10.1002/sim.8086
- Murphy, K. M., & Topel, R. H. (1985). Estimation and inference in two-step econometric models. *Journal of Business & Economic Statistics, 3*(4), 370–379.
- R Core Team. (2025). *R: A language and environment for statistical computing* (Version 4.5.1). R Foundation for Statistical Computing. https://www.R-project.org/
- Rubin, D. B. (1973a). Matching to remove bias in observational studies. *Biometrics, 29*(1), 159–183.
- Rubin, D. B. (1973b). The use of matched sampling and regression adjustment to remove bias in observational studies. *Biometrics, 29*(1), 185–203.
- Rubin, D. B. (1979). Using multivariate matched sampling and regression adjustment to control bias in observational studies. *Journal of the American Statistical Association, 74*(366), 318–328.
- Rubin, D. B. (1980). Comment on "Randomization analysis of experimental data: The Fisher randomization test" by D. Basu. *Journal of the American Statistical Association, 75*(371), 591–593.
- Rubin, D. B. (1987). *Multiple imputation for nonresponse in surveys*. Wiley. https://doi.org/10.1002/9780470316696
- Rubin, D. B. (2006). *Matched sampling for causal effects*. Cambridge University Press.
- Rücker, G., & Schwarzer, G. (2014). Presenting simulation results in a nested loop plot. *BMC Medical Research Methodology, 14*, 129. https://doi.org/10.1186/1471-2288-14-129
- Siepe, B. S., Bartoš, F., Morris, T. P., Boulesteix, A.-L., Heck, D. W., & Pawel, S. (2024). Simulation studies for methodological research in psychology: A standardized template for planning, preregistration, and reporting. *Psychological Methods*. Advance online publication. https://doi.org/10.1037/met0000695
- Steiner, P. M., Cook, T. D., & Shadish, W. R. (2011). On the importance of reliable covariate measurement in selection bias adjustments using propensity scores. *Journal of Educational and Behavioral Statistics, 36*(2), 213–236.
- Stuart, E. A., & Rubin, D. B. (2008). Matching with multiple control groups with adjustment for group differences. *Journal of Educational and Behavioral Statistics, 33*(3), 279–306. https://doi.org/10.3102/1076998607306078
- Wang, Q. (2010). *Matching for bias reduction in treatment effect estimation of hierarchically structured synthetic cohort design data* [Doctoral dissertation]. Michigan State University.
- Wang, Q. (2026a). *Kelley scores in the Stuart–Rubin local/non-local matching design: A pilot study under equal reliability* [Computer software and report]. Zenodo. https://doi.org/10.5281/zenodo.25312325 (all versions)
- Wang, Q. (2026b). *Matching with local and non-local control groups: An R rebuild of Stuart and Rubin's (2008) simulation* (Version 1.1.0) [Computer software and report]. Zenodo. https://doi.org/10.5281/zenodo.24412461
- Wang, Q., Houang, R. T., & Maier, K. S. (2017). Bias reduction rates for latent variable matching versus matching through manifest variables with measurement errors. *Interdisciplinary Education and Psychology, 1*(1), 9.
