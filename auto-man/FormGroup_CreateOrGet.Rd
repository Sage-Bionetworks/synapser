%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synCreateOrGet}
\alias{FormGroup_synCreateOrGet}
\docType{methods}
\title{
FormGroup :  create_or_get
}
\description{
Create or get a FormGroup with the provided name. This method is idempotent. If a group with the provided name already exists and the caller has ACCESS_TYPE.READ permission the existing FormGroup will be returned.
}
\usage{
synCreateOrGet(instance, synapse_client=NULL)
}
\arguments{
\item{instance}{(FormGroup) The FormGroup instance to operate on.}
\item{synapse_client}{(Optional[ForwardRef('Synapse')]) Optional Synapse client instance for authentication.}
}
\value{
A FormGroup object containing the details of the created group.
}
\examples{
\dontrun{
## create a FormGroup

from synapseclient import Synapse
from synapseclient.models import FormGroup
import asyncio

async def create_my_form_group():
    syn = Synapse()
    syn.login()

    form_group = FormGroup(name="my_unique_form_group_name")
    form_group = await form_group.create_or_get_async()
    print(form_group)

asyncio.run(create_my_form_group())
}
}
\keyword{FormGroup}
