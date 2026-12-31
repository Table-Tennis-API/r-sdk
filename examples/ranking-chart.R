# A player's world ranking, week by week, saved as ranking.png. Needs the Live or Archive plan.
#
# Run: TABLE_TENNIS_API_KEY=... Rscript examples/ranking-chart.R pl_9gf3pw6t WS
library(tabletennisapi)

given <- commandArgs(trailingOnly = TRUE)
if (length(given) < 2) given <- c("pl_9gf3pw6t", "WS")
weeks <- tt_players_rankings(given[1], discipline = given[2], max = 156)
if (!nrow(weeks)) stop("No ranking is held for that player.", call. = FALSE)
name <- tt_players_get(given[1])$name

weeks <- weeks[rev(seq_len(nrow(weeks))), ]
png("ranking.png", width = 1200, height = 700, res = 130)
plot(weeks$rank, type = "s", lwd = 2, col = 4, ylim = rev(range(weeks$rank)), xaxt = "n", xlab = "", ylab = "World ranking", main = name)
marks <- unique(round(seq(1, nrow(weeks), length.out = 6)))
axis(1, at = marks, labels = weeks$week[marks])
invisible(dev.off())
cat("Saved ranking.png:", name, "over", nrow(weeks), "weeks, best", min(weeks$rank), "\n")
