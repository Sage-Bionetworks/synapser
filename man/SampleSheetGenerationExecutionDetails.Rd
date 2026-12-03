\name{SampleSheetGenerationExecutionDetails}
\alias{SampleSheetGenerationExecutionDetails}
\docType{class}
\title{
SampleSheetGenerationExecutionDetails
}
\format{An S3-style class object.}
\description{
Execution details for a curation task that generates a sample sheet. Used with
the task's \code{\link{SampleSheetGenerationExecutionProperties}}.

Represents a \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/curation/execution/SampleSheetGenerationExecutionDetails.html}{Synapse SampleSheetGenerationExecutionDetails}.

A task needs execution details before it can run. Construct them empty, as in \code{SampleSheetGenerationExecutionDetails()}, attach them with \code{\link[=CurationTask_synSetExecutionDetails]{synSetExecutionDetails}()}, and Synapse populates their fields as the job runs.
}
\usage{
SampleSheetGenerationExecutionDetails(async_job_id=NULL, started_by=NULL, started_on=NULL, error_message=NULL, error_details=NULL)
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
\item \code{SampleSheetGenerationExecutionDetails(async_job_id=NULL, started_by=NULL, started_on=NULL, error_message=NULL, error_details=NULL)}: Constructor for \code{\link{SampleSheetGenerationExecutionDetails}}
}
}

