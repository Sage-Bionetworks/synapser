%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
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
\item{instance}{(FormGroup) The FormGroup instance to operate on.}
\item{filter_by_state}{(Optional[list[str]]) Optional list of StateEnum to filter the results. When as_reviewer=False (default), valid values are: - waiting_for_submission - submitted_waiting_for_review - accepted - rejected\cr
\cr
When as_reviewer=True, valid values are: - submitted_waiting_for_review - accepted - rejected Note: waiting_for_submission is NOT allowed when as_reviewer=True.}
\item{synapse_client}{(Optional[ForwardRef('Synapse')]) The Synapse client to use for the request.}
\item{as_reviewer}{(bool) If True, uses the reviewer endpoint (requires READ_PRIVATE_SUBMISSION permission). If False (default), lists only FormData owned by the caller.}
}
\value{
FormData objects matching the request.
}
\section{Errors}{
ValueError: If group_id is not set or filter_by_state contains invalid values.
}
\examples{
\dontrun{
## Example 1: List your own form data

from synapseclient.models import FormGroup
from synapseclient import Synapse

syn = Synapse()
syn.login()

form_group = FormGroup(name="test").create_or_get()

list_data = form_group.list(filter_by_state=["waiting_for_submission"], as_reviewer=False)

for form_data in list_data:
    print(f"FormData ID: {form_data.form_data_id}, State: {form_data.submission_status.state.value}")

## Example 2: List all form data as a reviewer

from synapseclient.models import FormGroup
from synapseclient import Synapse

syn = Synapse()
syn.login()

form_group = FormGroup(name="test").create_or_get()

list_data = form_group.list(as_reviewer=True)

for form_data in list_data:
    print(f"FormData ID: {form_data.form_data_id}, State: {form_data.submission_status.state.value}")
}
}
\keyword{FormGroup}
