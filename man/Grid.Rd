\name{Grid}
\alias{Grid}
\docType{class}
\title{
Grid
}
\format{An S3-style class object.}
\description{
A Grid provides functionality to create and manage grid sessions in Synapse.
Grid sessions are used for curation workflows where data can be edited in a grid format
and then exported back to record sets.
}
\usage{
Grid(record_set_id=NULL, initial_query=NULL, owner_principal_id=NULL, authorization_mode=NULL, session_id=NULL, started_by=NULL, started_on=NULL, etag=NULL, modified_on=NULL, last_replica_id_client=NULL, last_replica_id_service=NULL, grid_json_schema_id=NULL, source_entity_id=NULL, source_entity_version_number=NULL, record_set_version_number=NULL, validation_summary_statistics=NULL)
}
\arguments{
\item{record_set_id}{(Optional[character]) The synId of the RecordSet to use for initializing the grid}
\item{initial_query}{(Optional[Query]) Initialize a grid session from an EntityView. Mutually exclusive with record_set_id. synapser does not expose the \code{Query} class, so build it from the underlying Python client with \code{reticulate::import("synapseclient.models")$Query(sql = ...)} (see Example 2).}
\item{owner_principal_id}{(Optional[integer]) The principal ID (user or team) that will own the created grid session. When not provided, the principal ID of the caller is used.}
\item{authorization_mode}{(Optional[character]) Controls access permissions and row visibility at session creation time. One of \code{"SESSION_OWNER"} or \code{"SOURCE_BENEFACTOR"}; see \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/grid/AuthorizationMode.html}{AuthorizationMode}. When not provided, the service default (\code{"SESSION_OWNER"}) is used.}
\item{session_id}{(Optional[character]) The unique sessionId that identifies the grid session}
\item{started_by}{(Optional[character]) The user that started this session}
\item{started_on}{(Optional[character]) The date-time when the session was started}
\item{etag}{(Optional[character]) Changes when the session changes}
\item{modified_on}{(Optional[character]) The date-time when the session was last changed}
\item{last_replica_id_client}{(Optional[integer]) The last replica ID issued to a client}
\item{last_replica_id_service}{(Optional[integer]) The last replica ID issued to a service}
\item{grid_json_schema_id}{(Optional[character]) The $id of the JSON schema used for model validation}
\item{source_entity_id}{(Optional[character]) The synId of the table/view/csv that this grid was cloned from}
\item{source_entity_version_number}{(Optional[integer]) The version number of the source entity that this grid was cloned from}
\item{record_set_version_number}{(Optional[integer]) The version number of the exported record set}
\item{validation_summary_statistics}{(Optional[ValidationSummary]) Summary statistics for validation results}
}
\value{
NULL
}
\examples{
\dontrun{
## Example 1: Create and manage a grid session workflow

    library(synapser)
    library(reticulate)
    synLogin()

    # QueryRequest, GridQuery and SelectAll are not exposed by synapser, so
    # import them from the underlying Python client
    curation = import("synapseclient.models.curation")

    # Create a new grid session from a record set
    grid = Grid(record_set_id = "syn1234567") |> synCreate()
    print(sprintf("Created grid session: \%s", grid$session_id))

    # Validate rows. SelectAll() selects every column, so each row's full
    # data is returned alongside its validation results.
    with(synConnect(grid) \%as\% session, {
        query_request = curation$QueryRequest(
            query = curation$GridQuery(column_selection = list(curation$SelectAll()))
        )
        result = session |> synValidateRows(query_request = query_request)
        for (row in result$rows) {
            print(sprintf("Row ID: \%s", row$row_id))
            print(row$validation_results)
        }
    })

    # Later, push the modified data back to the record set
    grid = grid |> synSynchronize(sync_type = "PULL_PUSH")

    # Clean up by deleting the session when done
    grid |> synDelete()

## Example 2: Working with grid sessions using queries

    library(synapser)
    library(reticulate)
    synLogin()

    # Query, QueryRequest, GridQuery and SelectAll are not exposed by
    # synapser, so import them from the underlying Python client
    models = import("synapseclient.models")
    curation = import("synapseclient.models.curation")

    # Create a grid from an entity view query
    query = models$Query(sql = "SELECT * FROM syn1234567")
    grid = Grid(initial_query = query) |> synCreate()

    # Validate rows. SelectAll() selects every column, so each row's full
    # data is returned alongside its validation results.
    with(synConnect(grid) \%as\% session, {
        query_request = curation$QueryRequest(
            query = curation$GridQuery(column_selection = list(curation$SelectAll()))
        )
        result = session |> synValidateRows(query_request = query_request)
        for (row in result$rows) {
            print(sprintf("Row ID: \%s", row$row_id))
            print(row$validation_results)
        }
    })

    # Push when ready
    grid = grid |> synSynchronize(sync_type = "PULL_PUSH")

## Example 3: Get a grid session by its session id

    library(synapser)
    synLogin()

    grid = Grid(session_id = "abc-123-def") |> synGet()
    print(sprintf("Source entity: \%s", grid$source_entity_id))
}
}
\section{Methods}{
\itemize{
\item \code{Grid(record_set_id=NULL, initial_query=NULL, owner_principal_id=NULL, authorization_mode=NULL, session_id=NULL, started_by=NULL, started_on=NULL, etag=NULL, modified_on=NULL, last_replica_id_client=NULL, last_replica_id_service=NULL, grid_json_schema_id=NULL, source_entity_id=NULL, source_entity_version_number=NULL, record_set_version_number=NULL, validation_summary_statistics=NULL)}: Constructor for \code{\link{Grid}}
\item \code{\link[=Grid_synConnect]{synConnect}(instance, attach_to_previous_session=FALSE, timeout=120L, synapse_client=NULL)}: Connects to a grid session and binds a single replica to it for the
duration of a \code{with()} block (use reticulate's \code{\%as\%} to name the connected Grid).
\cr
\cr
If \code{session_id} is not already set (e.g. from \code{\link[=CurationTask_synCreateGridSession]{synCreateGridSession}()}),
creates a new grid session first via \code{record_set_id} or
\code{initial_query}, same as \code{\link[=Grid_synCreate]{synCreate}()}. Either way, one replica is then
created that is reused by every
\code{\link[=Grid_synValidateRows]{synValidateRows}()} call made within the block.
\item \code{\link[=Grid_synCreate]{synCreate}(instance, attach_to_previous_session=FALSE, timeout=120L, synapse_client=NULL)}: Creates a new grid session from a \code{record_set_id} or \code{initial_query}.
\cr
\cr
When using \code{record_set_id}, first checks for existing active sessions that match
the record set before creating a new one. When using \code{initial_query}, always
creates a new session due to the complexity of matching query parameters.
\item \code{\link[=Grid_synDownloadCsv]{synDownloadCsv}(instance, destination=NULL, write_header=TRUE, include_row_id_and_row_version=FALSE, include_etag=FALSE, csv_table_descriptor=NULL, file_name=NULL, timeout=120L, synapse_client=NULL)}: Download the current state of this grid session as a CSV file.
\cr
\cr
Submits a DownloadFromGridRequest async job, waits for it to complete,
then downloads the resulting CSV to the local filesystem.
\item \code{\link[=Grid_synExportToRecordSet]{synExportToRecordSet}(instance, timeout=120L, synapse_client=NULL)}: Exports the grid session data back to a record set. This will create a new version
of the original record set with the modified data from the grid session.
\cr
\cr
WARNING - This method is deprecated and will be removed in a future release.
Use \code{\link[=Grid_synSynchronize]{synSynchronize}()} with \code{sync_type = "PULL_PUSH"} instead.
\item \code{synGet(instance, synapse_client=NULL)}: Get a grid session from Synapse by its session_id (see Example 3).
\item \code{\link[=Grid_synImportCsv]{synImportCsv}(instance, path, timeout=120L, csv_table_descriptor=NULL, synapse_client=NULL)}: Import a CSV file into this grid session. Previews the file to determine
the column schema, then imports the data. Currently supports only grids
created from a record set.
\item \code{\link[=Grid_synList]{synList}(cls, source_id=NULL, synapse_client=NULL)}: Generator to get a list of active grid sessions for the user.
\item \code{\link[=Grid_synSynchronize]{synSynchronize}(instance, sync_type=NULL, timeout=120L, synapse_client=NULL)}: Synchronizes the grid session's schema and row data against its source entity.
\cr
\cr
Grid sessions created from a file view via \code{initial_query} always perform a
full PULL_PUSH. Grid sessions backed by a RecordSet may instead pass
\code{sync_type = "PULL"} to pull the latest RecordSet data/schema into the
session for review, without immediately writing the merged result back as a
new RecordSet version. Once satisfied with the result, call this function again
(with \code{sync_type} omitted, or explicitly set to \code{"PULL_PUSH"}) to push
the merged data back to the RecordSet as a new version.
\item \code{\link[=Grid_synValidateRows]{synValidateRows}(instance, timeout, query_request=120L, synapse_client=NULL)}: Queries this grid session's rows and returns their per-row validation
results against the grid's bound JSON schema.
\cr
\cr
This Grid must have been obtained from \code{\link[=Grid_synConnect]{synConnect}()},
which binds a replica to it. The given query_request is then submitted
to the grid session using that replica, and this waits for the job to
complete.
}
}
