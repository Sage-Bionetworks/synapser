\name{RecordSet}
\alias{RecordSet}
\docType{class}
\title{
RecordSet
}
\format{An S3-style class object.}
\description{
A RecordSet entity captures record-based metadata as a special type of CSV.
The record set content can be curated using the grid services.
When a grid is created from a record set, its data can be exported back to a new version of the record set.
The export will include the validation summary as well as a validation file handle that
  contains detailed validation results for each row in the record set.
}
\usage{
RecordSet(id=NULL, name=NULL, path=NULL, description=NULL, parent_id=NULL, version_label=NULL, version_comment=NULL, data_file_handle_id=NULL, activity=NULL, annotations=list(), upsert_keys=list(), csv_descriptor=NULL, validation_summary=NULL, file_name_override=NULL, validation_file_handle_id=NULL, content_type=NULL, content_size=NULL, content_md5=NULL, create_or_update=TRUE, force_version=TRUE, is_restricted=FALSE, merge_existing_annotations=TRUE, associate_activity_to_new_version=FALSE, synapse_store=TRUE, download_file=TRUE, if_collision="keep.both", synapse_container_limit=NULL, etag=NULL, created_on=NULL, modified_on=NULL, created_by=NULL, modified_by=NULL, version_number=NULL, is_latest_version=NULL, file_handle=NULL)
}
\arguments{
\item{id}{(Optional[character]) The unique immutable ID for this file. A new ID will be generated for new Files. Once issued, this ID is guaranteed to never change or be re-issued.}
\item{name}{(Optional[character]) The name of this entity. Must be 256 characters or less. Names may only contain: letters, numbers, spaces, underscores, hyphens, periods, plus signs, apostrophes, and parentheses. If not specified, the name will be derived from the file name.}
\item{path}{(Optional[character]) The path to the file on disk. Using shorthand \code{~} will be expanded to the user's home directory.

This is used during a \code{get} operation to specify where to download the file to. It should be pointing to a directory.

This is also used during a \code{store} operation to specify the file to upload. It should be pointing to a file.}
\item{description}{(Optional[character]) The description of this file. Must be 1000 characters or less.}
\item{parent_id}{(Optional[character]) The ID of the Entity that is the parent of this Entity. Setting this to a new value and storing it will move this File under the new parent.}
\item{version_label}{(Optional[character]) The version label for this entity. Updates to the entity will increment the version number.}
\item{version_comment}{(Optional[character]) The version comment for this entity.}
\item{data_file_handle_id}{(Optional[character]) ID of the file handle associated with this entity. You may define an existing data_file_handle_id to use the existing data_file_handle_id. The creator of the file must also be the owner of the data_file_handle_id to have permission to store the file.}
\item{activity}{(Optional[Activity]) The Activity model represents the main record of Provenance in Synapse. It is analogous to the Activity defined in the \href{https://www.w3.org/TR/prov-n/}{W3C Specification} on Provenance. Activity cannot be removed during a store operation by setting it to NULL. You must use: \code{\link[=synDelete]{synDelete}} or \code{\link[=Activity_synDisassociateActivityFromEntity]{synDisassociateActivityFromEntity}}.}
\item{annotations}{(Optional[dict[str, Union[list[str], list[bool], list[float], list[int], list[date], list[datetime]]]]) Additional metadata associated with the entity. The key is the name of your desired annotations. The value is an object containing a list of values (use empty list to represent no values for key) and the value type associated with all values in the list. To remove all annotations set this to an empty named list \code{list()}.}
\item{upsert_keys}{(Optional[list[character]]) One or more column names that define this upsert key for this set. This key is used to determine if a new record should be treated as an update or an insert.}
\item{csv_descriptor}{(Optional[CsvTableDescriptor]) The description of a CSV for upload or download.}
\item{validation_summary}{(Optional[ValidationSummary]) Summary statistics for the JSON schema validation results for the children of an Entity container (Project or Folder).}
\item{file_name_override}{(Optional[character]) An optional replacement for the name of the uploaded file. This is distinct from the entity name. If omitted the file will retain its original name.}
\item{validation_file_handle_id}{(Optional[character]) (Read Only) Pointer to a CSV file that contains the detailed validation results for each row in the record set. The CSV file will contain for each row the following columns: row_index, is_valid, validation_error_message, all_validation_messages. Generated only from a grid session export, cannot be changed by the user.}
\item{content_type}{(Optional[character]) (New Upload Only) Used to manually specify Content-type header, for example 'application/png' or 'application/json; charset=UTF-8'. If not specified, the content type will be derived from the file extension.

This can be specified only during the initial store of this file. In order to change this after the File has been created use \code{\link[=File_synChangeMetadata]{synChangeMetadata}}.}
\item{content_size}{(Optional[integer]) (New Upload Only) The size of the file in bytes. This can be specified only during the initial creation of the File. This is also only applicable to files not uploaded to Synapse. ie: \code{synapse_store} is FALSE.}
\item{content_md5}{(Optional[character]) (Store only) The MD5 of the file is known. If not supplied this will be computed in the client if possible. If supplied for a file entity already stored in Synapse it will be calculated again to check if a new upload needs to occur. This will not be filled in during a read for data. It is only used during a store operation. To retrieve the md5 of the file after read from synapse use the \code{$file_handle$content_md5} attribute.}
\item{create_or_update}{(logical) (Store only) Indicates whether the method should automatically perform an update if the file conflicts with an existing Synapse object.}
\item{force_version}{(logical) (Store only) Indicates whether the method should increment the version of the object if something within the entity has changed. For example updating the description or name. You may set this to FALSE and an update to the entity will not increment the version.

Updating the \code{version_label} attribute will also cause a version update regardless of this flag.

An update to the MD5 of the file will force a version update regardless of this flag.}
\item{is_restricted}{(logical) (Store only) If set to TRUE, an email will be sent to the Synapse access control team to start the process of adding terms-of-use or review board approval for this entity. You will be contacted with regards to the specific data being restricted and the requirements of access.

This may be used only by an administrator of the specified file.}
\item{merge_existing_annotations}{(logical) (Store only) Works in conjunction with \code{create_or_update} in that this is only evaluated if \code{create_or_update} is TRUE. If this entity exists in Synapse that has annotations that are not present in a store operation, these annotations will be added to the entity. If this is FALSE any annotations that are not present within a store operation will be removed from this entity. This allows one to complete a destructive update of annotations on an entity.}
\item{associate_activity_to_new_version}{(logical) (Store only) Works in conjunction with \code{create_or_update} in that this is only evaluated if \code{create_or_update} is TRUE. When TRUE an activity already attached to the current version of this entity will be associated the new version during a store operation if the version was updated. This is useful if you are updating the entity and want to ensure that the activity is persisted onto the new version the entity.

When this is FALSE the activity will not be associated to the new version of the entity during a store operation.

Regardless of this setting, if you have an Activity object on the entity it will be persisted onto the new version. This is only used when you don't have an Activity object on the entity.}
\item{synapse_store}{(logical) (Store only) Whether the File should be uploaded or if FALSE: only the path should be stored when \code{\link[=synStore]{synStore}} is called.}
\item{download_file}{(logical) (Get only) If TRUE the file will be downloaded.}
\item{if_collision}{(character) (Get only) Determines how to handle file collisions. Defaults to "keep.both". May be:\cr
- \code{overwrite.local}\cr
- \code{keep.local}\cr
- \code{keep.both}}
\item{synapse_container_limit}{(Optional[character]) (Get only) A Synapse ID used to limit the search in Synapse if file is specified as a local file. That is, if the file is stored in multiple locations in Synapse only the ones in the specified folder/project will be returned.}
\item{etag}{(Optional[character]) (Read Only) Synapse employs an Optimistic Concurrency Control (OCC) scheme to handle concurrent updates. Since the E-Tag changes every time an entity is updated it is used to detect when a client's current representation of an entity is out-of-date.}
\item{created_on}{(Optional[character]) (Read Only) The date this entity was created.}
\item{modified_on}{(Optional[character]) (Read Only) The date this entity was last modified.}
\item{created_by}{(Optional[character]) (Read Only) The ID of the user that created this entity.}
\item{modified_by}{(Optional[character]) (Read Only) The ID of the user that last modified this entity.}
\item{version_number}{(Optional[integer]) (Read Only) The version number issued to this version on the object.}
\item{is_latest_version}{(Optional[logical]) (Read Only) If this is the latest version of the object.}
\item{file_handle}{(Optional[FileHandle]) (Read Only) The file handle associated with this entity.}
}
\value{
NULL
}
\examples{
\dontrun{
## Example 1: Storing a new RecordSet
    # Create and store a new RecordSet in Synapse from a local CSV file
    library(synapser)
    synLogin()

    record_set = RecordSet(
        name = "My RecordSet",
        description = "A dataset for analysis",
        parent_id = "syn123456",
        path = "/path/to/data.csv"
    )
    stored_record_set = record_set |> synStore()
    cat("Stored RecordSet with ID:", stored_record_set$id, "\n")

## Example 2: Updating an existing RecordSet
    library(synapser)
    synLogin()

    updated_record_set = RecordSet(id = "syn789012") |>
        synGet() |>
        synSetProperties(description = "Updated description") |>
        synStore()

## Example 3: Retrieving a RecordSet by ID
    library(synapser)
    synLogin()

    record_set = RecordSet(id = "syn123") |> synGet()
    cat("RecordSet name:", record_set$name, "\n")

    # Also retrieve the RecordSet's provenance
    record_set = RecordSet(id = "syn123") |> synGet(include_activity = TRUE)
    if (!is.null(record_set$activity)) {
        cat("Activity:", record_set$activity$name, "\n")
    }

## Example 4: Downloading a RecordSet to a specific directory
    library(synapser)
    synLogin()

    record_set = RecordSet(
        id = "syn123",
        path = "/path/to/download/directory"
    ) |> synGet()

## Example 5: Deleting a RecordSet
    # Delete an entire RecordSet and all its versions
    library(synapser)
    synLogin()

    RecordSet(id = "syn123") |> synDelete()

    # Delete only a specific version
    record_set = RecordSet(id = "syn123", version_number = 2L)
    record_set |> synDelete(version_only = TRUE)
}
}
\section{Methods}{
\itemize{
\item \code{RecordSet(id=NULL, name=NULL, path=NULL, description=NULL, parent_id=NULL, version_label=NULL, version_comment=NULL, data_file_handle_id=NULL, activity=NULL, annotations=list(), upsert_keys=list(), csv_descriptor=NULL, validation_summary=NULL, file_name_override=NULL, validation_file_handle_id=NULL, content_type=NULL, content_size=NULL, content_md5=NULL, create_or_update=TRUE, force_version=TRUE, is_restricted=FALSE, merge_existing_annotations=TRUE, associate_activity_to_new_version=FALSE, synapse_store=TRUE, download_file=TRUE, if_collision="keep.both", synapse_container_limit=NULL, etag=NULL, created_on=NULL, modified_on=NULL, created_by=NULL, modified_by=NULL, version_number=NULL, is_latest_version=NULL, file_handle=NULL)}: Constructor for \code{\link{RecordSet}}
\item \code{\link[=RecordSet_synBindSchema]{synBindSchema}(instance, json_schema_uri, enable_derived_annotations=FALSE, synapse_client=NULL)}: Bind a JSON schema to the entity.
\item \code{\link[=RecordSet_synDeletePermissions]{synDeletePermissions}(instance, include_self=TRUE, include_container_content=FALSE, recursive=FALSE, target_entity_types=NULL, dry_run=FALSE, show_acl_details=TRUE, show_files_in_containers=TRUE, synapse_client=NULL)}: Delete the entire Access Control List (ACL) for a given Entity. This is not scoped to a specific user or group, but rather removes all permissions associated with the Entity. After this operation, the Entity will inherit permissions from its benefactor, which is typically its parent entity or the Project it belongs to.

In order to remove permissions for a specific user or group, you should use the \code{\link[=RecordSet_synSetPermissions]{synSetPermissions}()} function with the \code{access_type} set to an empty list.

By default, Entities such as FileEntity and Folder inherit their permission from their containing Project. For such Entities the Project is the Entity's 'benefactor'. This permission inheritance can be overridden by creating an ACL for the Entity. When this occurs the Entity becomes its own benefactor and all permissions are determined by its own ACL.

If the ACL of an Entity is deleted, then its benefactor will automatically be set to its parent's benefactor.

\strong{Special notice for Projects:} The ACL for a Project cannot be deleted, you must individually update or revoke the permissions for each user or group.
\item \code{\link[=synGet]{synGet}(instance, include_activity=FALSE, synapse_client=NULL)}: Get the RecordSet from Synapse.

This method retrieves a RecordSet entity from Synapse. You may retrieve a RecordSet by either its ID or path. If you specify both, the ID will take precedence.

If you specify the path and the RecordSet is stored in multiple locations in Synapse, only the first one found will be returned. The other matching RecordSets will be printed to the console.

You may also specify a \code{version_number} to get a specific version of the RecordSet.
\item \code{\link[=RecordSet_synGetAcl]{synGetAcl}(instance, principal_id=NULL, check_benefactor=TRUE, synapse_client=NULL)}: Get the \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/ACCESS_TYPE.html}{ACL} that a user or group has on an Entity.
\item \code{\link[=RecordSet_synGetDetailedValidationResults]{synGetDetailedValidationResults}(instance, download_location=NULL, synapse_client=NULL)}: Get detailed validation results for the RecordSet as a data.frame.

This method downloads a CSV file containing detailed validation results for each row in the RecordSet. The validation results are generated when a RecordSet with a bound JSON schema is synchronized (pushed) from a Grid session. The CSV contains columns:\cr
- row_index: The index of the row in the RecordSet\cr
- is_valid: Logical value indicating if the row is valid according to the schema\cr
- validation_error_message: The primary validation error message (if any)\cr
- all_validation_messages: All validation messages for the row (if any)
\item \code{\link[=RecordSet_synGetPermissions]{synGetPermissions}(instance, synapse_client=NULL)}: Get the \href{https://python-docs.synapse.org/reference/permissions/}{permissions} that the caller has on an Entity.
\item \code{\link[=RecordSet_synGetSchema]{synGetSchema}(instance, synapse_client=NULL)}: Get the JSON schema bound to the entity.
\item \code{\link[=RecordSet_synGetSchemaDerivedKeys]{synGetSchemaDerivedKeys}(instance, synapse_client=NULL)}: Retrieve derived JSON schema keys for the entity.
\item \code{\link[=RecordSet_synListAcl]{synListAcl}(instance, recursive=FALSE, include_container_content=FALSE, target_entity_types=NULL, log_tree=FALSE, synapse_client=NULL)}: List the Access Control Lists (ACLs) for this entity and optionally its children.

This function returns the local sharing settings for the entity and optionally its children. It provides a mapping of all ACLs for the given container/entity.

\strong{Important Note:} This function returns the LOCAL sharing settings only, not the effective permissions that each Synapse User ID/Team has on the entities. More permissive permissions could be granted via a Team that the user has access to that has permissions on the entity, or through inheritance from parent entities.
\item \code{\link[=RecordSet_synSetPermissions]{synSetPermissions}(instance, principal_id=NULL, access_type=NULL, modify_benefactor=FALSE, warn_if_inherits=TRUE, overwrite=TRUE, synapse_client=NULL)}: Sets permission that a user or group has on an Entity. An Entity may have its own ACL or inherit its ACL from a benefactor.
\item \code{\link[=RecordSet_synUnbindSchema]{synUnbindSchema}(instance, synapse_client=NULL)}: Unbind the JSON schema bound to the entity.
\item \code{\link[=RecordSet_synValidateSchema]{synValidateSchema}(instance, synapse_client=NULL)}: Validate the entity against the bound JSON schema.
}
}
