x <- read.csv("reproduction/results/bhalotra.csv")
ledger <- read.csv("reproduction/exhibits.csv")
tested <- subset(ledger, method == "independent" & status %in% c("match", "differs"))
tested <- tested[order(as.integer(sub(".*_", "", tested$target_id))), ]
stopifnot(all(paste(x$outcome, x$comparison, sep = " / ") == tested$claim_or_series))
stopifnot(nrow(x) == nrow(tested), all(x$n == tested$sample))
observed <- as.numeric(sub(" .*", "", tested$observed))
errors <- as.numeric(sub(".*[(](.*)[)]", "\\1", tested$observed))
stopifnot(max(abs(x$estimate - observed)) < 1e-6, max(abs(x$se - errors)) < 1e-6)
same <- round(x$estimate, 4) == x$published & round(x$se, 3) == x$paper_se & x$n == x$paper_n
stopifnot(all(same == (tested$status == "match")))
