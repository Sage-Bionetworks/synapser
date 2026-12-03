%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synSynchronize}
\alias{Grid_synSynchronize}
\docType{methods}
\title{
Grid :  synchronize
}
\description{
Synchronizes the grid session's schema and row data against its source entity.

Grid sessions created from a file view via \code{initial_query} always perform a
full PULL_PUSH. Grid sessions backed by a RecordSet may instead pass
\code{sync_type=SyncType.PULL} to pull the latest RecordSet data/schema into the
session for review, without immediately writing the merged result back as a
new RecordSet version. Once satisfied with the result, call this method again
(with \code{sync_type} omitted, or explicitly set to \code{SyncType.PULL_PUSH}) to push
the merged data back to the RecordSet as a new version.
}
\usage{
synSynchronize(instance, sync_type=NULL, timeout=120L, synapse_client=NULL)
}
\arguments{
\item{instance}{(Grid) The Grid instance to operate on.}
\item{sync_type}{(Optional[Union[SyncType, str]]) The type of synchronization to perform. Optional; the server defaults to \code{SyncType.PULL_PUSH} when omitted. \code{SyncType.PULL} is currently only supported for RecordSet-based grids.}
\item{timeout}{(int) The number of seconds to wait for the job to complete or progress before raising a SynapseTimeoutError. Defaults to 120.}
\item{synapse_client}{(Optional[Synapse]) If not passed in and caching was not disabled by \code{Synapse.allow_client_caching(False)} this will use the last created instance from the Synapse class constructor.}
}
\value{
Grid: The Grid object.
}
\section{Errors}{
ValueError: If session_id is not provided.
}
\examples{
\dontrun{
## Example 1: Synchronize a grid session created from a file view

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import Grid
    from synapseclient.models.table_components import Query

    syn = Synapse()
    syn.login()

    async def main():
        # First create a grid session from a file view
        query = Query(sql="SELECT * FROM syn1234567")
        grid = Grid(initial_query=query)
        grid = await grid.create_async()

        # Synchronize the grid with the latest state of the file view
        grid = await grid.synchronize_async()

    asyncio.run(main())

## Example 2: Preview a RecordSet-backed grid's merge before pushing it back

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import Grid
    from synapseclient.models.curation import SyncType

    syn = Synapse()
    syn.login()

    async def main():
        grid = Grid(record_set_id="syn1234567")
        grid = await grid.create_async()

        # Pull in the latest RecordSet data/schema without pushing back yet
        grid = await grid.synchronize_async(sync_type=SyncType.PULL)

        # ... review the merged result in the grid session ...

        # Push the merged result back as a new RecordSet version
        grid = await grid.synchronize_async(sync_type=SyncType.PULL_PUSH)

    asyncio.run(main())
}
}
\keyword{Grid}
