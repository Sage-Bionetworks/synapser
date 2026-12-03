\name{CellValueFilter}
\alias{CellValueFilter}
\docType{class}
\title{
CellValueFilter
}
\format{An S3-style class object.}
\description{
A filter used to select rows based on cell values. For example, to handle a
user request like 'find all rows where the Project column is Alpha', you
would set \code{column_name} to "Project", \code{operator} to "EQUALS", and \code{value} to
"Alpha".

Represents the \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/grid/query/CellValueFilter.html}{Synapse REST model}.
}
\usage{
CellValueFilter(column_name=NULL, operator=NULL, value=NULL)
}
\arguments{
\item{column_name}{(Optional[str]) The name of the column to filter by.}
\item{operator}{(Optional[Union[CellValueOperator, str]]) The comparison operator, as a string: \code{"EQUALS"}, \code{"NOT_EQUALS"}, \code{"GREATER_THAN"}, \code{"LESS_THAN"}, \code{"GREATER_THAN_OR_EQUALS"}, \code{"LESS_THAN_OR_EQUALS"}, \code{"IN"}, \code{"NOT_IN"}, \code{"LIKE"}, \code{"NOT_LIKE"}, \code{"IS_NULL"}, \code{"IS_NOT_NULL"}, \code{"IS_UNDEFINED"} or \code{"IS_DEFINED"}.}
\item{value}{(Optional[Any]) For 'EQUALS', 'NOT_EQUALS', the ordering operators, and 'LIKE'/'NOT_LIKE', provide a scalar value to match a scalar cell (e.g. 'Alpha'), or a list to match a multi-value LIST cell exactly (e.g. \code{list("Alpha", "Beta")}). The 'IS_NULL' operator can be used to find null values. The 'IS_UNDEFINED' operator can be used to find undefined values. When using IN or NOT_IN operators, value should be a list of candidate values, matching a row when the cell equals any of them. When using either 'LIKE' or 'NOT_LIKE', the wildcard character '\%' is used to represent zero or more characters, and '_' is used to represent a single character.}
}
\value{
NULL
}
\examples{
\dontrun{
## Using this class
    # Return the rows where the "Project" column is "Alpha"
    query_request <- QueryRequest(
        query = GridQuery(
            column_selection = list(SelectAll()),
            filters = list(CellValueFilter(
                column_name = "Project", operator = "EQUALS", value = "Alpha"
            ))
        )
    )

    # Return the rows where "tissue" is one of several values
    query_request <- QueryRequest(
        query = GridQuery(
            column_selection = list(SelectAll()),
            filters = list(CellValueFilter(
                column_name = "tissue", operator = "IN", value = list("blood", "brain")
            ))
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
\item \code{CellValueFilter(column_name=NULL, operator=NULL, value=NULL)}: Constructor for \code{\link{CellValueFilter}}
}
}

