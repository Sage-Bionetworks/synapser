\name{FormGroup}
\alias{FormGroup}
\docType{class}
\title{
FormGroup
}
\format{An S3-style class object.}
\description{
Represents a \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/form/FormGroup.html}{Synapse FormGroup}, a named group that manages a collection of \code{\link{FormData}} submissions.
}
\usage{
FormGroup(group_id=NULL, name=NULL, created_by=NULL, created_on=NULL)
}
\arguments{
\item{group_id}{(Optional[character]) Unique identifier provided by the system.}
\item{name}{(Optional[character]) Unique name for the group provided by the caller.}
\item{created_by}{(Optional[character]) ID of the user that created this group.}
\item{created_on}{(Optional[character]) The date this object was originally created.}
}
\value{
NULL
}
\section{Methods}{
\itemize{
\item \code{FormGroup(group_id=NULL, name=NULL, created_by=NULL, created_on=NULL)}: Constructor for \code{\link{FormGroup}}
\item \code{\link[=FormGroup_synCreateOrGet]{synCreateOrGet}(instance, synapse_client=NULL)}: Create or get a FormGroup with the provided name. This method is idempotent. If a group with the provided name already exists and the caller has \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/ACCESS_TYPE.html}{READ} permission, the existing FormGroup will be returned.
\item \code{\link[=FormGroup_synList]{synList}(instance, filter_by_state=NULL, synapse_client=NULL, as_reviewer=FALSE)}: List FormData objects in a FormGroup.
}
}
