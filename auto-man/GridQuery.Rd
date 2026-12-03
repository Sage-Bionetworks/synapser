%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{GridQuery}
\alias{GridQuery}
\docType{class}
\title{
GridQuery
}
\format{An S3-style class object.}
\description{
A structured grid query, expressed with JSON SelectItem and Filter objects
rather than SQL syntax.

Represents a \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/grid/query/Query.html}{Synapse Query}.
}
\usage{
GridQuery(column_selection=list(), limit=NULL, filters=NULL, offset=NULL, include_validation_messages=NULL)
}
\arguments{
\item{column_selection}{(list[SelectItem]) One or more SelectItem is required to define the columns that will be returned by this query (e.g. SelectAll, CountStar).}
\item{limit}{(Optional[int]) Limit of the number of rows returned to avoid loading more data than needed into your context window.}
\item{filters}{(Optional[list[Filter]]) Each filter must be a complete JSON object with the required 'concreteType' property. Multiple filters are combined with AND logic.}
\item{offset}{(Optional[int]) Specifies where the first returned row begins in the result set.}
\item{include_validation_messages}{(Optional[bool]) Controls whether the 'allValidationMessages' array appears in the response. Defaults to false to conserve token usage.}
}
\value{
NULL
}
\section{Methods}{
\itemize{
\item \code{GridQuery(column_selection=list(), limit=NULL, filters=NULL, offset=NULL, include_validation_messages=NULL)}: Constructor for \code{\link{GridQuery}}
}
}
\note{
This is distinct from the SQL-based table
\href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/table/Query.html}{Query}
(\code{org.sagebionetworks.repo.model.table.Query}, imported here as \code{Query}), which
takes a SQL string rather than structured select items and filters.
}

