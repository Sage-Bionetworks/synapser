%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{FileBasedMetadataTaskProperties}
\alias{FileBasedMetadataTaskProperties}
\docType{class}
\title{
FileBasedMetadataTaskProperties
}
\format{An S3-style class object.}
\description{
A CurationTaskProperties for file-based data, describing where data is uploaded
and a view which contains the annotations.

Represents a \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/curation/metadata/FileBasedMetadataTaskProperties.html}{Synapse FileBasedMetadataTaskProperties}.
}
\usage{
FileBasedMetadataTaskProperties(upload_folder_id=NULL, file_view_id=NULL, suggested_authorization_mode=NULL, collaborator_principal_ids=NULL)
}
\arguments{
\item{upload_folder_id}{(UnionType[str, NoneType]) The synId of the folder where data files of this type are to be uploaded}
\item{file_view_id}{(UnionType[str, NoneType]) The synId of the FileView that shows all data of this type}
\item{suggested_authorization_mode}{(UnionType[AuthorizationMode, str, NoneType]) Recommends who is allowed to access the curation grid session that a client opens for this task. The value is stored on the task as a suggestion; the client applies it when it creates a new session. Choose from SESSION_OWNER (only the person or team who owns the session can access it) or SOURCE_BENEFACTOR (anyone with EDIT permission on the data being curated can access the session). When omitted (None, the default), no recommendation is stored and clients fall back to their usual behavior.}
\item{collaborator_principal_ids}{(UnionType[list[str], NoneType]) Not actively used at this time. The set of principal IDs that should collaborate on the grid session. Used to set the owner(s) of a linked GridSession when suggested_authorization_mode is SESSION_OWNER.}
}
\value{
NULL
}
\section{Methods}{
\itemize{
\item \code{FileBasedMetadataTaskProperties(upload_folder_id=NULL, file_view_id=NULL, suggested_authorization_mode=NULL, collaborator_principal_ids=NULL)}: Constructor for \code{\link{FileBasedMetadataTaskProperties}}
}
}

