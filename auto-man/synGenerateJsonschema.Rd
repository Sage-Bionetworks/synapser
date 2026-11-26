%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synGenerateJsonschema}
\alias{synGenerateJsonschema}
\docType{methods}
\title{
synGenerateJsonschema
}
\description{
Generate JSON Schema files from a data model.
}
\usage{
synGenerateJsonschema(data_model_source, synapse_client, data_types=NULL, output=NULL, data_model_labels="class_label")
}
\arguments{
\item{data_model_source}{(str) Path or URL to the data model file (CSV or JSONLD). Can accept: - A local CSV file with your data model specification (will be parsed automatically) - A local JSONLD file generated from \code{generate_jsonld()} or equivalent - A URL pointing to a raw CSV data model (e.g., from GitHub) - A URL pointing to a raw JSONLD data model (e.g., from GitHub)}
\item{synapse_client}{(Synapse) Synapse client instance for logging. Use \code{Synapse.get_client()} or pass an existing authenticated client.}
\item{data_types}{(Optional[list[str]]) List of specific cdata types to generate schemas for. If None, generates schemas for all data types in the data model.}
\item{output}{(Optional[str]) One of: None, a directory path, or a file path. - If None, schemas will be written to the current working directory, with filenames formatted as \code{<DataType>.json}. - If a directory path, schemas will be written to that directory, with filenames formatted as \code{<Output>/<DataType>.json}. - If a file path (must end with \code{.json}) and a single data type is specified, the schema for that data type will be written to that file.}
\item{data_model_labels}{(Literal[class_label, display_label]) Label format for properties in the generated schema: - \code{"class_label"} (default): Uses standard attribute names as property keys - \code{"display_label"}: Uses display names if valid (no blacklisted characters),.}
}
\value{
A tuple containing:
        - A list of JSON schema dictionaries, each corresponding to a data type
        - A list of file paths where the schemas were written
}
\section{Errors}{
ValueError: If a single output file is specified but multiple data types are requested.
}
\examples{
\dontrun{
## Using this function to generate JSON Schema files:
    # Generate schema for one datatype:

    from synapseclient import Synapse
    from synapseclient.extensions.curator import generate_jsonschema

    syn = Synapse()
    syn.login()

    schemas, file_paths = generate_jsonschema(
        data_model_source="path/to/model.csv",
        output="output.json",
        data_types=["Patient"],
        synapse_client=syn
    )

    Generate schema for specific data types:

    schemas, file_paths = generate_jsonschema(
        data_model_source="path/to/model.csv",
        output="./schemas",
        data_types=["Patient", "Biospecimen"],
        synapse_client=syn
    )

    Generate schemas for all data types:

    schemas, file_paths = generate_jsonschema(
        data_model_source="path/to/model.csv",
        output="./schemas",
        synapse_client=syn
    )

    Generate schema from CSV URL:

    schemas, file_paths = generate_jsonschema(
        data_model_source="https://raw.githubusercontent.com/org/repo/main/model.csv",
        output_directory="./schemas",
        data_type=None,
        data_model_labels="class_label",
        synapse_client=syn
    )
}
}

