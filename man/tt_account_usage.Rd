\name{tt_account_usage}
\alias{tt_account_usage}
\title{The plan, calls used today, the limits and the dates it reads}
\description{
The plan, calls used today, the limits and the dates it reads. Not counted as a call.
}
\usage{
tt_account_usage()
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
Plan: Free. See \url{https://tabletennisapi.com/pricing}

Endpoint: \code{GET /v1/usage}. Documentation: \url{https://tabletennisapi.com/documentation}
}
