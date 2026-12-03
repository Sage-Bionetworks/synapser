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

Represents the \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/grid/query/RowIsValidFilter.html}{Synapse REST model}.
}
\usage{
RowIsValidFilter(value=NULL)
}
\arguments{
\item{value}{(Optional[bool]) Set to TRUE to find rows that are valid according to the schema. Set to FALSE to find rows that are invalid and have validation errors.}
}
\value{
NULL
}
\examples{
\dontrun{
## Using this class
    # Return only the rows that fail validation
    query_request <- QueryRequest(
        query = GridQuery(
            column_selection = list(SelectAll()),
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
\item \code{RowIsValidFilter(value=NULL)}: Constructor for \code{\link{RowIsValidFilter}}
}
}

