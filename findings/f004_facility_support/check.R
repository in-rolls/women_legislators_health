source("reproduction/models.R")
out <- "findings/f004_facility_support/results"
dir.create(out, showWarnings = FALSE, recursive = TRUE)
support <- v |>
  summarize(
    n = n(), years = n_distinct(yearc), values = n_distinct(womenclose35prop),
    .by = distcode
  )
save_table(count(support, years, values, wt = NULL, name = "districts"), "bhalotra_support")
omissions <- list()
for (id in c(NA, support$distcode[support$values > 1])) {
  sub <- if (is.na(id)) v else filter(v, distcode != id)
  for (outcome in c("bank_source", "bank_including_95", "primary_health_center")) {
    sub$y <- switch(outcome,
      bank_source = as.numeric(sub$d_bank %in% 0:3),
      bank_including_95 = as.numeric(sub$d_bank %in% c(0:3, 95)),
      primary_health_center = as.numeric(sub$v14b %in% 0)
    )
    fit <- facility_fit(sub)
    first <- summary(fit, stage = 1)
    omissions[[length(omissions) + 1]] <- data.frame(
      omitted = id, outcome, n = nobs(fit), estimate = unname(coef(fit)[term]),
      se = unname(se(fit)[term]), first_stage = unname(coef(first)["womenclose35prop"])
    )
  }
}
save_table(bind_rows(omissions), "bhalotra_omissions")
# An independent calculation estimates the ratio of the residual instrument's
# association with each outcome to its association with the female seat share.
a <- model.matrix(~ factor(distcode) + factor(yearc) + popvill, v)
z <- v$womenclose35prop
stopifnot(sum(v$d_bank == 95, na.rm = TRUE) == 291)
ratios <- lapply(0:3, function(degree) {
  cols <- controls[seq_len(8 + 7 * degree)]
  design <- cbind(a, as.matrix(v[cols]))
  parts <- qr(design)
  residual <- qr.resid(parts, z)
  denom <- sum(residual * v$womenseatsprop)
  ratio <- function(y) sum(residual * y) / denom
  data.frame(degree,
    rank = parts$rank, columns = ncol(design),
    first_stage = denom / sum(residual^2), bank = ratio(v$d_bank %in% 0:3),
    including_95 = ratio(v$d_bank %in% c(0:3, 95)), clinic = ratio(v$v14b %in% 0)
  )
})
ratios <- bind_rows(ratios)
stopifnot(max(abs(unlist(ratios[4, 5:7]) - bind_rows(omissions)$estimate[1:3])) < 1e-4)
save_table(ratios, "bhalotra_margin_controls")

library(testthat)
read_result <- function(name) {
  file <- paste0(name, ".csv")
  path <- file.path("findings/f004_facility_support/results", file)
  if (!file.exists(path)) path <- file.path("reproduction/results", file)
  read.csv(path)
}
test_that("two calculations recover the same full-sample bank estimate", {
  support <- read_result("bhalotra_support")
  expect_equal(sum(support$districts[support$values > 1]), 4)
  omit <- subset(read_result("bhalotra_omissions"), outcome == "bank_source")
  expect_equal(omit$n[is.na(omit$omitted)] - omit$n[omit$omitted %in% 1332], 8)
  full <- subset(omit, is.na(omitted))
  check <- subset(read_result("bhalotra_margin_controls"), degree == 3)
  expect_equal(full$estimate, check$bank, tolerance = 1e-6)
  expect_lt(full$first_stage * omit$first_stage[omit$omitted %in% 1332], 0)
})
