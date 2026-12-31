\name{tt_players_list}
\alias{tt_players_list}
\title{Players by part of a name, by country, or all of them}
\description{
Players by part of a name, by country, or all of them.
}
\usage{
tt_players_list(q = NULL, country = NULL, per_page = NULL, page = NULL, cursor = NULL,
  max = NULL)
}
\arguments{
  \item{q}{a name, or a part of it.}
  \item{country}{three letters, such as CHN.}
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

Endpoint: \code{GET /v1/players}. Documentation: \url{https://tabletennisapi.com/documentation}
}
