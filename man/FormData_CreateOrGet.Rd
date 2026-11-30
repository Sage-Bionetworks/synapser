\name{synCreateOrGet}
\alias{FormData_synCreateOrGet}
\docType{methods}
\title{
FormData :  create_or_get
}
\description{
Create or get a new FormData object. The caller will own the resulting object and will have access to read, update, and delete the FormData object.
}
\usage{
synCreateOrGet(instance, synapse_client=NULL)
}
\arguments{
\item{instance}{(FormData) The FormData instance to operate on. Its \code{group_id}, \code{name} and \code{data_file_handle_id} must be set.}
\item{synapse_client}{(Optional[Synapse]) The Synapse client to use for the request. If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
A FormData object containing the details of the created form data.
}
\examples{
\dontrun{
## Create a FormData
    library(synapser)
    synLogin()

    file = File(id = "syn123", download_file = FALSE) |> synGet()
    file_handle_id = file$file_handle$id

    form_data = FormData(
        group_id = "123",
        name = "my_form_data_name",
        data_file_handle_id = file_handle_id
    ) |> synCreateOrGet()

    print(sprintf("Created FormData: \%s", form_data$form_data_id))
    print(sprintf("Name: \%s", form_data$name))
    print(sprintf("Group ID: \%s", form_data$group_id))
    print(sprintf("Created By: \%s", form_data$created_by))
    print(sprintf("Created On: \%s", form_data$created_on))
    print(sprintf("Data File Handle ID: \%s", form_data$data_file_handle_id))

    if (!is.null(form_data$submission_status)) {
        print(sprintf("Submission State: \%s", form_data$submission_status$state))
    }
}
}
\keyword{FormData}
