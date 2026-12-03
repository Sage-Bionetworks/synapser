\name{synBindJsonschema}
\alias{synBindJsonschema}
\docType{methods}
\title{
synBindJsonschema
}
\description{
Bind a JSON schema to a Synapse entity.

This function binds a JSON schema to a Synapse entity using the entity model's
schema binding method (the equivalent of calling \code{synBindSchema()} on the entity, e.g. \code{\link[=Folder_synBindSchema]{synBindSchema}()} for a Folder).

See \code{vignette("curator_JSONschema", package = "synapser")} for the full workflow of generating, registering and binding JSON Schemas.
}
\usage{
synBindJsonschema(entity_id, json_schema_uri, enable_derived_annotations=FALSE, synapse_client=NULL)
}
\arguments{
\item{entity_id}{(character) The Synapse ID of the entity to bind the schema to (e.g., \code{"syn12345678"})}
\item{json_schema_uri}{(character) The URI of the JSON Schema to bind (e.g., \code{"my.org-schema.name-1.0.0"})}
\item{enable_derived_annotations}{(logical) If \code{TRUE}, enable derived annotations. Defaults to \code{FALSE}.}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
An object containing details about the JSON schema binding.
}
\examples{
\dontrun{
## Bind a JSON schema to an entity
    library(synapser)
    synLogin()

    result = synBindJsonschema(
        entity_id = "syn12345678",
        json_schema_uri = "my.org-my.schema-0.0.1",
        enable_derived_annotations = TRUE
    )
    cat("Successfully bound schema:\n")
    print(result)
}
}
