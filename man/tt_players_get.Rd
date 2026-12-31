\name{tt_players_get}
\alias{tt_players_get}
\title{A player's country, birth date, record by discipline and world ranks}
\description{
A player's country, birth date, record by discipline and world ranks.
}
\usage{
tt_players_get(player_id)
}
\arguments{
  \item{player_id}{a player, such as pl_9gf3pw6t.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
Plan: Free. See \url{https://tabletennisapi.com/pricing}

Endpoint: \code{GET /v1/players/\{id\}}. Documentation: \url{https://tabletennisapi.com/documentation}
}
