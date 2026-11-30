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
task's properties, such as \code{\link{SampleSheetGenerationExecutionDetails}} or
\code{\link{RecordSetGenerationExecutionDetails}}, and Synapse populates their fields as
the job runs.
}
\usage{
synSetExecutionDetails(instance, execution_details, synapse_client=NULL)
}
\arguments{
\item{instance}{(CurationTask) The CurationTask instance to operate on.}
\item{execution_details}{(TaskExecutionDetails) The execution details to attach to this task's status, e.g. \code{\link{SampleSheetGenerationExecutionDetails}()} or \code{\link{RecordSetGenerationExecutionDetails}()}.}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
The updated CurationTaskStatus object.
}
\section{Errors}{
An error is raised if the CurationTask object does not have a \code{task_id}.
}
\examples{
\dontrun{
## Make a compute task executable
    library(synapser)
    synLogin()

    task = CurationTask(task_id = 123L)
    task |> synSetExecutionDetails(
        execution_details = RecordSetGenerationExecutionDetails()
    )
    task |> synExecute()
}
}
\keyword{CurationTask}
