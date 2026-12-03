\name{synRegisterJsonschema}
\alias{synRegisterJsonschema}
\docType{methods}
\title{
synRegisterJsonschema
}
\description{
Register a JSON schema to a Synapse organization.

This function loads a JSON schema from a file and registers it with a specified
organization in Synapse using the \code{\link{JSONSchema}} model.

See \code{vignette("curator_JSONschema", package = "synapser")} for the full workflow of generating, registering and binding JSON Schemas.
}
\usage{
synRegisterJsonschema(schema_path, organization_name, schema_name, fix_schema_name=FALSE, schema_version=NULL, synapse_client=NULL)
}
\arguments{
\item{schema_path}{(character) Path to the JSON schema file to register}
\item{organization_name}{(character) Name of the organization to register the schema under}
\item{schema_name}{(character) Name of the JSON schema}
\item{fix_schema_name}{(logical) If \code{TRUE}, fixes the schema name to meet Synapse requirements by replacing dashes and underscores with periods. Defaults to \code{FALSE}.}
\item{schema_version}{(Optional[character]) Optional version of the schema (e.g., \code{"0.0.1"}). If not specified, a version will be auto-generated.}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
The registered \code{\link{JSONSchema}} object.
}
\examples{
\dontrun{
## Register a JSON schema
    library(synapser)
    synLogin()

    json_schema = synRegisterJsonschema(
        schema_path = "/path/to/schema.json",
        organization_name = "my.org",
        schema_name = "my.schema",
        fix_schema_name = TRUE,
        schema_version = "0.0.1"
    )
    print(sprintf("Registered schema URI: \%s", json_schema$uri))
    print(sprintf("Schema version: \%s", json_schema$last_stored_version_info$semantic_version))
}
}
