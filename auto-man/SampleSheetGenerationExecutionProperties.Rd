%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{SampleSheetGenerationExecutionProperties}
\alias{SampleSheetGenerationExecutionProperties}
\docType{class}
\title{
SampleSheetGenerationExecutionProperties
}
\format{An S3-style class object.}
\description{
A CurationTaskProperties for a task that generates a sample sheet from the
annotations of an existing file-based curation task.

Represents a \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/curation/execution/SampleSheetGenerationExecutionProperties.html}{Synapse SampleSheetGenerationExecutionProperties}.
}
\usage{
SampleSheetGenerationExecutionProperties(input_task_id=NULL, destination_task_id=NULL)
}
\arguments{
\item{input_task_id}{(UnionType[int, NoneType]) The ID of the file-based CurationTask (with FileBasedMetadataTaskProperties) whose FileView provides the source annotations.}
\item{destination_task_id}{(UnionType[int, NoneType]) The ID of the record-based CurationTask whose RecordSet will receive the generated sample sheet as a new version. The JSON Schema bound to that RecordSet establishes the target sample sheet format.}
}
\value{
NULL
}
\section{Methods}{
\itemize{
\item \code{SampleSheetGenerationExecutionProperties(input_task_id=NULL, destination_task_id=NULL)}: Constructor for \code{\link{SampleSheetGenerationExecutionProperties}}
}
}

