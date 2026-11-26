%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synExportToRecordSet}
\alias{Grid_synExportToRecordSet}
\docType{methods}
\title{
Grid :  export_to_record_set
}
\description{
Exports the grid session data back to a record set. This will create a new version
of the original record set with the modified data from the grid session.

WARNING - This method is deprecated and will be removed in a future release.
Use \code{synchronize}/\code{synchronize_async} with \code{sync_type=SyncType.PULL_PUSH} instead.
}
\usage{
synExportToRecordSet(instance, timeout=120L, synapse_client=NULL)
}
\arguments{
\item{instance}{(Grid) The Grid instance to operate on.}
\item{timeout}{(int) The number of seconds to wait for the job to complete or progress before raising a SynapseTimeoutError. Defaults to 120.}
\item{synapse_client}{(Optional[Synapse]) If not passed in and caching was not disabled by \code{Synapse.allow_client_caching(False)} this will use the last created instance from the Synapse class constructor.}
}
\value{
GridSession: The GridSession object with export information populated.
}
\section{Errors}{
ValueError: If session_id is not provided.
}
\examples{
\dontrun{
## Migration to synchronize_async

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import Grid
    from synapseclient.models.curation import SyncType

    syn = Synapse()
    syn.login()

    async def main():
        grid = Grid(session_id="abc-123-def")

        # Old approach (DEPRECATED)
        # grid = await grid.export_to_record_set_async()
        # print(f"Exported to record set: {grid.record_set_id}")
        # print(f"Version number: {grid.record_set_version_number}")
        # if grid.validation_summary_statistics:
        #     print(f"Valid records: {grid.validation_summary_statistics.number_of_valid_children}")

        # New approach (RECOMMENDED)
        # Note: unlike export_to_record_set_async, synchronize_async
        # does not populate record_set_id, record_set_version_number,
        # or validation_summary_statistics on the returned Grid.
        grid = await grid.synchronize_async(sync_type=SyncType.PULL_PUSH)

    asyncio.run(main())
}
}
\keyword{Grid}
