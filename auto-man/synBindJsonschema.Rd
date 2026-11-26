%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synBindJsonschema}
\alias{synBindJsonschema}
\docType{methods}
\title{
synBindJsonschema
}
\description{
Bind a JSON schema to a Synapse entity.

This function binds a JSON schema to a Synapse entity using the Entity OOP model's
bind_schema method.
}
\usage{
synBindJsonschema(entity_id, json_schema_uri, enable_derived_annotations=FALSE, synapse_client=NULL)
}
\arguments{
\item{entity_id}{(str) The Synapse ID of the entity to bind the schema to (e.g., syn12345678)}
\item{json_schema_uri}{(str) The URI of the JSON Schema to bind (e.g., 'my.org-schema.name-1.0.0')}
\item{enable_derived_annotations}{(bool) If true, enable derived annotations. Defaults to False.}
\item{synapse_client}{(Optional[ForwardRef('Synapse')]) If not passed in and caching was not disabled by \code{Synapse.allow_client_caching(False)} this will use the last created instance from the Synapse class constructor}
}
\value{
The JSONSchemaBinding object containing the binding details
}
\examples{
\dontrun{
## Bind a JSON schema to an entity
    from synapseclient import Synapse
    from synapseclient.extensions.curator import bind_jsonschema

    syn = Synapse()
    syn.login()

    result = bind_jsonschema(
        entity_id="syn12345678",
        json_schema_uri="my.org-my.schema-0.0.1",
        enable_derived_annotations=True,
        synapse_client=syn
    )
    print(f"Successfully bound schema: {result}")
}
}

