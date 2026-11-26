%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synUpdateStatus}
\alias{CurationTask_synUpdateStatus}
\docType{methods}
\title{
CurationTask :  update_status
}
\description{
Updates the status of this CurationTask on Synapse.
}
\usage{
synUpdateStatus(instance, curation_task_status, synapse_client=NULL)
}
\arguments{
\item{instance}{(CurationTask) The CurationTask instance to operate on.}
\item{curation_task_status}{(CurationTaskStatus) The complete CurationTaskStatus object to update.}
\item{synapse_client}{(UnionType[Synapse, NoneType]) If not passed in and caching was not disabled by Synapse.allow_client_caching(False) this will use the last created instance from the Synapse class constructor.}
}
\value{
The updated CurationTaskStatus object.
}
\section{Errors}{
ValueError: If the CurationTask object does not have a task_id.
}
\examples{
\dontrun{
## Update the status of a curation task asynchronously

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import (
        CurationTask,
        TaskState,
    )

    syn = Synapse()
    syn.login()

    async def main():
        task = CurationTask(task_id=123)
        current = await task.get_status_async()
        current.state = TaskState.COMPLETED
        updated = await task.update_status_async(curation_task_status=current)
        print(updated.state)

    asyncio.run(main())
}
}
\keyword{CurationTask}
