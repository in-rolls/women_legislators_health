source("reproduction/models.R")
out <- "findings/f006_table_fit/results"
dir.create(out, recursive = TRUE, showWarnings = FALSE)
raw <- read_bf("DB2")
rhs_path <- file.path(dirname(paths[basename(paths) == "DB2.dta"]), "rhs.dta")
stopifnot(digest::digest(rhs_path, file = TRUE, algo = "sha256") ==
            "c911e5d282ffead351617869c414352890a0ba20f4c51a97a21e2f1942221340")
rhs <- zap_labels(read_dta(rhs_path))
key <- function(x) paste(x$distcode, x$yearc)
j <- match(key(raw), key(rhs))
fields <- setdiff(names(rhs), c("distcode", "yearc"))
stopifnot(!anyDuplicated(key(rhs)), !anyNA(j), length(fields) == 31,
          identical(as.matrix(raw[fields]), as.matrix(rhs[j, fields])))
counts <- function(x) {
  data.frame(villages = n_distinct(x$vill_id), districts = n_distinct(x$distcode),
             state_district_pairs = n_distinct(x$statenfhs, x$ssdist),
             joint_keys = n_distinct(x$distcode, x$statenfhs, x$ssdist),
             district_years = n_distinct(x$distcode, x$yearc),
             surveyed_1998 = sum(x$yearc == 1998))
}
geo <- bind_rows(counts(raw), counts(v))
stopifnot(all(geo$villages == c(1591, 1558)), all(geo$districts == c(274, 273)),
          all(geo$joint_keys == geo$districts), all(geo$state_district_pairs == geo$districts))
save_table(geo, "districts")

# Table 1C, p. 172, and Table 8, p. 193, in do-file order.
means <- c(.3517, .1418, .0815, .1252, .0353, 2.1797, .2831, .3755, .2015, .1958)
published_r2 <- c(.326, .342, .354, .370, .210, .455, .280, .306, .231, .238)
x <- cbind(model.matrix(~ factor(distcode) + factor(yearc) + popvill, v),
           as.matrix(v[controls]))
q <- qr(x)
# A second projection rescales the columns and uses singular values to select rank.
norms <- sqrt(colSums(x^2))
scaled <- sweep(x[, norms > 0], 2, norms[norms > 0], "/")
decomp <- svd(scaled, nv = 0)
basis <- decomp$u[, decomp$d > max(decomp$d) * 1e-9]
stopifnot(q$rank == 286, ncol(basis) == q$rank)
w <- qr.resid(q, v$womenseatsprop)
z <- qr.resid(q, v$womenclose35prop)
base <- filter(results, exhibit == "8")
fit <- bind_rows(lapply(seq_along(facilities), function(i) {
  d <- v[[facilities[i]]]
  y <- if (i <= 5) as.numeric(d %in% 0) else if (i == 6) d else as.numeric(d %in% 0:3)
  a <- qr.resid(q, y)
  tss <- sum((y - mean(y))^2)
  r2 <- function(b) 1 - sum((a - b * w)^2) / tss
  # The concave quadratic reaches its maximum at the least-squares slope
  # or an endpoint. Include both endpoints even at exact rounding ties.
  lo <- targets[i] - .00005
  hi <- targets[i] + .00005
  peak <- max(lo, min(hi, sum(a * w) / sum(w^2)))
  bounds <- range(vapply(c(lo, hi, peak), r2, numeric(1)))
  # Independent check using the original, untransformed outcome and controls.
  adjusted <- y - targets[i] * v$womenseatsprop
  residual <- adjusted - basis %*% crossprod(basis, adjusted)
  stopifnot(abs(1 - sum(residual^2) / tss - r2(targets[i])) < 1e-10,
            abs(sum(z * y) / sum(z * v$womenseatsprop) - base$estimate[i]) < 1e-6,
            round(mean(y), 4) == means[i])
  data.frame(outcome = facilities[i], printed_mean = means[i], mean = mean(y),
             printed_beta = targets[i], printed_r2 = published_r2[i],
             min_r2 = bounds[1], max_r2 = bounds[2],
             compatible = bounds[1] <= published_r2[i] + .0005 &&
               bounds[2] >= published_r2[i] - .0005)
}))
stopifnot(sum(!fit$compatible) == 7, fit$compatible[7], !fit$compatible[2])
save_table(fit, "fit")
