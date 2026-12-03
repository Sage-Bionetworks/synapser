%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synGet}
\alias{Grid_synGet}
\docType{methods}
\title{
Grid :  get
}
\description{
Get a grid session from Synapse by its session_id.
}
\usage{
synGet(instance, synapse_client=NULL)
}
\arguments{
\item{instance}{(Grid) The Grid instance to operate on.}
\item{synapse_client}{(Optional[Synapse]) If not passed in and caching was not disabled by \code{Synapse.allow_client_caching(False)} this will use the last created instance from the Synapse class constructor.}
}
\value{
The Grid object populated with the session data from Synapse.
}
\section{Errors}{
ValueError: If session_id is not provided.
}
\examples{
\dontrun{
## Get a grid session by its session id asynchronously

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import Grid

    syn = Synapse()
    syn.login()

    async def main():
        grid = await Grid(session_id="abc-123-def").get_async()
        print(f"Source entity: {grid.source_entity_id}")

    asyncio.run(main())
}
}
\keyword{Grid}
