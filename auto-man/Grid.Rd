%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{Grid}
\alias{Grid}
\docType{class}
\title{
Grid
}
\format{An S3-style class object.}
\description{
A GridSession provides functionality to create and manage grid sessions in Synapse.
Grid sessions are used for curation workflows where data can be edited in a grid format
and then exported back to record sets.
}
\usage{
Grid(record_set_id=NULL, initial_query=NULL, owner_principal_id=NULL, authorization_mode=NULL, session_id=NULL, started_by=NULL, started_on=NULL, etag=NULL, modified_on=NULL, last_replica_id_client=NULL, last_replica_id_service=NULL, grid_json_schema_id=NULL, source_entity_id=NULL, source_entity_version_number=NULL, record_set_version_number=NULL, validation_summary_statistics=NULL)
}
\arguments{
\item{record_set_id}{(Optional[str]) The synId of the RecordSet to use for initializing the grid}
\item{initial_query}{(Optional[Query]) Initialize a grid session from an EntityView. Mutually exclusive with record_set_id.}
\item{owner_principal_id}{(UnionType[int, NoneType]) The principal ID (user or team) that will own the created grid session. When not provided, the principal ID of the caller is used.}
\item{authorization_mode}{(Optional[Union[AuthorizationMode, str]]) Controls access permissions and row visibility at session creation time. See AuthorizationMode. When not provided, the service default (SESSION_OWNER) is used.}
\item{session_id}{(Optional[str]) The unique sessionId that identifies the grid session}
\item{started_by}{(Optional[str]) The user that started this session}
\item{started_on}{(Optional[str]) The date-time when the session was started}
\item{etag}{(Optional[str]) Changes when the session changes}
\item{modified_on}{(Optional[str]) The date-time when the session was last changed}
\item{last_replica_id_client}{(Optional[int]) The last replica ID issued to a client}
\item{last_replica_id_service}{(Optional[int]) The last replica ID issued to a service}
\item{grid_json_schema_id}{(Optional[str]) The $id of the JSON schema used for model validation}
\item{source_entity_id}{(Optional[str]) The synId of the table/view/csv that this grid was cloned from}
\item{source_entity_version_number}{(Optional[int]) The version number of the source entity that this grid was cloned from}
\item{record_set_version_number}{(Optional[int]) The version number of the exported record set}
\item{validation_summary_statistics}{(Optional[ValidationSummary]) Summary statistics for validation results}
}
\value{
NULL
}
\examples{
\dontrun{
## Example 1: Create and manage a grid session workflow

    from synapseclient import Synapse
    from synapseclient.models import Grid
    from synapseclient.models.curation import GridQuery, QueryRequest, SelectAll, SyncType

    syn = Synapse()
    syn.login()

    # Create a new grid session from a record set
    grid = Grid(record_set_id="syn1234567")
    grid = grid.create()
    print(f"Created grid session: {grid.session_id}")

    # Validate rows. SelectAll() selects every column, so each row's full
    # data is returned alongside its validation results.
    with grid.connect() as session:
        query_request = QueryRequest(query=GridQuery(column_selection=[SelectAll()]))
        result = session.validate_rows(query_request=query_request)
        for row in result.rows:
            print(f"Row ID: {row.row_id}, Validation Result: {row.validation_results}")

    # Later, push the modified data back to the record set
    grid = grid.synchronize(sync_type=SyncType.PULL_PUSH)

    # Clean up by deleting the session when done
    grid.delete()

## Example 2: Working with grid sessions using queries

    from synapseclient import Synapse
    from synapseclient.models import Grid
    from synapseclient.models.table_components import Query
    from synapseclient.models.curation import GridQuery, QueryRequest, SelectAll, SyncType

    syn = Synapse()
    syn.login()

    # Create a grid from an entity view query
    query = Query(sql="SELECT * FROM syn1234567")
    grid = Grid(initial_query=query)
    grid = grid.create()

    # Validate rows. SelectAll() selects every column, so each row's full
    # data is returned alongside its validation results.
    with grid.connect() as session:
        query_request = QueryRequest(query=GridQuery(column_selection=[SelectAll()]))
        result = session.validate_rows(query_request=query_request)
        for row in result.rows:
            print(f"Row ID: {row.row_id}, Validation Result: {row.validation_results}")

    # Push when ready
    grid = grid.synchronize(sync_type=SyncType.PULL_PUSH)
}
}
\section{Methods}{
\itemize{
\item \code{Grid(record_set_id=NULL, initial_query=NULL, owner_principal_id=NULL, authorization_mode=NULL, session_id=NULL, started_by=NULL, started_on=NULL, etag=NULL, modified_on=NULL, last_replica_id_client=NULL, last_replica_id_service=NULL, grid_json_schema_id=NULL, source_entity_id=NULL, source_entity_version_number=NULL, record_set_version_number=NULL, validation_summary_statistics=NULL)}: Constructor for \code{\link{Grid}}
\item \code{synConnect(instance, attach_to_previous_session=FALSE, timeout=120L, synapse_client=NULL)}: Synchronous equivalent of \code{connect_async}.\cr
\cr
Connects to a grid session and binds a single replica to it for the\cr
duration of the \code{with} block.\cr
\cr
If \code{session_id} is not already set (e.g. from \code{create_grid_session}),\cr
creates a new grid session first via \code{record_set_id} or\cr
\code{initial_query}, same as \code{create}. Either way, one replica is then\cr
created (see \code{_create_replica}) that is reused by every\cr
\code{validate_rows} call made within the block.
\item \code{synCreate(instance, attach_to_previous_session=FALSE, timeout=120L, synapse_client=NULL)}: Creates a new grid session from a \code{record_set_id} or \code{initial_query}.\cr
\cr
When using \code{record_set_id}, first checks for existing active sessions that match\cr
the record set before creating a new one. When using \code{initial_query}, always\cr
creates a new session due to the complexity of matching query parameters.
\item \code{synDownloadCsv(instance, destination=NULL, write_header=TRUE, include_row_id_and_row_version=FALSE, include_etag=FALSE, csv_table_descriptor=NULL, file_name=NULL, timeout=120L, synapse_client=NULL)}: Asynchronously download the current state of this grid session as a CSV file.\cr
\cr
Submits a DownloadFromGridRequest async job, waits for it to complete,\cr
then downloads the resulting CSV to the local filesystem.
\item \code{synExportToRecordSet(instance, timeout=120L, synapse_client=NULL)}: Exports the grid session data back to a record set. This will create a new version\cr
of the original record set with the modified data from the grid session.\cr
\cr
WARNING - This method is deprecated and will be removed in a future release.\cr
Use \code{synchronize}/\code{synchronize_async} with \code{sync_type=SyncType.PULL_PUSH} instead.
\item \code{synGet(instance, synapse_client=NULL)}: Get a grid session from Synapse by its session_id.
\item \code{synImportCsv(instance, path, timeout=120L, csv_table_descriptor=NULL, synapse_client=NULL)}: Import a CSV file into this grid session. Previews the file to determine\cr
the column schema, then imports the data. Currently supports only grids\cr
created from a record set.
\item \code{synList(cls, source_id=NULL, synapse_client=NULL)}: Generator to get a list of active grid sessions for the user.
\item \code{synSynchronize(instance, sync_type=NULL, timeout=120L, synapse_client=NULL)}: Synchronizes the grid session's schema and row data against its source entity.\cr
\cr
Grid sessions created from a file view via \code{initial_query} always perform a\cr
full PULL_PUSH. Grid sessions backed by a RecordSet may instead pass\cr
\code{sync_type=SyncType.PULL} to pull the latest RecordSet data/schema into the\cr
session for review, without immediately writing the merged result back as a\cr
new RecordSet version. Once satisfied with the result, call this method again\cr
(with \code{sync_type} omitted, or explicitly set to \code{SyncType.PULL_PUSH}) to push\cr
the merged data back to the RecordSet as a new version.
\item \code{synValidateRows(instance, timeout, query_request=120L, synapse_client=NULL)}: Queries this grid session's rows and returns their per-row validation\cr
results against the grid's bound JSON schema.\cr
\cr
This Grid must have been obtained from \code{connect_async} (or \code{connect}),\cr
which binds a replica to it. The given query_request is then submitted\cr
to the grid session using that replica, and this waits for the job to\cr
complete.
}
}

