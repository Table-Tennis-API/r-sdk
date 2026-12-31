\name{tt_players_head_to_head}
\alias{tt_players_head_to_head}
\title{Every meeting of two players, with the record in \code{meta(x)$summary}}
\description{
Every meeting of two players, with the record in \code{meta(x)$summary}.
}
\usage{
tt_players_head_to_head(player_a, player_b, per_page = NULL, page = NULL, cursor = NULL,
  max = NULL)
}
\arguments{
  \item{player_a}{the first player.}
  \item{player_b}{the second player.}
  \item{per_page}{rows a page, up to 50.}
  \item{page}{which page.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
Plan: Live or Archive. See \url{https://tabletennisapi.com/pricing}

Endpoint: \code{GET /v1/h2h/\{a\}/\{b\}}. Documentation: \url{https://tabletennisapi.com/documentation}
}
