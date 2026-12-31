# Health and the Political Agency of Women

[Bhalotra and Clots-Figueras (2014), AEJ Economic Policy](https://doi.org/10.1257/pol.6.2.164) · [Exhibit ledger](reproduction/exhibits.csv) · [Original source](https://doi.org/10.3886/E114855V1)

**How did representation in state legislatures relate to mortality, care and village facilities?** For a ten-point increase in women’s seat share the reconstructed neonatal estimate is −20.61 deaths per 1,000 births, close to the printed estimate. Table 8 remains unresolved. The bank coefficient is −11.10 against −2.46 in print. This study concerns state elections, outside the village quota comparison.

**Coverage.** 26 numbered exhibits mapped. Of 16 selected estimate, standard error and sample comparisons, 6 match all three and 10 differ on at least one. Readme.pdf specifies Stata 10 or 11 with the data and scripts together and a local directory set. No Stata executable on PATH. This is a local assessment of the available materials. No native run is certified.

## Reproduce

Run `./reproduction/run.sh` with shasum. This verifies and extracts the [unaltered ICPSR V1 archive](upstream/icpsr_114855_v1/114855-V1.zip) and reruns the selected models. The American Economic Association’s LICENSE.txt inside the ZIP specifies BSD terms for software and CC BY 4.0 for data and other materials.

Use the [recorded environment](reproduction/environment/versions.txt) and run commands from the repository root. [Coverage and tolerances](reproduction/README.md) · [Earlier review](https://github.com/in-rolls/quota_spending_review/tree/8317c790dac1be69b4662f7d05229618585f4b0d). The tag `upstream_v1` identifies the archive or intake manifest.
