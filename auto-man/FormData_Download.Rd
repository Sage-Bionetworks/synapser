%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synDownload}
\alias{FormData_synDownload}
\docType{methods}
\title{
FormData :  download
}
\description{
Download the data file associated with this FormData object.
}
\usage{
synDownload(instance, synapse_id, download_location=NULL, synapse_client=NULL)
}
\arguments{
\item{instance}{(FormData) The FormData instance to operate on.}
\item{synapse_id}{(str) The Synapse ID of the entity that owns the file handle (e.g., "syn12345678").}
\item{download_location}{(Optional[str]) The directory where the file should be downloaded.}
\item{synapse_client}{(Optional[ForwardRef('Synapse')]) The Synapse client to use for the request.}
}
\value{
The path to the downloaded file.
}
\examples{
\dontrun{
## Download form data file

import asyncio
from synapseclient import Synapse
from synapseclient.models import File, FormData

async def download_form_data():
    syn = Synapse()
    syn.login()

    file = await File(id="syn123", download_file=False).get_async()
    file_handle_id = file.file_handle.id

    path = await FormData(data_file_handle_id=file_handle_id).download_async(synapse_id="syn123")

    print(f"Downloaded to: {path}")


asyncio.run(download_form_data())
}
}
\keyword{FormData}
