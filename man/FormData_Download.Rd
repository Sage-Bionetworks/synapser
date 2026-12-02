\name{synDownload}
\alias{FormData_synDownload}
\docType{methods}
\title{
FormData :  download
}
\description{
Download the data file associated with this FormData object.
}
\usage{
synDownload(instance, synapse_id, download_location=NULL, synapse_client=NULL)
}
\arguments{
\item{instance}{(FormData) The FormData instance to operate on. Its \code{data_file_handle_id} must be set.}
\item{synapse_id}{(character) The Synapse ID of the entity that owns the file handle (e.g., "syn12345678").}
\item{download_location}{(Optional[character]) The directory where the file should be downloaded. If \code{NULL}, the file is downloaded to the Synapse cache.}
\item{synapse_client}{(Optional[Synapse]) The Synapse client to use for the request. If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
The path to the downloaded file.
}
\examples{
\dontrun{
## Download form data file
    library(synapser)
    synLogin()

    file = File(id = "syn123", download_file = FALSE) |> synGet()
    file_handle_id = file$file_handle$id

    path = FormData(data_file_handle_id = file_handle_id) |> synDownload(synapse_id = "syn123")

    print(sprintf("Downloaded to: \%s", path))
}
}
\keyword{FormData}
