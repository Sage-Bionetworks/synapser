\name{SelectAll}
\alias{SelectAll}
\docType{class}
\title{
SelectAll
}
\format{An S3-style class object.}
\description{
A SelectItem that will result in the selection of all columns.

Represents the \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/grid/query/SelectAll.html}{Synapse REST model}.
}
\usage{
SelectAll()
}
\value{
NULL
}
\examples{
\dontrun{
## Using this class
    query_request <- QueryRequest(
        query = GridQuery(column_selection = list(SelectAll()))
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
\item \code{SelectAll()}: Constructor for \code{\link{SelectAll}}
}
}

