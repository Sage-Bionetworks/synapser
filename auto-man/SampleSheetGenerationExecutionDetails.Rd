%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{SampleSheetGenerationExecutionDetails}
\alias{SampleSheetGenerationExecutionDetails}
\docType{class}
\title{
SampleSheetGenerationExecutionDetails
}
\format{An S3-style class object.}
\description{
Execution details for a curation task that generates a sample sheet. Used with
the task's SampleSheetGenerationExecutionProperties.

<https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/curation/execution/SampleSheetGenerationExecutionDetails.html>
}
\usage{
SampleSheetGenerationExecutionDetails(async_job_id=NULL, started_by=NULL, started_on=NULL, error_message=NULL, error_details=NULL)
}
\arguments{
\item{async_job_id}{(UnionType[str, NoneType]) The ID of the async job currently executing this task. Set when execution starts; cleared on completion or failure.}
\item{started_by}{(UnionType[str, NoneType]) The principal ID of the user who started the execution.}
\item{started_on}{(UnionType[str, NoneType]) When the execution was started.}
\item{error_message}{(UnionType[str, NoneType]) If execution failed, the error description.}
\item{error_details}{(UnionType[str, NoneType]) If execution failed, additional error details.}
}
\value{
NULL
}
\section{Methods}{
\itemize{
\item \code{SampleSheetGenerationExecutionDetails(async_job_id=NULL, started_by=NULL, started_on=NULL, error_message=NULL, error_details=NULL)}: Constructor for \code{\link{SampleSheetGenerationExecutionDetails}}
}
}

