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
\item{curation_task_status}{(CurationTaskStatus) The complete CurationTaskStatus object to update, typically one retrieved with \code{\link[=CurationTask_synGetStatus]{synGetStatus}()} and then modified.}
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
## Update the status of a curation task
    library(synapser)
    synLogin()

    task = CurationTask(task_id = 123L)
    current = task |> synGetStatus()
    current$state = "COMPLETED"
    updated = task |> synUpdateStatus(curation_task_status = current)
    print(updated$state)
}
}
\keyword{CurationTask}
