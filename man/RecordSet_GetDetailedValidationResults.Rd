\name{synGetDetailedValidationResults}
\alias{RecordSet_synGetDetailedValidationResults}
\docType{methods}
\title{
RecordSet :  get_detailed_validation_results
}
\description{
Get detailed validation results for the RecordSet as a data.frame.

This method downloads a CSV file containing detailed validation results for each row
in the RecordSet. The validation results are generated when a RecordSet with a bound
JSON schema is synchronized (pushed) from a Grid session. The CSV contains columns:\cr
- row_index: The index of the row in the RecordSet\cr
- is_valid: Logical value indicating if the row is valid according to the schema\cr
- validation_error_message: The primary validation error message (if any)\cr
- all_validation_messages: All validation messages for the row (if any)
}
\usage{
synGetDetailedValidationResults(instance, download_location=NULL, synapse_client=NULL)
}
\arguments{
\item{instance}{(RecordSet) The RecordSet instance to operate on.}
\item{download_location}{(Optional[character]) Optional directory path where the validation results CSV should be downloaded. If not specified, the file will be downloaded to the Synapse cache directory. If the file is already cached, it will use the cached version unless a different download_location is specified.}
\item{synapse_client}{(Optional[Synapse]) If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
A data.frame containing the validation results, or NULL if no
validation_file_handle_id is available (with a warning logged).
}
\examples{
\dontrun{
## Get validation results for a RecordSet
    # Get detailed validation results after synchronizing from a Grid session
    library(synapser)
    synLogin()

    # Assuming you have a RecordSet with a bound schema
    record_set = RecordSet(id = "syn123") |> synGet()

    # Create and push a Grid session to generate validation results
    grid = Grid(record_set_id = record_set$id) |> synCreate()
    grid |> synSynchronize(sync_type = "PULL_PUSH")
    grid |> synDelete()

    # Re-fetch the RecordSet to get updated validation_file_handle_id
    record_set = record_set |> synGet()

    # Get the detailed validation results
    results_df = record_set |> synGetDetailedValidationResults()

    # Analyze the results
    cat("Total rows:", nrow(results_df), "\n")
    cat("Columns:", colnames(results_df), "\n")

    # Filter for valid and invalid rows
    # Note: is_valid is logical (TRUE/FALSE) for validated rows
    valid_rows = results_df[which(results_df$is_valid), ]
    invalid_rows = results_df[which(!results_df$is_valid), ]

    cat("Valid rows:", nrow(valid_rows), "\n")
    cat("Invalid rows:", nrow(invalid_rows), "\n")

    # View invalid rows with their error messages
    if (nrow(invalid_rows) > 0) {
        print(invalid_rows[, c("row_index", "validation_error_message")])
    }
}
}
\keyword{RecordSet}
