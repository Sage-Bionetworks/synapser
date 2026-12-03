%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synGetOrCreateCuratorGrid}
\alias{synGetOrCreateCuratorGrid}
\docType{methods}
\title{
synGetOrCreateCuratorGrid
}
\description{
Get the Grid attached to a CurationTask, creating one if none exists.

This is the high-level entry point for a data contributor who has been
assigned a CurationTask by a data manager and wants to start curating in a
grid. It performs the following steps:

1. Gets the CurationTask from Synapse.
2. Checks whether a grid session is already attached to the task.
3. If a session is attached, gets that Grid from Synapse and returns it. If
   the attached session no longer exists (it was deleted out from under the
   task), a new grid session is created and attached instead.
4. If no session is attached, creates a new grid session, attaches it to the
   task, and returns the new Grid.

When a new grid session is created it uses the task's suggested authorization
mode (set on the task by the data manager). SESSION_OWNER limits access to
the session owner and their team, while SOURCE_BENEFACTOR extends access to
anyone with EDIT permission on the data being curated. When the task has no
suggested authorization mode, the caller becomes the session owner.
}
\usage{
synGetOrCreateCuratorGrid(task_id, owner_principal_id=NULL, timeout=120L, synapse_client=NULL)
}
\arguments{
\item{task_id}{(int) The unique identifier of the CurationTask to get or create a grid for.}
\item{owner_principal_id}{(UnionType[int, NoneType]) The principal ID (user or team) that will own a newly created grid session. Used whenever a new session must be created: when the task has no session attached, or when the attached session no longer exists and is recreated. Ignored when an existing attached session is fetched successfully. When not provided, the caller becomes the owner (subject to the task's suggested authorization mode).}
\item{timeout}{(int) Seconds to wait for the grid creation job when a new session must be created. Defaults to 120.}
\item{synapse_client}{(UnionType[Synapse, NoneType]) If not passed in and caching was not disabled by \code{Synapse.allow_client_caching(False)} this will use the last created instance from the Synapse class constructor.}
}
\value{
The Grid attached to the CurationTask.
}
\section{Errors}{
ValueError: If the task's status has non-grid execution details, or the
        task's properties are of an unsupported type for grid creation.
    SynapseHTTPError: If there are issues communicating with Synapse. A 404
        on the attached session is handled by creating a new one; any other
        HTTP error propagates.
}
\examples{
\dontrun{
## Get or create the grid for an assigned curation task
    # A data contributor opens the grid for a task they were assigned. The
    # first call creates the grid session and attaches it to the task;
    # subsequent calls return that same grid.
    import synapseclient
    from synapseclient.extensions.curator import get_or_create_curator_grid

    syn = synapseclient.Synapse()
    syn.login()

    grid = get_or_create_curator_grid(task_id=123)
    print(f"Grid session: {grid.session_id}")
}
}

