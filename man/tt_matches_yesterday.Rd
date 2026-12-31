\name{tt_matches_yesterday}
\alias{tt_matches_yesterday}
\title{Every match finished yesterday}
\description{
Every match finished yesterday.
}
\usage{
tt_matches_yesterday(league = NULL, discipline = NULL, per_page = NULL, page = NULL,
  cursor = NULL, max = NULL)
}
\arguments{
  \item{league}{a league, such as setka-cup, tt-cup or t-league-men.}
  \item{discipline}{MS, WS, MD, WD or XD, and MT, WT or XT for teams.}
  \item{per_page}{rows a page, up to 50.}
  \item{page}{which page.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
Plan: Free. See \url{https://tabletennisapi.com/pricing}

Endpoint: \code{GET /v1/results/yesterday}. Documentation: \url{https://tabletennisapi.com/documentation}
}
