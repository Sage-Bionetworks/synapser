\name{RowValidationResultFilter}
\alias{RowValidationResultFilter}
\docType{class}
\title{
RowValidationResultFilter
}
\format{An S3-style class object.}
\description{
Use this filter to find rows that have data quality issues or schema
validation errors.

Represents the \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/grid/query/RowValidationResultFilter.html}{Synapse REST model}.

To find type errors, use the LIKE operator with '\%expected type:\%' as the
validation result value.
}
\usage{
RowValidationResultFilter(operator=NULL, validation_result_value=NULL)
}
\arguments{
\item{operator}{(Optional[Union[ValidationOperator, str]]) The comparison operator, as a string: \code{"LIKE"} or \code{"NOT_LIKE"}.}
\item{validation_result_value}{(Optional[str]) A validation result value. For wildcards use '\%' to represent zero or more characters, and '_' to represent a single character.}
}
\value{
NULL
}
\examples{
\dontrun{
## Using this class
    # Return the rows with a type error
    query_request <- QueryRequest(
        query = GridQuery(
            column_selection = list(SelectAll()),
            filters = list(RowValidationResultFilter(
                operator = "LIKE",
                validation_result_value = "\%expected type:\%"
            )),
            include_validation_messages = TRUE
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
\item \code{RowValidationResultFilter(operator=NULL, validation_result_value=NULL)}: Constructor for \code{\link{RowValidationResultFilter}}
}
}

