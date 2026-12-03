%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{RowIdFilter}
\alias{RowIdFilter}
\docType{class}
\title{
RowIdFilter
}
\format{An S3-style class object.}
\description{
Row ID inclusion filter. Use when you need to operate on specific existing
rows by their explicit row IDs obtained from a prior grid query (e.g., an
update). The filter matches any row whose ID is in the provided list
(logical OR semantics). Do not use for pattern matching or broad selection;
supply only the exact row IDs you intend to modify or retrieve.

<https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/grid/query/RowIdFilter.html>
}
\usage{
RowIdFilter(row_ids_in=NULL)
}
\arguments{
\item{row_ids_in}{(Optional[list[str]]) Array of explicit row IDs. The result will include any row whose ID appears in this list (logical OR). Provide only IDs previously obtained from a grid query. Omit this filter if you do not know the IDs. Do not include duplicates or IDs not present in the current grid.}
}
\value{
NULL
}
\section{Methods}{
\itemize{
\item \code{RowIdFilter(row_ids_in=NULL)}: Constructor for \code{\link{RowIdFilter}}
}
}

