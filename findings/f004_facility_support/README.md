# District variation in close wins

[Table 8, panels A and B](https://doi.org/10.1257/pol.6.2.164) · Open · [Earlier discussion](https://github.com/in-rolls/quota_spending_review/pull/5)

Bhalotra and Clots-Figueras study state legislators, outside the village quota comparison. It uses women's wins in close mixed-gender races to isolate variation in the district share of seats held by women.

**Table 8 remains unresolved.** With the archived controls, R gives −11.103 for banks and −0.381 for primary health centers versus −2.4616 and +2.2365 in print. Independently removing district, year, population and electoral controls from the close-win measure and taking the ratio of its associations with the outcome and seat share gives the same R estimates. The design has 286 independent columns out of 304. Only 42 of 273 districts appear in both years and just four change their close-win measure. Dropping district 1332 (eight villages) moves the coefficient predicting seat share from +0.578 to −1.118 and the bank estimate to +4.926. Including 95 in the full sample gives −13.027 in R. The coding discrepancy is directly observable. The published regression's corrected value remains unknown.

The source bank definition counts distances of 0–3 km. Code 95 denotes a facility inside the village. The sensitivity to district 1332 appears with either definition. These are independent R calculations of the archived specification. We have not run Stata.

Source keys in the [deposit](https://doi.org/10.3886/E114855V1) are `Data/DB2.dta`, `distcode`, `womenclose35prop` and `dofiles/table8.do`.

## Reproduce

From the root, follow the [baseline instructions](../../README.md#reproduce) and run `Rscript --vanilla findings/f004_facility_support/check.R`. The [script](check.R) rebuilds these results and runs the assertions at the end. The [baseline ledger](../../reproduction/exhibits.csv) distinguishes the source workflow from independent calculations.

[bhalotra_margin_controls](results/bhalotra_margin_controls.csv) · [bhalotra_omissions](results/bhalotra_omissions.csv) · [bhalotra_support](results/bhalotra_support.csv)

[Source excerpts and implications](../../evidence/README.md)
