%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synGet}
\alias{CurationTask_synGet}
\docType{methods}
\title{
CurationTask :  get
}
\description{
Gets a CurationTask from Synapse by ID.
}
\usage{
synGet(instance, synapse_client=NULL)
}
\arguments{
\item{instance}{(CurationTask) The CurationTask instance to operate on.}
\item{synapse_client}{(Optional[Synapse]) If not passed in and caching was not disabled by \code{Synapse.allow_client_caching(False)} this will use the last created instance from the Synapse class constructor.}
}
\value{
CurationTask: The CurationTask object.
}
\section{Errors}{
ValueError: If the CurationTask object does not have a task_id.
    ValueError: If the Synapse response does not contain taskProperties.
}
\examples{
\dontrun{
## Get a curation task asynchronously

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import CurationTask

    syn = Synapse()
    syn.login()

    async def main():
        task = await CurationTask(task_id=123).get_async()
        print(f"Data type: {task.data_type}")
        print(f"Instructions: {task.instructions}")

    asyncio.run(main())
}
}
\keyword{CurationTask}
