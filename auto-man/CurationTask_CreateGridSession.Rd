%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synCreateGridSession}
\alias{CurationTask_synCreateGridSession}
\docType{methods}
\title{
CurationTask :  create_grid_session
}
\description{
Create a new Grid session for this CurationTask and set it as the active session.

Picks the Grid seed from this task's task_properties:

- RecordBasedMetadataTaskProperties uses record_set_id
- FileBasedMetadataTaskProperties uses an initial_query that selects from
  the file_view_id

Always creates a new Grid session. To attach an existing session to a task,
use set_active_grid_session_async instead.

The new session is created with the task's suggested_authorization_mode
(from task_properties), which the server uses to determine access:

- SESSION_OWNER: access is limited to the session owner (owner_principal_id,
  or the caller when not provided) and their team.
- SOURCE_BENEFACTOR: access is inherited from the benefactor of the source
  entity (anyone with EDIT rights).
- Unset (legacy): the caller becomes the owner.

After the Grid is created, updates the CurationTaskStatus to point its
active_session_id at the new session. If that update fails for any reason,
the newly created Grid is deleted on a best-effort basis and the original
exception is re-raised.
}
\usage{
synCreateGridSession(instance, owner_principal_id=NULL, timeout=120L, synapse_client=NULL)
}
\arguments{
\item{instance}{(CurationTask) The CurationTask instance to operate on.}
\item{owner_principal_id}{(UnionType[int, NoneType]) The principal ID (user or team) that will own the created grid session. When not provided, the principal ID of the caller is used.}
\item{timeout}{(int) Seconds to wait for the grid creation job. Defaults to 120.}
\item{synapse_client}{(UnionType[Synapse, NoneType]) If not passed in and caching was not disabled by Synapse.allow_client_caching(False) this will use the last created instance from the Synapse class constructor.}
}
\value{
The newly created Grid.
}
\section{Errors}{
ValueError: If task_id is unset or task_properties is of an unsupported type.
    SynapseHTTPError: If the RecordSet or EntityView does not exist, or if the
        status update fails. The orphan Grid is deleted on a best-effort basis
        before the error is re-raised.
}
\examples{
\dontrun{
## Create a grid session for a curation task asynchronously

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import CurationTask

    syn = Synapse()
    syn.login()

    async def main():
        grid = await CurationTask(task_id=123).create_grid_session_async()
        print(grid.session_id)

    asyncio.run(main())
}
}
\keyword{CurationTask}
