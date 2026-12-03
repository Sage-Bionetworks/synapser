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
\item{path}{(character) Local path to the CSV file to import.}
\item{timeout}{(integer) The number of seconds to wait for each async job to complete or progress before raising a timeout error. Defaults to 120.}
\item{csv_table_descriptor}{(Optional[CsvTableDescriptor]) The description of the CSV format (delimiter, quote character, etc.). If not provided, the default CSV format will be used.}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
The Grid object.
}
\section{Errors}{
An error is raised if session_id is not provided.
}
\examples{
\dontrun{
## Import a CSV file into a grid session

    library(synapser)
    synLogin()

    grid = Grid(session_id = "abc-123-def")
    grid = grid |> synImportCsv(path = "/local/path/to/data.csv")
    print(sprintf("Import complete for session: \%s", grid$session_id))
}
}
\keyword{Grid}
