%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synValidateRows}
\alias{Grid_synValidateRows}
\docType{methods}
\title{
Grid :  validate_rows
}
\description{
Queries this grid session's rows and returns their per-row validation
results against the grid's bound JSON schema.

This Grid must have been obtained from \code{connect_async} (or \code{connect}),
which binds a replica to it. The given query_request is then submitted
to the grid session using that replica, and this waits for the job to
complete.
}
\usage{
synValidateRows(instance, timeout, query_request=120L, synapse_client=NULL)
}
\arguments{
\item{instance}{(Grid) The Grid instance to operate on.}
\item{timeout}{(int) The number of seconds to wait for the job to complete or progress before raising a SynapseTimeoutError. Defaults to 120.}
\item{query_request}{(QueryRequest) The structured query to run against the grid, wrapping a GridQuery that defines the column selection, filters, and whether to include the detailed \code{all_validation_messages} list on each row.}
\item{synapse_client}{(Optional[Synapse]) If not passed in and caching was not disabled by \code{Synapse.allow_client_caching(False)} this will use the last created instance from the Synapse class constructor.}
}
\value{
The GridQueryResult containing the selected columns and rows, each with its own validation_results, or None if the completed job did not return a query_result. Logs a warning if the job completed but no rows matched the query.
}
\section{Errors}{
ValueError: If session_id is not provided, or if no replica is bound
        to this Grid (see \code{connect_async}/\code{connect}).
}
\examples{
\dontrun{
## Example 1: Validate every row of a grid session

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import Grid
    from synapseclient.models.curation import GridQuery, QueryRequest, SelectAll

    syn = Synapse()
    syn.login()

    async def main():
        async with Grid(record_set_id="syn1234567").connect_async() as grid:
            # SelectAll() selects every column in the grid, so each row's
            # full data is returned alongside its validation results.
            query_request = QueryRequest(
                query=GridQuery(column_selection=[SelectAll()])
            )
            query_result = await grid.validate_rows_async(query_request=query_request)

            for row in query_result.rows:
                validation = row.validation_results
                print(f"Row ID: {row.row_id}, Validation Result: {validation}")

    asyncio.run(main())

## Example 2: Validate only the currently invalid rows of a grid session

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import Grid
    from synapseclient.models.curation import (
        GridQuery,
        QueryRequest,
        RowIsValidFilter,
        SelectAll,
    )

    syn = Synapse()
    syn.login()

    async def main():
        async with Grid(record_set_id="syn1234567").connect_async() as grid:
            # Filter to only the rows that are currently invalid, and request
            # the detailed allValidationMessages list on each one.
            query_request = QueryRequest(
                query=GridQuery(
                    column_selection=[SelectAll()],
                    filters=[RowIsValidFilter(value=False)],
                    include_validation_messages=True,
                )
            )
            query_result = await grid.validate_rows_async(query_request=query_request)

            for row in query_result.rows:
                print(f"Invalid row {row.row_id}: {row.validation_results}")

    asyncio.run(main())
}
}
\keyword{Grid}
