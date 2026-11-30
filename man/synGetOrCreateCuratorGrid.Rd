\name{synGetOrCreateCuratorGrid}
\alias{synGetOrCreateCuratorGrid}
\docType{methods}
\title{
synGetOrCreateCuratorGrid
}
\description{
Get the \code{\link{Grid}} attached to a \code{\link{CurationTask}}, creating one if none exists.

This is the high-level entry point for a data contributor who has been
assigned a CurationTask by a data manager and wants to start curating in a
grid. It performs the following steps:

1. Gets the CurationTask from Synapse.\cr
2. Checks whether a grid session is already attached to the task.\cr
3. If a session is attached, gets that Grid from Synapse and returns it. If
   the attached session no longer exists (it was deleted out from under the
   task), a new grid session is created and attached instead.\cr
4. If no session is attached, creates a new grid session, attaches it to the
   task, and returns the new Grid.

When a new grid session is created it uses the task's suggested authorization
mode (set on the task by the data manager). \code{"SESSION_OWNER"} limits access to
the session owner and their team, while \code{"SOURCE_BENEFACTOR"} extends access to
anyone with EDIT permission on the data being curated. When the task has no
suggested authorization mode, the caller becomes the session owner.
}
\usage{
synGetOrCreateCuratorGrid(task_id, owner_principal_id=NULL, timeout=120L, synapse_client=NULL)
}
\arguments{
\item{task_id}{(integer) The unique identifier of the CurationTask to get or create a grid for.}
\item{owner_principal_id}{(Optional[integer]) The principal ID (user or team) that will own a newly created grid session. Used whenever a new session must be created: when the task has no session attached, or when the attached session no longer exists and is recreated. Ignored when an existing attached session is fetched successfully. When not provided, the caller becomes the owner (subject to the task's suggested authorization mode).}
\item{timeout}{(integer) Seconds to wait for the grid creation job when a new session must be created. Defaults to \code{120L}.}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
The Grid attached to the CurationTask.
}
\section{Errors}{
- Raises an error if the task's status has non-grid execution details, or the task's properties are of an unsupported type for grid creation.\cr
- Raises an error if there are issues communicating with Synapse. An HTTP 404 error on the attached session is handled by creating a new one; any other HTTP error is raised.
}
\examples{
\dontrun{
## Get or create the grid for an assigned curation task
    # A data contributor opens the grid for a task they were assigned. The
    # first call creates the grid session and attaches it to the task;
    # subsequent calls return that same grid.
    library(synapser)
    synLogin()

    grid = synGetOrCreateCuratorGrid(task_id = 123L)
    print(sprintf("Grid session: \%s", grid$session_id))
}
}
