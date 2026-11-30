\name{synGenerateJsonschema}
\alias{synGenerateJsonschema}
\docType{methods}
\title{
synGenerateJsonschema
}
\description{
Generate JSON Schema files from a data model.

See \code{vignette("curator_JSONschema", package = "synapser")} for the full workflow of generating, registering and binding JSON Schemas.
}
\usage{
synGenerateJsonschema(data_model_source, synapse_client, data_types=NULL, output=NULL, data_model_labels="class_label")
}
\arguments{
\item{data_model_source}{(character) Path or URL to the data model file (CSV or JSONLD). Can accept:\cr
- A local CSV file with your data model specification (will be parsed automatically)\cr
- A local JSONLD file generated from \code{\link[=synGenerateJsonld]{synGenerateJsonld}()} or equivalent\cr
- A URL pointing to a raw CSV data model (e.g., from GitHub)\cr
- A URL pointing to a raw JSONLD data model (e.g., from GitHub)}
\item{synapse_client}{(Synapse) Synapse client instance, used for logging. Required. Pass \code{syn}, the Synapse client object that synapser creates when it is loaded.}
\item{data_types}{(Optional[list[character]]) List of specific data types to generate schemas for. Pass it as an R \code{list()} (e.g. \code{list("Patient")}), not a character vector: a length-one vector is passed to Python as a single string and is treated as a sequence of characters. If \code{NULL}, generates schemas for all data types in the data model.}
\item{output}{(Optional[character]) One of: \code{NULL}, a directory path, or a file path.\cr
- If \code{NULL}, schemas will be written to the current working directory, with filenames formatted as \code{<DataType>.json}.\cr
- If a directory path, schemas will be written to that directory, with filenames formatted as \code{<Output>/<DataType>.json}.\cr
- If a file path (must end with \code{.json}) and a single data type is specified, the schema for that data type will be written to that file.}
\item{data_model_labels}{(character) Label format for properties in the generated schema, one of:\cr
- \code{"class_label"} (default): Uses standard attribute names as property keys\cr
- \code{"display_label"}: Uses display names if valid (no blacklisted characters).}
}
\value{
A list of two elements:\cr
- \code{[[1]]}: a list of JSON schemas, each a named list corresponding to a data type\cr
- \code{[[2]]}: the file paths where the schemas were written
}
\section{Errors}{
Raises an error if a single output file is specified but multiple data types are requested.
}
\examples{
\dontrun{
## Using this function to generate JSON Schema files:
    # Generate schema for one datatype:
    library(synapser)
    synLogin()

    result = synGenerateJsonschema(
        data_model_source = "path/to/model.csv",
        output = "output.json",
        data_types = list("Patient"),
        synapse_client = syn
    )
    schemas = result[[1]]
    file_paths = result[[2]]

    # Generate schema for specific data types:
    result = synGenerateJsonschema(
        data_model_source = "path/to/model.csv",
        output = "./schemas",
        data_types = list("Patient", "Biospecimen"),
        synapse_client = syn
    )

    # Generate schemas for all data types:
    result = synGenerateJsonschema(
        data_model_source = "path/to/model.csv",
        output = "./schemas",
        synapse_client = syn
    )

    # Generate schema from CSV URL:
    result = synGenerateJsonschema(
        data_model_source = "https://raw.githubusercontent.com/org/repo/main/model.csv",
        output = "./schemas",
        data_types = NULL,
        data_model_labels = "class_label",
        synapse_client = syn
    )
}
}
