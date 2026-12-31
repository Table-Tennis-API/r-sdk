\name{tt_matches_points}
\alias{tt_matches_points}
\title{Every score in every game, with who served}
\description{
Every score in every game, with who served.
}
\usage{
tt_matches_points(match_id)
}
\arguments{
  \item{match_id}{a match, such as mt_aw2ty7yt.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
Plan: Free. See \url{https://tabletennisapi.com/pricing}

Endpoint: \code{GET /v1/matches/\{id\}/points}. Documentation: \url{https://tabletennisapi.com/documentation}
}
