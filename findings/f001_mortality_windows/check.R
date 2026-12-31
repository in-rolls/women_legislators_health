source("reproduction/models.R")
out <- "findings/f001_mortality_windows/results"
dir.create(out, showWarnings = FALSE, recursive = TRUE)
run$estimates <- list()
deaths <- list()
for (j in 1:2) {
  outcome <- c("neo", "infant")[j]
  eligible <- births[births[[paste0(outcome, "_exp")]] %in% 1, ]
  eligible$y <- eligible[[outcome]]
  model <- iv(eligible, birth_controls, "seqid + yearc")
  sample <- eligible[obs(model), ]
  cutoff <- c(1, 12)[j]
  stopifnot(all(sample$y == (sample$b7 %in% 0:cutoff)))
  record(
    study, "2", outcome, model, term, c(-.2061, -.1916)[j], c(.078, .104)[j],
    c(71498, 68665)[j], "source", mean(sample$y)
  )
  deaths[[j]] <- data.frame(outcome,
    eligible = nrow(eligible), n = nrow(sample),
    mothers = n_distinct(sample$seqid), deaths = sum(sample$y),
    boundary = sum(sample$b7 == cutoff, na.rm = TRUE)
  )
  sample$y <- as.numeric(sample$b7 %in% 0:(cutoff - 1))
  strict <- iv(sample, birth_controls, "seqid + yearc")
  record(study, "2", outcome, strict, term,
    comparison = "completed months below cutoff",
    baseline = mean(sample$y)
  )
}
save_table(bind_rows(deaths), "bhalotra_deaths")
save_table(bind_rows(run$estimates), "bhalotra")

library(testthat)
read_result <- function(name) {
  file <- paste0(name, ".csv")
  path <- file.path("findings/f001_mortality_windows/results", file)
  if (!file.exists(path)) path <- file.path("reproduction/results", file)
  read.csv(path)
}
test_that("mortality cutoffs change deaths and preserve the fitted sample", {
  b <- read_result("bhalotra")
  deaths <- read_result("bhalotra_deaths")
  for (i in seq_len(nrow(deaths))) {
    m <- subset(b, outcome == deaths$outcome[i])
    expect_equal(unique(m$n), deaths$n[i])
    expect_equal(m$baseline * m$n, deaths$deaths[i] - c(0, deaths$boundary[i]))
  }
  expect_equal(deaths$boundary, c(500, 701))
})
