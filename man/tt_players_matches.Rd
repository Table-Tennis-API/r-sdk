\name{tt_players_matches}
\alias{tt_players_matches}
\title{A player's matches, newest first, singles and doubles}
\description{
A player's matches, newest first, singles and doubles.
}
\usage{
tt_players_matches(player_id, from = NULL, to = NULL, discipline = NULL,
  opponent_id = NULL, opponent_country = NULL, league = NULL, season = NULL,
  event_id = NULL, tier = NULL, round = NULL, status = NULL, has_points = NULL,
  per_page = NULL, page = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{player_id}{a player, such as pl_9gf3pw6t.}
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{discipline}{MS, WS, MD, WD or XD, and MT, WT or XT for teams.}
  \item{opponent_id}{only matches against this player.}
  \item{opponent_country}{only matches against this country.}
  \item{league}{a league, such as setka-cup, tt-cup or t-league-men.}
  \item{season}{a season, such as 2026 or 2026-2027.}
  \item{event_id}{an event, such as ev_rfbr6jms.}
  \item{tier}{1, the top senior events, to 5.}
  \item{round}{a round, such as final or quarter_final.}
  \item{status}{a status, such as live or finished.}
  \item{has_points}{\code{TRUE} for only the matches held point by point.}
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

Endpoint: \code{GET /v1/players/\{id\}/matches}. Documentation: \url{https://tabletennisapi.com/documentation}
}
