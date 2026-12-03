%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synImportCsv}
\alias{Grid_synImportCsv}
\docType{methods}
\title{
Grid :  import_csv
}
\description{
Import a CSV file into this grid session. Previews the file to determine
the column schema, then imports the data. Currently supports only grids
created from a record set.
}
\usage{
synImportCsv(instance, path, timeout=120L, csv_table_descriptor=NULL, synapse_client=NULL)
}
\arguments{
\item{instance}{(Grid) The Grid instance to operate on.}
\item{path}{(str) Local path to the CSV file to import.}
\item{timeout}{(int) The number of seconds to wait for each async job to complete or progress before raising a SynapseTimeoutError. Defaults to 120.}
\item{csv_table_descriptor}{(Optional[CsvTableDescriptor]) The description of the CSV format (delimiter, quote character, etc.). If not provided, the default CSV format will be used.}
\item{synapse_client}{(Optional[Synapse]) If not passed in and caching was not disabled by \code{Synapse.allow_client_caching(False)} this will use the last created instance from the Synapse class constructor.}
}
\value{
The Grid object.
}
\section{Errors}{
ValueError: If session_id is not provided.
}
\examples{
\dontrun{
## Import a CSV file into a grid session asynchronously

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import Grid

    syn = Synapse()
    syn.login()

    async def main():
        grid = Grid(session_id="abc-123-def")
        grid = await grid.import_csv_async(path="/local/path/to/data.csv")
        print(f"Import complete for session: {grid.session_id}")

    asyncio.run(main())
}
}
\keyword{Grid}
