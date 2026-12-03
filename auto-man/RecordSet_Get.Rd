%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synGet}
\alias{RecordSet_synGet}
\docType{methods}
\title{
RecordSet :  get
}
\description{
Get the RecordSet from Synapse.

This method retrieves a RecordSet entity from Synapse. You may retrieve
a RecordSet by either its ID or path. If you specify both, the ID will
take precedence.

If you specify the path and the RecordSet is stored in multiple locations
in Synapse, only the first one found will be returned. The other matching
RecordSets will be printed to the console.

You may also specify a \code{version_number} to get a specific version of the
RecordSet.
}
\usage{
synGet(instance, include_activity=FALSE, synapse_client=NULL)
}
\arguments{
\item{instance}{(RecordSet) The RecordSet instance to operate on.}
\item{include_activity}{(bool) If True, the activity will be included in the RecordSet if it exists.}
\item{synapse_client}{(Optional[Synapse]) If not passed in and caching was not disabled by \code{Synapse.allow_client_caching(False)}, this will use the last created instance from the Synapse class constructor.}
}
\value{
The RecordSet object with data populated from Synapse.
}
\section{Errors}{
ValueError: If the RecordSet does not have an ID or path to retrieve.
}
\examples{
\dontrun{
## Retrieving a RecordSet by ID
    # Get an existing RecordSet from Synapse:

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import RecordSet

    async def main():
        syn = Synapse()
        syn.login()

        record_set = await RecordSet(id="syn123").get_async()
        print(f"RecordSet name: {record_set.name}")

    asyncio.run(main())

    Downloading a RecordSet to a specific directory:
    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import RecordSet

    async def main():
        syn = Synapse()
        syn.login()

        record_set = await RecordSet(
            id="syn123",
            path="/path/to/download/directory"
        ).get_async()

    asyncio.run(main())

    Including activity information:
    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import RecordSet

    async def main():
        syn = Synapse()
        syn.login()

        record_set = await RecordSet(id="syn123").get_async(include_activity=True)
        if record_set.activity:
            print(f"Activity: {record_set.activity.name}")

    asyncio.run(main())
}
}
\keyword{RecordSet}
