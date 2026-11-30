\name{synCreate}
\alias{Grid_synCreate}
\docType{methods}
\title{
Grid :  create
}
\description{
Creates a new grid session from a \code{record_set_id} or \code{initial_query}.

When using \code{record_set_id}, first checks for existing active sessions that match
the record set before creating a new one. When using \code{initial_query}, always
creates a new session due to the complexity of matching query parameters.
}
\usage{
synCreate(instance, attach_to_previous_session=FALSE, timeout=120L, synapse_client=NULL)
}
\arguments{
\item{instance}{(Grid) The Grid instance to operate on.}
\item{attach_to_previous_session}{(logical) If TRUE and using \code{record_set_id}, will attach to an existing active session if one exists. Defaults to FALSE.}
\item{timeout}{(integer) The number of seconds to wait for the job to complete or progress before raising a timeout error. Defaults to 120.}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
The Grid object with populated session_id.
}
\section{Errors}{
An error is raised if neither \code{record_set_id} nor \code{initial_query} is provided.
}
\examples{
\dontrun{
## Create a grid session

    library(synapser)
    synLogin()

    # Create a grid session from a record set
    grid = Grid(record_set_id = "syn1234567") |> synCreate()
    print(sprintf("Created grid session: \%s", grid$session_id))
}
}
\keyword{Grid}
