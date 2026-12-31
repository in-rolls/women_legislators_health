source("reproduction/models.R")
out <- "findings/f002_prenatal_visits/results"
dir.create(out, showWarnings = FALSE, recursive = TRUE)
run$estimates <- list()
for (j in seq_along(services)) {
  y <- services[j]
  care$y <- care[[y]]
  if (j == 1) care$y[care$y > 9] <- NA
  m <- iv(care, care_controls, "yearc + distcode + group", care_margins, TRUE)
  record(
    study, "7", y, m, term, c(2.7745, .9518, 1.3406, 1.0904)[j],
    c(1.662, .429, .535, .394)[j], c(7448, 8429, 8062, 8408)[j],
    "mother groups", mean(care$y[obs(m)])
  )
  if (j == 1) {
    care$y <- pmin(care$AntVisits, 9)
    capped <- iv(care, care_controls, "yearc + distcode + group", care_margins, TRUE)
    record(study, "7", y, capped, term,
      comparison = "cap visits at nine",
      baseline = mean(care$y[obs(capped)])
    )
    care$y <- care$AntVisits
    extended <- iv(care, care_controls, "yearc + distcode + group", care_margins, TRUE)
    record(study, "7", y, extended, term,
      comparison = "retain visits above nine",
      baseline = mean(care$y[obs(extended)])
    )
  }
}
save_table(bind_rows(run$estimates), "bhalotra")

library(testthat)
read_result <- function(name) {
  file <- paste0(name, ".csv")
  path <- file.path("findings/f002_prenatal_visits/results", file)
  if (!file.exists(path)) path <- file.path("reproduction/results", file)
  read.csv(path)
}
test_that("capping restores the same 254 observations with nine visits each", {
  b <- read_result("bhalotra")
  visits <- subset(b, outcome == "AntVisits")
  expect_equal(visits$n, c(7448, 7702, 7702))
  expect_equal(diff(visits$baseline[1:2] * visits$n[1:2]), 254 * 9)
})
