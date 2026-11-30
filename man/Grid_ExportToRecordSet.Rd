\name{synExportToRecordSet}
\alias{Grid_synExportToRecordSet}
\docType{methods}
\title{
Grid :  export_to_record_set
}
\description{
Exports the grid session data back to a record set. This will create a new version
of the original record set with the modified data from the grid session.

WARNING - This method is deprecated and will be removed in a future release.
Use \code{\link[=Grid_synSynchronize]{synSynchronize}()} with \code{sync_type = "PULL_PUSH"} instead.
}
\usage{
synExportToRecordSet(instance, timeout=120L, synapse_client=NULL)
}
\arguments{
\item{instance}{(Grid) The Grid instance to operate on.}
\item{timeout}{(integer) The number of seconds to wait for the job to complete or progress before raising a timeout error. Defaults to 120.}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
The Grid object with export information populated.
}
\section{Errors}{
An error is raised if session_id is not provided.
}
\examples{
\dontrun{
## Migration to synSynchronize

    library(synapser)
    synLogin()

    grid = Grid(session_id = "abc-123-def")

    # Old approach (DEPRECATED)
    # grid = grid |> synExportToRecordSet()
    # print(sprintf("Exported to record set: \%s", grid$record_set_id))
    # print(sprintf("Version number: \%s", grid$record_set_version_number))
    # if (!is.null(grid$validation_summary_statistics)) {
    #     print(sprintf("Valid records: \%s", grid$validation_summary_statistics$number_of_valid_children))
    # }

    # New approach (RECOMMENDED)
    # Note: unlike synExportToRecordSet, synSynchronize does not populate
    # record_set_id, record_set_version_number, or
    # validation_summary_statistics on the returned Grid.
    grid = grid |> synSynchronize(sync_type = "PULL_PUSH")
}
}
\keyword{Grid}
