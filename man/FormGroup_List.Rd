\name{synList}
\alias{FormGroup_synList}
\docType{methods}
\title{
FormGroup :  list
}
\description{
List FormData objects in a FormGroup.
}
\usage{
synList(instance, filter_by_state=NULL, synapse_client=NULL, as_reviewer=FALSE)
}
\arguments{
\item{instance}{(FormGroup) The FormGroup instance to operate on. Its \code{group_id} must be set, for example by first calling \code{\link[=FormGroup_synCreateOrGet]{synCreateOrGet}()}.}
\item{filter_by_state}{(Optional[list[character]]) Optional list of submission states to filter the results. Pass it as an R \code{list()} (e.g. \code{list("accepted")}), not a character vector: a length-one vector is passed to Python as a single string rather than a list. If \code{NULL}, all states valid for the chosen endpoint are included.

When \code{as_reviewer = FALSE} (default), valid values are:\cr
- \code{"waiting_for_submission"}\cr
- \code{"submitted_waiting_for_review"}\cr
- \code{"accepted"}\cr
- \code{"rejected"}

When \code{as_reviewer = TRUE}, valid values are:\cr
- \code{"submitted_waiting_for_review"}\cr
- \code{"accepted"}\cr
- \code{"rejected"}

Note: \code{"waiting_for_submission"} is NOT allowed when \code{as_reviewer = TRUE}.}
\item{synapse_client}{(Optional[Synapse]) The Synapse client to use for the request. If not passed in, the last created instance from the Synapse class constructor will be used.}
\item{as_reviewer}{(logical) If \code{TRUE}, uses the reviewer endpoint (requires READ_PRIVATE_SUBMISSION permission). If \code{FALSE} (default), lists only FormData owned by the caller.}
}
\value{
A \code{GeneratorWrapper} object that yields a \code{\link{FormData}} object for each FormData matching the request. Use \code{as.list()} to materialize all results into a list, or \code{nextElem()} to retrieve one item at a time.
}
\section{Errors}{
Raises an error if \code{group_id} is not set or \code{filter_by_state} contains invalid values.
}
\examples{
\dontrun{
## Example 1: List your own form data
    library(synapser)
    synLogin()

    form_group = FormGroup(name = "test") |> synCreateOrGet()

    list_data = form_group |> synList(filter_by_state = list("waiting_for_submission"), as_reviewer = FALSE)

    for (form_data in as.list(list_data)) {
        print(sprintf("FormData ID: \%s, State: \%s", form_data$form_data_id, form_data$submission_status$state))
    }

## Example 2: List all form data as a reviewer
    form_group = FormGroup(name = "test") |> synCreateOrGet()

    list_data = form_group |> synList(as_reviewer = TRUE)

    for (form_data in as.list(list_data)) {
        print(sprintf("FormData ID: \%s, State: \%s", form_data$form_data_id, form_data$submission_status$state))
    }
}
}
\keyword{FormGroup}
