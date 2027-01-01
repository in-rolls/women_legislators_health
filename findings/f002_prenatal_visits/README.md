# Visits above nine

[Table 7, antenatal visits](https://doi.org/10.1257/pol.6.2.164) · Sensitivity · [Earlier discussion](https://github.com/in-rolls/quota_spending_review/pull/7)

Bhalotra and Clots-Figueras study state legislators, outside the village quota comparison. It uses women's wins in close mixed-gender races to isolate variation in the district share of seats held by women.

**Table 7 drops reports above nine prenatal visits.** For the same 10-point seat increase, dropping them yields +0.277 visits (7,448 observations), capping them at nine yields +0.129 (7,702), and keeping the reported values yields −0.063 (7,702). All three intervals include zero. Both removing observations and changing the counts matter. We cannot establish the validity of every high report.

The archived `table7.do` sets `AntVisits` to missing above nine. Capping at nine keeps the observations while limiting their influence. The final comparison restores the original counts. The intervals are −0.050 to +0.605, −0.194 to +0.452 and −0.376 to +0.249 visits respectively.

Source keys in the [deposit](https://doi.org/10.3886/E114855V1) are `Data/DB1r.dta`, `AntVisits` and `dofiles/table7.do`.

## Reproduce

From the root, follow the [baseline instructions](../../README.md#reproduce) and run `Rscript --vanilla findings/f002_prenatal_visits/check.R`. The [script](check.R) rebuilds these results and runs the assertions at the end. The [baseline ledger](../../reproduction/exhibits.csv) distinguishes the source workflow from independent calculations.

[bhalotra](results/bhalotra.csv)

[Source excerpts and implications](../../evidence/README.md)
