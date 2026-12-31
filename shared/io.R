suppressPackageStartupMessages({
  library(dplyr)
  library(fixest)
  library(haven)
})
out <- "reproduction/results"
manifest <- read.csv("reproduction/inputs.csv")
base <- "."
dir.create(out, recursive = TRUE, showWarnings = FALSE)
save_table <- function(x, name) {
  path <- file.path(out, paste0(name, ".csv"))
  temp <- tempfile(tmpdir = out)
  write.csv(x, temp, row.names = FALSE, na = "")
  stopifnot(nrow(read.csv(temp)) == nrow(x), file.rename(temp, path))
}
paths <- file.path(base, manifest$path)
for (i in seq_along(paths)) {
  path <- paths[i]
  if (!file.exists(path)) stop("Missing input ", path)
  if (file.size(path) != manifest$bytes[i] ||
        digest::digest(path, file = TRUE, algo = "sha256") != manifest$sha256[i]) {
    stop("File differs from the replication manifest ", path)
  }
}
input <- function(...) {
  path <- file.path(base, ...)
  stopifnot(path %in% paths)
  path
}
run <- new.env()
run$estimates <- list()
record <- function(study, exhibit, outcome, model, term, published = NA,
                   paper_se = NA, paper_n = NA, comparison = "reconstruction",
                   baseline = NA, exposed = NA) {
  stopifnot(term %in% names(coef(model)))
  interval <- confint(model, level = .95)[term, ]
  run$estimates[[length(run$estimates) + 1L]] <- data.frame(
    study, exhibit, outcome, comparison, published, paper_se, paper_n,
    estimate = unname(coef(model)[term]), se = sqrt(vcov(model)[term, term]),
    n = nobs(model), baseline, exposed, lower = unname(interval[1]), upper = unname(interval[2])
  )
}
