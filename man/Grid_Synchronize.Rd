\name{synSynchronize}
\alias{Grid_synSynchronize}
\docType{methods}
\title{
Grid :  synchronize
}
\description{
Synchronizes the grid session's schema and row data against its source entity.

Grid sessions created from a file view via \code{initial_query} always perform a
full PULL_PUSH. Grid sessions backed by a RecordSet may instead pass
\code{sync_type = "PULL"} to pull the latest RecordSet data/schema into the
session for review, without immediately writing the merged result back as a
new RecordSet version. Once satisfied with the result, call this function again
(with \code{sync_type} omitted, or explicitly set to \code{"PULL_PUSH"}) to push
the merged data back to the RecordSet as a new version.
}
\usage{
synSynchronize(instance, sync_type=NULL, timeout=120L, synapse_client=NULL)
}
\arguments{
\item{instance}{(Grid) The Grid instance to operate on.}
\item{sync_type}{(Optional[character]) The type of synchronization to perform, either \code{"PULL"} or \code{"PULL_PUSH"}; see \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/grid/SyncType.html}{SyncType}. Optional; the server defaults to \code{"PULL_PUSH"} when omitted. \code{"PULL"} is currently only supported for RecordSet-based grids.}
\item{timeout}{(integer) The number of seconds to wait for the job to complete or progress before raising a timeout error. Defaults to 120.}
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
## Example 1: Synchronize a grid session created from a file view

    library(synapser)
    library(reticulate)
    synLogin()

    # The Query class is not exposed by synapser, so import it from the
    # underlying Python client
    models = import("synapseclient.models")

    # First create a grid session from a file view
    query = models$Query(sql = "SELECT * FROM syn1234567")
    grid = Grid(initial_query = query) |> synCreate()

    # Synchronize the grid with the latest state of the file view
    grid = grid |> synSynchronize()

## Example 2: Preview a RecordSet-backed grid's merge before pushing it back

    library(synapser)
    synLogin()

    grid = Grid(record_set_id = "syn1234567") |> synCreate()

    # Pull in the latest RecordSet data/schema without pushing back yet
    grid = grid |> synSynchronize(sync_type = "PULL")

    # ... review the merged result in the grid session ...

    # Push the merged result back as a new RecordSet version
    grid = grid |> synSynchronize(sync_type = "PULL_PUSH")
}
}
\keyword{Grid}
