\name{tt_events_draw}
\alias{tt_events_draw}
\title{One draw}
\description{
One draw: the knockout bracket, the group tables and any qualifying. \code{player_id} adds that player's path.
}
\usage{
tt_events_draw(event_id, discipline = NULL, age_group = NULL, para_class = NULL,
  player_id = NULL)
}
\arguments{
  \item{event_id}{an event, such as ev_rfbr6jms.}
  \item{discipline}{MS, WS, MD, WD or XD, and MT, WT or XT for teams.}
  \item{age_group}{a youth age group, such as U15.}
  \item{para_class}{a para class.}
  \item{player_id}{a player, such as pl_9gf3pw6t.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
Plan: Live or Archive. See \url{https://tabletennisapi.com/pricing}

Endpoint: \code{GET /v1/events/\{id\}/draw}. Documentation: \url{https://tabletennisapi.com/documentation}
}
