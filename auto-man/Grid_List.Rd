%
%  Auto-generated file, do not modify.
%  Instead, copy this file to the man/ folder, remove this warning, and edit freely.
%  Use Git to identify changes in this file which suggest where to change your edited copy.
%
\name{synList}
\alias{Grid_synList}
\docType{methods}
\title{
Grid :  list
}
\description{
Generator to get a list of active grid sessions for the user.
}
\usage{
synList(cls, source_id=NULL, synapse_client=NULL)
}
\arguments{
\item{cls}{(Grid) The Grid class (or an existing Grid instance) to dispatch this call to.}
\item{source_id}{(Optional[str]) Optional. When provided, only sessions with this synId will be returned.}
\item{synapse_client}{(Optional[Synapse]) If not passed in and caching was not disabled by \code{Synapse.allow_client_caching(False)} this will use the last created instance from the Synapse class constructor.}
}
\value{
Grid objects representing active grid sessions.
}
\keyword{Grid}
