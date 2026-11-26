%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synGetDetailedValidationResults}
\alias{RecordSet_synGetDetailedValidationResults}
\docType{methods}
\title{
RecordSet :  get_detailed_validation_results
}
\description{
Get detailed validation results for the RecordSet as a pandas DataFrame.

This method downloads a CSV file containing detailed validation results for each row
in the RecordSet. The validation results are generated when a RecordSet with a bound
JSON schema is synchronized (pushed) from a Grid session. The CSV contains columns:
- row_index: The index of the row in the RecordSet
- is_valid: Boolean indicating if the row is valid according to the schema
- validation_error_message: The primary validation error message (if any)
- all_validation_messages: All validation messages for the row (if any)
}
\usage{
synGetDetailedValidationResults(instance, download_location=NULL, synapse_client=NULL)
}
\arguments{
\item{instance}{(RecordSet) The RecordSet instance to operate on.}
\item{download_location}{(Optional[str]) Optional directory path where the validation results CSV should be downloaded. If not specified, the file will be downloaded to the Synapse cache directory. If the file is already cached, it will use the cached version unless a different download_location is specified.}
\item{synapse_client}{(Optional[Synapse]) If not passed in and caching was not disabled by \code{Synapse.allow_client_caching(False)}, this will use the last created instance from the Synapse class constructor.}
}
\value{
A pandas DataFrame containing the validation results, or None if no
    validation_file_handle_id is available (with a warning logged).
}
\examples{
\dontrun{
## Get validation results for a RecordSet
    # Get detailed validation results after synchronizing from a Grid session:

    import asyncio
    from synapseclient import Synapse
    from synapseclient.models import RecordSet, Grid
    from synapseclient.models.curation import SyncType

    async def main():
        syn = Synapse()
        syn.login()

        # Assuming you have a RecordSet with a bound schema
        record_set = await RecordSet(id="syn123").get_async()

        # Create and push a Grid session to generate validation results
        grid = await Grid(record_set_id=record_set.id).create_async()
        await grid.synchronize_async(sync_type=SyncType.PULL_PUSH)
        await grid.delete_async()

        # Re-fetch the RecordSet to get updated validation_file_handle_id
        record_set = await record_set.get_async()

        # Get the detailed validation results
        results_df = await record_set.get_detailed_validation_results_async()

        # Analyze the results
        print(f"Total rows: {len(results_df)}")
        print(f"Columns: {results_df.columns.tolist()}")

        # Filter for valid and invalid rows
        # Note: is_valid is boolean (True/False) for validated rows
        valid_rows = results_df[results_df['is_valid'] == True]  # noqa: E712
        invalid_rows = results_df[results_df['is_valid'] == False]  # noqa: E712

        print(f"Valid rows: {len(valid_rows)}")
        print(f"Invalid rows: {len(invalid_rows)}")

        # View invalid rows with their error messages
        if len(invalid_rows) > 0:
            print(invalid_rows[['row_index', 'validation_error_message']])

    asyncio.run(main())
}
}
\keyword{RecordSet}
