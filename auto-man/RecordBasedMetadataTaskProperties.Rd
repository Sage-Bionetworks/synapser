%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{RecordBasedMetadataTaskProperties}
\alias{RecordBasedMetadataTaskProperties}
\docType{class}
\title{
RecordBasedMetadataTaskProperties
}
\format{An S3-style class object.}
\description{
A CurationTaskProperties for record-based metadata.

Represents a \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/curation/metadata/RecordBasedMetadataTaskProperties.html}{Synapse RecordBasedMetadataTaskProperties}.
}
\usage{
RecordBasedMetadataTaskProperties(record_set_id=NULL, suggested_authorization_mode=NULL, collaborator_principal_ids=NULL)
}
\arguments{
\item{record_set_id}{(UnionType[str, NoneType]) The synId of the RecordSet that will contain all record-based metadata}
\item{suggested_authorization_mode}{(UnionType[AuthorizationMode, str, NoneType]) Recommends who is allowed to access the curation grid session that a client opens for this task. The value is stored on the task as a suggestion; the client applies it when it creates a new session. Choose from SESSION_OWNER (only the person or team who owns the session can access it) or SOURCE_BENEFACTOR (anyone with EDIT permission on the data being curated can access the session). When omitted (None, the default), no recommendation is stored and clients fall back to their usual behavior.}
\item{collaborator_principal_ids}{(UnionType[list[str], NoneType]) Not actively used at this time. The set of principal IDs that should collaborate on the grid session. Used to set the owner(s) of a linked GridSession when suggested_authorization_mode is SESSION_OWNER.}
}
\value{
NULL
}
\section{Methods}{
\itemize{
\item \code{RecordBasedMetadataTaskProperties(record_set_id=NULL, suggested_authorization_mode=NULL, collaborator_principal_ids=NULL)}: Constructor for \code{\link{RecordBasedMetadataTaskProperties}}
}
}

