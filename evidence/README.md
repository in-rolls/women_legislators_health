# What changes with the measurement rules?

Sonia Bhalotra and Irma Clots-Figueras, [Health and the Political Agency of Women](https://doi.org/10.1257/pol.6.2.164), 2014. The comparisons below use a ten-percentage-point increase in the share of district seats won by women.

## Age at death

Footnote 22, p. 188, defines the windows. Table 2, p. 178, column 6 gives the estimates in panels A and B.

![First month and subsequent months in footnote 22](definitions.png)

![Neonatal mortality, panel A](mortality.png)

![Infant mortality, panel B](infant.png)

Age is recorded in completed months. The archived indicators include 500 deaths at one completed month and 701 at twelve completed months in the respective samples. Excluding those boundary months changes the estimates from −20.61 to −15.94 and from −19.16 to −25.49 deaths per 1,000 births. **Both estimates remain negative.** Completed months cannot distinguish exactly 28 days. [Samples and intervals](../findings/f001_mortality_windows/README.md)

## Prenatal visits

Table 7, p. 190, panel A, columns 1–2. Column 2 implies 0.277 more visits.

![Antenatal visits and sample sizes](visits.png)

The code drops 254 observations with more than nine visits. Capping those reports at nine gives +0.129. Keeping them gives −0.063. All three 95% intervals include zero. We cannot tell which high counts are accurate. [Three specifications](../findings/f002_prenatal_visits/README.md)

## Access to banks

[NFHS-2 village questionnaire](https://microdata.worldbank.org/catalog/1405/download/24487#page=3), Q15, p. 435. The instruction at the bottom explains the special value.

![Question 15 tells interviewers to record 95 for facilities in the village](question.png)

The archived rule `d_bank <= 3` excludes all 291 responses coded 95. Counting them alongside distances of 0–3 km raises measured coverage from 28.31% to 46.98%. [Coding check](../findings/f003_facility_codes/README.md)

Table 8, p. 193, panel B, column 2 reports −2.4616 for banks.

![Bank coefficient and standard error](banks.png)

The R reconstruction gives −11.103 even with the original coding. The coding issue alone cannot explain that mismatch. [Table 8 remains unresolved](../findings/f004_facility_support/README.md).

## Source files and crops

The images are rectangular excerpts rendered with Poppler at 144 dpi. The [crop commands](render.sh) use the local filenames in [the checksum list](sources.sha256). From a directory containing those PDFs, run `sh /path/to/evidence/render.sh` to render the images there. A different printing or edition will have different coordinates.
