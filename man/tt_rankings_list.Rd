\name{tt_rankings_list}
\alias{tt_rankings_list}
\title{The top 100 of a list, with points and movement}
\description{
The top 100 of a list, with points and movement: this week's, or by \code{week} (\code{2026-41}) or \code{date}. \code{list} is \code{senior}, \code{youth} or \code{para}.
}
\usage{
tt_rankings_list(discipline = NULL, doubles = NULL, list = NULL, week = NULL,
  date = NULL, para_class = NULL, country = NULL)
}
\arguments{
  \item{discipline}{MS, WS, MD, WD or XD, and MT, WT or XT for teams.}
  \item{doubles}{how doubles are ranked, such as pair.}
  \item{list}{senior, youth or para.}
  \item{week}{a week, such as 2026-41.}
  \item{date}{a day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{para_class}{a para class.}
  \item{country}{three letters, such as CHN.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
Plan: Free. See \url{https://tabletennisapi.com/pricing}

Endpoint: \code{GET /v1/rankings}. Documentation: \url{https://tabletennisapi.com/documentation}
}
