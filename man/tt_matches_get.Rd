\name{tt_matches_get}
\alias{tt_matches_get}
\title{One match}
\description{
One match: players, every game, length, table, timeouts and cards, each side's world rank that day and its form.
}
\usage{
tt_matches_get(match_id)
}
\arguments{
  \item{match_id}{a match, such as mt_aw2ty7yt.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
Plan: Free. See \url{https://tabletennisapi.com/pricing}

Endpoint: \code{GET /v1/matches/\{id\}}. Documentation: \url{https://tabletennisapi.com/documentation}
}
