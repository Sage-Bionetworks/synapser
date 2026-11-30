\name{synConnect}
\alias{Grid_synConnect}
\docType{methods}
\title{
Grid :  connect
}
\description{
Connects to a grid session and binds a single replica to it for the
duration of a \code{with()} block.

\code{synConnect()} returns a Python context manager rather than a connected Grid.
Use it with \code{with()} and reticulate's \code{\%as\%} operator (attach reticulate with
\code{library(reticulate)}) to name the connected Grid inside the block; the replica
is released when the block exits.

If \code{session_id} is not already set (e.g. from \code{\link[=CurationTask_synCreateGridSession]{synCreateGridSession}()}),
creates a new grid session first via \code{record_set_id} or
\code{initial_query}, same as \code{\link[=Grid_synCreate]{synCreate}()}. Either way, one replica is then
created that is reused by every
\code{\link[=Grid_synValidateRows]{synValidateRows}()} call made within the block.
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
A context manager that, when entered with \code{with()}, yields the connected Grid, with a replica bound to it.
}
\examples{
\dontrun{
## Example 1: Validate rows using a newly created grid session

    library(synapser)
    library(reticulate)
    synLogin()

    # QueryRequest, GridQuery and SelectAll are not exposed by synapser, so
    # import them from the underlying Python client
    curation = import("synapseclient.models.curation")

    with(synConnect(Grid(record_set_id = "syn1234567")) \%as\% session, {
        query_request = curation$QueryRequest(
            query = curation$GridQuery(column_selection = list(curation$SelectAll()))
        )
        result = session |> synValidateRows(query_request = query_request)
        for (row in result$rows) {
            print(sprintf("Row ID: \%s", row$row_id))
            print(row$validation_results)
        }
    })

## Example 2: Validate rows using an existing grid session

    # If a session_id is already set, synConnect() will not create a new grid
    # session.

    library(synapser)
    library(reticulate)
    synLogin()

    curation = import("synapseclient.models.curation")

    task = CurationTask(task_id = 1234L)
    grid = task |> synCreateGridSession()

    with(synConnect(grid) \%as\% session, {
        query_request = curation$QueryRequest(
            query = curation$GridQuery(column_selection = list(curation$SelectAll()))
        )
        result = session |> synValidateRows(query_request = query_request)
        for (row in result$rows) {
            print(sprintf("Row ID: \%s", row$row_id))
            print(row$validation_results)
        }
    })
}
}
\keyword{Grid}
