%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{FormGroup}
\alias{FormGroup}
\docType{class}
\title{
FormGroup
}
\format{An S3-style class object.}
\description{
Dataclass representing a FormGroup.
}
\usage{
FormGroup(group_id=NULL, name=NULL, created_by=NULL, created_on=NULL)
}
\arguments{
\item{group_id}{}
\item{name}{}
\item{created_by}{}
\item{created_on}{}
}
\value{
NULL
}
\section{Methods}{
\itemize{
\item \code{FormGroup(group_id=NULL, name=NULL, created_by=NULL, created_on=NULL)}: Constructor for \code{\link{FormGroup}}
\item \code{synCreateOrGet(instance, synapse_client=NULL)}: Create or get a FormGroup with the provided name. This method is idempotent. If a group with the provided name already exists and the caller has ACCESS_TYPE.READ permission the existing FormGroup will be returned.
\item \code{synList(instance, filter_by_state=NULL, synapse_client=NULL, as_reviewer=FALSE)}: List FormData objects in a FormGroup.
}
}

