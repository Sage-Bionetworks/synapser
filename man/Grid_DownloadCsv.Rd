\name{synDownloadCsv}
\alias{Grid_synDownloadCsv}
\docType{methods}
\title{
Grid :  download_csv
}
\description{
Download the current state of this grid session as a CSV file.

Submits a DownloadFromGridRequest async job, waits for it to complete,
then downloads the resulting CSV to the local filesystem.
}
\usage{
synDownloadCsv(instance, destination=NULL, write_header=TRUE, include_row_id_and_row_version=FALSE, include_etag=FALSE, csv_table_descriptor=NULL, file_name=NULL, timeout=120L, synapse_client=NULL)
}
\arguments{
\item{instance}{(Grid) The Grid instance to operate on.}
\item{destination}{(Optional[character]) Local directory path where the CSV will be saved. The directory must already exist. If not provided, defaults to the current working directory.}
\item{write_header}{(logical) Whether the first line should contain column names as a header. Defaults to TRUE.}
\item{include_row_id_and_row_version}{(logical) Whether the first two columns should contain row ID and version. Defaults to FALSE.}
\item{include_etag}{(logical) Whether a column should contain the row etag. Defaults to FALSE.}
\item{csv_table_descriptor}{(Optional[CsvTableDescriptor]) The description of the CSV format (delimiter, quote character, etc.). If not provided, the default CSV format will be used.}
\item{file_name}{(Optional[character]) The optional name for the downloaded file. If not provided, defaults to \code{grid_{session_id}-{timestamp}.csv}.}
\item{timeout}{(integer) The number of seconds to wait for the async job to complete or progress before raising a timeout error. Defaults to 120.}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
The local path to the downloaded CSV file.
}
\section{Errors}{
An error is raised if session_id is not provided.
}
\examples{
\dontrun{
## Example 1: Download a grid session as a CSV

    library(synapser)
    synLogin()

    grid = Grid(session_id = "abc-123-def")
    path = grid |> synDownloadCsv(destination = "./downloads")
    print(sprintf("Downloaded CSV to: \%s", path))

## Example 2: Download a grid session as a CSV with a custom file name

    library(synapser)
    synLogin()

    grid = Grid(session_id = "abc-123-def")
    path = grid |> synDownloadCsv(
        destination = "./downloads", file_name = "my_export.csv"
    )
    print(sprintf("Downloaded CSV to: \%s", path))
}
}
\keyword{Grid}
