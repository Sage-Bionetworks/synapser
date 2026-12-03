\name{synValidateRows}
\alias{Grid_synValidateRows}
\docType{methods}
\title{
Grid :  validate_rows
}
\description{
Queries this grid session's rows and returns their per-row validation
results against the grid's bound JSON schema.

This Grid must be connected, which binds a replica to it, so call this function
inside the function you pass to \code{\link{synWithGridConnection}()}. The given query_request is then submitted
to the grid session using that replica, and this waits for the job to
complete.
}
\usage{
synValidateRows(instance, timeout=120L, query_request, synapse_client=NULL)
}
\arguments{
\item{instance}{(Grid) The Grid instance to operate on.}
\item{timeout}{(integer) The number of seconds to wait for the job to complete or progress before raising a timeout error. Defaults to 120.}
\item{query_request}{(QueryRequest) Required. The structured query to run against the grid, wrapping a GridQuery that defines the column selection, filters, and whether to include the detailed \code{all_validation_messages} list on each row. Build it with \code{\link{QueryRequest}()} and \code{\link{GridQuery}()}, using select items such as \code{\link{SelectAll}()} and filters such as \code{\link{RowIsValidFilter}()} (see the examples).}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
The GridQueryResult containing the selected columns and rows, each with its own validation_results, or NULL if the completed job did not return a query_result. Logs a warning if the job completed but no rows matched the query.
}
\section{Errors}{
An error is raised if session_id is not provided, or if no replica is bound
to this Grid (see \code{\link{synWithGridConnection}()}).
}
\examples{
\dontrun{
## Example 1: Validate every row of a grid session

    library(synapser)
    synLogin()

    # SelectAll() selects every column in the grid, so each row's
    # full data is returned alongside its validation results.
    query_request <- QueryRequest(
        query = GridQuery(column_selection = list(SelectAll()))
    )

    Grid(record_set_id = "syn1234567") |>
        synWithGridConnection(function(grid) {
            query_result <- grid |> synValidateRows(query_request = query_request)

            for (row in query_result$rows) {
                print(sprintf("Row ID: \%s", row$row_id))
                print(row$validation_results)
            }
        })

## Example 2: Validate only the currently invalid rows of a grid session

    library(synapser)
    synLogin()

    # Filter to only the rows that are currently invalid, and request
    # the detailed all_validation_messages list on each one.
    query_request <- QueryRequest(
        query = GridQuery(
            column_selection = list(SelectAll()),
            filters = list(RowIsValidFilter(value = FALSE)),
            include_validation_messages = TRUE
        )
    )

    Grid(record_set_id = "syn1234567") |>
        synWithGridConnection(function(grid) {
            query_result <- grid |> synValidateRows(query_request = query_request)

            for (row in query_result$rows) {
                print(sprintf("Invalid row \%s:", row$row_id))
                print(row$validation_results)
            }
        })
}
}
\keyword{Grid}
