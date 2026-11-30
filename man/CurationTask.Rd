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

Represents a \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/curation/CurationTask.html}{Synapse CurationTask}.
}
\usage{
CurationTask(task_id=NULL, data_type=NULL, project_id=NULL, instructions=NULL, task_properties=NULL, etag=NULL, created_on=NULL, modified_on=NULL, created_by=NULL, modified_by=NULL, assignee_principal_id=NULL)
}
\arguments{
\item{task_id}{(Optional[integer]) The unique identifier issued to this task when it was created}
\item{data_type}{(Optional[character]) Will match the data type that a contributor plans to contribute. The data type must be unique within a project.}
\item{project_id}{(Optional[character]) The synId of the project}
\item{instructions}{(Optional[character]) Instructions to the data contributor}
\item{task_properties}{(Optional[CurationTaskProperties]) The properties of a CurationTask. This can be \code{\link{FileBasedMetadataTaskProperties}}, \code{\link{RecordBasedMetadataTaskProperties}}, \code{\link{SampleSheetGenerationExecutionProperties}}, or \code{\link{RecordSetGenerationExecutionProperties}}.}
\item{etag}{(Optional[character]) Synapse employs an Optimistic Concurrency Control (OCC) scheme to handle concurrent updates. Since the E-Tag changes every time an entity is updated it is used to detect when a client's current representation of an entity is out-of-date.}
\item{created_on}{(Optional[character]) (Read Only) The date this task was created}
\item{modified_on}{(Optional[character]) (Read Only) The date this task was last modified}
\item{created_by}{(Optional[character]) (Read Only) The ID of the user that created this task}
\item{modified_by}{(Optional[character]) (Read Only) The ID of the user that last modified this task}
\item{assignee_principal_id}{(Optional[character]) The principal ID of the user or team assigned to this task. \code{NULL} if unassigned. For metadata tasks, determines the owner of the grid session. Team members can all join grid sessions owned by their team, while user-owned grid sessions are restricted to that user only.}
}
\value{
NULL
}
\examples{
\dontrun{
## Example 1: Complete curation task workflow
    library(synapser)
    synLogin()

    # Create a new file-based curation task
    file_properties = FileBasedMetadataTaskProperties(
        upload_folder_id = "syn1234567",
        file_view_id = "syn2345678"
    )

    task = CurationTask(
        project_id = "syn9876543",
        data_type = "genomics_data",
        instructions = "Upload your genomics files and complete metadata",
        task_properties = file_properties
    )
    task = task |> synStore()
    print(sprintf("Created task: \%s", task$task_id))

    # Later, retrieve and update the task
    existing_task = CurationTask(task_id = task$task_id) |> synGet()
    existing_task$instructions = "Updated instructions with new requirements"
    existing_task |> synStore()

    # List all tasks in the project
    tasks = synList(CurationTask, project_id = "syn9876543")
    for (project_task in as.list(tasks)) {
        print(sprintf("Task: \%s - \%s", project_task$data_type, project_task$task_id))
    }

## Example 2: Get a curation task by ID
    library(synapser)
    synLogin()

    task = CurationTask(task_id = 123L) |> synGet()
    print(sprintf("Data type: \%s", task$data_type))
    print(sprintf("Instructions: \%s", task$instructions))

## Example 3: Delete a curation task
    library(synapser)
    synLogin()

    task = CurationTask(task_id = 123L)
    task |> synDelete()
    print("Task deleted successfully")

## Example 4: Delete a curation task and its associated data source
    # Also deletes the task's EntityView (file-based task) or RecordSet
    # (record-based task).
    library(synapser)
    synLogin()

    task = CurationTask(task_id = 123L)
    task |> synDelete(delete_source = TRUE)
    print("Task and record set deleted successfully")
}
}
\section{Methods}{
\itemize{
\item \code{CurationTask(task_id=NULL, data_type=NULL, project_id=NULL, instructions=NULL, task_properties=NULL, etag=NULL, created_on=NULL, modified_on=NULL, created_by=NULL, modified_by=NULL, assignee_principal_id=NULL)}: Constructor for \code{\link{CurationTask}}
\item \code{\link[=CurationTask_synCreateGridSession]{synCreateGridSession}(instance, owner_principal_id=NULL, timeout=120L, synapse_client=NULL)}: Create a new Grid session for this CurationTask and set it as the active session.

Picks the Grid seed from this task's \code{task_properties}:

- \code{\link{RecordBasedMetadataTaskProperties}} uses \code{record_set_id}\cr
- \code{\link{FileBasedMetadataTaskProperties}} uses an initial query that selects from
  the \code{file_view_id}

Always creates a new Grid session. To attach an existing session to a task,
use \code{\link[=CurationTask_synSetActiveGridSession]{synSetActiveGridSession}()} instead.

The new session is created with the task's \code{suggested_authorization_mode}
(from \code{task_properties}), which the server uses to determine access:

- \code{"SESSION_OWNER"}: access is limited to the session owner (\code{owner_principal_id},
  or the caller when not provided) and their team.\cr
- \code{"SOURCE_BENEFACTOR"}: access is inherited from the benefactor of the source
  entity (anyone with EDIT rights).\cr
- Unset (legacy): the caller becomes the owner.

After the Grid is created, updates the CurationTaskStatus to point its
\code{active_session_id} at the new session. If that update fails for any reason,
the newly created Grid is deleted on a best-effort basis and the original
error is re-raised.
\item \code{\link[=synDelete]{synDelete}(instance, delete_source=FALSE, synapse_client=NULL)}: Deletes a CurationTask from Synapse. If \code{delete_source} is \code{TRUE}, the associated source data (the EntityView of a file-based task or the RecordSet of a record-based task) is also deleted. A compute task has no source of its own, so passing \code{TRUE} for one raises an error. An error is also raised if the task has no \code{task_id}.
\item \code{\link[=CurationTask_synExecute]{synExecute}(instance, timeout=120L, synapse_client=NULL)}: Run the automated computation for this CurationTask and wait for it to finish.

The task must be in the \code{"NOT_STARTED"} state and its status must carry execution
details that support automated execution, such as
\code{\link{SampleSheetGenerationExecutionDetails}} or \code{\link{RecordSetGenerationExecutionDetails}}.
The computation itself is described by the task's \code{task_properties}, either
\code{\link{SampleSheetGenerationExecutionProperties}} or
\code{\link{RecordSetGenerationExecutionProperties}}.

A newly created task has no execution details, and Synapse will not dispatch
it until they are set. Attach empty details of the matching type with
\code{\link[=CurationTask_synSetExecutionDetails]{synSetExecutionDetails}()} once, before the first run:

\preformatted{task |> synSetExecutionDetails(
    execution_details = RecordSetGenerationExecutionDetails()
)}

The caller must be the assignee of the task or have UPDATE access on the
task's project.
\item \code{\link[=CurationTask_synGetStatus]{synGetStatus}(instance, synapse_client=NULL)}: Gets the status of this CurationTask from Synapse.
\item \code{\link[=CurationTask_synList]{synList}(cls, project_id, assigned_to_me=NULL, assignee_ids=NULL, state_filter=NULL, synapse_client=NULL)}: Returns a \code{GeneratorWrapper} that yields CurationTasks for a project as they become available.
\item \code{\link[=CurationTask_synSetActiveGridSession]{synSetActiveGridSession}(instance, active_session_id, synapse_client=NULL)}: Set the active grid session on this CurationTask's status by replacing
\code{execution_details} with a GridExecutionDetails carrying the given session id.
\item \code{\link[=CurationTask_synSetExecutionDetails]{synSetExecutionDetails}(instance, execution_details, synapse_client=NULL)}: Replace the execution details on this CurationTask's status.

Fetches the current CurationTaskStatus first so the update carries a fresh
etag, then writes back the given execution details. Does not transition the
task state.

A compute task needs this before it can run: a newly created task has no
execution details, and Synapse will not dispatch one without details that
support automated execution. Pass empty details of the type matching the
task's properties, such as \code{\link{SampleSheetGenerationExecutionDetails}} or
\code{\link{RecordSetGenerationExecutionDetails}}, and Synapse populates their fields as
the job runs.
\item \code{\link[=CurationTask_synSetTaskState]{synSetTaskState}(instance, state, synapse_client=NULL)}: Set the state on this CurationTask's status.

Does not modify \code{execution_details}. Fetches the current CurationTaskStatus
first so the update carries a fresh etag.
\item \code{\link[=CurationTask_synSynchronizeActiveGridSession]{synSynchronizeActiveGridSession}(instance, sync_type, synapse_client=NULL)}: Synchronize this task's active grid session against its source entity.

If \code{task_properties} is not yet populated on this object, it is fetched
from Synapse first. If the task has no active grid session, a warning
is logged and \code{NULL} is returned; no new grid session is created.

\code{sync_type} is always required, for both task types. \code{\link{FileBasedMetadataTaskProperties}}
tasks always perform a \code{"PULL_PUSH"} synchronization regardless of the value passed in.
\item \code{\link[=CurationTask_synUpdateStatus]{synUpdateStatus}(instance, curation_task_status, synapse_client=NULL)}: Updates the status of this CurationTask on Synapse.
}
}
