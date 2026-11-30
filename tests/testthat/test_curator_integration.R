# Integration tests for the curator models and synapseclient.extensions.curator
# wrappers. They talk to Synapse, so they run only when synLogin() succeeds
# with the credentials in ~/.synapseConfig (CI installs them in the
# install-test-config step) and are skipped otherwise.
#
# One way to run the tests is devtools::test(filter = "curator_integration")
# from the synapser package directory.

context("curator integration (requires Synapse credentials)")

.skipUnlessLoggedIn <- function() {
  skip_on_cran()
  loggedIn <- tryCatch(
    {
      synLogin(silent = TRUE)
      TRUE
    },
    error = function(e) FALSE
  )
  skip_if_not(loggedIn, "Synapse credentials are not available")
}

# A curated Sage schema that is registered in the schema registry table
# (syn69735275), so the tests do not need to register one of their own.
.registryDcc <- "ad"
.registryDatatype <- "IndividualAnimalMetadataTemplate"

# CI runs the test matrix in parallel against the same Synapse account.
.uniqueProjectName <- function() {
  sprintf(
    "synapser-curator-%s-%d",
    format(Sys.time(), "%Y%m%d%H%M%S"),
    sample.int(1e6, 1)
  )
}

.exampleDataModel <- function() {
  path <- tempfile(fileext = ".model.csv")
  writeLines(
    c(
      paste(
        "Attribute,Description,Valid Values,DependsOn,Properties,Required,",
        "Parent,DependsOn Component,Source,Validation Rules",
        sep = ""
      ),
      "Patient,,,\"PatientID, Sex\",,FALSE,DataType,,,",
      "PatientID,,,,,TRUE,DataProperty,,,",
      "Sex,,\"Female, Male\",,,TRUE,DataProperty,,,"
    ),
    path
  )
  path
}

test_that("synGenerateJsonschema writes a schema for a list of data types", {
  .skipUnlessLoggedIn()
  outDir <- tempfile("schemas")
  dir.create(outDir)
  on.exit(unlink(outDir, recursive = TRUE), add = TRUE)

  result <- synGenerateJsonschema(
    data_model_source = .exampleDataModel(),
    output = outDir,
    data_types = list("Patient"),
    synapse_client = syn
  )

  expect_length(result, 2)
  expect_true(any(grepl("Patient", list.files(outDir))))
})

test_that("synGenerateJsonld writes a JSON-LD data model", {
  .skipUnlessLoggedIn()
  out <- tempfile(fileext = ".jsonld")
  on.exit(unlink(out), add = TRUE)

  synGenerateJsonld(
    schema = .exampleDataModel(),
    data_model_labels = "class_label",
    output_jsonld = out
  )

  expect_true(file.exists(out))
})

test_that("record-based curation task round trip", {
  .skipUnlessLoggedIn()

  schemaUri <- synQuerySchemaRegistry(
    dcc = .registryDcc,
    datatype = .registryDatatype
  )
  expect_true(is.character(schemaUri) && nchar(schemaUri) > 0)

  project <- synStore(Project(name = .uniqueProjectName()))
  on.exit(synDelete(project), add = TRUE)
  folder <- synStore(Folder(name = "records", parent_id = project$id))

  result <- synCreateRecordBasedMetadataTask(
    folder_id = folder$id,
    record_set_name = "CuratorRecords",
    record_set_description = "synapser integration test",
    curation_task_name = "CuratorRecordTask",
    upsert_keys = list("individualID"),
    instructions = "synapser integration test",
    schema_uri = schemaUri,
    bind_schema_to_record_set = TRUE,
    create_grid = FALSE
  )
  recordSet <- result[[1]]
  task <- result[[2]]

  # synGet() reaches the models' own get(), which the operations factory
  # does not support for these classes.
  expect_equal(
    "CuratorRecords",
    synGet(RecordSet(id = recordSet$id))$name
  )
  expect_equal(
    recordSet$id,
    synGet(RecordSet(id = recordSet$id), include_activity = TRUE)$id
  )
  fetchedTask <- CurationTask(task_id = task$task_id) |> synGet()
  expect_equal("CuratorRecordTask", fetchedTask$data_type)

  # `task` comes out of the returned list with reticulate's dotted class tag;
  # dispatch must still find the CurationTask worker.
  status <- task |> synGetStatus()
  expect_equal(task$task_id, status$task_id)

  tasks <- as.list(synList(CurationTask, project_id = project$id))
  expect_true(task$task_id %in% vapply(tasks, function(t) t$task_id, 0L))

  grid <- Grid(record_set_id = recordSet$id) |> synCreate()
  expect_false(is.null(grid$session_id))
  expect_equal(
    grid$session_id,
    synGet(Grid(session_id = grid$session_id))$session_id
  )
  sessions <- as.list(synList(Grid, source_id = recordSet$id))
  expect_true(
    grid$session_id %in% vapply(sessions, function(g) g$session_id, "")
  )
  grid |> synDelete()

  # synDelete() reaches CurationTask's own delete(), which can also remove
  # the task's RecordSet.
  task |> synDelete(delete_source = TRUE)
  expect_error(CurationTask(task_id = task$task_id) |> synGet())
  expect_error(synGet(RecordSet(id = recordSet$id)))
})

test_that("file-based curation task creates an entity view and a task", {
  .skipUnlessLoggedIn()

  schemaUri <- synQuerySchemaRegistry(
    dcc = .registryDcc,
    datatype = .registryDatatype
  )
  project <- synStore(Project(name = .uniqueProjectName()))
  on.exit(synDelete(project), add = TRUE)
  folder <- synStore(Folder(name = "files", parent_id = project$id))

  result <- synCreateFileBasedMetadataTask(
    folder_id = folder$id,
    curation_task_name = "CuratorFileTask",
    instructions = "synapser integration test",
    entity_view_name = "Curator file view",
    schema_uri = schemaUri,
    return_entities = TRUE
  )
  entityView <- result[[1]]
  task <- result[[2]]

  expect_equal(folder$id, entityView$parent_id)
  expect_equal(
    entityView$id,
    task$task_properties$file_view_id
  )
  task |> synDelete()
})
