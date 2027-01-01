# In-village facilities

[Table 1 and Table 8, panel B](https://doi.org/10.1257/pol.6.2.164) · Coding · [Earlier discussion](https://github.com/in-rolls/quota_spending_review/pull/4)

Bhalotra and Clots-Figueras study state legislators, outside the village quota comparison. It uses women's wins in close mixed-gender races to isolate variation in the district share of seats held by women.

**The bank variable misses every village coded as having a bank.** [NFHS-2 village questionnaire, Q15](https://microdata.worldbank.org/catalog/1405/download/24487#page=3) assigns 95 to a facility inside the village. `table8.do` uses `g bankD=(d_bank<=3)`. In the 1,558 observations with population data, the 441 positives comprise 37 zeros and 404 distances of 1–3 km. All 291 code-95 observations and two missing values count as negatives. Table 1's 28.31% rises to 46.98% if 95 counts alongside 0–3. Counting only explicit in-village responses gives 291/1,556 (18.70%). The same threshold misses 653 post offices, 150 telegraph facilities and 197 telephone booths. These are survey responses, independent of GPS.

The published Table 8 coefficient remains unresolved. These counts alone cannot establish the direction of the policy effect.

Source keys in the [deposit](https://doi.org/10.3886/E114855V1) are `Data/DB2.dta`, `d_bank`, `d_postoff`, `d_telegraph`, `d_STDbooth` and `dofiles/table8.do`.

## Reproduce

From the root, follow the [baseline instructions](../../README.md#reproduce) and run `Rscript --vanilla findings/f003_facility_codes/check.R`. The [script](check.R) rebuilds these results and runs the assertions at the end. The [baseline ledger](../../reproduction/exhibits.csv) distinguishes the source workflow from independent calculations.

[bhalotra](results/bhalotra.csv) · [bhalotra_distances](results/bhalotra_distances.csv)

[Source excerpts and implications](../../evidence/README.md)
