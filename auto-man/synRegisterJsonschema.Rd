%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synRegisterJsonschema}
\alias{synRegisterJsonschema}
\docType{methods}
\title{
synRegisterJsonschema
}
\description{
Register a JSON schema to a Synapse organization.

This function loads a JSON schema from a file and registers it with a specified
organization in Synapse using the JSONSchema OOP model.
}
\usage{
synRegisterJsonschema(schema_path, organization_name, schema_name, fix_schema_name=FALSE, schema_version=NULL, synapse_client=NULL)
}
\arguments{
\item{schema_path}{(str) Path to the JSON schema file to register}
\item{organization_name}{(str) Name of the organization to register the schema under}
\item{schema_name}{(str) Name of the JSON schema}
\item{fix_schema_name}{(bool) If True, fixes the schema name to meet Synapse requirements by replacing dashes and underscores with periods. Defaults to False.}
\item{schema_version}{(Optional[str]) Optional version of the schema (e.g., '0.0.1'). If not specified, a version will be auto-generated.}
\item{synapse_client}{(Optional[ForwardRef('Synapse')]) If not passed in and caching was not disabled by \code{Synapse.allow_client_caching(False)} this will use the last created instance from the Synapse class constructor}
}
\value{
The registered JSONSchema object
}
\examples{
\dontrun{
## Register a JSON schema
    from synapseclient import Synapse
    from synapseclient.extensions.curator import register_jsonschema

    syn = Synapse()
    syn.login()

    json_schema = register_jsonschema(
        schema_path="/path/to/schema.json",
        organization_name="my.org",
        schema_name="my.schema",
        fix_schema_name=True,
        schema_version="0.0.1",
        synapse_client=syn
    )
    print(f"Registered schema URI: {json_schema.uri}")
    print(f"Schema version: {json_schema.last_stored_version_info.semantic_version}")
}
}

