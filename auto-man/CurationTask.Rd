%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{CurationTask}
\alias{CurationTask}
\docType{class}
\title{
CurationTask
}
\format{An S3-style class object.}
\description{
The CurationTask provides instructions for a Data Contributor on how data or metadata
of a specific type should be both added to a project and curated.

Represents a \href{https://rest-docs.synapse.org/org/sagebionetworks/repo/model/curation/CurationTask.html}{Synapse CurationTask}.
}
\usage{
CurationTask(task_id=NULL, data_type=NULL, project_id=NULL, instructions=NULL, task_properties=NULL, etag=NULL, created_on=NULL, modified_on=NULL, created_by=NULL, modified_by=NULL, assignee_principal_id=NULL)
}
\arguments{
\item{task_id}{(Optional[int]) The unique identifier issued to this task when it was created}
\item{data_type}{(Optional[str]) Will match the data type that a contributor plans to contribute}
\item{project_id}{(Optional[str]) The synId of the project}
\item{instructions}{(Optional[str]) Instructions to the data contributor}
\item{task_properties}{(Optional[CurationTaskProperties]) The properties of a CurationTask. This can be FileBasedMetadataTaskProperties, RecordBasedMetadataTaskProperties, SampleSheetGenerationExecutionProperties, or RecordSetGenerationExecutionProperties.}
\item{etag}{(Optional[str]) Synapse employs an Optimistic Concurrency Control (OCC) scheme to handle concurrent updates. Since the E-Tag changes every time an entity is updated it is used to detect when a client's current representation of an entity is out-of-date.}
\item{created_on}{(Optional[str]) (Read Only) The date this task was created}
\item{modified_on}{(Optional[str]) (Read Only) The date this task was last modified}
\item{created_by}{(Optional[str]) (Read Only) The ID of the user that created this task}
\item{modified_by}{(Optional[str]) (Read Only) The ID of the user that last modified this task}
\item{assignee_principal_id}{}
}
\value{
NULL
}
\examples{
\dontrun{
## Complete curation task workflow

    from synapseclient import Synapse
    from synapseclient.models import CurationTask, FileBasedMetadataTaskProperties

    syn = Synapse()
    syn.login()

    # Create a new file-based curation task
    file_properties = FileBasedMetadataTaskProperties(
        upload_folder_id="syn1234567",
        file_view_id="syn2345678"
    )

    task = CurationTask(
        project_id="syn9876543",
        data_type="genomics_data",
        instructions="Upload your genomics files and complete metadata",
        task_properties=file_properties
    )
    task = task.store()
    print(f"Created task: {task.task_id}")

    # Later, retrieve and update the task
    existing_task = CurationTask(task_id=task.task_id).get()
    existing_task.instructions = "Updated instructions with new requirements"
    existing_task.store()

    # List all tasks in the project
    for project_task in CurationTask.list(project_id="syn9876543"):
        print(f"Task: {project_task.data_type} - {project_task.task_id}")
}
}
\section{Methods}{
\itemize{
\item \code{CurationTask(task_id=NULL, data_type=NULL, project_id=NULL, instructions=NULL, task_properties=NULL, etag=NULL, created_on=NULL, modified_on=NULL, created_by=NULL, modified_by=NULL, assignee_principal_id=NULL)}: Constructor for \code{\link{CurationTask}}
\item \code{synCreateGridSession(instance, owner_principal_id=NULL, timeout=120L, synapse_client=NULL)}: Create a new Grid session for this CurationTask and set it as the active session.\cr
\cr
Picks the Grid seed from this task's task_properties:\cr
\cr
- RecordBasedMetadataTaskProperties uses record_set_id\cr
- FileBasedMetadataTaskProperties uses an initial_query that selects from\cr
  the file_view_id\cr
\cr
Always creates a new Grid session. To attach an existing session to a task,\cr
use set_active_grid_session_async instead.\cr
\cr
The new session is created with the task's suggested_authorization_mode\cr
(from task_properties), which the server uses to determine access:\cr
\cr
- SESSION_OWNER: access is limited to the session owner (owner_principal_id,\cr
  or the caller when not provided) and their team.\cr
- SOURCE_BENEFACTOR: access is inherited from the benefactor of the source\cr
  entity (anyone with EDIT rights).\cr
- Unset (legacy): the caller becomes the owner.\cr
\cr
After the Grid is created, updates the CurationTaskStatus to point its\cr
active_session_id at the new session. If that update fails for any reason,\cr
the newly created Grid is deleted on a best-effort basis and the original\cr
exception is re-raised.
\item \code{synDelete(instance, delete_source=FALSE, synapse_client=NULL)}: Deletes a CurationTask from Synapse.
\item \code{synExecute(instance, timeout=120L, synapse_client=NULL)}: Run the automated computation for this CurationTask and wait for it to finish.\cr
\cr
The task must be in the NOT_STARTED state and its status must carry execution\cr
details that support automated execution, such as\cr
SampleSheetGenerationExecutionDetails or RecordSetGenerationExecutionDetails.\cr
The computation itself is described by the task's task_properties, either\cr
SampleSheetGenerationExecutionProperties or\cr
RecordSetGenerationExecutionProperties.\cr
\cr
A newly created task has no execution details, and Synapse will not dispatch\cr
it until they are set. Attach empty details of the matching type with\cr
set_execution_details once, before the first run:\cr
\cr
    task.set_execution_details(\cr
        execution_details=RecordSetGenerationExecutionDetails()\cr
    )\cr
\cr
The caller must be the assignee of the task or have UPDATE access on the\cr
task's project.
\item \code{synGet(instance, synapse_client=NULL)}: Gets a CurationTask from Synapse by ID.
\item \code{synGetStatus(instance, synapse_client=NULL)}: Gets the status of this CurationTask from Synapse.
\item \code{synList(cls, project_id, assigned_to_me=NULL, assignee_ids=NULL, state_filter=NULL, synapse_client=NULL)}: Generator that yields CurationTasks for a project as they become available.
\item \code{synSetActiveGridSession(instance, active_session_id, synapse_client=NULL)}: Set the active grid session on this CurationTask's status by replacing\cr
execution_details with a GridExecutionDetails carrying the given session id.
\item \code{synSetExecutionDetails(instance, execution_details, synapse_client=NULL)}: Replace the execution details on this CurationTask's status.\cr
\cr
Fetches the current CurationTaskStatus first so the update carries a fresh\cr
etag, then writes back the given execution details. Does not transition the\cr
task state.\cr
\cr
A compute task needs this before it can run: a newly created task has no\cr
execution details, and Synapse will not dispatch one without details that\cr
support automated execution. Pass empty details of the type matching the\cr
task's properties, such as SampleSheetGenerationExecutionDetails or\cr
RecordSetGenerationExecutionDetails, and Synapse populates their fields as\cr
the job runs.
\item \code{synSetTaskState(instance, state, synapse_client=NULL)}: Set the state on this CurationTask's status.\cr
\cr
Does not modify execution_details. Fetches the current CurationTaskStatus\cr
first so the update carries a fresh etag.
\item \code{synSynchronizeActiveGridSession(instance, sync_type, synapse_client=NULL)}: Synchronize this task's active grid session against its source entity.\cr
\cr
If task_properties is not yet populated on this object, it is fetched\cr
from Synapse first. If the task has no active grid session, a warning\cr
is logged and None is returned; no new grid session is created.\cr
\cr
\code{sync_type} is always required, for both task types. FileBasedMetadataTaskProperties\cr
tasks always perform a SyncType.PULL_PUSH regardless of the value passed in.
\item \code{synUpdateStatus(instance, curation_task_status, synapse_client=NULL)}: Updates the status of this CurationTask on Synapse.
}
}

