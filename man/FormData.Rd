\name{FormData}
\alias{FormData}
\docType{class}
\title{
FormData
}
\format{An S3-style class object.}
\description{
Represents a \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/form/FormData.html}{Synapse FormData} object, a named data submission managed by a \code{\link{FormGroup}}.
}
\usage{
FormData(form_data_id=NULL, etag=NULL, group_id=NULL, name=NULL, created_by=NULL, created_on=NULL, modified_on=NULL, data_file_handle_id=NULL, submission_status=NULL)
}
\arguments{
\item{form_data_id}{(Optional[character]) The system issued identifier that uniquely identifies this object.}
\item{etag}{(Optional[character]) Will change whenever there is a change to this data or its status.}
\item{group_id}{(Optional[character]) The identifier of the group that manages this data. Required.}
\item{name}{(Optional[character]) User provided name for this submission. Required.}
\item{created_by}{(Optional[character]) ID of the user that created this object.}
\item{created_on}{(Optional[character]) The date this object was originally created.}
\item{modified_on}{(Optional[character]) The date this object was last modified.}
\item{data_file_handle_id}{(Optional[character]) The identifier of the data FileHandle for this object.}
\item{submission_status}{(Optional[FormSubmissionStatus]) The status of a submitted FormData object, set by Synapse. Its fields, read with \code{$}, are \code{submitted_on}, \code{reviewed_on}, \code{reviewed_by}, \code{state} (one of \code{"WAITING_FOR_SUBMISSION"}, \code{"SUBMITTED_WAITING_FOR_REVIEW"}, \code{"ACCEPTED"} or \code{"REJECTED"}) and \code{rejection_message}.}
}
\value{
NULL
}
\section{Methods}{
\itemize{
\item \code{FormData(form_data_id=NULL, etag=NULL, group_id=NULL, name=NULL, created_by=NULL, created_on=NULL, modified_on=NULL, data_file_handle_id=NULL, submission_status=NULL)}: Constructor for \code{\link{FormData}}
\item \code{\link[=FormData_synCreateOrGet]{synCreateOrGet}(instance, synapse_client=NULL)}: Create or get a new FormData object. The caller will own the resulting object and will have access to read, update, and delete the FormData object.
\item \code{\link[=FormData_synDownload]{synDownload}(instance, synapse_id, download_location=NULL, synapse_client=NULL)}: Download the data file associated with this FormData object.
}
}
