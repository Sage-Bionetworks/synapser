\name{synSetActiveGridSession}
\alias{CurationTask_synSetActiveGridSession}
\docType{methods}
\title{
CurationTask :  set_active_grid_session
}
\description{
Set the active grid session on this CurationTask's status by replacing
\code{execution_details} with a GridExecutionDetails carrying the given session id.
}
\usage{
synSetActiveGridSession(instance, active_session_id, synapse_client=NULL)
}
\arguments{
\item{instance}{(CurationTask) The CurationTask instance to operate on.}
\item{active_session_id}{(character) The unique identifier of the active grid session to link.}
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
## Link a grid session to a curation task
    library(synapser)
    synLogin()

    grid = Grid(record_set_id = "syn1234567") |> synCreate()
    CurationTask(task_id = 123L) |> synSetActiveGridSession(
        active_session_id = grid$session_id
    )
}
}
\keyword{CurationTask}
