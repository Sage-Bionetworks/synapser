%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synExecute}
\alias{CurationTask_synExecute}
\docType{methods}
\title{
CurationTask :  execute
}
\description{
Run the automated computation for this CurationTask and wait for it to finish.

The task must be in the NOT_STARTED state and its status must carry execution
details that support automated execution, such as
SampleSheetGenerationExecutionDetails or RecordSetGenerationExecutionDetails.
The computation itself is described by the task's task_properties, either
SampleSheetGenerationExecutionProperties or
RecordSetGenerationExecutionProperties.

A newly created task has no execution details, and Synapse will not dispatch
it until they are set. Attach empty details of the matching type with
set_execution_details once, before the first run:

    task.set_execution_details(
        execution_details=RecordSetGenerationExecutionDetails()
    )

The caller must be the assignee of the task or have UPDATE access on the
task's project.
}
\usage{
synExecute(instance, timeout=120L, synapse_client=NULL)
}
\arguments{
\item{instance}{(CurationTask) The CurationTask instance to operate on.}
\item{timeout}{(int) Seconds to wait for the execution job to complete or progress before raising a SynapseTimeoutError. Defaults to 120.}
\item{synapse_client}{(UnionType[Synapse, NoneType]) If not passed in and caching was not disabled by Synapse.allow_client_caching(False) this will use the last created instance from the Synapse class constructor.}
}
\value{
The execution details of the task after the job completed.
}
\section{Errors}{
ValueError: If the CurationTask object does not have a task_id.
    SynapseError: If the execution job fails, or if it completes without
        returning execution details.
    SynapseTimeoutError: If the execution job does not complete within the
        timeout.
}
\examples{
\dontrun{
## Execute a curation task asynchronously

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import CurationTask

    syn = Synapse()
    syn.login()

    async def main():
        details = await CurationTask(task_id=123).execute_async()
        print(details.started_on)

    asyncio.run(main())
}
}
\keyword{CurationTask}
