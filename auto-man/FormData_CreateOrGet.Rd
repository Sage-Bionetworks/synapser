%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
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
\item{instance}{(FormData) The FormData instance to operate on.}
\item{synapse_client}{(Optional[ForwardRef('Synapse')]) The Synapse client to use for the request.}
}
\value{
A FormData object containing the details of the created form data.
}
\examples{
\dontrun{
## Create a FormData

from synapseclient import Synapse
from synapseclient.models import FormData, File
import asyncio

async def create_my_form_data():
    syn = Synapse()
    syn.login()

    file = await File(id="syn123", download_file=False).get_async()
    file_handle_id = file.file_handle.id

    form_data = FormData(
        group_id="123",
        name="my_form_data_name",
        data_file_handle_id=file_handle_id
    )
    form_data = await form_data.create_or_get_async()

    print(f"Created FormData: {form_data.form_data_id}")
    print(f"Name: {form_data.name}")
    print(f"Group ID: {form_data.group_id}")
    print(f"Created By: {form_data.created_by}")
    print(f"Created On: {form_data.created_on}")
    print(f"Data File Handle ID: {form_data.data_file_handle_id}")

    if form_data.submission_status:
        print(f"Submission State: {form_data.submission_status.state.value}")

asyncio.run(create_my_form_data())
}
}
\keyword{FormData}
