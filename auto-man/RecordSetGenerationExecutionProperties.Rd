%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{RecordSetGenerationExecutionProperties}
\alias{RecordSetGenerationExecutionProperties}
\docType{class}
\title{
RecordSetGenerationExecutionProperties
}
\format{An S3-style class object.}
\description{
A CurationTaskProperties for a task that transforms source files in a folder into
a CSV that is written to the RecordSet of another curation task.

Represents a \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/curation/execution/RecordSetGenerationExecutionProperties.html}{Synapse RecordSetGenerationExecutionProperties}.
}
\usage{
RecordSetGenerationExecutionProperties(folder_id=NULL, instructions=NULL, destination_task_id=NULL)
}
\arguments{
\item{folder_id}{(UnionType[str, NoneType]) The synId of a Folder providing the source FileEntities for the transformation. Limited to 20 direct-child files, each under 100 MB and in PDF, CSV, TXT, or JSON format.}
\item{instructions}{(UnionType[str, NoneType]) Free-text instructions from the data manager describing how the input files should be transformed to produce the output CSV.}
\item{destination_task_id}{(UnionType[int, NoneType]) The ID of the record-based CurationTask whose RecordSet will receive the generated CSV output as a new version.}
}
\value{
NULL
}
\section{Methods}{
\itemize{
\item \code{RecordSetGenerationExecutionProperties(folder_id=NULL, instructions=NULL, destination_task_id=NULL)}: Constructor for \code{\link{RecordSetGenerationExecutionProperties}}
}
}

