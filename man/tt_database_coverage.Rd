\name{tt_database_coverage}
\alias{tt_database_coverage}
\title{How many matches a league}
\description{
How many matches a league, season, event or range of dates holds, and how many have game scores and points.
}
\usage{
tt_database_coverage(league = NULL, season = NULL, event_id = NULL, discipline = NULL,
  from = NULL, to = NULL)
}
\arguments{
  \item{league}{a league, such as setka-cup, tt-cup or t-league-men.}
  \item{season}{a season, such as 2026 or 2026-2027.}
  \item{event_id}{an event, such as ev_rfbr6jms.}
  \item{discipline}{MS, WS, MD, WD or XD, and MT, WT or XT for teams.}
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
Plan: Free. See \url{https://tabletennisapi.com/pricing}

Endpoint: \code{GET /v1/coverage}. Documentation: \url{https://tabletennisapi.com/documentation}
}
