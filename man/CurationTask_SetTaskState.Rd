\name{synSetTaskState}
\alias{CurationTask_synSetTaskState}
\docType{methods}
\title{
CurationTask :  set_task_state
}
\description{
Set the state on this CurationTask's status.

Does not modify \code{execution_details}. Fetches the current CurationTaskStatus
first so the update carries a fresh etag.
}
\usage{
synSetTaskState(instance, state, synapse_client=NULL)
}
\arguments{
\item{instance}{(CurationTask) The CurationTask instance to operate on.}
\item{state}{(character) The state to set on this task's status. Must be a string exactly matching one of the task states (e.g. \code{"NOT_STARTED"}, \code{"IN_PROGRESS"}, \code{"COMPLETED"}, \code{"CANCELED"}); see \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/curation/TaskState.html}{TaskState}.}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
The updated CurationTaskStatus object.
}
\section{Errors}{
An error is raised if the CurationTask object does not have a \code{task_id}, or
if \code{state} is a string that does not match a valid task state.
}
\examples{
\dontrun{
## Mark a curation task as completed
    library(synapser)
    synLogin()

    CurationTask(task_id = 123L) |> synSetTaskState(state = "COMPLETED")
}
}
\keyword{CurationTask}
