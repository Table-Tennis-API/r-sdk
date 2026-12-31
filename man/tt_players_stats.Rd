\name{tt_players_stats}
\alias{tt_players_stats}
\title{Matches, games and points won and lost, over any set of matches}
\description{
Matches, games and points won and lost, over any set of matches. \code{last_n} takes only the newest.
}
\usage{
tt_players_stats(player_id, last_n = NULL, opponent_id = NULL, league = NULL,
  tier = NULL, discipline = NULL, from = NULL, to = NULL)
}
\arguments{
  \item{player_id}{a player, such as pl_9gf3pw6t.}
  \item{last_n}{only the newest so many matches.}
  \item{opponent_id}{only matches against this player.}
  \item{league}{a league, such as setka-cup, tt-cup or t-league-men.}
  \item{tier}{1, the top senior events, to 5.}
  \item{discipline}{MS, WS, MD, WD or XD, and MT, WT or XT for teams.}
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
Plan: Live or Archive. See \url{https://tabletennisapi.com/pricing}

Endpoint: \code{GET /v1/players/\{id\}/stats}. Documentation: \url{https://tabletennisapi.com/documentation}
}
