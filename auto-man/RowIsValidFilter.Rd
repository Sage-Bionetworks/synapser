%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{RowIsValidFilter}
\alias{RowIsValidFilter}
\docType{class}
\title{
RowIsValidFilter
}
\format{An S3-style class object.}
\description{
Use this filter for simple requests to find all 'valid' or 'invalid' rows
based on their overall validation status.

<https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/grid/query/RowIsValidFilter.html>
}
\usage{
RowIsValidFilter(value=NULL)
}
\arguments{
\item{value}{(Optional[bool]) Set to true to find rows that are valid according to the schema. Set to false to find rows that are invalid and have validation errors.}
}
\value{
NULL
}
\section{Methods}{
\itemize{
\item \code{RowIsValidFilter(value=NULL)}: Constructor for \code{\link{RowIsValidFilter}}
}
}

