\name{GridQuery}
\alias{GridQuery}
\docType{class}
\title{
GridQuery
}
\format{An S3-style class object.}
\description{
A structured grid query, built from select items and filters rather than SQL syntax.
Pass it as the \code{query} of a \code{\link{QueryRequest}()}.

Represents a \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/grid/query/Query.html}{Synapse Query}.
}
\usage{
GridQuery(column_selection=list(), limit=NULL, filters=NULL, offset=NULL, include_validation_messages=NULL)
}
\arguments{
\item{column_selection}{(list[SelectItem]) A list of one or more select items defining the columns this query returns, such as \code{\link{SelectAll}()}, \code{\link{SelectByName}()} or \code{\link{CountStar}()}.}
\item{limit}{(Optional[int]) The maximum number of rows to return.}
\item{filters}{(Optional[list[Filter]]) A list of filter objects, such as \code{\link{RowIsValidFilter}()} or \code{\link{CellValueFilter}()}. Multiple filters are combined with AND logic.}
\item{offset}{(Optional[int]) Specifies where the first returned row begins in the result set.}
\item{include_validation_messages}{(Optional[bool]) Controls whether each row's \code{validation_results} includes the full \code{all_validation_messages} list. Defaults to FALSE.}
}
\value{
NULL
}
\examples{
\dontrun{
## Using this class
    # Return every column of the rows that fail validation, with the full
    # list of validation messages for each row
    query_request <- QueryRequest(
        query = GridQuery(
            column_selection = list(SelectAll()),
            filters = list(RowIsValidFilter(value = FALSE)),
            include_validation_messages = TRUE,
            limit = 100L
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
\item \code{GridQuery(column_selection=list(), limit=NULL, filters=NULL, offset=NULL, include_validation_messages=NULL)}: Constructor for \code{\link{GridQuery}}
}
}
\note{
This is distinct from the SQL-based table
\href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/table/Query.html}{Query}
(\code{org.sagebionetworks.repo.model.table.Query}, imported here as \code{Query}), which
takes a SQL string rather than structured select items and filters.
}

