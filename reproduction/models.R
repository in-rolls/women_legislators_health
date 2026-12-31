source("shared/io.R")
study <- "bhalotraClotsFigueras2014"
read_bf <- function(name) {
  zap_labels(read_dta(input(
    "data/derived/bhalotra_clots_figueras",
    "AEJPol2012-0139_paperdata/Data", paste0(name, ".dta")
  )))
}
margins <- paste0("marginseq", 1:7)
controls <- c(
  "totalclose35prop", paste0("dum", 1:7), margins,
  paste0(margins, "2"), paste0(margins, "3")
)
prepare <- function(x) {
  for (i in seq_along(margins)) {
    name <- margins[i]
    x[[paste0("dum", i)]] <- as.integer(!is.na(x[[name]]))
    x[[name]][is.na(x[[name]])] <- 0
    x[[paste0(name, "2")]] <- x[[name]]^2
    x[[paste0(name, "3")]] <- x[[name]]^3
  }
  filter(x, caseid != "", yearint - yrs_res < yearm + agebirth1)
}
iv <- function(x, extra, effects, adjust = controls, retain = FALSE) {
  f <- as.formula(paste(
    "y ~", paste(c(adjust, extra), collapse = " + "),
    "|", effects, "| womenseatsprop ~ womenclose35prop"
  ))
  feols(f, x,
    vcov = ~distcode, notes = FALSE, nthreads = 2,
    fixef.rm = if (retain) "none" else "singleton",
    ssc = ssc(K.adj = FALSE, G.adj = FALSE)
  )
}
term <- "fit_womenseatsprop"
v <- read_bf("DB2") |> filter(!is.na(popvill))
stopifnot(nrow(v) == 1558)
facilities <- c(paste0("v14", letters[1:5]), "v12", "d_bank", "d_postoff", "d_telegraph", "d_STDbooth")
targets <- c(3.4769, 2.2365, 1.8871, 1.7857, .5682, .9865, -2.4616, -2.1704, .6037, -.9293)
errors <- c(2.215, 1.120, .849, .900, .311, 1.225, 1.494, 2.218, 1.241, 1.589)
facility_fit <- function(x) iv(x, "popvill", "yearc + distcode", retain = TRUE)
for (j in seq_along(facilities)) {
  name <- facilities[j]
  d <- v[[name]]
  v$y <- if (j <= 5) as.numeric(d %in% 0) else if (j == 6) d else as.numeric(d %in% 0:3)
  m <- facility_fit(v)
  record(study, "8", name, m, term, targets[j], errors[j], 1558, "source", mean(v$y))
}
births <- prepare(read_bf("DB1"))
demog <- c(
  "litratewi", "litratemi", "scstpropi", "urbanpi", "propfemalei",
  "female", "sc", "st", "muslim", "xian", "reloth", "rural"
)
birth_controls <- c(demog, "i(bord)", "i(mult)", "i(state, yearc)")
for (j in 1:2) {
  outcome <- c("neo", "infant")[j]
  eligible <- births[births[[paste0(outcome, "_exp")]] %in% 1, ]
  eligible$y <- eligible[[outcome]]
  model <- iv(eligible, birth_controls, "seqid + yearc")
  sample <- eligible[obs(model), ]
  record(
    study, "2", outcome, model, term, c(-.2061, -.1916)[j], c(.078, .104)[j],
    c(71498, 68665)[j], "source", mean(sample$y)
  )
}
# Table 7 uses a median split of height in the full eligible birth file.
care <- prepare(read_bf("DB1r"))
care$short <- as.numeric(care$height <= median(care$height, na.rm = TRUE))
care$educated <- as.numeric(is.na(care$educf) | care$educf >= 2)
care$group <- with(care, interaction(short, educated, yearm, rural, sc, st, obc, highcaste, drop = TRUE))
care$firstbfed2 <- as.numeric(care$firstbfed <= 24)
services <- c("AntVisits", "iron", "firstbfed2", "deliv_gov")
care_controls <- c(setdiff(demog, c("sc", "st")), "i(bord)", "i(mult)")
# The Stata macro repeats the seventh squared margin in place of the cube.
care_margins <- setdiff(controls, "marginseq73")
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
}

results <- bind_rows(run$estimates)
stopifnot(all(is.finite(results$estimate)), all(results$se > 0))
save_table(results, "bhalotra")
