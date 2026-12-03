%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synDelete}
\alias{CurationTask_synDelete}
\docType{methods}
\title{
CurationTask :  delete
}
\description{
Deletes a CurationTask from Synapse.
}
\usage{
synDelete(instance, delete_source=FALSE, synapse_client=NULL)
}
\arguments{
\item{instance}{(CurationTask) The CurationTask instance to operate on.}
\item{delete_source}{(bool) If True, the associated source data (EntityView or RecordSet) will also be deleted if the task is a FileBasedMetadataTask or RecordBasedMetadataTask respectively. Defaults to False. A compute task has no source of its own, so passing True for one raises a ValueError.}
\item{synapse_client}{(Optional[Synapse]) If not passed in and caching was not disabled by \code{Synapse.allow_client_caching(False)} this will use the last created instance from the Synapse class constructor.}
}
\value{
NULL
}
\section{Errors}{
ValueError: If the CurationTask object does not have a task_id.
    ValueError: If delete_source is True but the task properties are not properly set
      to identify the source to delete.
}
\examples{
\dontrun{
## Example 1: Delete a curation task asynchronously

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import CurationTask

    syn = Synapse()
    syn.login()

    async def main():
        task = CurationTask(task_id=123)
        await task.delete_async()
        print("Task deleted successfully")

    asyncio.run(main())

## Example 2: Delete a curation task and its associated data source asynchronously

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import CurationTask

    syn = Synapse()
    syn.login()

    async def main():
        task = CurationTask(task_id=123)
        await task.delete_async(delete_source=True)
        print("Task and record set deleted successfully")

    asyncio.run(main())
}
}
\keyword{CurationTask}
