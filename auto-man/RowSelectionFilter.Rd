%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{RowSelectionFilter}
\alias{RowSelectionFilter}
\docType{class}
\title{
RowSelectionFilter
}
\format{An S3-style class object.}
\description{
Use this filter to narrow down results based on rows the user has actively
selected in the interface. For user requests like 'show me only my selected
items' or 'run this analysis on the rows I've checked', set the
'isSelected' property to true.

<https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/grid/query/RowSelectionFilter.html>
}
\usage{
RowSelectionFilter(is_selected=NULL)
}
\arguments{
\item{is_selected}{(Optional[bool]) When true, only rows that the user has selected will be returned. When false, rows that the user has selected will be excluded.}
}
\value{
NULL
}
\section{Methods}{
\itemize{
\item \code{RowSelectionFilter(is_selected=NULL)}: Constructor for \code{\link{RowSelectionFilter}}
}
}

