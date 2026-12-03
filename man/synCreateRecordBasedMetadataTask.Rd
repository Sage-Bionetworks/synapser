\name{synCreateRecordBasedMetadataTask}
\alias{synCreateRecordBasedMetadataTask}
\docType{methods}
\title{
synCreateRecordBasedMetadataTask
}
\description{
Create a record-based metadata curation task. This function:\cr
- Generates and uploads a CSV template as a \code{\link{RecordSet}} for record-based metadata\cr
- Creates a \code{\link{CurationTask}}\cr
- Optionally creates a \code{\link{Grid}} if \code{create_grid} is \code{TRUE} (deprecated, will be removed in synapseclient v5.0.0)

A number of schema URIs that are already registered to Synapse can be found at
\url{https://www.synapse.org/Synapse:syn69735275/tables/}.

If you have yet to create and register your JSON schema in Synapse, please refer to
\code{vignette("curator_JSONschema", package = "synapser")}.
}
\usage{
synCreateRecordBasedMetadataTask(folder_id, record_set_name, record_set_description, curation_task_name, upsert_keys, instructions, schema_uri, bind_schema_to_record_set=TRUE, enable_derived_annotations=FALSE, assignee_principal_id=NULL, authorization_mode=NULL, column_order=NULL, synapse_client=NULL, project_id=NULL, create_grid=TRUE)
}
\arguments{
\item{folder_id}{(character) The Synapse ID of the folder to upload RecordSet to.}
\item{record_set_name}{(character) Name for the RecordSet entity that will be created. A RecordSet entity captures record-based metadata as a special type of CSV and stores contributor provided metadata collected via Curator enabling sharing and download of validated metadata in Synapse.}
\item{record_set_description}{(character) Description for the RecordSet.}
\item{curation_task_name}{(character) Name for the CurationTask (used as data_type field). Must be unique within the project, otherwise if it matches an existing CurationTask, that task will be updated with new data.}
\item{upsert_keys}{(list[character]) List of column names to use as upsert keys. Pass it as an R \code{list()} (e.g. \code{list("specimenID")}), not a character vector: a length-one vector such as \code{c("specimenID")} is passed to Python as a single string and is split into individual characters.}
\item{instructions}{(character) Instructions for the curation task.}
\item{schema_uri}{(character) JSON schema URI for the RecordSet schema. (e.g., \code{"sage.schemas.v2571-amp.Biospecimen.schema-0.0.1"}, \code{"sage.schemas.v2571-ad.Analysis.schema-0.0.0"})}
\item{bind_schema_to_record_set}{(logical) Whether to bind the given schema to the RecordSet (default: \code{TRUE}).}
\item{enable_derived_annotations}{(logical) If \code{TRUE}, enable derived annotations. Defaults to \code{FALSE}.}
\item{assignee_principal_id}{(Optional) The principal ID of the user or team to assign to this curation task, as either a character string or an integer (e.g. \code{123456L}). If \code{NULL} (default), the task will be unassigned. For metadata tasks, this determines the owner of the grid session. Team members can all join grid sessions owned by their team, while user-owned grid sessions are restricted to that user only.}
\item{authorization_mode}{(Optional[character]) Recommends who is allowed to access the curation grid session that a client opens for this task. The value is stored on the task as a suggestion; the client applies it when it creates a new session. Choose from:\cr
- \code{"SESSION_OWNER"}: only the person or team who owns the session can access it.\cr
- \code{"SOURCE_BENEFACTOR"}: anyone with EDIT permission on the data being curated can access the session. This lets editors collaborate in the same session without being added to a shared ownership team.

When omitted (\code{NULL}, the default), no recommendation is stored and clients fall back to their usual behavior of finding or creating a private session for the current user. Changing this value after the task already exists resets the task's active session, so a new grid session must be opened before curation can continue.}
\item{column_order}{(Optional[list[character]]) Optional list of column names placed immediately after the upsert keys, in the order given. Pass it as an R \code{list()}, like \code{upsert_keys}. Columns that are not named keep their existing relative order and are appended afterwards, so you only need to list the columns that need intentional placement. Naming an upsert key here has no effect, it stays in its leading position. Every name must match a property defined by the schema.}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
\item{project_id}{(Optional[character]) Deprecated, will be removed in synapseclient v5.0.0. The project ID is inferred from \code{folder_id}.}
\item{create_grid}{(logical) If \code{TRUE} (default), creates a Grid for the RecordSet and returns it as the third element of the returned list. Deprecated: Grid creation will be removed in synapseclient v5.0.0. Pass \code{FALSE} to opt out early and receive only the RecordSet and CurationTask.}
}
\value{
A list. If \code{create_grid} is \code{TRUE}: \code{list(RecordSet, CurationTask, Grid)}.
If \code{create_grid} is \code{FALSE}: \code{list(RecordSet, CurationTask)}.
Access the elements with \code{[[1]]}, \code{[[2]]} and \code{[[3]]}.
}
\section{Errors}{
- Raises an error if required parameters are missing, if \code{schema_uri} is not provided, if any \code{upsert_keys} are not found among the schema properties, or if \code{column_order} is malformed or names a column that is not a schema property.\cr
- Raises an error if there are issues with Synapse operations.
}
\examples{
\dontrun{
## Example 1: Creating a record-based metadata curation task with a schema URI
    # In this example, we create a RecordSet and CurationTask for biospecimen metadata
    # curation using a schema URI. By default this will also bind the schema to the
    # RecordSet, however the bind_schema_to_record_set parameter can be set to
    # FALSE to skip that step.
    library(synapser)
    synLogin()

    result = synCreateRecordBasedMetadataTask(
        folder_id = "syn87654321",
        record_set_name = "BiospecimenMetadata_RecordSet",
        record_set_description = "RecordSet for biospecimen metadata curation",
        curation_task_name = "BiospecimenMetadataTemplate",
        upsert_keys = list("specimenID"),
        instructions = "Please curate this metadata according to the schema requirements",
        schema_uri = "schema-org-schema.name.schema-v1.0.0",
        assignee_principal_id = 123456L,  # Optional: Assign to a user or team (character or integer)
        authorization_mode = "SOURCE_BENEFACTOR",
        create_grid = FALSE  # Opt out of deprecated Grid creation
    )
    record_set = result[[1]]
    curation_task = result[[2]]

## Example 2: Controlling the column order of the RecordSet
    # Pass column_order to place specific columns immediately after the upsert keys.
    # You only need to name the columns you care about; every other schema property
    # is appended afterwards in its existing order. Upsert keys always stay leftmost,
    # so naming one in column_order does not duplicate or move it.
    result = synCreateRecordBasedMetadataTask(
        folder_id = "syn87654321",
        record_set_name = "BiospecimenMetadata_RecordSet",
        record_set_description = "RecordSet for biospecimen metadata curation",
        curation_task_name = "BiospecimenMetadataTemplate",
        upsert_keys = list("patientId", "specimenID"),
        column_order = list("diagnosis", "assay"),
        instructions = "Please curate this metadata according to the schema requirements",
        schema_uri = "schema-org-schema.name.schema-v1.0.0",
        create_grid = FALSE
    )
    record_set = result[[1]]
    curation_task = result[[2]]

    # Resulting column order:
    # patientId, specimenID, diagnosis, assay, <remaining schema properties>
}
}
