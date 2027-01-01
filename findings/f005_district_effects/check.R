source("reproduction/models.R")
out <- "findings/f005_district_effects/results"
dir.create(out, recursive = TRUE, showWarnings = FALSE)

# Keep clustering by district in both fits. Only the district indicators change.
compare <- function(districts) {
  effects <- if (districts) "yearc + distcode" else "yearc"
  design <- model.matrix(if (districts) {
    ~ factor(yearc) + popvill + factor(distcode)
  } else {
    ~ factor(yearc) + popvill
  }, v)
  q <- qr(cbind(design, as.matrix(v[controls])))
  z <- qr.resid(q, v$womenclose35prop)
  w <- v$womenseatsprop
  denom <- sum(z * w)
  stopifnot(sum(z^2) > 1e-6, abs(denom) > 1e-6)
  first <- denom / sum(z^2)

  bind_rows(lapply(seq_along(facilities), function(i) {
    d <- v[[facilities[i]]]
    y <- if (i <= 5) as.numeric(d %in% 0) else if (i == 6) d else as.numeric(d %in% 0:3)
    m <- iv(mutate(v, y = .env$y), "popvill", effects, retain = TRUE)
    # In a just-identified model the ratio must agree with two-stage estimation.
    b <- sum(z * y) / denom
    stopifnot(identical(as.integer(obs(m)), seq_len(nrow(v))),
              abs(b - coef(m)[term]) < 1e-6)
    data.frame(outcome = facilities[i], district_effects = districts,
               n = nobs(m), districts = n_distinct(v$distcode),
               published = targets[i], estimate = b, se = unname(se(m)[term]),
               first_stage = first, residual_close_win_ss = sum(z^2))
  }))
}
with_district <- compare(TRUE)
without_district <- compare(FALSE)
baseline <- filter(results, exhibit == "8")
stopifnot(identical(baseline$outcome, with_district$outcome),
          max(abs(baseline$estimate - with_district$estimate)) < 1e-6,
          all(without_district$n == with_district$n),
          all(without_district$districts == 273),
          with_district$estimate[2] < 0, without_district$estimate[2] > 0,
          abs(with_district$estimate[7] - without_district$estimate[7]) > 9)
save_table(bind_rows(with_district, without_district), "district_effects")
