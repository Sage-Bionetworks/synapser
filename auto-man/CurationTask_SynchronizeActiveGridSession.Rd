%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synSynchronizeActiveGridSession}
\alias{CurationTask_synSynchronizeActiveGridSession}
\docType{methods}
\title{
CurationTask :  synchronize_active_grid_session
}
\description{
Synchronize this task's active grid session against its source entity.

If task_properties is not yet populated on this object, it is fetched
from Synapse first. If the task has no active grid session, a warning
is logged and None is returned; no new grid session is created.

\code{sync_type} is always required, for both task types. FileBasedMetadataTaskProperties
tasks always perform a SyncType.PULL_PUSH regardless of the value passed in.
}
\usage{
synSynchronizeActiveGridSession(instance, sync_type, synapse_client=NULL)
}
\arguments{
\item{instance}{(CurationTask) The CurationTask instance to operate on.}
\item{sync_type}{(Union[ForwardRef('SyncType'), str]) The type of synchronization to perform. Required.\cr
\cr
- SyncType.PULL: Update the grid session with the latest data/schema from the source RecordSet, without writing the grid back to it. Use this to preview an incoming schema or data change in the grid before committing it. Only supported for record-based tasks. - SyncType.PULL_PUSH: Update the grid session with the latest data from the source, then write the grid's data back to the source (the source RecordSet for record-based tasks, or the referenced entities for file-based tasks). This commits any in-progress curation in the grid as a new version of the source.\cr
\cr
For record-based tasks, this determines whether the call previews (PULL) or commits (PULL_PUSH). For file-based tasks, the value is ignored and the call always behaves as SyncType.PULL_PUSH.}
\item{synapse_client}{(Optional[Synapse]) If not passed in and caching was not disabled by Synapse.allow_client_caching(False) this will use the last created instance from the Synapse class constructor.}
}
\value{
The synchronized Grid, or None if the task has no active grid session.
}
\section{Errors}{
ValueError: If task_id is unset, task_properties is of an unsupported
        type, or sync_type is not provided for a record-based task.
}
\examples{
\dontrun{
## Example 1: Synchronize a record-based curation task's grid session

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import CurationTask
    from synapseclient.models.curation import SyncType

    syn = Synapse()
    syn.login()

    async def main():
        grid = await CurationTask(task_id=123).synchronize_active_grid_session_async(
            sync_type=SyncType.PULL_PUSH
        )
        if grid is not None:
            print(grid.session_id)

    asyncio.run(main())

## Example 2: Synchronize a file-based curation task's grid session

    # File-based tasks always synchronize with SyncType.PULL_PUSH, so any
    # value works here -- but \code{sync_type} still has to be passed.

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import CurationTask
    from synapseclient.models.curation import SyncType

    syn = Synapse()
    syn.login()

    async def main():
        grid = await CurationTask(task_id=456).synchronize_active_grid_session_async(
            sync_type=SyncType.PULL_PUSH
        )
        if grid is not None:
            print(grid.session_id)

    asyncio.run(main())
}
}
\keyword{CurationTask}
