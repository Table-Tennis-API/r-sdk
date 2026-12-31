# Two players' record against each other. Needs the Live or Archive plan.
#
# Run: TABLE_TENNIS_API_KEY=... Rscript examples/head-to-head.R "Wang Yidi" "Sun Yingsha"
library(tabletennisapi)

names <- commandArgs(trailingOnly = TRUE)
if (length(names) < 2) names <- c("Wang Yidi", "Sun Yingsha")
who <- lapply(names[1:2], function(name) {
  found <- tt_players_list(name)
  if (!nrow(found)) stop("No player found for ", name, call. = FALSE)
  found[1, ]
})

side <- function(m, n) vapply(m$sides, function(s) if (is.na(s$name[n])) "?" else s$name[n], "")
m <- tt_players_head_to_head(who[[1]]$id, who[[2]]$id, max = 20)
s <- meta(m)$summary
cat(who[[1]]$name, s$wins_a, "-", s$wins_b, who[[2]]$name, "\n\n")
if (nrow(m)) cat(sprintf("%s  %s %s-%s %s  %s\n", m$date, side(m, 1), m$score.a, m$score.b, side(m, 2), m$event.name), sep = "")
