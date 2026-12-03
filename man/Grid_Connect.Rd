\name{synConnect}
\alias{Grid_synConnect}
\docType{methods}
\title{
Grid :  connect
}
\description{
Connects to a grid session and binds a single replica to it.

For most uses, call \code{\link{synWithGridConnection}()} instead: it connects, passes the
connected Grid to a function you supply, and unbinds the replica from the Grid when that
function returns or throws an error. \code{synConnect()} is the lower-level building block; it
returns a Python context manager rather than a connected Grid.

If \code{session_id} is not already set (e.g. from \code{\link[=CurationTask_synCreateGridSession]{synCreateGridSession}()}),
creates a new grid session first via \code{record_set_id} or
\code{initial_query}, same as \code{\link[=Grid_synCreate]{synCreate}()}. Either way, one replica is then
created that is reused by every
\code{\link[=Grid_synValidateRows]{synValidateRows}()} call made while connected.
}
\usage{
synConnect(instance, attach_to_previous_session=FALSE, timeout=120L, synapse_client=NULL)
}
\arguments{
\item{instance}{(Grid) The Grid instance to operate on.}
\item{attach_to_previous_session}{(logical) Only applies when creating a new session from \code{record_set_id}. If TRUE, attaches to an existing active session instead of creating a new one. Defaults to FALSE.}
\item{timeout}{(integer) The number of seconds to wait for the job to complete or progress before raising a timeout error. Defaults to 120.}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
A Python context manager that yields the connected Grid, with a replica bound to it.
Pass the Grid to \code{\link{synWithGridConnection}()} rather than using this value directly.
}
\examples{
\dontrun{
## Example 1: Validate rows using a newly created grid session

    library(synapser)
    synLogin()

    query_request <- QueryRequest(
        query = GridQuery(column_selection = list(SelectAll()))
    )

    Grid(record_set_id = "syn1234567") |>
        synWithGridConnection(function(session) {
            result <- session |> synValidateRows(query_request = query_request)
            for (row in result$rows) {
                print(sprintf("Row ID: \%s", row$row_id))
                print(row$validation_results)
            }
        })

## Example 2: Validate rows using an existing grid session

    # If a session_id is already set, no new grid session is created.

    library(synapser)
    synLogin()

    task <- CurationTask(task_id = 1234L)
    grid <- task |> synCreateGridSession()

    query_request <- QueryRequest(
        query = GridQuery(column_selection = list(SelectAll()))
    )

    grid |> synWithGridConnection(function(session) {
        result <- session |> synValidateRows(query_request = query_request)
        for (row in result$rows) {
            print(sprintf("Row ID: \%s", row$row_id))
            print(row$validation_results)
        }
    })
}
}
\keyword{Grid}
