\name{synGenerateJsonld}
\alias{synGenerateJsonld}
\docType{methods}
\title{
synGenerateJsonld
}
\description{
Convert a CSV data model specification to JSON-LD format with validation and error checking.

This function parses your CSV data model (containing attributes, validation rules,
dependencies, and valid values), converts it to a graph-based JSON-LD representation,
validates the structure for common errors, and saves the result. The generated JSON-LD
file serves as input for \code{\link[=synGenerateJsonschema]{synGenerateJsonschema}()} and other data model operations.

\strong{Data Model Requirements:}

Your CSV should include columns defining:\cr
- \strong{Attribute names}: Property/attribute identifiers\cr
- \strong{Display names}: Human-readable labels (optional but recommended)\cr
- \strong{Descriptions}: Documentation for each attribute\cr
- \strong{Valid values}: Allowed enum values for attributes (comma-separated)\cr
- \strong{Validation rules}: Rules like \code{list}, \code{regex}, \code{inRange}, \code{required}, etc.\cr
- \strong{Dependencies}: Relationships between attributes using \code{dependsOn}\cr
- \strong{Required status}: Whether attributes are mandatory

\strong{Validation Checks Performed:}\cr
- Ensures all required fields (like \code{displayName}) are present\cr
- Detects cycles in attribute dependencies (which would create invalid schemas)\cr
- Checks for blacklisted characters in display names that Synapse doesn't allow\cr
- Validates that attribute names don't conflict with reserved system names\cr
- Verifies the graph structure is a valid directed acyclic graph (DAG)

\strong{Output:}

The function logs validation errors and warnings to help you fix data model issues
before generating JSON schemas. Errors indicate critical problems that must be fixed,
while warnings suggest improvements but won't block schema generation.
}
\usage{
synGenerateJsonld(schema, data_model_labels, output_jsonld, synapse_client=NULL)
}
\arguments{
\item{schema}{(character) Path or URL to your data model CSV file. Can be a local file path or a URL (e.g., from GitHub). This file should contain your complete data model specification with all attributes, validation rules, and relationships.}
\item{data_model_labels}{(character) Required. Label format for the JSON-LD output, one of:\cr
- \code{"class_label"} (recommended): Uses standard attribute names as labels\cr
- \code{"display_label"}: Uses display names as labels if they contain no blacklisted characters (parentheses, periods, spaces, hyphens), otherwise falls back to class labels. Use cautiously as this can affect downstream compatibility.}
\item{output_jsonld}{(Optional[character]) Required, but may be \code{NULL}. Path where the JSON-LD file will be saved. If \code{NULL}, saves alongside the input CSV with a \code{.jsonld} extension (e.g., \code{model.csv} -> \code{model.jsonld}).}
\item{synapse_client}{(Optional[Synapse]) Optional Synapse client instance for logging. If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
The generated data model as a named list in JSON-LD format. The same data is
also saved to the file path specified in \code{output_jsonld}.
}
\examples{
\dontrun{
## Using this function to generate JSONLD Schema files:
    # Basic usage with default output path:
    library(synapser)
    synLogin()

    jsonld_model = synGenerateJsonld(
        schema = "path/to/my_data_model.csv",
        data_model_labels = "class_label",
        output_jsonld = NULL  # Saves to my_data_model.jsonld
    )

    # Specify custom output path:
    jsonld_model = synGenerateJsonld(
        schema = "models/patient_model.csv",
        data_model_labels = "class_label",
        output_jsonld = "~/output/patient_model_v1.jsonld"
    )

    # Use display labels:
    jsonld_model = synGenerateJsonld(
        schema = "my_model.csv",
        data_model_labels = "display_label",
        output_jsonld = "my_model.jsonld"
    )

    # Load from URL:
    jsonld_model = synGenerateJsonld(
        schema = "https://raw.githubusercontent.com/org/repo/main/model.csv",
        data_model_labels = "class_label",
        output_jsonld = "downloaded_model.jsonld"
    )
}
}
