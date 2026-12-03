%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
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
would set 'columnName' to 'Project', 'operator' to 'EQUALS', and 'value' to
'Alpha'.

<https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/grid/query/CellValueFilter.html>
}
\usage{
CellValueFilter(column_name=NULL, operator=NULL, value=NULL)
}
\arguments{
\item{column_name}{(Optional[str]) The name of the column to filter by.}
\item{operator}{(Optional[Union[CellValueOperator, str]]) The comparison operator.}
\item{value}{(Optional[Any]) For 'EQUALS', 'NOT_EQUALS', the ordering operators, and 'LIKE'/'NOT_LIKE', provide a scalar value to match a scalar cell (e.g. 'Alpha'), or a JSON array to match a multi-value LIST cell exactly (e.g. ['Alpha', 'Beta']). The 'IS_NULL' operator can be used to find null values. The 'IS_UNDEFINED' operator can be used to find undefined values. When using IN or NOT_IN operators, value should be an array of candidate values, matching a row when the cell equals any of them. When using either 'LIKE' or 'NOT_LIKE', the wildcard character '\%' is used to represent zero or more characters, and '_' is used to represent a single character.}
}
\value{
NULL
}
\section{Methods}{
\itemize{
\item \code{CellValueFilter(column_name=NULL, operator=NULL, value=NULL)}: Constructor for \code{\link{CellValueFilter}}
}
}

