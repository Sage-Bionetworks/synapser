\name{synCreateFileBasedMetadataTask}
\alias{synCreateFileBasedMetadataTask}
\docType{methods}
\title{
synCreateFileBasedMetadataTask
}
\description{
Create a file view (\code{\link{EntityView}}) for a schema-bound folder using schematic, and a \code{\link{CurationTask}} for file-based metadata curation that uses it.
}
\usage{
synCreateFileBasedMetadataTask(folder_id, curation_task_name, instructions, attach_wiki=FALSE, entity_view_name="JSON Schema view", schema_uri=NULL, enable_derived_annotations=FALSE, assignee_principal_id=NULL, view_type_mask=1L, authorization_mode=NULL, return_entities=FALSE, column_order=NULL, synapse_client=NULL)
}
\arguments{
\item{folder_id}{(character) The Synapse Folder ID to create the file view for.}
\item{curation_task_name}{(character) Name for the CurationTask (used as data_type field). Must be unique within the project, otherwise if it matches an existing CurationTask, that task will be updated with new data.}
\item{instructions}{(character) Instructions for the curation task.}
\item{attach_wiki}{(logical) Whether or not to attach a Synapse Wiki (default: \code{FALSE}).}
\item{entity_view_name}{(character) Name for the created entity view (default: \code{"JSON Schema view"}).}
\item{schema_uri}{(Optional[character]) Optional JSON schema URI to bind to the folder. If provided, the schema will be bound to the folder before creating the entity view. (e.g., \code{"sage.schemas.v2571-amp.Biospecimen.schema-0.0.1"})}
\item{enable_derived_annotations}{(logical) If \code{TRUE}, enable derived annotations. Defaults to \code{FALSE}.}
\item{assignee_principal_id}{(Optional) The principal ID of the user or team to assign to this curation task, as either a character string or an integer (e.g. \code{123456L}). If \code{NULL} (default), the task will be unassigned. For metadata tasks, this determines the owner of the grid session. Team members can all join grid sessions owned by their team, while user-owned grid sessions are restricted to that user only.}
\item{view_type_mask}{(integer) Bit mask representing the entity types to include in the EntityView, as defined in the Synapse REST API: \url{https://rest-docs.synapse.org/rest/GET/column/tableview/defaults.html}. Defaults to \code{1L} (files). Additional types can be added using a bitwise OR, e.g. \code{bitwOr(1L, 32L)} for files and Docker repositories.}
\item{authorization_mode}{(Optional[character]) Recommends who is allowed to access the curation grid session that a client opens for this task. The value is stored on the task as a suggestion; the client applies it when it creates a new session. Choose from:\cr
- \code{"SESSION_OWNER"}: only the person or team who owns the session can access it.\cr
- \code{"SOURCE_BENEFACTOR"}: anyone with EDIT permission on the data being curated can access the session. This lets editors collaborate in the same session without being added to a shared ownership team.

When omitted (\code{NULL}, the default), no recommendation is stored and clients fall back to their usual behavior of finding or creating a private session for the current user. Changing this value after the task already exists resets the task's active session, so a new grid session must be opened before curation can continue.}
\item{return_entities}{(logical) If \code{TRUE}, return the created EntityView and CurationTask objects instead of their IDs. Defaults to \code{FALSE} for backwards compatibility. The entity-returning shape will become the default in synapseclient v5.0.0, at which point this parameter will be removed.}
\item{column_order}{(Optional[list[character]]) Optional list of column names placed immediately after the pinned name and id columns, in the order given. Pass it as an R \code{list()} (e.g. \code{list("assay")}), not a character vector: a length-one vector is passed to Python as a single string rather than a list. Columns that are not named keep their existing relative order and are appended afterwards, so you only need to list the columns that need intentional placement. The name and id columns always remain the two leftmost columns, so naming either of them here has no effect. Every name must match a column on the created EntityView, which includes the JSON Schema properties as well as the Synapse managed columns such as createdBy and modifiedOn.}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
A list of two elements, accessed with \code{[[1]]} and \code{[[2]]}.

If \code{return_entities} is \code{FALSE} (default):\cr
- The Synapse ID of the entity view created\cr
- The task ID of the curation task created

If \code{return_entities} is \code{TRUE}:\cr
- The created \code{\link{EntityView}} object\cr
- The created \code{\link{CurationTask}} object
}
\section{Errors}{
- Raises an error if required parameters are missing, or if \code{column_order} is malformed or names a column that is not on the created EntityView.\cr
- Raises an error if there are issues with Synapse operations.
}
\examples{
\dontrun{
## Example 1: Creating a file-based metadata curation task with schema binding
    # In this example, we create an EntityView and CurationTask for file-based
    # metadata curation. If a schema_uri is provided, it will be bound to the folder.
    library(synapser)
    synLogin()

    result = synCreateFileBasedMetadataTask(
        folder_id = "syn12345678",
        curation_task_name = "BiospecimenMetadataTemplate",
        instructions = "Please curate this metadata according to the schema requirements",
        attach_wiki = FALSE, # Optional: whether to attach a Synapse Wiki
        entity_view_name = "Biospecimen Metadata View", # Optional: name for the created entity view
        schema_uri = "sage.schemas.v2571-amp.Biospecimen.schema-0.0.1", # Optional: JSON schema URI to bind to the folder
        assignee_principal_id = 123456L, # Optional: Assign to a user or team (character or integer)
        view_type_mask = bitwOr(1L, 32L), # Optional: include additional entity types in the view (files and Docker repositories)
        authorization_mode = "SOURCE_BENEFACTOR" # Optional: recommended access mode for the grid session
    )
    entity_view_id = result[[1]]
    task_id = result[[2]]

## Example 2: Returning the created EntityView and CurationTask objects
    # Pass return_entities = TRUE to receive the full EntityView and CurationTask
    # objects instead of their IDs. This avoids a second round-trip to
    # Synapse when you need to read or modify the created entities, and matches the
    # return shape of synCreateRecordBasedMetadataTask.
    result = synCreateFileBasedMetadataTask(
        folder_id = "syn12345678",
        curation_task_name = "BiospecimenMetadataTemplate",
        instructions = "Please curate this metadata according to the schema requirements",
        return_entities = TRUE
    )
    entity_view = result[[1]]
    curation_task = result[[2]]

## Example 3: Controlling the column order of the EntityView
    # Pass column_order to place specific columns immediately after the pinned name
    # and id columns. You only need to name the columns you care about; every other
    # column, including Synapse managed columns such as createdBy, is appended
    # afterwards in its existing order.
    result = synCreateFileBasedMetadataTask(
        folder_id = "syn12345678",
        curation_task_name = "BiospecimenMetadataTemplate",
        instructions = "Please curate this metadata according to the schema requirements",
        column_order = list("patientId", "sampleId", "assay", "fileFormat"),
        return_entities = TRUE
    )
    entity_view = result[[1]]
    curation_task = result[[2]]

    # Resulting column order:
    # name, id, patientId, sampleId, assay, fileFormat, <remaining columns>
}
}
