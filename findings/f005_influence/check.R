source("reproduction/models.R")
out <- "findings/f005_influence/results"
dir.create(out,recursive=TRUE,showWarnings=FALSE)
rows <- list()
for (name in c("neo","infant",services,facilities)) {
  if (name %in% facilities) {
    x <- v
    j <- match(name,facilities)
    d <- v[[name]]
    x$y <- if(j<=5) as.numeric(d %in% 0) else if(j==6) d else as.numeric(d %in% 0:3)
    fit <- facility_fit
    unit <- "distcode"
  } else if (name %in% services) {
    x <- care
    x$y <- x[[name]]
    if(name=="AntVisits") x$y[x$y>9] <- NA
    fit <- function(z) iv(z,care_controls,"yearc + distcode + group",care_margins,TRUE)
    unit <- "state"
  } else {
    x <- births[births[[paste0(name,"_exp")]] %in% 1,]
    x$y <- x[[name]]
    fit <- function(z) iv(z,birth_controls,"seqid + yearc")
    unit <- "state"
  }
  message(name)
  ref <- fit(x)
  b <- unname(coef(ref)[term])
  stopifnot(abs(b-results$estimate[match(name,results$outcome)])<1e-7)
  ids <- sort(unique(x[[unit]][obs(ref)]))
  stopifnot(length(ids)>1)
  one <- function(id) {
    z <- x[!x[[unit]] %in% id,]
    m <- fit(z)
    data.frame(outcome=name,unit,omitted=id,n=nobs(m),baseline=b,
               estimate=unname(coef(m)[term]),se=unname(se(m)[term]),
               shift_se=unname((coef(m)[term]-b)/se(ref)[term]))
  }
  rows[[name]] <- bind_rows(lapply(ids,one))
  stopifnot(nrow(rows[[name]])==length(ids),all(is.finite(rows[[name]]$shift_se)))
}
save_table(bind_rows(rows),"omissions")
care$y <- care$AntVisits
care$y[care$y>9] <- NA
stages <- function(id) {
  z <- filter(care,!state %in% id)
  model <- iv(z,care_controls,"yearc + distcode + group",care_margins,TRUE)
  z <- z[obs(model),]
  reduced <- function(lhs) {
    f <- as.formula(paste(lhs,"~ womenclose35prop +",
      paste(c(care_margins,care_controls),collapse=" + "),"| yearc + distcode + group"))
    m <- feols(f,z,fixef.rm="none",notes=FALSE,nthreads=2,vcov=~distcode,
               ssc=ssc(K.adj=FALSE,G.adj=FALSE))
    stopifnot(nobs(m)==nrow(z))
    unname(c(coef(m)["womenclose35prop"],se(m)["womenclose35prop"]))
  }
  seat <- reduced("womenseatsprop")
  visits <- reduced("y")
  ratio <- visits[1]/seat[1]
  stopifnot(abs(ratio-coef(model)[term])<1e-5)
  data.frame(omitted=if(length(id)) id else NA,n=nrow(z),seat=seat[1],
             seat_se=seat[2],visits=visits[1],visits_se=visits[2],ratio)
}
save_table(bind_rows(stages(numeric()),lapply(rows$AntVisits$omitted,stages)),"stages")
