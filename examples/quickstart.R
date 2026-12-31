# Yesterday's table tennis results, event by event. Works on the free key.
#
# Run: TABLE_TENNIS_API_KEY=... Rscript examples/quickstart.R
library(tabletennisapi)

side <- function(m, n) vapply(m$sides, function(s) if (is.na(s$name[n])) "?" else s$name[n], "")
m <- tt_matches_yesterday(max = 200)
if (!nrow(m)) cat("No matches finished yesterday.\n")
for (event in unique(m$event.name)) {
  some <- utils::head(m[m$event.name == event, ], 10)
  cat("\n", event, "\n", sep = "")
  cat(sprintf("  %-26s %s-%s  %s\n", side(some, 1), some$score.a, some$score.b, side(some, 2)), sep = "")
}
