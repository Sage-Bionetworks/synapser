%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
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
file serves as input for \code{generate_jsonschema()} and other data model operations.

**Data Model Requirements:**

Your CSV should include columns defining:

- **Attribute names**: Property/attribute identifiers
- **Display names**: Human-readable labels (optional but recommended)
- **Descriptions**: Documentation for each attribute
- **Valid values**: Allowed enum values for attributes (comma-separated)
- **Validation rules**: Rules like \code{list}, \code{regex}, \code{inRange}, \code{required}, etc.
- **Dependencies**: Relationships between attributes using \code{dependsOn}
- **Required status**: Whether attributes are mandatory

**Validation Checks Performed:**

- Ensures all required fields (like \code{displayName}) are present
- Detects cycles in attribute dependencies (which would create invalid schemas)
- Checks for blacklisted characters in display names that Synapse doesn't allow
- Validates that attribute names don't conflict with reserved system names
- Verifies the graph structure is a valid directed acyclic graph (DAG)
}
\usage{
synGenerateJsonld(schema, data_model_labels, output_jsonld, synapse_client=NULL)
}
\arguments{
\item{schema}{(Any) Path or URL to your data model CSV file. Can be a local file path or a URL (e.g., from GitHub). This file should contain your complete data model specification with all attributes, validation rules, and relationships.}
\item{data_model_labels}{(Literal[class_label, display_label]) Label format for the JSON-LD output:\cr
\cr
- \code{"class_label"} (default, recommended): Uses standard attribute names as labels - \code{"display_label"}: Uses display names as labels if they contain no blacklisted characters (parentheses, periods, spaces, hyphens), otherwise falls back to class labels. Use cautiously as this can affect downstream compatibility.}
\item{output_jsonld}{(Optional[str]) Path where the JSON-LD file will be saved. If None, saves alongside the input CSV with a \code{.jsonld} extension (e.g., \code{model.csv} → \code{model.jsonld}).}
\item{synapse_client}{(Optional[Synapse]) Optional Synapse client instance for logging. If None, creates a new client instance. Use \code{Synapse.get_client()} or pass an authenticated client.\cr
\cr
**Output:**\cr
\cr
The function logs validation errors and warnings to help you fix data model issues before generating JSON schemas. Errors indicate critical problems that must be fixed, while warnings suggest improvements but won't block schema generation.}
}
\value{
The generated data model as a dictionary in JSON-LD format. The same data is
        also saved to the file path specified in \code{output_jsonld}.
}
\examples{
\dontrun{
## Using this function to generate JSONLD Schema files:
    # Basic usage with default output path:

    from synapseclient import Synapse
    from synapseclient.extensions.curator import generate_jsonld

    syn = Synapse()
    syn.login()

    jsonld_model = generate_jsonld(
        schema="path/to/my_data_model.csv",
        data_model_labels="class_label",
        output_jsonld=None,  # Saves to my_data_model.jsonld
        synapse_client=syn
    )

    Specify custom output path:

    jsonld_model = generate_jsonld(
        schema="models/patient_model.csv",
        data_model_labels="class_label",
        output_jsonld="~/output/patient_model_v1.jsonld",
        synapse_client=syn
    )

    Use display labels:
    jsonld_model = generate_jsonld(
        schema="my_model.csv",
        data_model_labels="display_label",
        output_jsonld="my_model.jsonld",
        synapse_client=syn
    )

    Load from URL:
    jsonld_model = generate_jsonld(
        schema="https://raw.githubusercontent.com/org/repo/main/model.csv",
        data_model_labels="class_label",
        output_jsonld="downloaded_model.jsonld",
        synapse_client=syn
    )
}
}

