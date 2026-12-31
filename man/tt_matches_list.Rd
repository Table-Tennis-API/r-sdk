\name{tt_matches_list}
\alias{tt_matches_list}
\title{Matches on a day, or between two days up to 31 apart}
\description{
Matches on a day, or between two days up to 31 apart. Today when no day is given. \code{updated_since} gives only what changed.
}
\usage{
tt_matches_list(date = NULL, from = NULL, to = NULL, league = NULL, season = NULL,
  round = NULL, discipline = NULL, age_group = NULL, tier = NULL, status = NULL,
  has_points = NULL, country = NULL, sort = NULL, updated_since = NULL, per_page = NULL,
  page = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{date}{a day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{league}{a league, such as setka-cup, tt-cup or t-league-men.}
  \item{season}{a season, such as 2026 or 2026-2027.}
  \item{round}{a round, such as final or quarter_final.}
  \item{discipline}{MS, WS, MD, WD or XD, and MT, WT or XT for teams.}
  \item{age_group}{a youth age group, such as U15.}
  \item{tier}{1, the top senior events, to 5.}
  \item{status}{a status, such as live or finished.}
  \item{has_points}{\code{TRUE} for only the matches held point by point.}
  \item{country}{three letters, such as CHN.}
  \item{sort}{the order of the list.}
  \item{updated_since}{only what changed since this time, as text in UTC or a \code{POSIXct}.}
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

Endpoint: \code{GET /v1/matches}. Documentation: \url{https://tabletennisapi.com/documentation}
}
