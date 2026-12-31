\name{tt_events_standings}
\alias{tt_events_standings}
\title{The table of a club league season}
\description{
The table of a club league season. \code{team_id} adds the results behind one club's place.
}
\usage{
tt_events_standings(event_id, team_id = NULL)
}
\arguments{
  \item{event_id}{an event, such as ev_rfbr6jms.}
  \item{team_id}{a club, such as tm_210nej93.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
Plan: Live or Archive. See \url{https://tabletennisapi.com/pricing}

Endpoint: \code{GET /v1/events/\{id\}/standings}. Documentation: \url{https://tabletennisapi.com/documentation}
}
