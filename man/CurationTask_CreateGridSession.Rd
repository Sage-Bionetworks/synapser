\name{synCreateGridSession}
\alias{CurationTask_synCreateGridSession}
\docType{methods}
\title{
CurationTask :  create_grid_session
}
\description{
Create a new Grid session for this CurationTask and set it as the active session.

Picks the Grid seed from this task's \code{task_properties}:

- \code{\link{RecordBasedMetadataTaskProperties}} uses \code{record_set_id}\cr
- \code{\link{FileBasedMetadataTaskProperties}} uses an initial query that selects from
  the \code{file_view_id}

Always creates a new Grid session. To attach an existing session to a task,
use \code{\link[=CurationTask_synSetActiveGridSession]{synSetActiveGridSession}()} instead.

The new session is created with the task's \code{suggested_authorization_mode}
(from \code{task_properties}), which the server uses to determine access:

- \code{"SESSION_OWNER"}: access is limited to the session owner (\code{owner_principal_id},
  or the caller when not provided) and their team.\cr
- \code{"SOURCE_BENEFACTOR"}: access is inherited from the benefactor of the source
  entity (anyone with EDIT rights).\cr
- Unset (legacy): the caller becomes the owner.

After the Grid is created, updates the CurationTaskStatus to point its
\code{active_session_id} at the new session. If that update fails for any reason,
the newly created Grid is deleted on a best-effort basis and the original
error is re-raised.
}
\usage{
synCreateGridSession(instance, owner_principal_id=NULL, timeout=120L, synapse_client=NULL)
}
\arguments{
\item{instance}{(CurationTask) The CurationTask instance to operate on.}
\item{owner_principal_id}{(Optional[integer]) The principal ID (user or team) that will own the created grid session. When not provided, the principal ID of the caller is used.}
\item{timeout}{(integer) Seconds to wait for the grid creation job. Defaults to 120.}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
The newly created \code{\link{Grid}}.
}
\section{Errors}{
- An error is raised if \code{task_id} is unset or \code{task_properties} is of an unsupported type.\cr
- An error is raised if the RecordSet or EntityView does not exist, or if the
  status update fails. The orphan Grid is deleted on a best-effort basis
  before the error is re-raised.
}
\examples{
\dontrun{
## Create a grid session for a curation task
    library(synapser)
    synLogin()

    grid = CurationTask(task_id = 123L) |> synCreateGridSession()
    print(grid$session_id)
}
}
\keyword{CurationTask}
