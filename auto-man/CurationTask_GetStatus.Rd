%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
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
\item{synapse_client}{(UnionType[Synapse, NoneType]) If not passed in and caching was not disabled by Synapse.allow_client_caching(False) this will use the last created instance from the Synapse class constructor.}
}
\value{
The CurationTaskStatus object.
}
\section{Errors}{
ValueError: If the CurationTask object does not have a task_id.
}
\examples{
\dontrun{
## Get the status of a curation task asynchronously

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import CurationTask

    syn = Synapse()
    syn.login()

    async def main():
        status = await CurationTask(task_id=123).get_status_async()
        print(status.state)

    asyncio.run(main())
}
}
\keyword{CurationTask}
