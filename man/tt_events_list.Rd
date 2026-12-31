\name{tt_events_list}
\alias{tt_events_list}
\title{Past, running and scheduled events, newest first}
\description{
Past, running and scheduled events, newest first. \code{tier} runs from 1, the top senior events, to 5.
}
\usage{
tt_events_list(q = NULL, from = NULL, to = NULL, league = NULL, season = NULL,
  country = NULL, tier = NULL, per_page = NULL, page = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{q}{a name, or a part of it.}
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{league}{a league, such as setka-cup, tt-cup or t-league-men.}
  \item{season}{a season, such as 2026 or 2026-2027.}
  \item{country}{three letters, such as CHN.}
  \item{tier}{1, the top senior events, to 5.}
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

Endpoint: \code{GET /v1/events}. Documentation: \url{https://tabletennisapi.com/documentation}
}
