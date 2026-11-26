%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synQuerySchemaRegistry}
\alias{synQuerySchemaRegistry}
\docType{methods}
\title{
synQuerySchemaRegistry
}
\description{
Query the schema registry table to find schemas matching the provided filters.

**Deprecated:** This function will be removed in 5.0.0. Use
[Organization][synapseclient.models.Organization] and
[JSONSchema][synapseclient.models.JSONSchema] instead.
}
\usage{
synQuerySchemaRegistry(synapse_client=NULL, schema_registry_table_id=NULL, column_config=NULL, return_latest_only=TRUE)
}
\arguments{
\item{synapse_client}{(Optional[Synapse]) Optional authenticated Synapse client instance}
\item{schema_registry_table_id}{(Optional[str]) Optional Synapse ID of the schema registry table. If None, uses the default table ID.}
\item{column_config}{(Optional[SchemaRegistryColumnConfig]) Optional configuration for custom column names. If None, uses default configuration ('version' and 'uri' columns).}
\item{return_latest_only}{(bool) If True (default), returns only the latest URI as a string. If False, returns all matching URIs as a list of strings. **filters: Filter parameters to search for matching schemas. These work as follows:\cr
\cr
Column-Based Filtering: - Any column name in the schema registry table can be used as a filter - Pass column names directly as keyword arguments - Common filters: dcc, datatype, version, uri - Any additional columns in your table can be used\cr
\cr
Filter Values: - Exact matching: Use plain strings (e.g., dcc="ad") - Pattern matching: Use SQL LIKE patterns with wildcards: * \% = any sequence of characters - Examples: * dcc="ad" → matches exactly "ad" * datatype="\%spec\%" → matches any datatype containing "spec"\cr
\cr
Filter Logic: - Multiple filters are combined with AND (all must match) - At least one filter must be provided}
}
\value{
If return_latest_only is True: Single URI string of the latest version, or None if not found
    If return_latest_only is False: List of URI strings sorted by version (highest version first)
}
\section{Errors}{
ValueError: If no filter parameters are provided

Expected Table Structure:
    The schema registry table should contain columns for:

    - Schema version for sorting (default: 'version')
    - JSON schema URI (default: 'uri')
    - Any filterable columns as configured in column_config

    Additional columns may be present and will be included in results.
}
\examples{
\dontrun{
## Example 1: Find JSON schemas with the Organization and JSONSchema models
    # Get the JSON schemas of an organization and the versions of a schema.
    from synapseclient import Synapse
    from synapseclient.models import JSONSchema, Organization

    syn = Synapse()
    syn.login()

    org = Organization(name="my.organization")
    for schema in org.get_json_schemas():
        print(schema.uri)

    schema = JSONSchema(organization_name="my.organization", name="my.schema")
    for version in schema.get_versions():
        print(version.semantic_version)

This function searches the Synapse schema registry table for schemas that match
the provided filter parameters. Results are sorted by version in descending order
(newest first). The function supports any number of filter parameters as long as
they are configured in the column_config.

## Example 2: Comprehensive filter usage demonstrations
    # This includes several examples of how to use the filtering system.

    # Basic Filtering (using default filters):
    from synapseclient import Synapse
    from synapseclient.extensions.curator import query_schema_registry

    syn = Synapse()
    syn.login()

    # 1. Get latest schema URI for a specific DCC and datatype
    latest_uri = query_schema_registry(
        synapse_client=syn,
        dcc="ad",  # Exact match for Alzheimer's Disease DCC
        datatype="Analysis"  # Exact datatype match
    )
    # Returns: "sage.schemas.v2571-ad.Analysis.schema-0.0.0"

    # 2. Get all versions of matching schemas (not just latest)
    all_versions = query_schema_registry(
        synapse_client=syn,
        dcc="mc2",
        datatype="Biospecimen",
        return_latest_only=False
    )
    # Returns: ["MultiConsortiaCoordinatingCenter-Biospecimen-12.0.0",
    #           "sage.schemas.v2571-mc2.Biospecimen.schema-9.0.0"]

    # 3. Pattern matching with wildcards
    # Find all "Biospecimen" schemas across all DCCs
    biospecimen_schemas = query_schema_registry(
        synapse_client=syn,
        datatype="Biospecimen",  # Exact match for Biospecimen
        return_latest_only=False
    )
    # Returns: ["MultiConsortiaCoordinatingCenter-Biospecimen-12.0.0",
    #           "sage.schemas.v2571-mc2.Biospecimen.schema-9.0.0",
    #           "sage.schemas.v2571-veo.Biospecimen.schema-0.3.0",
    #           "sage.schemas.v2571-amp.Biospecimen.schema-0.0.1"]

    # 4. Pattern matching for DCC variations
    mc2_schemas = query_schema_registry(
        synapse_client=syn,
        dcc="\%C2",  # Matches 'mc2' and 'MC2'
        return_latest_only=False
    )
    # Returns schemas from both 'mc2' and 'MC2' DCCs

    # 5. Using additional columns for filtering (if they exist in your table)
    specific_schemas = query_schema_registry(
        synapse_client=syn,
        dcc="amp",  # Must be AMP DCC
        org="sage.schemas.v2571",  # Must match organization
        return_latest_only=False
    )
    # Returns schemas that match BOTH conditions

    Direct Column Filtering (simplified approach):
    # Any column in the schema registry table can be used for filtering
    # Just use the column name directly as a keyword argument

    # Basic filters using standard columns
    query_schema_registry(dcc="ad", datatype="Analysis")
    query_schema_registry(version="0.0.0")
    query_schema_registry(uri="sage.schemas.v2571-ad.Analysis.schema-0.0.0")

    # Additional columns (if they exist in your table)
    query_schema_registry(org="sage.schemas.v2571")
    query_schema_registry(name="ad.Analysis.schema")

    # Multiple column filters (all must match)
    query_schema_registry(
        dcc="mc2",
        datatype="Biospecimen",
        org="MultiConsortiaCoordinatingCenter"
    )

    Filter Value Examples with Real Data:
    # Exact matching
    query_schema_registry(dcc="ad")                   # Returns schemas with dcc="ad"
    query_schema_registry(datatype="Biospecimen")     # Returns schemas with datatype="Biospecimen"
    query_schema_registry(dcc="MC2")                  # Returns schemas with dcc="MC2" (case sensitive)

    # Pattern matching with wildcards
    query_schema_registry(dcc="\%C2")                   # Matches "mc2", "MC2"
    query_schema_registry(datatype="\%spec\%")           # Matches "Biospecimen"

    # Examples with expected results:
    query_schema_registry(dcc="ad", datatype="Analysis")
    # Returns: "sage.schemas.v2571-ad.Analysis.schema-0.0.0"

    query_schema_registry(datatype="Biospecimen", return_latest_only=False)
    # Returns: ["MultiConsortiaCoordinatingCenter-Biospecimen-12.0.0",
    #           "sage.schemas.v2571-mc2.Biospecimen.schema-9.0.0", ...]

    # Multiple conditions (all must be true)
    query_schema_registry(
        dcc="amp",             # AND
        datatype="Biospecimen", # AND
        org="sage.schemas.v2571"  # AND (if org column exists)
    )
    # Returns: ["sage.schemas.v2571-amp.Biospecimen.schema-0.0.1"]
}
}

