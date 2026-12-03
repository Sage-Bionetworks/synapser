\name{RecordSetGenerationExecutionDetails}
\alias{RecordSetGenerationExecutionDetails}
\docType{class}
\title{
RecordSetGenerationExecutionDetails
}
\format{An S3-style class object.}
\description{
Execution details for a curation task that generates a RecordSet from source
files. Used with the task's \code{\link{RecordSetGenerationExecutionProperties}}.

Represents a \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/curation/execution/RecordSetGenerationExecutionDetails.html}{Synapse RecordSetGenerationExecutionDetails}.

A task needs execution details before it can run. Construct them empty, as in \code{RecordSetGenerationExecutionDetails()}, attach them with \code{\link[=CurationTask_synSetExecutionDetails]{synSetExecutionDetails}()}, and Synapse populates their fields as the job runs.
}
\usage{
RecordSetGenerationExecutionDetails(async_job_id=NULL, started_by=NULL, started_on=NULL, error_message=NULL, error_details=NULL)
}
\arguments{
\item{async_job_id}{(Optional[character]) The ID of the async job currently executing this task. Set when execution starts; cleared on completion or failure.}
\item{started_by}{(Optional[character]) The principal ID of the user who started the execution.}
\item{started_on}{(Optional[character]) When the execution was started.}
\item{error_message}{(Optional[character]) If execution failed, the error description.}
\item{error_details}{(Optional[character]) If execution failed, additional error details.}
}
\value{
NULL
}
\section{Methods}{
\itemize{
\item \code{RecordSetGenerationExecutionDetails(async_job_id=NULL, started_by=NULL, started_on=NULL, error_message=NULL, error_details=NULL)}: Constructor for \code{\link{RecordSetGenerationExecutionDetails}}
}
}

