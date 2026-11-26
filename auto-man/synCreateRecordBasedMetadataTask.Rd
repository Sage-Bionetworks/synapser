%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synCreateRecordBasedMetadataTask}
\alias{synCreateRecordBasedMetadataTask}
\docType{methods}
\title{
synCreateRecordBasedMetadataTask
}
\description{
This function:
    - Generates and uploads CSV templates as a RecordSet for record-based metadata
    - Creates a CurationTask
    - Optionally creates a Grid if create_grid is True (deprecated, will be removed in v5.0.0)

A number of schema URIs that are already registered to Synapse can be found at:

- <https://www.synapse.org/Synapse:syn69735275/tables/>


If you have yet to create and register your JSON schema in Synapse, please refer to
the tutorial at <https://python-docs.synapse.org/en/stable/tutorials/python/json_schema/>.
}
\usage{
synCreateRecordBasedMetadataTask(folder_id, record_set_name, record_set_description, curation_task_name, upsert_keys, instructions, schema_uri, bind_schema_to_record_set=TRUE, enable_derived_annotations=FALSE, assignee_principal_id=NULL, authorization_mode=NULL, column_order=NULL, synapse_client=NULL, project_id=NULL, create_grid=TRUE)
}
\arguments{
\item{folder_id}{(str) The Synapse ID of the folder to upload RecordSet to.}
\item{record_set_name}{(str) Name for the RecordSet entity that will be created. A RecordSet entity captures record-based metadata as a special type of CSV and stores contributor provided metadata collected via Curator enabling sharing and download of validated metadata in Synapse.}
\item{record_set_description}{(str) Description for the RecordSet.}
\item{curation_task_name}{(str) Name for the CurationTask (used as data_type field). Must be unique within the project, otherwise if it matches an existing CurationTask, that task will be updated with new data.}
\item{upsert_keys}{(list[str]) List of column names to use as upsert keys.}
\item{instructions}{(str) Instructions for the curation task.}
\item{schema_uri}{(str) JSON schema URI for the RecordSet schema. (e.g., 'sage.schemas.v2571-amp.Biospecimen.schema-0.0.1', 'sage.schemas.v2571-ad.Analysis.schema-0.0.0')}
\item{bind_schema_to_record_set}{(bool) Whether to bind the given schema to the RecordSet (default: True).}
\item{enable_derived_annotations}{(bool) If true, enable derived annotations. Defaults to False.}
\item{assignee_principal_id}{(Optional[Union[str, int]]) The principal ID of the user or team to assign to this curation task. Can be provided as either a string or an integer. If None (default), the task will be unassigned. For metadata tasks, this determines the owner of the grid session. Team members can all join grid sessions owned by their team, while user-owned grid sessions are restricted to that user only.}
\item{authorization_mode}{(Optional[Union[AuthorizationMode, str]]) Recommends who is allowed to access the curation grid session that a client opens for this task. The value is stored on the task as a suggestion; the client applies it when it creates a new session. Choose from: - SESSION_OWNER: only the person or team who owns the session can access it. - SOURCE_BENEFACTOR: anyone with EDIT permission on the data being curated can access the session. This lets editors collaborate in the same session without being added to a shared ownership team. When omitted (None, the default), no recommendation is stored and clients fall back to their usual behavior of finding or creating a private session for the current user. Changing this value after the task already exists resets the task's active session, so a new grid session must be opened before curation can continue.}
\item{column_order}{(UnionType[list[str], NoneType]) Optional list of column names placed immediately after the upsert keys, in the order given. Columns that are not named keep their existing relative order and are appended afterwards, so you only need to list the columns that need intentional placement. Naming an upsert key here has no effect, it stays in its leading position. Every name must match a property defined by the schema.}
\item{synapse_client}{(Optional[Synapse]) If not passed in and caching was not disabled by \code{Synapse.allow_client_caching(False)} this will use the last created instance from the Synapse class constructor.}
\item{project_id}{(Optional[str]) Deprecated, will be removed in v5.0.0}
\item{create_grid}{(bool) If True (default), creates a Grid for the RecordSet and returns it as the third element of the tuple. Deprecated — Grid creation will be removed in v5.0.0. Pass False to opt out early and receive only (RecordSet, CurationTask).}
}
\value{
If create_grid is True: tuple of (RecordSet, CurationTask, Grid).
    If create_grid is False: tuple of (RecordSet, CurationTask).
}
\section{Errors}{
ValueError: If required parameters are missing, if schema_uri is not provided,
        if any upsert_keys are not found among the schema properties, or if
        column_order is malformed or names a column that is not a schema property.
    SynapseError: If there are issues with Synapse operations.
}
\examples{
\dontrun{
## Example 1: Creating a record-based metadata curation task with a schema URI
    # In this example, we create a RecordSet and CurationTask for biospecimen metadata
    # curation using a schema URI. By default this will also bind the schema to the
    # RecordSet, however the bind_schema_to_record_set parameter can be set to
    # False to skip that step.

    import synapseclient
    from synapseclient.extensions.curator import create_record_based_metadata_task
    from synapseclient.models import AuthorizationMode

    syn = synapseclient.Synapse()
    syn.login()

    record_set, curation_task = create_record_based_metadata_task(
        synapse_client=syn,
        folder_id="syn87654321",
        record_set_name="BiospecimenMetadata_RecordSet",
        record_set_description="RecordSet for biospecimen metadata curation",
        curation_task_name="BiospecimenMetadataTemplate",
        upsert_keys=["specimenID"],
        instructions="Please curate this metadata according to the schema requirements",
        schema_uri="schema-org-schema.name.schema-v1.0.0",
        assignee_principal_id=123456,  # Optional: Assign to a user or team (can be str or int)
        authorization_mode=AuthorizationMode.SOURCE_BENEFACTOR,
        create_grid=False,  # Opt out of deprecated Grid creation
    )

## Example 2: Controlling the column order of the RecordSet
    # Pass column_order to place specific columns immediately after the upsert keys.
    # You only need to name the columns you care about; every other schema property
    # is appended afterwards in its existing order. Upsert keys always stay leftmost,
    # so naming one in column_order does not duplicate or move it.

    import synapseclient
    from synapseclient.extensions.curator import create_record_based_metadata_task

    syn = synapseclient.Synapse()
    syn.login()

    record_set, curation_task = create_record_based_metadata_task(
        synapse_client=syn,
        folder_id="syn87654321",
        record_set_name="BiospecimenMetadata_RecordSet",
        record_set_description="RecordSet for biospecimen metadata curation",
        curation_task_name="BiospecimenMetadataTemplate",
        upsert_keys=["patientId", "specimenID"],
        column_order=["diagnosis", "assay"],
        instructions="Please curate this metadata according to the schema requirements",
        schema_uri="schema-org-schema.name.schema-v1.0.0",
        create_grid=False,
    )

    # Resulting column order:
    # patientId, specimenID, diagnosis, assay, <remaining schema properties>
}
}

