%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synConnect}
\alias{Grid_synConnect}
\docType{methods}
\title{
Grid :  connect
}
\description{
Synchronous equivalent of \code{connect_async}.

Connects to a grid session and binds a single replica to it for the
duration of the \code{with} block.

If \code{session_id} is not already set (e.g. from \code{create_grid_session}),
creates a new grid session first via \code{record_set_id} or
\code{initial_query}, same as \code{create}. Either way, one replica is then
created (see \code{_create_replica}) that is reused by every
\code{validate_rows} call made within the block.
}
\usage{
synConnect(instance, attach_to_previous_session=FALSE, timeout=120L, synapse_client=NULL)
}
\arguments{
\item{instance}{(Grid) The Grid instance to operate on.}
\item{attach_to_previous_session}{(bool) Only applies when creating a new session from \code{record_set_id}. If True, attaches to an existing active session instead of creating a new one. Defaults to False.}
\item{timeout}{(int) The number of seconds to wait for the job to complete or progress before raising a SynapseTimeoutError. Defaults to 120.}
\item{synapse_client}{(Optional[Synapse]) If not passed in and caching was not disabled by \code{Synapse.allow_client_caching(False)} this will use the last created instance from the Synapse class constructor.}
}
\value{
The connected Grid, with a replica bound to it.
}
\examples{
\dontrun{
## Example 1: Validate rows using a newly created grid session

    from synapseclient import Synapse
    from synapseclient.models import Grid
    from synapseclient.models.curation import GridQuery, QueryRequest, SelectAll

    syn = Synapse()
    syn.login()

    with Grid(record_set_id="syn1234567").connect() as session:
        query_request = QueryRequest(
            query=GridQuery(column_selection=[SelectAll()])
        )
        result = session.validate_rows(query_request=query_request)
        for row in result.rows:
            print(f"Row ID: {row.row_id}, Validation Result: {row.validation_results}")

## Example 2: Validate rows using an existing grid session

    # If a session_id is already set, connect will not create a new grid
    # session.

    from synapseclient import Synapse
    from synapseclient.models import CurationTask, Grid
    from synapseclient.models.curation import GridQuery, QueryRequest, SelectAll

    syn = Synapse()
    syn.login()

    task = CurationTask(task_id="1234")
    grid = task.create_grid_session()

    with grid.connect() as session:
        query_request = QueryRequest(
            query=GridQuery(column_selection=[SelectAll()])
        )
        result = session.validate_rows(query_request=query_request)
        for row in result.rows:
            print(f"Row ID: {row.row_id}, Validation Result: {row.validation_results}")
}
}
\keyword{Grid}
