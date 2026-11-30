\name{synList}
\alias{Grid_synList}
\docType{methods}
\title{
Grid :  list
}
\description{
Generator to get a list of active grid sessions for the user.
}
\usage{
synList(cls, source_id=NULL, synapse_client=NULL)
}
\arguments{
\item{cls}{(Grid) The Grid class (or an existing Grid instance) to dispatch this call to.}
\item{source_id}{(Optional[character]) Optional. When provided, only sessions with this synId will be returned.}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
A generator of Grid objects representing active grid sessions. Use \code{as.list()} to collect them into a list.
}
\examples{
\dontrun{
## List active grid sessions

    library(synapser)
    synLogin()

    # List all active grid sessions for the user
    for (grid in as.list(synList(Grid))) {
        print(sprintf("Session ID: \%s", grid$session_id))
        print(sprintf("Source Entity: \%s", grid$source_entity_id))
        print(sprintf("Started: \%s", grid$started_on))
        print("---")
    }

    # List grid sessions for a specific source
    for (grid in as.list(synList(Grid, source_id = "syn1234567"))) {
        print(sprintf("Session ID: \%s", grid$session_id))
        print(sprintf("Modified: \%s", grid$modified_on))
    }
}
}
\keyword{Grid}
