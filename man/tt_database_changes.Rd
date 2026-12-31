\name{tt_database_changes}
\alias{tt_database_changes}
\title{What was added, finished, moved, corrected or removed since a time, oldest first}
\description{
What was added, finished, moved, corrected or removed since a time, oldest first. The last 24 hours when left out.
}
\usage{
tt_database_changes(since = NULL, type = NULL, event_id = NULL, league = NULL,
  per_page = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{since}{a time, as text in UTC or a \code{POSIXct}.}
  \item{type}{what kind of thing changed, such as match.}
  \item{event_id}{an event, such as ev_rfbr6jms.}
  \item{league}{a league, such as setka-cup, tt-cup or t-league-men.}
  \item{per_page}{rows a page, up to 50.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
Plan: Live or Archive. See \url{https://tabletennisapi.com/pricing}

Endpoint: \code{GET /v1/changes}. Documentation: \url{https://tabletennisapi.com/documentation}
}
