\name{CountStar}
\alias{CountStar}
\docType{class}
\title{
CountStar
}
\format{An S3-style class object.}
\description{
Use this to count the total number of rows that match the query. For example,
for a user request like 'how many rows are there in total?', select this item.
The alias property can be used to name the resulting count column.

Represents the \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/grid/query/function/CountStar.html}{Synapse REST model}.
}
\usage{
CountStar(alias=NULL)
}
\arguments{
\item{alias}{(Optional[str]) Used to name the resulting count column.}
}
\value{
NULL
}
\examples{
\dontrun{
## Using this class
    # Count the rows that fail validation
    query_request <- QueryRequest(
        query = GridQuery(
            column_selection = list(CountStar(alias = "invalid_rows")),
            filters = list(RowIsValidFilter(value = FALSE))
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
\item \code{CountStar(alias=NULL)}: Constructor for \code{\link{CountStar}}
}
}

