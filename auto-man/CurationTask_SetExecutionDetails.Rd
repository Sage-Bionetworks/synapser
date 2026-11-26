%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synSetExecutionDetails}
\alias{CurationTask_synSetExecutionDetails}
\docType{methods}
\title{
CurationTask :  set_execution_details
}
\description{
Replace the execution details on this CurationTask's status.

Fetches the current CurationTaskStatus first so the update carries a fresh
etag, then writes back the given execution details. Does not transition the
task state.

A compute task needs this before it can run: a newly created task has no
execution details, and Synapse will not dispatch one without details that
support automated execution. Pass empty details of the type matching the
task's properties, such as SampleSheetGenerationExecutionDetails or
RecordSetGenerationExecutionDetails, and Synapse populates their fields as
the job runs.
}
\usage{
synSetExecutionDetails(instance, execution_details, synapse_client=NULL)
}
\arguments{
\item{instance}{(CurationTask) The CurationTask instance to operate on.}
\item{execution_details}{(TaskExecutionDetails) The execution details to attach to this task's status.}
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
## Make a compute task executable asynchronously

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import (
        CurationTask,
        RecordSetGenerationExecutionDetails,
    )

    syn = Synapse()
    syn.login()

    async def main():
        task = CurationTask(task_id=123)
        await task.set_execution_details_async(
            execution_details=RecordSetGenerationExecutionDetails()
        )
        await task.execute_async()

    asyncio.run(main())
}
}
\keyword{CurationTask}
