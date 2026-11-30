\name{synQuerySchemaRegistry}
\alias{synQuerySchemaRegistry}
\docType{methods}
\title{
synQuerySchemaRegistry
}
\description{
Query the schema registry table to find schemas matching the provided filters.

\strong{Deprecated:} This function will be removed in synapseclient 5.0.0. Use
\code{\link{Organization}} and \code{\link{JSONSchema}} instead.

This function searches the Synapse schema registry table for schemas that match
the provided filter parameters. Results are sorted by version in descending order
(newest first). The function supports any number of filter parameters as long as
they are configured in the column_config.
}
\usage{
synQuerySchemaRegistry(synapse_client=NULL, schema_registry_table_id=NULL, column_config=NULL, return_latest_only=TRUE)
}
\arguments{
\item{synapse_client}{(Optional[Synapse]) Optional authenticated Synapse client instance. If not passed in, the last created instance from the Synapse class constructor will be used.}
\item{schema_registry_table_id}{(Optional[character]) Optional Synapse ID of the schema registry table. If \code{NULL}, uses the default table ID.}
\item{column_config}{(Optional[SchemaRegistryColumnConfig]) Optional configuration for custom column names. If \code{NULL}, uses the default configuration (\code{"version"} and \code{"uri"} columns). synapser does not expose the \code{SchemaRegistryColumnConfig} class, so this is normally left as \code{NULL} in R.}
\item{return_latest_only}{(logical) If \code{TRUE} (default), returns only the latest URI as a character string. If \code{FALSE}, returns all matching URIs as a character vector.}
}
\section{Filters}{
In addition to the arguments above, pass filter parameters as additional named arguments
(for example \code{dcc = "ad"}) to search for matching schemas. These work as follows:

Column-Based Filtering:\cr
- Any column name in the schema registry table can be used as a filter\cr
- Pass column names directly as named arguments\cr
- Common filters: \code{dcc}, \code{datatype}, \code{version}, \code{uri}\cr
- Any additional columns in your table can be used

Filter Values:\cr
- Exact matching: Use plain strings (e.g., \code{dcc = "ad"})\cr
- Pattern matching: Use SQL LIKE patterns with wildcards, where \code{\%} matches any sequence of characters\cr
- Examples: \code{dcc = "ad"} matches exactly \code{"ad"}; \code{datatype = "\%spec\%"} matches any datatype containing \code{"spec"}

Filter Logic:\cr
- Multiple filters are combined with AND (all must match)\cr
- At least one filter must be provided
}
\value{
If \code{return_latest_only} is \code{TRUE}: a single URI string of the latest version, or \code{NULL} if not found.\cr
If \code{return_latest_only} is \code{FALSE}: a character vector of URIs sorted by version (highest version first).
}
\section{Errors}{
Raises an error if no filter parameters are provided.
}
\section{Expected Table Structure}{
The schema registry table should contain columns for:\cr
- Schema version for sorting (default: \code{"version"})\cr
- JSON schema URI (default: \code{"uri"})\cr
- Any filterable columns as configured in \code{column_config}

Additional columns may be present and will be included in results.
}
\examples{
\dontrun{
## Example 1: Find JSON schemas with the Organization and JSONSchema models
    # Get the JSON schemas of an organization and the versions of a schema.
    library(synapser)
    synLogin()

    org = Organization(name = "my.organization")
    for (schema in as.list(org |> synGetJsonSchemas())) {
        print(schema$uri)
    }

    schema = JSONSchema(organization_name = "my.organization", name = "my.schema")
    for (version in as.list(schema |> synGetVersions())) {
        print(version$semantic_version)
    }

## Example 2: Comprehensive filter usage demonstrations
    # This includes several examples of how to use the filtering system.

    # Basic Filtering (using default filters):

    # 1. Get latest schema URI for a specific DCC and datatype
    latest_uri = synQuerySchemaRegistry(
        dcc = "ad",  # Exact match for Alzheimer's Disease DCC
        datatype = "Analysis"  # Exact datatype match
    )
    # Returns: "sage.schemas.v2571-ad.Analysis.schema-0.0.0"

    # 2. Get all versions of matching schemas (not just latest)
    all_versions = synQuerySchemaRegistry(
        dcc = "mc2",
        datatype = "Biospecimen",
        return_latest_only = FALSE
    )
    # Returns: c("MultiConsortiaCoordinatingCenter-Biospecimen-12.0.0",
    #            "sage.schemas.v2571-mc2.Biospecimen.schema-9.0.0")

    # 3. Pattern matching with wildcards
    # Find all "Biospecimen" schemas across all DCCs
    biospecimen_schemas = synQuerySchemaRegistry(
        datatype = "Biospecimen",  # Exact match for Biospecimen
        return_latest_only = FALSE
    )
    # Returns: c("MultiConsortiaCoordinatingCenter-Biospecimen-12.0.0",
    #            "sage.schemas.v2571-mc2.Biospecimen.schema-9.0.0",
    #            "sage.schemas.v2571-veo.Biospecimen.schema-0.3.0",
    #            "sage.schemas.v2571-amp.Biospecimen.schema-0.0.1")

    # 4. Pattern matching for DCC variations
    mc2_schemas = synQuerySchemaRegistry(
        dcc = "\%C2",  # Matches 'mc2' and 'MC2'
        return_latest_only = FALSE
    )
    # Returns schemas from both 'mc2' and 'MC2' DCCs

    # 5. Using additional columns for filtering (if they exist in your table)
    specific_schemas = synQuerySchemaRegistry(
        dcc = "amp",  # Must be AMP DCC
        org = "sage.schemas.v2571",  # Must match organization
        return_latest_only = FALSE
    )
    # Returns schemas that match BOTH conditions

    # Direct Column Filtering (simplified approach):
    # Any column in the schema registry table can be used for filtering
    # Just use the column name directly as a named argument

    # Basic filters using standard columns
    synQuerySchemaRegistry(dcc = "ad", datatype = "Analysis")
    synQuerySchemaRegistry(version = "0.0.0")
    synQuerySchemaRegistry(uri = "sage.schemas.v2571-ad.Analysis.schema-0.0.0")

    # Additional columns (if they exist in your table)
    synQuerySchemaRegistry(org = "sage.schemas.v2571")
    synQuerySchemaRegistry(name = "ad.Analysis.schema")

    # Multiple column filters (all must match)
    synQuerySchemaRegistry(
        dcc = "mc2",
        datatype = "Biospecimen",
        org = "MultiConsortiaCoordinatingCenter"
    )

    # Filter Value Examples with Real Data:
    # Exact matching
    synQuerySchemaRegistry(dcc = "ad")                   # Returns schemas with dcc = "ad"
    synQuerySchemaRegistry(datatype = "Biospecimen")     # Returns schemas with datatype = "Biospecimen"
    synQuerySchemaRegistry(dcc = "MC2")                  # Returns schemas with dcc = "MC2" (case sensitive)

    # Pattern matching with wildcards
    synQuerySchemaRegistry(dcc = "\%C2")                   # Matches "mc2", "MC2"
    synQuerySchemaRegistry(datatype = "\%spec\%")           # Matches "Biospecimen"

    # Examples with expected results:
    synQuerySchemaRegistry(dcc = "ad", datatype = "Analysis")
    # Returns: "sage.schemas.v2571-ad.Analysis.schema-0.0.0"

    synQuerySchemaRegistry(datatype = "Biospecimen", return_latest_only = FALSE)
    # Returns: c("MultiConsortiaCoordinatingCenter-Biospecimen-12.0.0",
    #            "sage.schemas.v2571-mc2.Biospecimen.schema-9.0.0", ...)

    # Multiple conditions (all must be true)
    synQuerySchemaRegistry(
        dcc = "amp",             # AND
        datatype = "Biospecimen", # AND
        org = "sage.schemas.v2571"  # AND (if org column exists)
    )
    # Returns: "sage.schemas.v2571-amp.Biospecimen.schema-0.0.1"
}
}
