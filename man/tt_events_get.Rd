\name{tt_events_get}
\alias{tt_events_get}
\title{One event}
\description{
One event: dates, venue, and its disciplines with match counts.
}
\usage{
tt_events_get(event_id)
}
\arguments{
  \item{event_id}{an event, such as ev_rfbr6jms.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
Plan: Free. See \url{https://tabletennisapi.com/pricing}

Endpoint: \code{GET /v1/events/\{id\}}. Documentation: \url{https://tabletennisapi.com/documentation}
}
