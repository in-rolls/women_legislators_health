# How much do district controls matter?

[Article, p. 192, footnote 29 and Table 8](https://doi.org/10.1257/pol.6.2.164) · [Issue 10](https://github.com/in-rolls/women_legislators_health/issues/10)

Footnote 29 says the estimates change little when district indicators are dropped. In the independent R reconstruction that depends on the outcome. The community health center estimate barely moves. The subcenter and bank estimates change markedly.

| Outcome | Printed | With district indicators (SE) | Without (SE) |
|---|---:|---:|---:|
| Primary health subcenter | 3.4769 | −6.617 (1.395) | 0.026 (0.971) |
| Primary health center | 2.2365 | −0.381 (0.824) | 0.141 (0.922) |
| Community health center | 1.8871 | 0.374 (0.387) | 0.393 (0.636) |
| Government dispensary | 1.7857 | 1.168 (0.624) | 1.787 (1.044) |
| Government hospital | 0.5682 | 1.372 (0.636) | −0.004 (0.367) |
| Bank | −2.4616 | −11.103 (3.017) | −1.235 (0.807) |

These are coefficients per unit of women's seat share. Multiply by ten for percentage points per ten-point gain in seat share on a binary outcome. The implied −111-point bank change extrapolates the linear model beyond a feasible probability change. The [bank coding issue](../f003_facility_codes/README.md) applies to both columns.

## What changes

Both fits keep the same 1,558 villages, 273 district clusters, year indicators, population and electoral controls from the V1 archive's dofiles/table8.do. Both use close wins by women to predict women's seat share. Standard errors allow for common shocks within districts in both fits.

With district indicators only changes within a district contribute directly to the close-win comparison. [Four districts](../f004_facility_support/README.md) show such changes. Without them, differences across districts also contribute. The sum of squared close-win deviations remaining after adjustment increases from 0.0126 to 0.6366. The slope predicting seat share changes much less, from 0.578 to 0.526. Dropping district indicators can also introduce confounding across districts.

This tests sensitivity in the reconstructed model. Neither column recovers all of Table 8. The original estimation log and the authors' comparison without district indicators would determine whether the same sensitivity applies to their estimates.

## Reproduce

Run [the baseline](../../README.md#reproduce), then `Rscript --vanilla findings/f005_district_effects/check.R`. The [check](check.R) compares two-stage estimates with ratios calculated after removing controls and verifies row identity. [All ten outcomes and both models](results/district_effects.csv).
