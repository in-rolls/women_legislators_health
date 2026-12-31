# Health and the Political Agency of Women

[Bhalotra and Clots-Figueras (2014), AEJ Economic Policy](https://doi.org/10.1257/pol.6.2.164) · [Exhibit ledger](reproduction/exhibits.csv) · [Original source](https://doi.org/10.3886/E114855V1)

**How did representation in state legislatures relate to mortality, care and village facilities?** For a ten-point increase in women’s seat share the reconstructed neonatal estimate is −20.61 deaths per 1,000 births, close to the printed estimate. Table 8 remains unresolved. The bank coefficient is −11.10 against −2.46 in print. This study concerns state elections, outside the village quota comparison.

**Coverage.** 26 numbered exhibits mapped. Of 16 selected estimate, standard error and sample comparisons, 6 match all three and 10 differ on at least one. Readme.pdf specifies Stata 10 or 11 with the data and scripts together and a local directory set. No Stata executable on PATH. This is a local assessment of the available materials. No native run is certified.

## Findings

[PR 1](https://github.com/in-rolls/women_legislators_health/pull/1) records the baseline. Each check starts from that comparison. The ranking prioritizes consequences for the main claim, then secondary outcomes and reporting details. Unresolved explanations are listed separately.

| Rank | Finding and evidence | Implication |
|---|---|---|
| 1 | [Completed months at death](https://github.com/in-rolls/women_legislators_health/issues/2) · [PR 3](https://github.com/in-rolls/women_legislators_health/pull/3) · [Files](findings/f001_mortality_windows/README.md) | Using strict cutoffs changes the neonatal estimate from −20.61 to −15.94 and infant estimate from −19.16 to −25.49 per 1,000. Both remain negative. |
| 2 | [Visits above nine](https://github.com/in-rolls/women_legislators_health/issues/4) · [PR 5](https://github.com/in-rolls/women_legislators_health/pull/5) · [Files](findings/f002_prenatal_visits/README.md) | Excluding, capping and retaining high reports yield +0.277, +0.129 and −0.063 visits per ten-point seat increase. All intervals include zero. |
| 3 | [In-village facilities](https://github.com/in-rolls/women_legislators_health/issues/6) · [PR 7](https://github.com/in-rolls/women_legislators_health/pull/7) · [Files](findings/f003_facility_codes/README.md) | The distance threshold omits 291 in-village banks. Including code 95 changes recorded coverage from 28.31% to 46.98%. |

### Open question

[District variation in close wins](https://github.com/in-rolls/women_legislators_health/issues/8) · [PR 9](https://github.com/in-rolls/women_legislators_health/pull/9) · [Files](findings/f004_facility_support/README.md)

Only four districts change the instrument. The R bank estimate changes sign when district 1332 is omitted. The printed regression remains unresolved.

[Sensitivity to district controls](https://github.com/in-rolls/women_legislators_health/issues/10) · [PR 12](https://github.com/in-rolls/women_legislators_health/pull/12) · [Files](findings/f005_district_effects/README.md)

Dropping district indicators moves the bank estimate from −11.10 to −1.23 and the community health center estimate from +0.37 to +0.39 in R.

## Reproduce

Run `./reproduction/run.sh` with shasum. This verifies and extracts the [unaltered ICPSR V1 archive](upstream/icpsr_114855_v1/114855-V1.zip) and reruns the selected models. The American Economic Association’s LICENSE.txt inside the ZIP specifies BSD terms for software and CC BY 4.0 for data and other materials.

Use the [recorded environment](reproduction/environment/versions.txt) and run commands from the repository root. [Coverage and tolerances](reproduction/README.md) · [Earlier review](https://github.com/in-rolls/quota_spending_review/tree/8317c790dac1be69b4662f7d05229618585f4b0d). The tag `upstream_v1` identifies the archive or intake manifest.
