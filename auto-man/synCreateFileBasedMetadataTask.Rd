%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synCreateFileBasedMetadataTask}
\alias{synCreateFileBasedMetadataTask}
\docType{methods}
\title{
synCreateFileBasedMetadataTask
}
\description{
Create a file view for a schema-bound folder using schematic.
}
\usage{
synCreateFileBasedMetadataTask(folder_id, curation_task_name, instructions, attach_wiki=FALSE, entity_view_name="JSON Schema view", schema_uri=NULL, enable_derived_annotations=FALSE, assignee_principal_id=NULL, view_type_mask=1L, authorization_mode=NULL, return_entities=FALSE, column_order=NULL, synapse_client=NULL)
}
\arguments{
\item{folder_id}{(str) The Synapse Folder ID to create the file view for.}
\item{curation_task_name}{(str) Name for the CurationTask (used as data_type field). Must be unique within the project, otherwise if it matches an existing CurationTask, that task will be updated with new data.}
\item{instructions}{(str) Instructions for the curation task.}
\item{attach_wiki}{(bool) Whether or not to attach a Synapse Wiki (default: False).}
\item{entity_view_name}{(str) Name for the created entity view (default: "JSON Schema view").}
\item{schema_uri}{(Optional[str]) Optional JSON schema URI to bind to the folder. If provided, the schema will be bound to the folder before creating the entity view. (e.g., 'sage.schemas.v2571-amp.Biospecimen.schema-0.0.1')}
\item{enable_derived_annotations}{(bool) If true, enable derived annotations. Defaults to False.}
\item{assignee_principal_id}{(Optional[Union[str, int]]) The principal ID of the user or team to assign to this curation task. Can be provided as either a string or an integer. If None (default), the task will be unassigned. For metadata tasks, this determines the owner of the grid session. Team members can all join grid sessions owned by their team, while user-owned grid sessions are restricted to that user only.}
\item{view_type_mask}{(Union[int, ViewTypeMask]) The view type mask for the EntityView. Defaults to ViewTypeMask.FILE. Additional types can be added using bitwise OR (e.g., ViewTypeMask.FILE | ViewTypeMask.DOCKER). Accepts either a ViewTypeMask enum member or its raw integer value.}
\item{authorization_mode}{(Optional[Union[AuthorizationMode, str]]) Recommends who is allowed to access the curation grid session that a client opens for this task. The value is stored on the task as a suggestion; the client applies it when it creates a new session. Choose from: - SESSION_OWNER: only the person or team who owns the session can access it. - SOURCE_BENEFACTOR: anyone with EDIT permission on the data being curated can access the session. This lets editors collaborate in the same session without being added to a shared ownership team. When omitted (None, the default), no recommendation is stored and clients fall back to their usual behavior of finding or creating a private session for the current user. Changing this value after the task already exists resets the task's active session, so a new grid session must be opened before curation can continue.}
\item{return_entities}{(bool) If True, return the created EntityView and CurationTask objects instead of their ID strings. Defaults to False for backwards compatibility. The entity-returning shape will become the default in v5.0.0, at which point this parameter will be removed.}
\item{column_order}{(UnionType[list[str], NoneType]) Optional list of column names placed immediately after the pinned name and id columns, in the order given. Columns that are not named keep their existing relative order and are appended afterwards, so you only need to list the columns that need intentional placement. The name and id columns always remain the two leftmost columns, so naming either of them here has no effect. Every name must match a column on the created EntityView, which includes the JSON Schema properties as well as the Synapse managed columns such as createdBy and modifiedOn.}
\item{synapse_client}{(Optional[Synapse]) If not passed in and caching was not disabled by \code{Synapse.allow_client_caching(False)} this will use the last created instance from the Synapse class constructor.}
}
\value{
If return_entities is False (default): a tuple containing
      - The Synapse ID of the entity view created
      - The task ID of the curation task created

    If return_entities is True: a tuple containing
      - The created EntityView object
      - The created CurationTask object
}
\section{Errors}{
ValueError: If required parameters are missing, or if column_order is
        malformed or names a column that is not on the created EntityView.
    SynapseError: If there are issues with Synapse operations.
}
\examples{
\dontrun{
## Example 1: Creating a file-based metadata curation task with schema binding
    # In this example, we create an EntityView and CurationTask for file-based
    # metadata curation. If a schema_uri is provided, it will be bound to the folder.

    import synapseclient
    from synapseclient.extensions.curator import create_file_based_metadata_task
    from synapseclient.models import AuthorizationMode, ViewTypeMask

    syn = synapseclient.Synapse()
    syn.login()

    entity_view_id, task_id = create_file_based_metadata_task(
        folder_id="syn12345678",
        curation_task_name="BiospecimenMetadataTemplate",
        instructions="Please curate this metadata according to the schema requirements",
        attach_wiki=False, # Optional: whether to attach a Synapse Wiki
        entity_view_name="Biospecimen Metadata View", # Optional: name for the created entity view
        schema_uri="sage.schemas.v2571-amp.Biospecimen.schema-0.0.1", # Optional: JSON schema URI to bind to the folder
        assignee_principal_id=123456, # Optional: Assign to a user or team (can be str or int)
        view_type_mask=ViewTypeMask.FILE | ViewTypeMask.DOCKER, # Optional: include additional entity types in the view
        authorization_mode=AuthorizationMode.SOURCE_BENEFACTOR, # Optional: recommended access mode for the grid session
        synapse_client=syn, # Optional: defaults to the last created Synapse client
    )

## Example 2: Returning the created EntityView and CurationTask objects
    # Pass return_entities=True to receive the full EntityView and CurationTask
    # objects instead of their ID strings. This avoids a second round-trip to
    # Synapse when you need to read or modify the created entities, and matches the
    # return shape of create_record_based_metadata_task.

    import synapseclient
    from synapseclient.extensions.curator import create_file_based_metadata_task

    syn = synapseclient.Synapse()
    syn.login()

    entity_view, curation_task = create_file_based_metadata_task(
        synapse_client=syn,
        folder_id="syn12345678",
        curation_task_name="BiospecimenMetadataTemplate",
        instructions="Please curate this metadata according to the schema requirements",
        return_entities=True,
    )

## Example 3: Controlling the column order of the EntityView
    # Pass column_order to place specific columns immediately after the pinned name
    # and id columns. You only need to name the columns you care about; every other
    # column, including Synapse managed columns such as createdBy, is appended
    # afterwards in its existing order.

    import synapseclient
    from synapseclient.extensions.curator import create_file_based_metadata_task

    syn = synapseclient.Synapse()
    syn.login()

    entity_view, curation_task = create_file_based_metadata_task(
        synapse_client=syn,
        folder_id="syn12345678",
        curation_task_name="BiospecimenMetadataTemplate",
        instructions="Please curate this metadata according to the schema requirements",
        column_order=["patientId", "sampleId", "assay", "fileFormat"],
        return_entities=True,
    )

    # Resulting column order:
    # name, id, patientId, sampleId, assay, fileFormat, <remaining columns>
}
}

