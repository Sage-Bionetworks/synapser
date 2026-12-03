%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synSetTaskState}
\alias{CurationTask_synSetTaskState}
\docType{methods}
\title{
CurationTask :  set_task_state
}
\description{
Set the state on this CurationTask's status.

Does not modify execution_details. Fetches the current CurationTaskStatus
first so the update carries a fresh etag.
}
\usage{
synSetTaskState(instance, state, synapse_client=NULL)
}
\arguments{
\item{instance}{(CurationTask) The CurationTask instance to operate on.}
\item{state}{(TaskState | str) The state to set on this task's status. Accepts a TaskState or a string exactly matching one of its members (e.g. NOT_STARTED, IN_PROGRESS, COMPLETED, CANCELED).}
\item{synapse_client}{(UnionType[Synapse, NoneType]) If not passed in and caching was not disabled by Synapse.allow_client_caching(False) this will use the last created instance from the Synapse class constructor.}
}
\value{
The updated CurationTaskStatus object.
}
\section{Errors}{
ValueError: If the CurationTask object does not have a task_id, or
        if state is a string that does not match a TaskState member.
}
\examples{
\dontrun{
## Example 1: Mark a curation task as completed asynchronously

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import CurationTask, TaskState

    syn = Synapse()
    syn.login()

    async def main():
        await CurationTask(task_id=123).set_task_state_async(
            state=TaskState.COMPLETED
        )

    asyncio.run(main())

## Example 2: Mark a curation task as completed using a string asynchronously

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import CurationTask

    syn = Synapse()
    syn.login()

    async def main():
        await CurationTask(task_id=123).set_task_state_async(
            state="COMPLETED"
        )

    asyncio.run(main())
}
}
\keyword{CurationTask}
