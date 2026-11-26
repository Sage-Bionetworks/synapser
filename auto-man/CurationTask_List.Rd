%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synList}
\alias{CurationTask_synList}
\docType{methods}
\title{
CurationTask :  list
}
\description{
Generator that yields CurationTasks for a project as they become available.
}
\usage{
synList(cls, project_id, assigned_to_me=NULL, assignee_ids=NULL, state_filter=NULL, synapse_client=NULL)
}
\arguments{
\item{cls}{(CurationTask) The CurationTask class (or an existing CurationTask instance) to dispatch this call to.}
\item{project_id}{(str) The synId of the project.}
\item{assigned_to_me}{(Optional[bool]) When True, only return tasks assigned to the current user. Cannot be combined with assignee_ids. False does not mean "tasks not assigned to me". Defaults to None.}
\item{assignee_ids}{(Optional[list[str]]) Optional list of principal IDs (users or teams) to filter tasks by assignee. Cannot be combined with assigned_to_me=True. Passing an empty list raises a ValueError; pass None to return tasks for any assignee. Defaults to None.}
\item{state_filter}{(Optional[list[Union[ForwardRef('TaskState'), str]]]) Optional list of TaskState values or exact-case strings to filter tasks by their current state (e.g., "IN_PROGRESS"). Defaults to None (all states returned). Passing an empty list raises a ValueError; pass None to return tasks in any state.}
\item{synapse_client}{(Optional[Synapse]) If not passed in and caching was not disabled by Synapse.allow_client_caching(False) this will use the last created instance from the Synapse class constructor.}
}
\value{
CurationTask objects as they are retrieved from the API.
}
\section{Errors}{
ValueError: If state_filter is an empty list.
    ValueError: If assignee_ids is an empty list.
    ValueError: If assigned_to_me is True and assignee_ids is also provided.
    ValueError: If any value in state_filter is not a TaskState member or
        an exact-case string matching a TaskState value (e.g., "IN_PROGRESS").
}
\note{
Due to generator semantics, argument validation runs on the first
    iteration of the generator, not at the point where list() is called.
}
\examples{
\dontrun{
## Example 1: List all curation tasks in a project

    from synapseclient import Synapse
    from synapseclient.models import CurationTask

    syn = Synapse()
    syn.login()

    # List all curation tasks in the project
    for task in CurationTask.list(project_id="syn9876543"):
        print(f"Task ID: {task.task_id}")
        print(f"Data Type: {task.data_type}")
        print(f"Instructions: {task.instructions}")
        print("---")

## Example 2: List only curation tasks assigned to the current user

    from synapseclient import Synapse
    from synapseclient.models import CurationTask

    syn = Synapse()
    syn.login()

    for task in CurationTask.list(project_id="syn9876543", assigned_to_me=True):
        print(f"Task ID: {task.task_id}")
        print(f"Data Type: {task.data_type}")
        print("---")

## Example 3: List only in-progress curation tasks

    from synapseclient import Synapse
    from synapseclient.models import CurationTask, TaskState

    syn = Synapse()
    syn.login()

    for task in CurationTask.list(
        project_id="syn9876543",
        state_filter=[TaskState.IN_PROGRESS],
    ):
        print(f"Task ID: {task.task_id}")
        print(f"Data Type: {task.data_type}")
        print("---")

## Example 4: List only in-progress curation tasks using a string state filter

    # state_filter also accepts plain strings matching TaskState names exactly.

    from synapseclient import Synapse
    from synapseclient.models import CurationTask

    syn = Synapse()
    syn.login()

    for task in CurationTask.list(
        project_id="syn9876543",
        state_filter=["IN_PROGRESS"],
    ):
        print(f"Task ID: {task.task_id}")
        print(f"Data Type: {task.data_type}")
        print("---")
}
}
\keyword{CurationTask}
