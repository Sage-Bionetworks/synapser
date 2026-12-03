\name{QueryRequest}
\alias{QueryRequest}
\docType{class}
\title{
QueryRequest
}
\format{An S3-style class object.}
\description{
Request to run a query against a Grid session. Pass it as the \code{query_request}
argument of \code{\link[=Grid_synValidateRows]{synValidateRows}()}.

Represents a \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/grid/query/QueryRequest.html}{Synapse QueryRequest}.
}
\usage{
QueryRequest(query=NULL)
}
\arguments{
\item{query}{(Optional[GridQuery]) The query to run, created with \code{\link{GridQuery}()}.}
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
\item \code{QueryRequest(query=NULL)}: Constructor for \code{\link{QueryRequest}}
}
}

