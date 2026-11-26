%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synCreate}
\alias{Grid_synCreate}
\docType{methods}
\title{
Grid :  create
}
\description{
Creates a new grid session from a \code{record_set_id} or \code{initial_query}.

When using \code{record_set_id}, first checks for existing active sessions that match
the record set before creating a new one. When using \code{initial_query}, always
creates a new session due to the complexity of matching query parameters.
}
\usage{
synCreate(instance, attach_to_previous_session=FALSE, timeout=120L, synapse_client=NULL)
}
\arguments{
\item{instance}{(Grid) The Grid instance to operate on.}
\item{attach_to_previous_session}{If True and using \code{record_set_id}, will attach to an existing active session if one exists. Defaults to False.}
\item{timeout}{(int) The number of seconds to wait for the job to complete or progress before raising a SynapseTimeoutError. Defaults to 120.}
\item{synapse_client}{(Optional[Synapse]) If not passed in and caching was not disabled by \code{Synapse.allow_client_caching(False)} this will use the last created instance from the Synapse class constructor.}
}
\value{
GridSession: The GridSession object with populated session_id.
}
\section{Errors}{
ValueError: If \code{record_set_id} or \code{initial_query} is not provided.
}
\examples{
\dontrun{
## Create a grid session asynchronously

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import Grid

    syn = Synapse()
    syn.login()

    async def main():
        # Create a grid session from a record set
        grid = Grid(record_set_id="syn1234567")
        grid = await grid.create_async()
        print(f"Created grid session: {grid.session_id}")

    asyncio.run(main())
}
}
\keyword{Grid}
