\name{synExecute}
\alias{CurationTask_synExecute}
\docType{methods}
\title{
CurationTask :  execute
}
\description{
Run the automated computation for this CurationTask and wait for it to finish.

The task must be in the \code{"NOT_STARTED"} state and its status must carry execution
details that support automated execution, such as
\code{\link{SampleSheetGenerationExecutionDetails}} or \code{\link{RecordSetGenerationExecutionDetails}}.
The computation itself is described by the task's \code{task_properties}, either
\code{\link{SampleSheetGenerationExecutionProperties}} or
\code{\link{RecordSetGenerationExecutionProperties}}.

A newly created task has no execution details, and Synapse will not dispatch
it until they are set. Attach empty details of the matching type with
\code{\link[=CurationTask_synSetExecutionDetails]{synSetExecutionDetails}()} once, before the first run:

\preformatted{task |> synSetExecutionDetails(
    execution_details = RecordSetGenerationExecutionDetails()
)}

The caller must be the assignee of the task or have UPDATE access on the
task's project.
}
\usage{
synExecute(instance, timeout=120L, synapse_client=NULL)
}
\arguments{
\item{instance}{(CurationTask) The CurationTask instance to operate on.}
\item{timeout}{(integer) Seconds to wait for the execution job to complete or progress before raising a timeout error. Defaults to 120.}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
The execution details of the task after the job completed.
}
\section{Errors}{
- An error is raised if the CurationTask object does not have a \code{task_id}.\cr
- An error is raised if the execution job fails, or if it completes without
  returning execution details.\cr
- A timeout error is raised if the execution job does not complete within the
  timeout.
}
\examples{
\dontrun{
## Execute a curation task
    library(synapser)
    synLogin()

    details = CurationTask(task_id = 123L) |> synExecute()
    print(details$started_on)
}
}
\keyword{CurationTask}
