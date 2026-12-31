# The top of the world ranking. Works on the free key.
#
# Run: TABLE_TENNIS_API_KEY=... Rscript examples/rankings.R WS
library(tabletennisapi)

list <- tt_rankings_list(c(commandArgs(trailingOnly = TRUE), "WS")[1])
cat(meta(list)$discipline, "week", meta(list)$week, "\n\n")
print(utils::head(list[, c("rank", "movement", "player.name", "player.country", "points")], 20), row.names = FALSE)
