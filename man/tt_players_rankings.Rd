\name{tt_players_rankings}
\alias{tt_players_rankings}
\title{A player's world ranking week by week, newest first}
\description{
A player's world ranking week by week, newest first.
}
\usage{
tt_players_rankings(player_id, discipline = NULL, doubles = NULL, list = NULL,
  from = NULL, to = NULL, per_page = NULL, page = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{player_id}{a player, such as pl_9gf3pw6t.}
  \item{discipline}{MS, WS, MD, WD or XD, and MT, WT or XT for teams.}
  \item{doubles}{how doubles are ranked, such as pair.}
  \item{list}{senior, youth or para.}
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{per_page}{rows a page, up to 50.}
  \item{page}{which page.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
Plan: Live or Archive. See \url{https://tabletennisapi.com/pricing}

Endpoint: \code{GET /v1/players/\{id\}/rankings}. Documentation: \url{https://tabletennisapi.com/documentation}
}
