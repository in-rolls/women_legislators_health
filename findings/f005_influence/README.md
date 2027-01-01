# Which results depend on one state or district?

Omitting state code 20 changes the prenatal visits estimate from +0.28 to −0.74 per ten percentage points of women's seat share. Both mortality estimates stay negative after every state deletion.

## Why the visits estimate changes

Table 7 uses women's close election wins to predict the share of seats women hold. The visits estimate divides the association of close wins with visits by their association with seat share. Hold the controls, fixed effects and estimation sample common to both regressions within each row.

| Sample | Births | Close wins → seat share (SE) | Close wins → visits (SE) | Visits per ten points (SE) |
|---|---:|---:|---:|---:|
| Full | 7,448 | .865 (.072) | 2.401 (1.389) | .277 (.166) |
| Without state 20 | 6,433 | 1.076 (.277) | −7.949 (7.427) | −.739 (.588) |

The seat-share slope stays positive. Its precision falls. The visits slope reverses and becomes very uncertain. Each of the other 14 state omissions leaves the visits estimate positive. The change shows geographic dependence. It gives no reason to discard state 20 or infer that women legislators reduce visits. [All component fits](results/stages.csv) reproduce the corresponding two-stage estimates by division.

## Other outcomes

For a ten-point increase in women's seat share, first-month mortality ranges from −26.9 to −17.6 deaths per 1,000 births. First-year mortality ranges from −24.6 to −15.6. Those ranges describe the point estimates across omissions. They do not establish significance in every sample.

[All 2,822 refits](results/omissions.csv) drop each represented state in turn for Tables 2 and 7 and each district for Table 8. The standard errors cluster by district. Each refit redoes sample selection and estimation. The shift column is the change divided by the full estimate's standard error. Eight of ten facility estimates can change sign. The underlying Table 8 reconstruction still differs from print, as documented in finding 4.

Run `Rscript --vanilla findings/f005_influence/check.R` after restoring the archived inputs. The check retains the original prenatal visit cutoff throughout.

[Issue 15](https://github.com/in-rolls/women_legislators_health/issues/15)
