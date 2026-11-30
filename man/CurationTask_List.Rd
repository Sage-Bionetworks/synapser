\name{synList}
\alias{CurationTask_synList}
\docType{methods}
\title{
CurationTask :  list
}
\description{
Retrieve the CurationTasks for a project, yielding them as they become available.
}
\usage{
synList(cls, project_id, assigned_to_me=NULL, assignee_ids=NULL, state_filter=NULL, synapse_client=NULL)
}
\arguments{
\item{cls}{(CurationTask) The CurationTask class (or an existing CurationTask instance) to dispatch this call to.}
\item{project_id}{(character) The synId of the project.}
\item{assigned_to_me}{(Optional[logical]) When \code{TRUE}, only return tasks assigned to the current user. Cannot be combined with \code{assignee_ids}. \code{FALSE} does not mean "tasks not assigned to me". Defaults to \code{NULL}.}
\item{assignee_ids}{(Optional[list[character]]) Optional list of principal IDs (users or teams) to filter tasks by assignee, e.g. \code{list("123456")}. Cannot be combined with \code{assigned_to_me = TRUE}. Passing an empty list raises an error; pass \code{NULL} to return tasks for any assignee. Defaults to \code{NULL}.}
\item{state_filter}{(Optional[list[character]]) Optional list of exact-case task state strings to filter tasks by their current state, e.g. \code{list("IN_PROGRESS")}. Valid states are \code{"NOT_STARTED"}, \code{"IN_PROGRESS"}, \code{"EXECUTING"}, \code{"IN_REVIEW"}, \code{"COMPLETED"} and \code{"CANCELED"} (see \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/curation/TaskState.html}{TaskState}). Defaults to \code{NULL} (all states returned). Passing an empty list raises an error; pass \code{NULL} to return tasks in any state.}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
A \code{GeneratorWrapper} object that yields \code{\link{CurationTask}} instances as they are retrieved from the API. Use \code{as.list()} to materialize all results into a list, or \code{nextElem()} to retrieve one \code{\link{CurationTask}} instance at a time.
}
\section{Errors}{
- An error is raised if \code{state_filter} is an empty list.\cr
- An error is raised if \code{assignee_ids} is an empty list.\cr
- An error is raised if \code{assigned_to_me} is \code{TRUE} and \code{assignee_ids} is also provided.\cr
- An error is raised if any value in \code{state_filter} is not an exact-case string
  matching a valid task state (e.g., \code{"IN_PROGRESS"}).
}
\note{
Argument validation runs when results are first retrieved from the returned
\code{GeneratorWrapper} (e.g. by \code{as.list()}), not at the point where
\code{synList()} is called.
}
\examples{
\dontrun{
## Example 1: List all curation tasks in a project
    library(synapser)
    synLogin()

    # List all curation tasks in the project
    tasks = synList(CurationTask, project_id = "syn9876543")
    for (task in as.list(tasks)) {
        print(sprintf("Task ID: \%s", task$task_id))
        print(sprintf("Data Type: \%s", task$data_type))
        print(sprintf("Instructions: \%s", task$instructions))
        print("---")
    }

## Example 2: List only curation tasks assigned to the current user
    library(synapser)
    synLogin()

    tasks = synList(CurationTask, project_id = "syn9876543", assigned_to_me = TRUE)
    for (task in as.list(tasks)) {
        print(sprintf("Task ID: \%s", task$task_id))
        print(sprintf("Data Type: \%s", task$data_type))
        print("---")
    }

## Example 3: List only in-progress curation tasks
    # state_filter accepts strings matching the task state names exactly.
    library(synapser)
    synLogin()

    tasks = synList(
        CurationTask,
        project_id = "syn9876543",
        state_filter = list("IN_PROGRESS")
    )
    for (task in as.list(tasks)) {
        print(sprintf("Task ID: \%s", task$task_id))
        print(sprintf("Data Type: \%s", task$data_type))
        print("---")
    }
}
}
\keyword{CurationTask}
