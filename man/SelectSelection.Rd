\name{SelectSelection}
\alias{SelectSelection}
\docType{class}
\title{
SelectSelection
}
\format{An S3-style class object.}
\description{
A SelectItem that will result in the selection of the columns the user has
actively selected in the interface.

Represents the \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/grid/query/SelectSelection.html}{Synapse REST model}.
}
\usage{
SelectSelection()
}
\value{
NULL
}
\examples{
\dontrun{
## Using this class
    # Return the columns selected in the Grid web interface
    query_request <- QueryRequest(
        query = GridQuery(column_selection = list(SelectSelection()))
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
\item \code{SelectSelection()}: Constructor for \code{\link{SelectSelection}}
}
}

