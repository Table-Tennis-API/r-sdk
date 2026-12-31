\name{tt_matches_live}
\alias{tt_matches_live}
\title{Matches being played now, with the game in progress, read about every 10 seconds}
\description{
Matches being played now, with the game in progress, read about every 10 seconds.
}
\usage{
tt_matches_live(league = NULL, discipline = NULL)
}
\arguments{
  \item{league}{a league, such as setka-cup, tt-cup or t-league-men.}
  \item{discipline}{MS, WS, MD, WD or XD, and MT, WT or XT for teams.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
Plan: Live. See \url{https://tabletennisapi.com/pricing}

Endpoint: \code{GET /v1/live}. Documentation: \url{https://tabletennisapi.com/documentation}
}
