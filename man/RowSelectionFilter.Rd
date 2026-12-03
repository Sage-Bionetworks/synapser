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
items' or 'run this analysis on the rows I've checked', set
\code{is_selected} to TRUE.

Represents the \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/grid/query/RowSelectionFilter.html}{Synapse REST model}.
}
\usage{
RowSelectionFilter(is_selected=NULL)
}
\arguments{
\item{is_selected}{(Optional[bool]) When TRUE, only rows that the user has selected will be returned. When FALSE, rows that the user has selected will be excluded.}
}
\value{
NULL
}
\examples{
\dontrun{
## Using this class
    # Return only the rows selected in the Grid web interface
    query_request <- QueryRequest(
        query = GridQuery(
            column_selection = list(SelectAll()),
            filters = list(RowSelectionFilter(is_selected = TRUE))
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
\item \code{RowSelectionFilter(is_selected=NULL)}: Constructor for \code{\link{RowSelectionFilter}}
}
}

