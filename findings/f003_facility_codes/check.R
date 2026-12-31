source("reproduction/models.R")
out <- "findings/f003_facility_codes/results"
dir.create(out, showWarnings = FALSE, recursive = TRUE)
run$estimates <- list()
for (j in seq_along(facilities)) {
  name <- facilities[j]
  d <- v[[name]]
  v$y <- if (j <= 5) as.numeric(d %in% 0) else if (j == 6) d else as.numeric(d %in% 0:3)
  m <- facility_fit(v)
  record(study, "8", name, m, term, targets[j], errors[j], 1558, "source", mean(v$y))
  if (j > 6) {
    for (variant in c("include 95", "in village only", "exclude missing")) {
      v$y <- switch(variant,
        "include 95" = as.numeric(d %in% c(0:3, 95)),
        "in village only" = as.numeric(d == 95),
        "exclude missing" = as.numeric(d <= 3 | d == 95)
      )
      record(study, "8", name, facility_fit(v), term,
        comparison = variant,
        baseline = mean(v$y, na.rm = TRUE)
      )
    }
  }
}
save_table(bind_rows(lapply(facilities[7:10], function(name) {
  d <- v[[name]]
  data.frame(name,
    missing = sum(is.na(d)), inside = sum(d %in% 95),
    zero = sum(d %in% 0), one_to_three = sum(d %in% 1:3),
    over_three = sum(d %in% 4:90)
  )
})), "bhalotra_distances")
save_table(bind_rows(run$estimates), "bhalotra")

library(testthat)
read_result <- function(name) {
  file <- paste0(name, ".csv")
  path <- file.path("findings/f003_facility_codes/results", file)
  if (!file.exists(path)) path <- file.path("reproduction/results", file)
  read.csv(path)
}
test_that("village codes account for the facility counts", {
  d <- read_result("bhalotra_distances")
  b <- read_result("bhalotra")
  expect_equal(with(d, missing + inside + zero + one_to_three + over_three), rep(1558, 4))
  for (i in seq_len(nrow(d))) {
    m <- subset(b, outcome == d$name[i] & comparison %in% c("source", "include 95"))
    expect_equal(diff(m$baseline * m$n), d$inside[i])
  }
  expect_equal(d$inside[d$name == "d_bank"], 291)
})
