# Utilities for getting Python method signatures and documentation
#
# Author: bhoff
###############################################################################

# Single source of truth for the pinned synapseclient (Python) version.
# Read directly (package namespace) by R/zzz.R, and via source() from disk
# by tools/installPythonClient.R and tools/createRdFiles.R, which run before
# the synapser package itself is installed.
PYTHON_CLIENT_VERSION <- "4.15"

# Declares the pinned synapseclient requirement and imports it. The `curator`
# extra supplies the dependencies (inflection, networkx, dataclasses-json,
# rdflib) that synGenerateJsonschema()/synGenerateJsonld() import at call time. synapser only
# supports the Python environment reticulate provisions with uv, so this forces
# that environment, overriding any RETICULATE_PYTHON the user set, and never
# installs into another one.
# RETICULATE_PYTHON = "managed" is checked first in reticulate's discovery
# (py_discover_config()), ahead of RETICULATE_PYTHON_ENV, use_python(),
# VIRTUAL_ENV and project .venv. It only takes effect if Python has not been
# initialized yet in this process, so the ephemeral check below stops when
# something else already bound another environment.
.importSynapseclient <- function() {
  Sys.setenv(RETICULATE_PYTHON = "managed")
  reticulate::py_require(
    paste("synapseclient[pandas,curator]==", PYTHON_CLIENT_VERSION, sep = "")
  )
  config <- reticulate::py_config()
  if (!isTRUE(config$ephemeral)) {
    stop(
      "synapser only runs in the Python environment reticulate manages ",
      "with uv, but Python was already initialized in this R session with:\n  ",
      config$python,
      "\nRestart R and load synapser before anything else that uses Python.",
      call. = FALSE
    )
  }
  reticulate::py_run_string("import synapseclient")
  invisible(NULL)
}

.addPythonAndFoldersToSysPath <- function(srcDir) {
  reticulate::py_run_string("import sys")
  reticulate::py_run_string(sprintf(
    "sys.path.insert(0, '%s')",
    file.path(srcDir, "python")
  ))
}

# for synapseclient.table module
.cherryPickTableFunctionFilter <- function(x) {
  if (x$name == "Table" || x$name == "build_table") {
    x
  }
}

.removeAllClassesClassFilter <- function(x) NULL


# for synapseclient.Synapse
.synapseClassMethodsToInclude <- c(
  "login",
  "logout",
  "setEndpoints",
  "sendMessage",
  "rest_get_async",
  "rest_put_async",
  "rest_post_async",
  "rest_delete_async"
)
.synapseClassFunctionFilter <- function(x) {
  if (any(x$name == .synapseClassMethodsToInclude)) x else NULL
}
# for synapseclient module
.removeAllFunctionsFunctionFilter <- function(x) NULL

# Non-async function names from synapseclient.operations; excluded from
# model class methods since they are already wrapped via the operations
# generateRWrappers call.
.operationsFunctionNames <- c(
  "get",
  "store",
  "delete",
  "download_list_files",
  "download_list_manifest",
  "download_list_add",
  "download_list_remove",
  "download_list_clear",
  "find_entity_id",
  "is_synapse_id",
  "md5_query",
  "onweb",
  "print_entity"
)

# TEMPORARY WORKAROUND: a few models are not supported by synapseclient.operations,
# so the model class's own method must stay wrapped rather than
# being culled in favour of the operations factory.
# These entries are consumed by .synapseModelClassFilter below, and the
# resulting dispatch-table entries are reached via .defineOperationsFallbacks()
# in R/zzz.R. Remove a class/method here once the upstream factory handles it.
# NOTE: Rd files for these models are generated automatically by tools/createRdFiles.R.
# manually ignore the individual methods file instead, adding examples to the Constructor page.
.operationsUnsupportedModelMethods <- list(
  WikiPage = c("get", "store", "delete"),
  WikiHistorySnapshot = c("get"),
  WikiHeader = c("get"),
  WikiOrderHint = c("get", "store"),
  Submission = c("get", "store", "delete"),
  SubmissionStatus = c("get", "store"),
  Evaluation = c("get"),
  Team = c("get"),
  Activity = c("get", "store", "delete"),
  UserProfile = c("get"),
  StorageLocation = c("get", "store"),
  Organization = c("get"),
  JSONSchema = c("get"),
  Agent = c("get"),
  AgentSession = c("get"),
  Column = c("get"),
  RecordSet = c("get"),
  CurationTask = c("get", "delete"),
  Grid = c("get")
)


.modelClassesToInclude <- c(
  "Agent",
  "AgentSession",
  "AgentPrompt",
  "Project",
  "Folder",
  "File",
  "Evaluation",
  "Submission",
  "SubmissionBundle",
  "SubmissionStatus",
  "Table",
  "Column",
  # JsonSubColumn is the constructible value type for Column's
  # `json_sub_columns` field (Optional[list[JsonSubColumn]]), required to
  # define a JSON-typed column
  "JsonSubColumn",
  "VirtualTable",
  "Dataset",
  # EntityRef is the constructible value type for Dataset's `items` field
  # and is constructed directly in the generated Dataset
  "EntityRef",
  "DatasetCollection",
  "EntityView",
  "MaterializedView",
  "SubmissionView",
  "Activity",
  # UsedEntity/UsedURL are the constructible value types for Activity's
  # `used`/`executed` fields
  "UsedEntity",
  "UsedURL",
  "Team",
  "UserProfile",
  # UserPreference is the constructible value type for UserProfile's
  # `preferences` field (Optional[list[UserPreference]])
  "UserPreference",
  # Curator models (metadata curation tasks, grids, and record sets)
  "CurationTask",
  # FileBasedMetadataTaskProperties/RecordBasedMetadataTaskProperties are the
  # constructible value types for CurationTask's `task_properties` field
  "FileBasedMetadataTaskProperties",
  "RecordBasedMetadataTaskProperties",
  # Compute-task value types: SampleSheetGeneration/RecordSetGeneration
  # ExecutionProperties go in CurationTask's `task_properties`, and the
  # matching ExecutionDetails are what synSetExecutionDetails() takes
  "SampleSheetGenerationExecutionProperties",
  "RecordSetGenerationExecutionProperties",
  "SampleSheetGenerationExecutionDetails",
  "RecordSetGenerationExecutionDetails",
  "RecordSet",
  "Grid",
  "Link",
  "Organization",
  "JSONSchema",
  "WikiOrderHint",
  "WikiHistorySnapshot",
  "WikiHeader",
  "WikiPage",
  # "FormData",
  "StorageLocation",
  "StorageLocationType"
)

.modelClassMethodsToOmit <- c(
  "format_for_manifest",
  "fill_from_dict",
  "to_synapse_request",
  "allow_client_caching"
)
# Module-level functions re-exported from synapseclient.models that are
# internal helpers rather than public API. Everything else that is synchronous
# and lives at module level becomes a free syn* function, so anything not meant
# for R callers has to be named here.
#
#   table_update_response_from_dict -- parses one element of a
#     TableUpdateTransactionResponse into its dataclass. It takes a raw REST
#     dict and returns a Python object, neither of which an R caller can
#     reasonably produce or consume.
.modelsFunctionNamesToOmit <- c(
  "table_update_response_from_dict"
)

# for synapseclient.models: expose synchronous, public functions only
.modelsFunctionFilter <- function(x) {
  if (endsWith(x$name, "_async")) {
    return(NULL)
  }
  if (any(x$name == .modelsFunctionNamesToOmit)) {
    return(NULL)
  }
  x
}

# for synapseclient.extensions.curator: expose the synchronous library
# functions only. The `_async` variants are dropped, like everywhere else.
# query_schema_registry is deprecated upstream, so it is not exposed.
.curatorFunctionsToOmit <- c("query_schema_registry")
.curatorFunctionFilter <- function(x) {
  if (endsWith(x$name, "_async") || any(x$name == .curatorFunctionsToOmit)) {
    NULL
  } else {
    x
  }
}

# for synapseclient.operations
.operationsFunctionNamesFilter <- function(x) {
  if (any(x$name == .operationsFunctionNames)) x else NULL
}

# Public dataclasses from synapseclient.operations that callers are meant to
# construct directly: the option classes that configure get()/store() calls
# (e.g. `StoreJSONSchemaOptions(schema_body = ..., version = ...)`, as shown in
# the generated examples for synBindSchema/synStore)
.operationsClassesToInclude <- c(
  "StoreFileOptions",
  "StoreContainerOptions",
  "StoreTableOptions",
  "StoreGridOptions",
  "StoreJSONSchemaOptions",
  "FileOptions",
  "ActivityOptions",
  "TableOptions",
  "LinkOptions",
  "DownloadListItem"
)
.operationsClassFilter <- function(x) {
  if (any(x$name == .operationsClassesToInclude)) x else NULL
}

# Grid query classes from synapseclient.models.curation. They are not exported
# from synapseclient.models, so the models pass never sees them. Callers build
# them to pass a QueryRequest to synValidateRows(), e.g.
# `QueryRequest(query = GridQuery(column_selection = list(SelectAll())))`.
# Their only method, to_synapse_request(), is internal and is dropped.
.curationQueryClassesToInclude <- c(
  "QueryRequest",
  "GridQuery",
  # SelectItem subclasses, for GridQuery's `column_selection`
  "SelectAll",
  "SelectByName",
  "SelectSelection",
  "CountStar",
  # Filter subclasses, for GridQuery's `filters`
  "RowIsValidFilter",
  "RowIdFilter",
  "RowSelectionFilter",
  "RowValidationResultFilter",
  "CellValueFilter"
)
.curationQueryClassFilter <- function(x) {
  if (!any(x$name == .curationQueryClassesToInclude)) {
    return(NULL)
  }
  if (!is.null(x$methods)) {
    x$methods <- Filter(
      function(method) !any(method$name == .modelClassMethodsToOmit),
      x$methods
    )
  }
  x
}

# for synapseclient.models
.synapseModelClassFilter <- function(x) {
  if (!any(x$name == .modelClassesToInclude)) {
    return(NULL)
  }
  if (!is.null(x$methods)) {
    # Methods this class must keep even though the operations factory nominally
    # owns the name -- see .operationsUnsupportedModelMethods.
    keepMethods <- .operationsUnsupportedModelMethods[[x$name]]
    culledMethods <- lapply(X = x$methods, function(method) {
      if (
        grepl("_async$", method$name) ||
          any(method$name == .modelClassMethodsToOmit) ||
          (any(method$name == .operationsFunctionNames) &&
            !(method$name %in% keepMethods))
      ) {
        NULL
      } else {
        method
      }
    })
    # removes methods marked as NULL from culledMethods.
    x$methods <- Filter(Negate(is.null), culledMethods)
  }
  x
}


# Helper function to get predefined function name mapping for synapseclient.models
#
# @return A list containing explicit mapping configuration for synapseclient.models functions
.functionNameMappingSynapse <- function() {
  list(
    explicit = list(
      "synRestGetAsync" = "synRestGet",
      "synRestPutAsync" = "synRestPut",
      "synRestPostAsync" = "synRestPost",
      "synRestDeleteAsync" = "synRestDelete"
    )
  )
}
.functionNameMappingSynapseclientModels <- function() {
  list(
    explicit = list(
      "synDisassociateFromEntity" = "synDisassociateActivityFromEntity",
      "synFromId" = "synGetFromId",
      "synFromName" = "synGetFromName",
      "synFromPath" = "synGetFromPath",
      "synInvite" = "synInviteToTeam",
      "synMembers" = "synGetTeamMembers",
      "synOpenInvitations" = "synGetOpenInvitations",
      "synFromUsername" = "synGetFromUsername",
      "synFromName" = "synGetFromName",
      "synFromParent" = "synGetFromParent"
    )
  )
}
