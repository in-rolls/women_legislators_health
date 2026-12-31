# Can the printed coefficients and model fit coexist?

[Article, Table 1C, p. 172 and Table 8, p. 193](https://doi.org/10.1257/pol.6.2.164) · [Issue 11](https://github.com/in-rolls/women_legislators_health/issues/11)

All ten outcome means agree with Table 1C at printed precision. **Even granting the published seat-share coefficients, seven of ten reported R² values fall outside the rounding range implied by the archived controls.** This includes all five health outcomes. The differences are small. Their value is in narrowing the search for the source of the discrepancy.

| Outcome | Printed coefficient | Printed R² | Implied R² at printed coefficient | Compatible after rounding? |
|---|---:|---:|---:|---|
| Primary health subcenter | 3.4769 | .326 | .326882 | No |
| Primary health center | 2.2365 | .342 | .343274 | No |
| Community health center | 1.8871 | .354 | .356631 | No |
| Government dispensary | 1.7857 | .370 | .371299 | No |
| Government hospital | .5682 | .210 | .210706 | No |
| Electricity | .9865 | .455 | .455136 | Yes |
| Bank | −2.4616 | .280 | .280294 | Yes |
| Post office | −2.1704 | .306 | .309088 | No |
| Telegraph | .6037 | .231 | .231944 | No |
| Telephone booth | −.9293 | .238 | .238364 | Yes |

## Why this test works

At a given seat-share slope, subtract that slope times actual women's seat share from each outcome. Fit the remaining variation to the included controls. In two-stage least squares those controls also serve as their own instruments, so their sample correlations with the residuals must be zero. This fixes the residual sum of squares even if we do not know which excluded instrument produced the slope. Following [Stata's definition](https://www.stata.com/support/faqs/statistics/two-stage-least-squares/), divide by the original outcome's centered sum of squares and subtract from one.

We allow each slope to vary by 0.00005 and each R² by 0.0005. The implied fit is a concave quadratic in the slope. We check both ends and any interior maximum. For primary health centers the entire interval lies between .34327389 and .34327395. A printed .342 allows at most .3425. Two calculations agree, one removing controls separately from the outcome and seat share and the other projecting the adjusted outcome onto a rescaled control matrix.

## Where to look next

Page 192 describes 1,591 villages in 246 districts. DB2.dta has 1,591 distinct villages in 274 district codes. The 33 villages missing population leave 1,558 villages in 273 districts. Pairing state and survey district codes gives the same partition. All 31 electoral fields match rhs.dta for every village by district and year. These files may share upstream mistakes. A different geographic grouping remains possible.

The test assumes the observations, coding and full control space in dofiles/table8.do, unweighted estimation and conventional centered R². The 304 control columns span only 286 independent directions. A different estimation file, different omitted columns that change that span, a different fit statistic or transcription could explain the discrepancy. Changing only the excluded instrument or clustering cannot. A compatible row does not establish that its coefficient was reproduced. The next useful evidence is a native log showing the estimation sample, omitted indicators, model rank and residual sums of squares.

## Reproduce

Run [the baseline](../../README.md#reproduce), then `Rscript --vanilla findings/f006_table_fit/check.R`. The [script](check.R) verifies the V1 files, compares both projections and checks the printed means. See [rounding bounds](results/fit.csv) and [district counts](results/districts.csv).
