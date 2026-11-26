%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{FormData}
\alias{FormData}
\docType{class}
\title{
FormData
}
\format{An S3-style class object.}
\description{
Dataclass representing a FormData.
}
\usage{
FormData(form_data_id=NULL, etag=NULL, group_id=NULL, name=NULL, created_by=NULL, created_on=NULL, modified_on=NULL, data_file_handle_id=NULL, submission_status=NULL)
}
\arguments{
\item{form_data_id}{}
\item{etag}{}
\item{group_id}{}
\item{name}{}
\item{created_by}{}
\item{created_on}{}
\item{modified_on}{}
\item{data_file_handle_id}{}
\item{submission_status}{}
}
\value{
NULL
}
\section{Methods}{
\itemize{
\item \code{FormData(form_data_id=NULL, etag=NULL, group_id=NULL, name=NULL, created_by=NULL, created_on=NULL, modified_on=NULL, data_file_handle_id=NULL, submission_status=NULL)}: Constructor for \code{\link{FormData}}
\item \code{synCreateOrGet(instance, synapse_client=NULL)}: Create or get a new FormData object. The caller will own the resulting object and will have access to read, update, and delete the FormData object.
\item \code{synDownload(instance, synapse_id, download_location=NULL, synapse_client=NULL)}: Download the data file associated with this FormData object.
}
}

