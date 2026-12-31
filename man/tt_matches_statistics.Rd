\name{tt_matches_statistics}
\alias{tt_matches_statistics}
\title{Points won on serve and return}
\description{
Points won on serve and return, the longest run and games won from 10-10, over the match or one game.
}
\usage{
tt_matches_statistics(match_id, game = NULL)
}
\arguments{
  \item{match_id}{a match, such as mt_aw2ty7yt.}
  \item{game}{one game of the match, from 1.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
Plan: Live or Archive. See \url{https://tabletennisapi.com/pricing}

Endpoint: \code{GET /v1/matches/\{id\}/statistics}. Documentation: \url{https://tabletennisapi.com/documentation}
}
