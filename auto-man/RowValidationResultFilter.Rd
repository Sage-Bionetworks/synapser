%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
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

<https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/grid/query/RowValidationResultFilter.html>

To find type errors, use the LIKE operator with '\%expected type:\%' as the
validation result value.
}
\usage{
RowValidationResultFilter(operator=NULL, validation_result_value=NULL)
}
\arguments{
\item{operator}{(Optional[Union[ValidationOperator, str]]) The comparison operator.}
\item{validation_result_value}{(Optional[str]) A validation result value. For wildcards use '\%' to represents zero or more characters, and '_' to represents a single character.}
}
\value{
NULL
}
\section{Methods}{
\itemize{
\item \code{RowValidationResultFilter(operator=NULL, validation_result_value=NULL)}: Constructor for \code{\link{RowValidationResultFilter}}
}
}

