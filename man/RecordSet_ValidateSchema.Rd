\name{synValidateSchema}
\alias{RecordSet_synValidateSchema}
\docType{methods}
\title{
RecordSet :  validate_schema
}
\description{
Validate the entity against the bound JSON schema.
}
\usage{
synValidateSchema(instance, synapse_client=NULL)
}
\arguments{
\item{instance}{(RecordSet) The RecordSet instance to operate on.}
\item{synapse_client}{(Optional[Synapse], optional) The Synapse client instance. If not provided, the last created instance from the Synapse class constructor will be used.}
}
\value{
The validation results.
}
\examples{
\dontrun{
## Using this function
    # Validating a record set against the bound JSON schema. This example demonstrates
    # how to validate an entity with annotations against its bound schema. Requires
    # the entity to have a schema already bound. Set the PROJECT_NAME and RECORD_SET_PATH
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

    # Bind JSON schema to the record set
    bound_schema = test_record_set |> synBindSchema(
        json_schema_uri = SCHEMA_URI,
        enable_derived_annotations = TRUE
    )
    cat("Bound schema to record set:\n")
    bound_schema

    # Validate the record set entity against the bound schema
    test_record_set = test_record_set |> synSetProperties(
        annotations = list(foo = "test_value", bar = 42)
    ) |> synStore()
    cat("Added annotations to record set and stored\n")
    Sys.sleep(2)  # Allow time for processing

    validation_response = test_record_set |> synValidateSchema()
    cat("Record set validation response:\n")
    validation_response
}
}
\keyword{RecordSet}
