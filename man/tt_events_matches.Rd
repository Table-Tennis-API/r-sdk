\name{tt_events_matches}
\alias{tt_events_matches}
\title{An event's matches, in order of play}
\description{
An event's matches, in order of play.
}
\usage{
tt_events_matches(event_id, discipline = NULL, age_group = NULL, para_class = NULL,
  round = NULL, status = NULL, has_points = NULL, updated_since = NULL, per_page = NULL,
  page = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{event_id}{an event, such as ev_rfbr6jms.}
  \item{discipline}{MS, WS, MD, WD or XD, and MT, WT or XT for teams.}
  \item{age_group}{a youth age group, such as U15.}
  \item{para_class}{a para class.}
  \item{round}{a round, such as final or quarter_final.}
  \item{status}{a status, such as live or finished.}
  \item{has_points}{\code{TRUE} for only the matches held point by point.}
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

Endpoint: \code{GET /v1/events/\{id\}/matches}. Documentation: \url{https://tabletennisapi.com/documentation}
}
