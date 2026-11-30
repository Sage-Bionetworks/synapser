\name{synCreateOrGet}
\alias{FormGroup_synCreateOrGet}
\docType{methods}
\title{
FormGroup :  create_or_get
}
\description{
Create or get a FormGroup with the provided name. This method is idempotent. If a group with the provided name already exists and the caller has \href{https://rest-docs.synapse.org/rest/org/sagebionetworks/repo/model/ACCESS_TYPE.html}{READ} permission, the existing FormGroup will be returned.
}
\usage{
synCreateOrGet(instance, synapse_client=NULL)
}
\arguments{
\item{instance}{(FormGroup) The FormGroup instance to operate on. Its \code{name} must be set.}
\item{synapse_client}{(Optional[Synapse]) Optional Synapse client instance for authentication. If not passed in, the last created instance from the Synapse class constructor will be used.}
}
\value{
A FormGroup object containing the details of the created (or existing) group.
}
\examples{
\dontrun{
## Create a FormGroup
    library(synapser)
    synLogin()

    form_group = FormGroup(name = "my_unique_form_group_name") |> synCreateOrGet()
    print(form_group)
}
}
\keyword{FormGroup}
