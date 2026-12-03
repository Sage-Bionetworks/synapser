\name{SelectByName}
\alias{SelectByName}
\docType{class}
\title{
SelectByName
}
\format{An S3-style class object.}
\description{
A SelectItem that will result in the selection of a single column by its name.

Represents the \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/grid/query/SelectByName.html}{Synapse REST model}.
}
\usage{
SelectByName(column_name=NULL)
}
\arguments{
\item{column_name}{(Optional[str]) The name of the column to include in the select.}
}
\value{
NULL
}
\examples{
\dontrun{
## Using this class
    # Return only the "sample_id" and "tissue" columns
    query_request <- QueryRequest(
        query = GridQuery(column_selection = list(
            SelectByName(column_name = "sample_id"),
            SelectByName(column_name = "tissue")
        ))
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
\item \code{SelectByName(column_name=NULL)}: Constructor for \code{\link{SelectByName}}
}
}

