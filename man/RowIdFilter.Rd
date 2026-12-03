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

Represents the \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/grid/query/RowIdFilter.html}{Synapse REST model}.
}
\usage{
RowIdFilter(row_ids_in=NULL)
}
\arguments{
\item{row_ids_in}{(Optional[list[str]]) A list of explicit row IDs. The result will include any row whose ID appears in this list (logical OR). Provide only IDs previously obtained from a grid query. Omit this filter if you do not know the IDs. Do not include duplicates or IDs not present in the current grid.}
}
\value{
NULL
}
\examples{
\dontrun{
## Using this class
    # Return only the rows with these IDs, taken from an earlier query
    query_request <- QueryRequest(
        query = GridQuery(
            column_selection = list(SelectAll()),
            filters = list(RowIdFilter(row_ids_in = list("row-id-1", "row-id-2")))
        )
    )

    # Pass the QueryRequest to synValidateRows() on a connected Grid
    Grid(record_set_id = "syn1234567") |>
        synWithGridConnection(function(grid) {
            grid |> synValidateRows(query_request = query_request)
        })
}
}
\section{Methods}{
\itemize{
\item \code{RowIdFilter(row_ids_in=NULL)}: Constructor for \code{\link{RowIdFilter}}
}
}

