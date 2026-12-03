\name{synGetSchema}
\alias{RecordSet_synGetSchema}
\docType{methods}
\title{
RecordSet :  get_schema
}
\description{
Get the JSON schema bound to the entity.
}
\usage{
synGetSchema(instance, synapse_client=NULL)
}
\arguments{
\item{instance}{(RecordSet) The RecordSet instance to operate on.}
\item{synapse_client}{(Optional[Synapse]) The Synapse client instance. If not provided, the last created instance from the Synapse class constructor will be used.}
}
\value{
An object containing details about the bound JSON schema.
}
\examples{
\dontrun{
## Using this function
    # Retrieving the bound JSON schema from a record set. This example demonstrates
    # how to get an existing schema binding from an entity that already has a
    # schema bound. Set the PROJECT_NAME and RECORD_SET_PATH
    # variables to your project name and CSV file path respectively.

    library(synapser)
    synLogin()

    # Define Project and JSON schema info
    PROJECT_NAME = "test_json_schema_project"  # replace with your project name

    PROJECT_ID = synFindEntityId(name = PROJECT_NAME)
    ORG_NAME = "UniqueOrg"  # replace with your organization name
    SCHEMA_NAME = "myTestSchema"  # replace with your schema name
    RECORD_SET_NAME = "test_script_record_set"
    RECORD_SET_PATH = "~/records.csv"  # replace with your CSV file path
    VERSION = "0.0.1"
    SCHEMA_URI = sprintf("\%s-\%s-\%s", ORG_NAME, SCHEMA_NAME, VERSION)

    # Create the organization and JSON schema used in this example.
    my_test_org = Organization(name = ORG_NAME) |> synStore()

    schema_definition = list(
        "$id" = "mySchema",
        type = "object",
        properties = list(
            foo = list(type = "string"),
            bar = list(type = "integer")
        ),
        required = list("foo")
    )
    test_schema = JSONSchema(name = SCHEMA_NAME, organization_name = ORG_NAME) |> synStore(
        json_schema_options = StoreJSONSchemaOptions(schema_body = schema_definition, version = VERSION)
    )

    # Create a test record set from a local CSV file
    test_record_set = RecordSet(
        name = RECORD_SET_NAME,
        parent_id = PROJECT_ID,
        path = RECORD_SET_PATH,
        upsert_keys = list("id")
    ) |> synStore()
    cat("Created test record set:", RECORD_SET_NAME, "\n")

    # Bind JSON schema to the record set first
    bound_schema = test_record_set |> synBindSchema(
        json_schema_uri = SCHEMA_URI,
        enable_derived_annotations = TRUE
    )
    cat("Bound schema to record set:\n")
    bound_schema

    # Retrieve the bound schema from the record set
    bound_schema = test_record_set |> synGetSchema()
    cat("Retrieved schema from record set:\n")
    bound_schema
}
}
\keyword{RecordSet}
