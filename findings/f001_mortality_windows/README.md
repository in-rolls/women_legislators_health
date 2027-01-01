# Completed months at death

[Table 2, column 6 and footnote 22](https://doi.org/10.1257/pol.6.2.164) · Measurement · [Earlier discussion](https://github.com/in-rolls/quota_spending_review/pull/6)

Bhalotra and Clots-Figueras study state legislators, outside the village quota comparison. It uses women's wins in close mixed-gender races to isolate variation in the district share of seats held by women.

**Table 2 includes an extra month of deaths.** [DHS B7](https://dhsprogram.com/pubs/pdf/DHSG4/Recode4DHS.pdf#page=20) records completed months. Footnote 22 defines neonatal mortality as death in the first month. Keeping the same mothers, exposure rules and birth samples, we compare siblings with different district representation, adjusting for birth year, state trends and the authors' controls. Estimates below are deaths per 1,000 births for a 10 percentage point rise in women's seat share.

| Window | Births | Archived deaths | At boundary | Archived estimate | Strict estimate and 95% interval |
|---|---:|---:|---:|---:|---:|
| First month | 71,498 | 4,568 | 500 aged one month | −20.61 | −15.94 (−29.86 to −2.02) |
| Before first birthday | 68,665 | 7,007 | 701 aged twelve months | −19.16 | −25.49 (−44.78 to −6.21) |

The first estimate shrinks and the second grows. Both remain negative. Month zero alone cannot identify an exact 28-day cutoff.

Source keys in the [deposit](https://doi.org/10.3886/E114855V1) are `Data/DB1.dta`, `b7`, `neo`, `infant` and `dofiles/table2.do`.

## Reproduce

From the root, follow the [baseline instructions](../../README.md#reproduce) and run `Rscript --vanilla findings/f001_mortality_windows/check.R`. The [script](check.R) rebuilds these results and runs the assertions at the end. The [baseline ledger](../../reproduction/exhibits.csv) distinguishes the source workflow from independent calculations.

[bhalotra](results/bhalotra.csv) · [bhalotra_deaths](results/bhalotra_deaths.csv)

[Source excerpts and implications](../../evidence/README.md)
