\name{synGetStatus}
\alias{CurationTask_synGetStatus}
\docType{methods}
\title{
CurationTask :  get_status
}
\description{
Gets the status of this CurationTask from Synapse.
}
\usage{
synGetStatus(instance, synapse_client=NULL)
}
\arguments{
\item{instance}{(CurationTask) The CurationTask instance to operate on.}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
The CurationTaskStatus object.
}
\section{Errors}{
An error is raised if the CurationTask object does not have a \code{task_id}.
}
\examples{
\dontrun{
## Get the status of a curation task
    library(synapser)
    synLogin()

    status = CurationTask(task_id = 123L) |> synGetStatus()
    print(status$state)
}
}
\keyword{CurationTask}
