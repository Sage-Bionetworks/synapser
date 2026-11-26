%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synDownloadCsv}
\alias{Grid_synDownloadCsv}
\docType{methods}
\title{
Grid :  download_csv
}
\description{
Asynchronously download the current state of this grid session as a CSV file.

Submits a DownloadFromGridRequest async job, waits for it to complete,
then downloads the resulting CSV to the local filesystem.
}
\usage{
synDownloadCsv(instance, destination=NULL, write_header=TRUE, include_row_id_and_row_version=FALSE, include_etag=FALSE, csv_table_descriptor=NULL, file_name=NULL, timeout=120L, synapse_client=NULL)
}
\arguments{
\item{instance}{(Grid) The Grid instance to operate on.}
\item{destination}{(Optional[str]) Local directory path where the CSV will be saved. The directory must already exist. If not provided, defaults to the current working directory.}
\item{write_header}{(bool) Whether the first line should contain column names as a header. Defaults to True.}
\item{include_row_id_and_row_version}{(bool) Whether the first two columns should contain row ID and version. Defaults to False.}
\item{include_etag}{(bool) Whether a column should contain the row etag. Defaults to False.}
\item{csv_table_descriptor}{(Optional[CsvTableDescriptor]) The description of the CSV format (delimiter, quote character, etc.). If not provided, the default CSV format will be used.}
\item{file_name}{(Optional[str]) The optional name for the downloaded file. If not provided, defaults to \code{grid_{session_id}-{timestamp}.csv}.}
\item{timeout}{(int) The number of seconds to wait for the async job to complete or progress before raising a SynapseTimeoutError. Defaults to 120.}
\item{synapse_client}{(Optional[Synapse]) If not passed in and caching was not disabled by \code{Synapse.allow_client_caching(False)} this will use the last created instance from the Synapse class constructor.}
}
\value{
The local path to the downloaded CSV file.
}
\section{Errors}{
ValueError: If session_id is not provided.
}
\examples{
\dontrun{
## Example 1: Download a grid session as a CSV asynchronously

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import Grid

    syn = Synapse()
    syn.login()

    async def main():
        grid = Grid(session_id="abc-123-def")
        path = await grid.download_csv_async(destination="./downloads")
        print(f"Downloaded CSV to: {path}")

    asyncio.run(main())

## Example 2: Download a grid session as a CSV with a custom file name asynchronously

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import Grid

    syn = Synapse()
    syn.login()

    async def main():
        grid = Grid(session_id="abc-123-def")
        path = await grid.download_csv_async(
            destination="./downloads", file_name="my_export.csv"
        )
        print(f"Downloaded CSV to: {path}")

    asyncio.run(main())
}
}
\keyword{Grid}
