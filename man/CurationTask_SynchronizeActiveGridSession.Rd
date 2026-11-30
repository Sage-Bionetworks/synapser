\name{synSynchronizeActiveGridSession}
\alias{CurationTask_synSynchronizeActiveGridSession}
\docType{methods}
\title{
CurationTask :  synchronize_active_grid_session
}
\description{
Synchronize this task's active grid session against its source entity.

If \code{task_properties} is not yet populated on this object, it is fetched
from Synapse first. If the task has no active grid session, a warning
is logged and \code{NULL} is returned; no new grid session is created.

\code{sync_type} is always required, for both task types. \code{\link{FileBasedMetadataTaskProperties}}
tasks always perform a \code{"PULL_PUSH"} synchronization regardless of the value passed in.
}
\usage{
synSynchronizeActiveGridSession(instance, sync_type, synapse_client=NULL)
}
\arguments{
\item{instance}{(CurationTask) The CurationTask instance to operate on.}
\item{sync_type}{(character) The type of synchronization to perform. Required. One of:

- \code{"PULL"}: Update the grid session with the latest data/schema from the source RecordSet, without writing the grid back to it. Use this to preview an incoming schema or data change in the grid before committing it. Only supported for record-based tasks.\cr
- \code{"PULL_PUSH"}: Update the grid session with the latest data from the source, then write the grid's data back to the source (the source RecordSet for record-based tasks, or the referenced entities for file-based tasks). This commits any in-progress curation in the grid as a new version of the source.

For record-based tasks, this determines whether the call previews (\code{"PULL"}) or commits (\code{"PULL_PUSH"}). For file-based tasks, the value is ignored and the call always behaves as \code{"PULL_PUSH"}.}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
The synchronized \code{\link{Grid}}, or \code{NULL} if the task has no active grid session.
}
\section{Errors}{
An error is raised if \code{task_id} is unset, \code{task_properties} is of an unsupported
type, or \code{sync_type} is not provided for a record-based task.
}
\examples{
\dontrun{
## Example 1: Synchronize a record-based curation task's grid session
    library(synapser)
    synLogin()

    grid = CurationTask(task_id = 123L) |> synSynchronizeActiveGridSession(
        sync_type = "PULL_PUSH"
    )
    if (!is.null(grid)) {
        print(grid$session_id)
    }

## Example 2: Synchronize a file-based curation task's grid session
    # File-based tasks always synchronize with "PULL_PUSH", so any
    # value works here -- but sync_type still has to be passed.
    library(synapser)
    synLogin()

    grid = CurationTask(task_id = 456L) |> synSynchronizeActiveGridSession(
        sync_type = "PULL_PUSH"
    )
    if (!is.null(grid)) {
        print(grid$session_id)
    }
}
}
\keyword{CurationTask}
