\name{tabletennisapi-package}
\alias{tabletennisapi-package}
\alias{tabletennisapi}
\docType{package}
\title{The Table Tennis API from R}
\description{
One function for each call of the Table Tennis API. Lists come back as data frames, ready to study.
}
\details{
Get a free key at \url{https://tabletennisapi.com/signup}, then use \code{\link{tt_key}} or set \code{TABLE_TENNIS_API_KEY} in your \code{.Renviron} file.
The documentation shows the fields of each answer: \url{https://tabletennisapi.com/documentation}
}
\examples{
\dontrun{
tt_key("your key")
tt_matches_yesterday()
}
}
\keyword{package}
