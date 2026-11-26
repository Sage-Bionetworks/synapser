%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synSetActiveGridSession}
\alias{CurationTask_synSetActiveGridSession}
\docType{methods}
\title{
CurationTask :  set_active_grid_session
}
\description{
Set the active grid session on this CurationTask's status by replacing
execution_details with a GridExecutionDetails carrying the given session id.
}
\usage{
synSetActiveGridSession(instance, active_session_id, synapse_client=NULL)
}
\arguments{
\item{instance}{(CurationTask) The CurationTask instance to operate on.}
\item{active_session_id}{(str) The unique identifier of the active grid session to link.}
\item{synapse_client}{(UnionType[Synapse, NoneType]) If not passed in and caching was not disabled by Synapse.allow_client_caching(False) this will use the last created instance from the Synapse class constructor.}
}
\value{
The updated CurationTaskStatus object.
}
\section{Errors}{
ValueError: If the CurationTask object does not have a task_id.
}
\examples{
\dontrun{
## Link a grid session to a curation task asynchronously

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import CurationTask, Grid

    syn = Synapse()
    syn.login()

    async def main():
        grid = await Grid(record_set_id="syn1234567").create_async()
        await CurationTask(task_id=123).set_active_grid_session_async(
            active_session_id=grid.session_id
        )

    asyncio.run(main())
}
}
\keyword{CurationTask}
