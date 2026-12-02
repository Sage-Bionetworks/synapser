# One way to run the test is using devtools::test(filter = "PythonPkgWrapperUtils")
# from the synapser package directory.
context("test PythonPkgWrapperUtils")

# ---------------------------------------------------------------------------
# .retagShortClassName
# ---------------------------------------------------------------------------

test_that(".retagShortClassName collapses a fully-qualified Python class path to shortName + python.builtin.object", {
  obj <- structure(list(), class = "synapseclient.models.table.Table")
  result <- .retagShortClassName(obj)
  expect_equal(c("Table", "python.builtin.object"), class(result))
})

test_that(".retagShortClassName trims a long MRO chain down to shortName + python.builtin.object", {
  obj <- structure(
    list(),
    class = c(
      "synapseclient.models.file.File",
      "synapseclient.models.mixins.access_control.AccessControllable",
      "typing.Generic",
      "python.builtin.object"
    )
  )
  result <- .retagShortClassName(obj)
  expect_equal(c("File", "python.builtin.object"), class(result))
})

test_that(".retagShortClassName leaves an already-short class name unchanged", {
  obj <- structure(list(), class = "Synapse")
  result <- .retagShortClassName(obj)
  expect_equal("Synapse", class(result))
})

test_that(".retagShortClassName leaves a lowercase final segment unchanged", {
  obj <- structure(list(), class = "python.builtin.dict")
  result <- .retagShortClassName(obj)
  expect_equal("python.builtin.dict", class(result)[1])
})

test_that(".retagShortClassName leaves plain R types unchanged", {
  expect_equal("numeric", class(.retagShortClassName(42))[1])
  expect_equal("character", class(.retagShortClassName("hi"))[1])
  expect_equal("list", class(.retagShortClassName(list()))[1])
})

test_that(".retagShortClassName collapses any class containing GeneratorWrapper to GeneratorWrapper + python.builtin.object", {
  obj <- structure(
    list(),
    class = "synapseclient.core.async_utils.GeneratorWrapper"
  )
  result <- .retagShortClassName(obj)
  expect_equal(c("GeneratorWrapper", "python.builtin.object"), class(result))
})

test_that(".retagShortClassName collapses any class containing CsvFileTable to CsvFileTable + python.builtin.object", {
  obj <- structure(list(), class = "synapseclient.table.CsvFileTable")
  result <- .retagShortClassName(obj)
  expect_equal(c("CsvFileTable", "python.builtin.object"), class(result))
})

test_that(".retagShortClassName does not error on NULL", {
  expect_null(.retagShortClassName(NULL))
})

# ---------------------------------------------------------------------------
# capitalizeFirstLetter
# ---------------------------------------------------------------------------

test_that("capitalizeFirstLetter capitalizes single lowercase word", {
  expect_equal("Hello", capitalizeFirstLetter("hello"))
})

test_that("capitalizeFirstLetter leaves already-capitalized word unchanged", {
  expect_equal("Hello", capitalizeFirstLetter("Hello"))
})

test_that("capitalizeFirstLetter handles single character", {
  expect_equal("A", capitalizeFirstLetter("a"))
})

test_that("capitalizeFirstLetter only changes the first character", {
  expect_equal("HELLO", capitalizeFirstLetter("hELLO"))
})

# ---------------------------------------------------------------------------
# snakeToCamel
# ---------------------------------------------------------------------------

test_that("snakeToCamel converts snake_case to CamelCase", {
  expect_equal("FindEntityId", snakeToCamel("find_entity_id"))
})

test_that("snakeToCamel capitalizes a single word", {
  expect_equal("Get", snakeToCamel("get"))
})

test_that("snakeToCamel handles two-part name", {
  expect_equal("IsSynapseId", snakeToCamel("is_synapse_id"))
})

test_that("snakeToCamel handles three-part download_list_files style names", {
  expect_equal("DownloadListFiles", snakeToCamel("download_list_files"))
})

# ---------------------------------------------------------------------------
# addPrefix
# ---------------------------------------------------------------------------

test_that("addPrefix prepends prefix to camelCase name", {
  expect_equal("synGet", addPrefix("get", "syn"))
})

test_that("addPrefix converts snake_case before prepending", {
  expect_equal("synFindEntityId", addPrefix("find_entity_id", "syn"))
})

test_that("addPrefix works with three-part snake_case", {
  expect_equal("synDownloadListFiles", addPrefix("download_list_files", "syn"))
})

# ---------------------------------------------------------------------------
# removeNulls
# ---------------------------------------------------------------------------

test_that("removeNulls removes NULL elements from a list", {
  expect_equal(
    list("a", "b", "c"),
    removeNulls(list("a", NULL, "b", NULL, "c"))
  )
})

test_that("removeNulls returns list unchanged when no NULLs present", {
  input <- list("a", "b", "c")
  expect_equal(input, removeNulls(input))
})

test_that("removeNulls returns empty list when all elements are NULL", {
  expect_equal(list(), removeNulls(list(NULL, NULL)))
})

# ---------------------------------------------------------------------------
# getFunctionInfo
# ---------------------------------------------------------------------------

# A fresh, minimal Python module (rather than e.g. "builtins") so the single
# function it holds is guaranteed introspectable, and functionFilter/mapping
# behavior isn't at the mercy of whatever else happens to live in a real module.
.withTestPyModule <- function() {
  reticulate::py_run_string(paste(
    "import types, sys",
    "_synapser_test_module = types.ModuleType('synapser_test_module')",
    "def my_test_func(x, y=1):",
    "    \"\"\"test doc\"\"\"",
    "    return x + y",
    "_synapser_test_module.my_test_func = my_test_func",
    "sys.modules['synapser_test_module'] = _synapser_test_module",
    sep = "\n"
  ))
}

test_that("getFunctionInfo applies functionNameMapping to rName and title", {
  .withTestPyModule()
  mapping <- list(explicit = list(synMyTestFunc = "synCustomName"))
  result <- getFunctionInfo(
    pyPkg = "synapser_test_module",
    module = "synapser_test_module",
    functionPrefix = "syn",
    functionNameMapping = mapping
  )
  expect_equal(1L, length(result))
  expect_equal("my_test_func", result[[1]]$pyName)
  expect_equal("synCustomName", result[[1]]$rName)
  expect_equal("synCustomName", result[[1]]$title)
})

test_that("getFunctionInfo falls back to the default prefixed name when not in functionNameMapping", {
  .withTestPyModule()
  mapping <- list(explicit = list(synSomeOtherFunc = "synCustomName"))
  result <- getFunctionInfo(
    pyPkg = "synapser_test_module",
    module = "synapser_test_module",
    functionPrefix = "syn",
    functionNameMapping = mapping
  )
  expect_equal("synMyTestFunc", result[[1]]$rName)
  expect_equal("synMyTestFunc", result[[1]]$title)
})

test_that("getFunctionInfo with NULL functionNameMapping uses the default prefixed name", {
  .withTestPyModule()
  result <- getFunctionInfo(
    pyPkg = "synapser_test_module",
    module = "synapser_test_module",
    functionPrefix = "syn"
  )
  expect_equal("synMyTestFunc", result[[1]]$rName)
  expect_equal("synMyTestFunc", result[[1]]$title)
})

# ---------------------------------------------------------------------------
# determineArgsAndKwArgs
# ---------------------------------------------------------------------------

test_that("determineArgsAndKwArgs separates positional and keyword args", {
  result <- determineArgsAndKwArgs("syn123", limit = 10L, includeTypes = "file")
  expect_equal(list("syn123"), result$args)
  expect_equal(list(limit = 10L, includeTypes = "file"), result$kwargs)
})

test_that("determineArgsAndKwArgs handles only positional args", {
  result <- determineArgsAndKwArgs("a", "b", "c")
  expect_equal(list("a", "b", "c"), result$args)
  expect_equal(list(), result$kwargs)
})

test_that("determineArgsAndKwArgs handles only keyword args", {
  result <- determineArgsAndKwArgs(entity = "syn123", downloadFile = TRUE)
  expect_equal(list(), result$args)
  expect_equal(list(entity = "syn123", downloadFile = TRUE), result$kwargs)
})

test_that("determineArgsAndKwArgs handles no args", {
  result <- determineArgsAndKwArgs()
  expect_equal(list(), result$args)
  expect_equal(list(), result$kwargs)
})

test_that("determineArgsAndKwArgs handles NULL positional arg", {
  result <- determineArgsAndKwArgs(NULL)
  expect_equal(list(NULL), result$args)
  expect_equal(list(), result$kwargs)
})

test_that("determineArgsAndKwArgs handles NULL keyword arg", {
  result <- determineArgsAndKwArgs(entity = NULL)
  expect_equal(list(), result$args)
  expect_equal(list(entity = NULL), result$kwargs)
})

test_that("determineArgsAndKwArgs errors when positional follows keyword", {
  expect_error(determineArgsAndKwArgs(a = "x", "y"))
})

test_that("determineArgsAndKwArgs last value wins on duplicate keyword argument", {
  result <- determineArgsAndKwArgs(entity = "syn123", entity = "syn456")
  expect_equal(list(entity = "syn456"), result$kwargs)
})

# ---------------------------------------------------------------------------
# .createFormalArgs
# ---------------------------------------------------------------------------

test_that(".createFormalArgs returns empty list for no-param function", {
  pyParams <- list(
    args = list(),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  expect_length(.createFormalArgs(pyParams), 0)
})

test_that(".createFormalArgs creates required args with no defaults", {
  pyParams <- list(
    args = c("x", "y"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )

  result <- .createFormalArgs(pyParams)

  expect_named(result, c("x", "y"))
  expect_identical(result$x, quote(expr = ))
  expect_identical(result$y, quote(expr = ))
})

test_that(".createFormalArgs strips self from arg list", {
  pyParams <- list(
    args = list("self", "x"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  result <- .createFormalArgs(pyParams)
  expect_true("x" %in% names(result))
  expect_false("self" %in% names(result))
})

test_that(".createFormalArgs assigns defaults to trailing args", {
  pyParams <- list(
    args = c("x", "y", "z"),
    defaults = list(10, "hello"),
    varargs = NULL,
    keywords = NULL
  )

  result <- .createFormalArgs(pyParams)

  expect_named(result, c("x", "y", "z"))
  expect_identical(result$x, quote(expr = ))
  expect_identical(result$y, 10)
  expect_identical(result$z, "hello")
})

test_that(".createFormalArgs adds dots when varargs is present", {
  pyParams <- list(
    args = c("x"),
    defaults = list(),
    varargs = "args",
    keywords = NULL
  )

  result <- .createFormalArgs(pyParams)

  expect_named(result, c("x", "..."))
  expect_identical(result$x, quote(expr = ))
  expect_identical(result$..., quote(expr = ))
})

test_that(".createFormalArgs adds dots when keywords is present", {
  pyParams <- list(
    args = c("x"),
    defaults = list(),
    varargs = NULL,
    keywords = "kwargs"
  )

  result <- .createFormalArgs(pyParams)

  expect_named(result, c("x", "..."))
  expect_identical(result$x, quote(expr = ))
  expect_identical(result$..., quote(expr = ))
})

test_that(".createFormalArgs handles no args but varargs present", {
  pyParams <- list(
    args = list(),
    defaults = list(),
    varargs = "args",
    keywords = NULL
  )

  result <- .createFormalArgs(pyParams)

  expect_named(result, "...")
  expect_identical(result$..., quote(expr = ))
})
# ---------------------------------------------------------------------------
# applyFunctionNameMapping
# ---------------------------------------------------------------------------

test_that("applyFunctionNameMapping returns default name when no mapping", {
  expect_equal(
    "synFindEntityId",
    applyFunctionNameMapping("synFindEntityId", NULL)
  )
})

test_that("applyFunctionNameMapping applies explicit mapping", {
  mapping <- list(explicit = list("synFromPathFile" = "synGetFileFromPath"))
  expect_equal(
    "synGetFileFromPath",
    applyFunctionNameMapping("synFromPathFile", mapping)
  )
})

test_that("applyFunctionNameMapping returns default when name not in map", {
  mapping <- list(explicit = list("synFromPathFile" = "synGetFileFromPath"))
  expect_equal("synUnmapped", applyFunctionNameMapping("synUnmapped", mapping))
})

test_that("applyFunctionNameMapping applies all predefined Synapse class mappings", {
  mapping <- .functionNameMappingSynapse()
  expect_equal(
    "synRestGet",
    applyFunctionNameMapping("synRestGetAsync", mapping)
  )
  expect_equal(
    "synRestPut",
    applyFunctionNameMapping("synRestPutAsync", mapping)
  )
  expect_equal(
    "synRestPost",
    applyFunctionNameMapping("synRestPostAsync", mapping)
  )
  expect_equal(
    "synRestDelete",
    applyFunctionNameMapping("synRestDeleteAsync", mapping)
  )
})

test_that("applyFunctionNameMapping applies all predefined synapseclient.models mappings", {
  mapping <- .functionNameMappingSynapseclientModels()
  expect_equal(
    "synDisassociateActivityFromEntity",
    applyFunctionNameMapping("synDisassociateFromEntity", mapping)
  )
  expect_equal(
    "synGetFromPath",
    applyFunctionNameMapping("synFromPath", mapping)
  )
  expect_equal(
    "synInviteToTeam",
    applyFunctionNameMapping("synInvite", mapping)
  )
  expect_equal(
    "synGetTeamMembers",
    applyFunctionNameMapping("synMembers", mapping)
  )
  expect_equal(
    "synGetOpenInvitations",
    applyFunctionNameMapping("synOpenInvitations", mapping)
  )
})


# ---------------------------------------------------------------------------
# .replaceAuthMessage
# ---------------------------------------------------------------------------

test_that(".replaceAuthMessage replaces Python auth error with R-friendly message", {
  pythonMsg <- paste0(
    "You have not provided valid credentials for Synapse.",
    " Please provide your credentials for more information."
  )
  result <- .replaceAuthMessage(pythonMsg)
  expect_true(grepl("synLogin()", result, fixed = TRUE))
  expect_true(grepl("authentication", result, fixed = TRUE))
})

test_that(".replaceAuthMessage leaves unrelated text unchanged", {
  unrelated <- "Some other error occurred."
  expect_equal(unrelated, .replaceAuthMessage(unrelated))
})

test_that(".replaceAuthMessage replaces multi-line Python auth error with R-friendly message", {
  # (?s) dotall flag is required so .* matches across embedded newlines in the
  # real Python auth exception text.
  pythonMsg <- paste0(
    "You have not provided valid credentials for Synapse.\n",
    "Visit https://synapse.org to create a personal access token.\n",
    "Please provide your credentials for more information."
  )
  result <- .replaceAuthMessage(pythonMsg)
  expect_true(grepl("synLogin()", result, fixed = TRUE))
  expect_false(grepl("Visit https://synapse.org", result, fixed = TRUE))
})

# ---------------------------------------------------------------------------
# cleanUpStackTrace
# ---------------------------------------------------------------------------

test_that("cleanUpStackTrace returns the result of the callable", {
  expect_equal(42L, cleanUpStackTrace(function() 42L, list()))
})

test_that("cleanUpStackTrace passes args to the callable", {
  expect_equal(42L, cleanUpStackTrace(function(x, y) x + y, list(10L, 32L)))
})

test_that("cleanUpStackTrace propagates errors from the callable", {
  expect_error(
    cleanUpStackTrace(function() stop("expected test error"), list()),
    "expected test error"
  )
})

test_that("cleanUpStackTrace extracts message after boundary marker in non-verbose mode", {
  old_verbose <- getOption("verbose")
  on.exit(options(verbose = old_verbose))
  options(verbose = FALSE)

  callable <- function() {
    stop("python traceback\nexception-message-boundary\nclean user message")
  }
  err <- tryCatch(
    cleanUpStackTrace(callable, list()),
    error = function(e) e$message
  )
  expect_true(grepl("clean user message", err))
  expect_false(grepl("python traceback", err))
})

test_that("cleanUpStackTrace preserves full error when verbose is TRUE", {
  old_verbose <- getOption("verbose")
  on.exit(options(verbose = old_verbose))
  options(verbose = TRUE)

  callable <- function() {
    stop("python traceback\nexception-message-boundary\nclean user message")
  }
  err <- tryCatch(
    cleanUpStackTrace(callable, list()),
    error = function(e) e$message
  )
  expect_true(grepl("python traceback", err))
  expect_true(grepl("clean user message", err))
})

test_that("cleanUpStackTrace does not split error without a boundary marker", {
  old_verbose <- getOption("verbose")
  on.exit(options(verbose = old_verbose))
  options(verbose = FALSE)

  callable <- function() stop("just a plain error")
  err <- tryCatch(
    cleanUpStackTrace(callable, list()),
    error = function(e) e$message
  )
  expect_true(grepl("just a plain error", err))
})

# ---------------------------------------------------------------------------
# defineEnum / autoGenerateEnum
# ---------------------------------------------------------------------------

test_that("defineEnum calls callback with correct name, keys, and values", {
  received <- list()
  mockCallback <- function(name, keys, values) {
    received <<- list(name = name, keys = keys, values = values)
  }
  defineEnum(mockCallback, "MyEnum", c("KEY1", "KEY2"), c(1L, 2L))
  expect_equal("MyEnum", received$name)
  expect_equal(c("KEY1", "KEY2"), received$keys)
  expect_equal(c(1L, 2L), received$values)
})

test_that("autoGenerateEnum calls defineEnum for every entry in enumInfo", {
  received <- list()
  mockCallback <- function(name, keys, values) {
    received[[name]] <<- list(keys = keys, values = values)
  }
  enumInfo <- list(
    list(name = "Enum1", keys = c("A"), values = c(1L)),
    list(name = "Enum2", keys = c("X", "Y"), values = c(10L, 20L))
  )
  autoGenerateEnum(mockCallback, enumInfo)
  expect_true("Enum1" %in% names(received))
  expect_true("Enum2" %in% names(received))
  expect_equal(c("X", "Y"), received$Enum2$keys)
  expect_equal(c(10L, 20L), received$Enum2$values)
})

test_that("autoGenerateEnum is a no-op for empty enumInfo", {
  called <- FALSE
  mockCallback <- function(name, keys, values) {
    called <<- TRUE
  }
  autoGenerateEnum(mockCallback, list())
  expect_false(called)
})

# ---------------------------------------------------------------------------
# .splitGoogleStyleSections
# ---------------------------------------------------------------------------

test_that(".splitGoogleStyleSections returns empty description and no sections for NULL", {
  result <- .splitGoogleStyleSections(NULL)
  expect_equal("", result$description)
  expect_equal(list(), result$sections)
})

test_that(".splitGoogleStyleSections returns empty description and no sections for empty string", {
  result <- .splitGoogleStyleSections("")
  expect_equal("", result$description)
  expect_equal(list(), result$sections)
})

test_that(".splitGoogleStyleSections treats all text as description when there are no headers", {
  raw <- "Just a plain description.\nWith a second line."
  result <- .splitGoogleStyleSections(raw)
  expect_equal(raw, result$description)
  expect_equal(list(), result$sections)
})

test_that(".splitGoogleStyleSections handles inline titles, multiple sections, and a trailing body", {
  raw <- paste(
    "A function.",
    "Arguments:",
    "    name: the name",
    "Example: Using this function",
    "    do_thing()",
    "Raises:",
    "    ValueError: bad input",
    "    TypeError: also bad",
    sep = "\n"
  )
  result <- .splitGoogleStyleSections(raw)
  expect_equal(3L, length(result$sections))

  # description
  expect_equal("A function.", result$description)

  # multiple sections split at each header boundary
  expect_equal("Arguments", result$sections[[1]]$header)
  expect_equal("    name: the name", result$sections[[1]]$body)

  # inline title on the header line
  expect_equal("Example", result$sections[[2]]$header)
  expect_equal("Using this function", result$sections[[2]]$title)
  expect_equal("    do_thing()", result$sections[[2]]$body)

  # last section's body runs to the end of the docstring
  expect_equal("Raises", result$sections[[3]]$header)
  expect_equal(
    "    ValueError: bad input\n    TypeError: also bad",
    result$sections[[3]]$body
  )
})

test_that(".splitGoogleStyleSections gives an empty body to a header with no following lines", {
  raw <- "Summary.\nNote:"
  result <- .splitGoogleStyleSections(raw)
  expect_equal("", result$sections[[1]]$body)
})

test_that(".splitGoogleStyleSections keeps repeated Example headers as separate sections", {
  raw <- paste(
    "A function.",
    "Example: First one",
    "    first()",
    "Example: Second one",
    "    second()",
    sep = "\n"
  )
  result <- .splitGoogleStyleSections(raw)
  expect_equal(2L, length(result$sections))
  # description
  expect_equal("A function.", result$description)

  # multiple sections split at each header boundary
  expect_equal("Example", result$sections[[1]]$header)
  expect_equal("First one", result$sections[[1]]$title)
  expect_equal("    first()", result$sections[[1]]$body)
  expect_equal("Example", result$sections[[2]]$header)
  expect_equal("Second one", result$sections[[2]]$title)
  expect_equal("    second()", result$sections[[2]]$body)
})

# ---------------------------------------------------------------------------
# .sectionsWithHeader
# ---------------------------------------------------------------------------

test_that(".sectionsWithHeader keeps only sections whose header is in the headers list", {
  sections <- list(
    list(header = "Arguments", title = "", body = "args body"),
    list(header = "Returns", title = "", body = "returns body"),
    list(header = "Raises", title = "", body = "raises body")
  )
  result <- .sectionsWithHeader(sections, c("Returns", "Return", "Raises"))
  expect_equal(2L, length(result))
  expect_equal("Returns", result[[1]]$header)
  expect_equal("returns body", result[[1]]$body)
  expect_equal("Raises", result[[2]]$header)
  expect_equal("raises body", result[[2]]$body)
})

test_that(".sectionsWithHeader preserves the original order of matching sections", {
  sections <- list(
    list(header = "Example", title = "First", body = "1"),
    list(header = "Arguments", title = "", body = "args"),
    list(header = "Example", title = "Second", body = "2")
  )
  result <- .sectionsWithHeader(sections, c("Example", "Examples"))
  expect_equal(2L, length(result))
  expect_equal("First", result[[1]]$title)
  expect_equal("Second", result[[2]]$title)
})

# ---------------------------------------------------------------------------
# .sectionText
# ---------------------------------------------------------------------------

test_that(".sectionText returns body unchanged when title is empty", {
  s <- list(header = "Returns", title = "", body = "the result")
  expect_equal("the result", .sectionText(s))
})

test_that(".sectionText returns title alone when body is empty", {
  s <- list(header = "Note", title = "A standalone caveat.", body = "")
  expect_equal("A standalone caveat.", .sectionText(s))
})

test_that(".sectionText joins title and body with a newline when both are present", {
  s <- list(
    header = "Note",
    title = "If the entity does not have local sharing settings, or ACL set directly",
    body = "on it, this will look up the ACL on the benefactor of the entity."
  )
  expect_equal(
    paste(
      "If the entity does not have local sharing settings, or ACL set directly",
      "on it, this will look up the ACL on the benefactor of the entity.",
      sep = "\n"
    ),
    .sectionText(s)
  )
})

test_that(".sectionText returns empty string when both title and body are empty", {
  s <- list(header = "Note", title = "", body = "")
  expect_equal("", .sectionText(s))
})

# ---------------------------------------------------------------------------
# getDescription
# ---------------------------------------------------------------------------

test_that("getDescription returns empty string for NULL", {
  expect_equal("", getDescription(NULL))
})

test_that("getDescription returns empty string for empty string", {
  expect_equal("", getDescription(""))
})

test_that("getDescription returns full text when no Sphinx tokens", {
  doc <- "This is a plain description."
  expect_equal(doc, getDescription(doc))
})

test_that("getDescription stops before an Arguments: section", {
  doc <- "Summary line.\nArguments:\n    name: the name"
  expect_equal("Summary line.", getDescription(doc))
})

# ---------------------------------------------------------------------------
# getReturned
# ---------------------------------------------------------------------------

test_that("getReturned returns \"NULL\" for NULL", {
  expect_equal("NULL", getReturned(NULL))
})

test_that("getReturned returns \"NULL\" for empty string", {
  expect_equal("NULL", getReturned(""))
})

test_that("getReturned returns \"NULL\" when no Returns: section", {
  expect_equal("NULL", getReturned("A description with no return section."))
})

test_that("getReturned extracts a Returns: section body", {
  doc <- "A function.\nReturns:\n    the result\nRaises:\n    ValueError: bad input"
  result <- getReturned(doc)
  expect_false(grepl("ValueError", result))
  expect_true(grepl("the result", result))
})

test_that("getReturned keeps text written inline on the Returns: header line", {
  doc <- "A function.\nReturns: A list of things\n    that matched the query."
  expect_equal(
    "A list of things\n    that matched the query.",
    getReturned(doc)
  )
})

# ---------------------------------------------------------------------------
# getErrors
# ---------------------------------------------------------------------------

test_that("getErrors returns empty string for NULL", {
  expect_equal("", getErrors(NULL))
})

test_that("getErrors returns empty string when no Raises: section", {
  expect_equal("", getErrors("A plain description."))
})

test_that("getErrors extracts a Raises: section body", {
  doc <- "A function.\nRaises:\n    ValueError: if the input is bad"
  result <- getErrors(doc)
  expect_equal("ValueError: if the input is bad", result)
})

test_that("getErrors keeps text written inline on the Raises: header line", {
  doc <- "A function.\nRaises: ValueError if the input\n    is not valid."
  expect_equal(
    "ValueError if the input\n    is not valid.",
    getErrors(doc)
  )
})

# ---------------------------------------------------------------------------
# getNote
# ---------------------------------------------------------------------------

test_that("getNote returns empty string for NULL", {
  expect_equal("", getNote(NULL))
})

test_that("getNote returns empty string when no Note:/Notes: section", {
  expect_equal("", getNote("A plain description."))
})

test_that("getNote extracts a Note: section body and also matches the plural Notes: header", {
  doc <- "A function.\nNote:\n    This is a caveat. \nNotes:\n    More caveats."
  result <- getNote(doc)
  expect_equal("This is a caveat.\nMore caveats.", result)
})

test_that("getNote keeps text written inline on the Note: header line", {
  doc <- paste(
    "Get the ACL that a user or group has on an Entity.",
    "",
    "Note: If the entity does not have local sharing settings, or ACL set directly",
    "on it, this will look up the ACL on the benefactor of the entity.",
    sep = "\n"
  )
  expect_equal(
    paste(
      "If the entity does not have local sharing settings, or ACL set directly",
      "on it, this will look up the ACL on the benefactor of the entity.",
      sep = "\n"
    ),
    getNote(doc)
  )
})

# ---------------------------------------------------------------------------
# .stripCodeFenceMarkers
# ---------------------------------------------------------------------------

test_that(".stripCodeFenceMarkers removes fence marker lines without commenting out surrounding text", {
  text <- paste(
    "first description line",
    "```python",
    "code_line()",
    "```",
    "second description line",
    sep = "\n"
  )
  result <- .stripCodeFenceMarkers(text)
  expect_equal(
    "first description line\ncode_line()\nsecond description line",
    result
  )
})

test_that(".stripCodeFenceMarkers removes standalone &nbsp; lines", {
  text <- "&nbsp;\ncode()\n&nbsp;"
  result <- .stripCodeFenceMarkers(text)
  expect_equal("code()", result)
})

# ---------------------------------------------------------------------------
# .cleanExampleBody
# ---------------------------------------------------------------------------

test_that(".cleanExampleBody leaves text unchanged when there is no fence or &nbsp;", {
  text <- "Just a description.\nNo code fence here."
  expect_equal(text, .cleanExampleBody(text))
})

test_that(".cleanExampleBody comments out description lines before the first fence, preserving indentation", {
  text <- paste(
    "This shows how to do the thing.",
    "    Indented explanation.",
    "```r",
    "do_thing()",
    "```",
    sep = "\n"
  )
  result <- .cleanExampleBody(text)
  expect_equal(
    "# This shows how to do the thing.\n    # Indented explanation.\ndo_thing()",
    result
  )
})

test_that(".cleanExampleBody leaves blank lines before the fence uncommented", {
  text <- "desc\n\n```\ncode()\n```"
  result <- .cleanExampleBody(text)
  expect_equal("# desc\n\ncode()", result)
})

test_that(".cleanExampleBody removes standalone &nbsp; lines without commenting them", {
  text <- "&nbsp;\n```\ncode()\n```\n&nbsp;"
  result <- .cleanExampleBody(text)
  expect_equal("code()", result)
})

test_that(".cleanExampleBody removes fence marker lines entirely and leaves text after the fence uncommented", {
  text <- paste(
    "```",
    "code()",
    "```",
    "Trailing explanation after the code.",
    sep = "\n"
  )
  result <- .cleanExampleBody(text)
  expect_equal("code()\nTrailing explanation after the code.", result)
})

# ---------------------------------------------------------------------------
# getExampleSections
# ---------------------------------------------------------------------------

test_that("getExampleSections returns an empty list for NULL", {
  expect_equal(list(), getExampleSections(NULL))
})

test_that("getExampleSections returns an empty list when there's no Example section", {
  expect_equal(list(), getExampleSections("A plain description."))
})

test_that("getExampleSections keeps each repeated Example: header as its own entry", {
  doc <- paste(
    "A function.",
    "Example: First one",
    "    first()",
    "Example: Second one",
    "    second()",
    sep = "\n"
  )
  result <- getExampleSections(doc)
  expect_equal(
    list(
      list(title = "First one", body = "    first()"),
      list(title = "Second one", body = "    second()")
    ),
    result
  )
})

test_that("getExampleSections comments out the description before a fenced code block", {
  doc <- paste(
    "A function.",
    "Example: Title",
    "    This example shows how you may do the thing.",
    "",
    "    ```python",
    "    code_here()",
    "    ```",
    sep = "\n"
  )
  result <- getExampleSections(doc)
  expect_equal(1L, length(result))
  expect_equal(
    list(
      list(
        title = "Title",
        body = "    # This example shows how you may do the thing.\n\n    code_here()"
      )
    ),
    result
  )
})

# ---------------------------------------------------------------------------
# .buildExamplesRdContent
# ---------------------------------------------------------------------------

test_that(".buildExamplesRdContent returns empty string for no sections", {
  expect_equal("", .buildExamplesRdContent(list()))
})

test_that(".buildExamplesRdContent wraps code in a real \\dontrun{} block", {
  result <- .buildExamplesRdContent(list(list(title = "", body = "do_thing()")))
  expect_equal("\\dontrun{\ndo_thing()\n}", result)
})

test_that(".buildExamplesRdContent does not number a single example", {
  result <- .buildExamplesRdContent(list(list(
    title = "Doing the thing",
    body = "do_thing()"
  )))
  expect_equal("\\dontrun{\n## Doing the thing\ndo_thing()\n}", result)
})

test_that(".buildExamplesRdContent numbers multiple examples with their titles", {
  sections <- list(
    list(title = "First one", body = "first()"),
    list(title = "Second one", body = "second()")
  )
  result <- .buildExamplesRdContent(sections)
  expect_equal(
    paste0(
      "\\dontrun{\n",
      "## Example 1: First one\nfirst()\n\n",
      "## Example 2: Second one\nsecond()\n",
      "}"
    ),
    result
  )
})

test_that(".buildExamplesRdContent numbers multiple examples even without titles", {
  sections <- list(
    list(title = "", body = "first()"),
    list(title = "", body = "second()")
  )
  result <- .buildExamplesRdContent(sections)
  expect_equal(
    "\\dontrun{\n## Example 1\nfirst()\n\n## Example 2\nsecond()\n}",
    result
  )
})

# ---------------------------------------------------------------------------
# pyVerbiageToLatex: % escaping
# ---------------------------------------------------------------------------

test_that("pyVerbiageToLatex escapes % in prose, including inside \\code{}", {
  result <- pyVerbiageToLatex('Use `"%m/%d/%Y"`, e.g. 50% off')
  expect_equal('Use \\code{"\\%m/\\%d/\\%Y"}, e.g. 50\\% off', result)
})

test_that("pyVerbiageToLatex leaves an already-escaped \\% alone", {
  expect_equal("50\\% off", pyVerbiageToLatex("50\\% off"))
})

# ---------------------------------------------------------------------------
# insertLatexNewLines
# ---------------------------------------------------------------------------

test_that("insertLatexNewLines leaves string without newlines unchanged", {
  raw <- "no newlines here"
  expect_equal(raw, insertLatexNewLines(raw))
})

test_that("insertLatexNewLines handles multiple newlines", {
  raw <- "a\nb\nc"
  result <- insertLatexNewLines(raw)
  expect_equal("a\\cr\nb\\cr\nc", result)
})

# ---------------------------------------------------------------------------
# .resolveCrossRefRName
# ---------------------------------------------------------------------------

test_that(".resolveCrossRefRName strips the _async suffix and CamelCases the name", {
  expect_equal(
    "synStore",
    .resolveCrossRefRName("synapseclient.models.File.store_async")
  )
})

test_that(".resolveCrossRefRName leaves a name without _async unchanged before prefixing", {
  expect_equal(
    "synGet",
    .resolveCrossRefRName("synapseclient.models.File.get")
  )
})

test_that(".resolveCrossRefRName applies functionNameMapping's explicit override", {
  mapping <- list(
    explicit = list(
      "synDisassociateFromEntity" = "synDisassociateActivityFromEntity"
    )
  )
  result <- .resolveCrossRefRName(
    "synapseclient.models.Activity.disassociate_from_entity_async",
    mapping
  )
  expect_equal("synDisassociateActivityFromEntity", result)
})

# ---------------------------------------------------------------------------
# .convertMkdocstringsCrossRefs
# ---------------------------------------------------------------------------

test_that(".convertMkdocstringsCrossRefs leaves text without a cross-reference unchanged", {
  text <- "Just a plain sentence."
  expect_equal(text, .convertMkdocstringsCrossRefs(text))
})

test_that(".convertMkdocstringsCrossRefs converts a bare cross-reference to a linked syn name", {
  result <- .convertMkdocstringsCrossRefs(
    "See [synapseclient.models.File.store_async][]."
  )
  expect_false(grepl("[synapseclient", result, fixed = TRUE))
  expect_true(grepl("\\\\link\\[=synStore\\]\\{synStore\\}", result))
})

test_that(".convertMkdocstringsCrossRefs applies functionNameMapping to the resolved name", {
  mapping <- list(
    explicit = list(
      "synDisassociateFromEntity" = "synDisassociateActivityFromEntity"
    )
  )
  result <- .convertMkdocstringsCrossRefs(
    "[synapseclient.models.Activity.disassociate_from_entity_async][]",
    mapping
  )
  expect_true(grepl("synDisassociateActivityFromEntity", result))
})

test_that(".convertMkdocstringsCrossRefs converts multiple cross-references in the same text", {
  result <- .convertMkdocstringsCrossRefs(
    "See [synapseclient.models.File.get][] and [synapseclient.models.File.store_async][]."
  )
  expect_true(grepl("synGet", result))
  expect_true(grepl("synStore", result))
})

# ---------------------------------------------------------------------------
# .convertMarkdownLinks
# ---------------------------------------------------------------------------

test_that(".convertMarkdownLinks leaves text without a link unchanged", {
  text <- "Just a plain sentence."
  expect_equal(text, .convertMarkdownLinks(text))
})

test_that(".convertMarkdownLinks converts a single markdown link to \\href", {
  result <- .convertMarkdownLinks(
    "See [the docs](https://example.com/docs) for more."
  )
  expect_true(grepl(
    "\\\\href\\{https://example\\.com/docs\\}\\{the docs\\}",
    result
  ))
})

test_that(".convertMarkdownLinks converts multiple links in the same text", {
  result <- .convertMarkdownLinks(
    "[one](https://a.com) and [two](https://b.com)"
  )
  expect_true(grepl("\\\\href\\{https://a\\.com\\}\\{one\\}", result))
  expect_true(grepl("\\\\href\\{https://b\\.com\\}\\{two\\}", result))
})

# ---------------------------------------------------------------------------
# .convertInlineCode
# ---------------------------------------------------------------------------

test_that(".convertInlineCode leaves text without backticks unchanged", {
  text <- "Just a plain sentence."
  expect_equal(text, .convertInlineCode(text))
})

test_that(".convertInlineCode converts a single code span to \\code", {
  result <- .convertInlineCode("Set `synapse_store` to False.")
  expect_true(grepl("\\\\code\\{synapse_store\\}", result))
})

test_that(".convertInlineCode converts multiple code spans in the same text", {
  result <- .convertInlineCode("`foo` and `bar`")
  expect_true(grepl("\\\\code\\{foo\\}", result))
  expect_true(grepl("\\\\code\\{bar\\}", result))
})

test_that(".convertInlineCode converts a code span already nested inside \\href text", {
  result <- .convertInlineCode("\\href{https://example.com/}{`synStore`}")
  expect_equal("\\href{https://example.com/}{\\code{synStore}}", result)
})

# ---------------------------------------------------------------------------
# formatArgsForArgumentSection
# ---------------------------------------------------------------------------

test_that("formatArgsForArgumentSection returns empty string for no args", {
  expect_equal("", formatArgsForArgumentSection(list(), list()))
})

test_that("formatArgsForArgumentSection uses empty description when arg not in docstring", {
  argNames <- list("entity")
  result <- formatArgsForArgumentSection(argNames, list())
  expect_true(grepl("\\\\item\\{entity\\}\\{\\}", result))
})

test_that("formatArgsForArgumentSection skips self as first arg", {
  argNames <- list("self", "entity")
  result <- formatArgsForArgumentSection(argNames, list())
  expect_false(grepl("\\{self\\}", result))
  expect_true(grepl("\\{entity\\}", result))
})

test_that("formatArgsForArgumentSection skips typ as first arg", {
  argNames <- list("typ", "entity")
  result <- formatArgsForArgumentSection(argNames, list())
  expect_false(grepl("\\{typ\\}", result))
  expect_true(grepl("\\{entity\\}", result))
})

test_that("formatArgsForArgumentSection marks extra docstring args as optional named parameters", {
  argNames <- list("entity")
  argDesc <- list(
    entity = list(type = "", description = "The entity"),
    extraArg = list(type = "", description = "An optional kwarg")
  )
  result <- formatArgsForArgumentSection(argNames, argDesc)
  expect_true(grepl(
    "\\item{extraArg}{optional named parameter: An optional kwarg}",
    result,
    fixed = TRUE
  ))
})

test_that("formatArgsForArgumentSection applies the (type) prefix to optional named parameters too", {
  argNames <- list("entity")
  argDesc <- list(
    entity = list(type = "", description = "The entity"),
    extraArg = list(type = "int", description = "An optional kwarg")
  )
  result <- formatArgsForArgumentSection(argNames, argDesc)
  expect_true(grepl(
    "\\\\item\\{extraArg\\}\\{optional named parameter: \\(int\\) An optional kwarg\\}",
    result
  ))
})


test_that("formatArgsForArgumentSection falls back to types when docstring has no type", {
  argNames <- list("evaluation_id", "synapse_client")
  argDesc <- list(
    evaluation_id = list(
      type = "",
      description = "The ID of the evaluation queue."
    ),
    synapse_client = list(type = "", description = "The client to use.")
  )
  types <- list(evaluation_id = "str", synapse_client = "Optional[Synapse]")
  result <- formatArgsForArgumentSection(argNames, argDesc, types)
  expect_true(grepl(
    "\\\\item\\{evaluation_id\\}\\{\\(str\\) The ID of the evaluation queue\\.\\}",
    result
  ))
  expect_true(grepl(
    "\\\\item\\{synapse_client\\}\\{\\(Optional\\[Synapse\\]\\) The client to use\\.\\}",
    result
  ))
})

test_that("formatArgsForArgumentSection prefers the docstring's own type over the fallback", {
  argNames <- list("entity")
  argDesc <- list(
    entity = list(type = "str or Entity", description = "The entity")
  )
  types <- list(entity = "str")
  result <- formatArgsForArgumentSection(argNames, argDesc, types)
  expect_true(grepl("\\(str or Entity\\)", result))
  expect_false(grepl("\\(str\\) ", result))
})

test_that("formatArgsForArgumentSection ignores types with no matching docstring entry", {
  argNames <- list("entity")
  types <- list(entity = "str")
  result <- formatArgsForArgumentSection(argNames, list(), types)
  expect_equal("\\item{entity}{}", result)
})

# ---------------------------------------------------------------------------
# .formatDefaultValueForUsage
# ---------------------------------------------------------------------------

test_that(".formatDefaultValueForUsage renders NULL as the literal NULL", {
  expect_equal("NULL", .formatDefaultValueForUsage(NULL))
})

test_that(".formatDefaultValueForUsage deparses a plain string default", {
  expect_equal(deparse("hello"), .formatDefaultValueForUsage("hello"))
})

test_that(".formatDefaultValueForUsage deparses a string containing quotes", {
  value <- "a \"quoted\" value"
  expect_equal(deparse(value), .formatDefaultValueForUsage(value))
})

test_that(".formatDefaultValueForUsage renders a trailing-backslash string as a raw string", {
  value <- "C:\\Users\\"
  result <- .formatDefaultValueForUsage(value)
  expect_equal(sprintf('r"(%s)"', value), result)
})

test_that(".formatDefaultValueForUsage appends an L suffix to an integer default", {
  expect_equal("5L", .formatDefaultValueForUsage(5L))
})

test_that(".formatDefaultValueForUsage appends an L suffix to a negative integer default", {
  expect_equal("-3L", .formatDefaultValueForUsage(-3L))
})

test_that(".formatDefaultValueForUsage renders an empty list default as list()", {
  expect_equal("list()", .formatDefaultValueForUsage(list()))
})

test_that(".formatDefaultValueForUsage renders a logical default via plain sprintf", {
  expect_equal("FALSE", .formatDefaultValueForUsage(FALSE))
  expect_equal("TRUE", .formatDefaultValueForUsage(TRUE))
})

test_that(".formatDefaultValueForUsage renders a numeric default via plain sprintf", {
  expect_equal("3.14", .formatDefaultValueForUsage(3.14))
})

# ---------------------------------------------------------------------------
# usage
# ---------------------------------------------------------------------------

test_that("usage produces empty-argument string for no-arg function", {
  args <- list(args = list(), defaults = list())
  expect_equal("myFunc()", usage("myFunc", args, list()))
})

test_that("usage lists all args with no defaults", {
  args <- list(args = list("entity", "version"), defaults = list())
  expect_equal("myFunc(entity, version)", usage("myFunc", args, list()))
})

test_that("usage appends =value for defaulted args", {
  args <- list(
    args = list("entity", "version", "followLink"),
    defaults = list(NULL, FALSE)
  )
  result <- usage("myFunc", args, list())
  expect_equal("myFunc(entity, version=NULL, followLink=FALSE)", result)
})

test_that("usage appends extra docstring kwargs as arg=NULL", {
  args <- list(args = list("entity"), defaults = list())
  argDesc <- list(entity = "the entity", extraParam = "a kwarg")
  result <- usage("myFunc", args, argDesc)
  expect_equal("myFunc(entity, extraParam=NULL)", result)
})

test_that("usage does not resurface a private param documented in the docstring but absent from the signature", {
  args <- list(args = list("self", "entity"), defaults = list())
  doc <- paste(
    "Arguments:",
    "    entity: the synapse entity",
    "    _progress_bar: internal progress bar",
    sep = "\n"
  )
  argDesc <- parseArgDescriptionsFromDetails(doc)
  result <- usage("myFunc", args, argDesc)
  expect_equal("myFunc(entity)", result)
})

# ---------------------------------------------------------------------------
# .storeArgText
# ---------------------------------------------------------------------------

test_that(".storeArgText stores a single line as the description", {
  result <- .storeArgText(list(), "entity", "", "the entity name")
  expect_equal("", result$entity$type)
  expect_equal("the entity name", result$entity$description)
})

test_that(".storeArgText preserves the given type", {
  result <- .storeArgText(list(), "entity", "str", "the entity name")
  expect_equal("str", result$entity$type)
})

test_that(".storeArgText joins multiple lines with a space (soft line-wrap)", {
  result <- .storeArgText(
    list(),
    "entity",
    "",
    c("the synapse", "entity to store")
  )
  expect_equal("the synapse entity to store", result$entity$description)
})

test_that(".storeArgText preserves a blank-line paragraph break", {
  result <- .storeArgText(
    list(),
    "entity",
    "",
    c("first paragraph", "", "second paragraph")
  )
  expect_equal("first paragraph\n\nsecond paragraph", result$entity$description)
})

test_that(".storeArgText trims leading and trailing whitespace from the description", {
  result <- .storeArgText(list(), "entity", "", "  padded text  ")
  expect_equal("padded text", result$entity$description)
})

test_that(".storeArgText returns an empty description for empty currentLines", {
  result <- .storeArgText(list(), "entity", "", character(0))
  expect_equal("", result$entity$description)
})

test_that(".storeArgText adds to an existing result without dropping prior entries", {
  result <- list(other = list(type = "", description = "unrelated"))
  updated <- .storeArgText(result, "entity", "", "the entity")
  expect_equal(
    list(
      other = list(type = "", description = "unrelated"),
      entity = list(type = "", description = "the entity")
    ),
    updated
  )
})

# ---------------------------------------------------------------------------
# .parseArgSectionBody
# ---------------------------------------------------------------------------

test_that(".parseArgSectionBody returns an empty list for NULL", {
  expect_equal(list(), .parseArgSectionBody(NULL))
})

test_that(".parseArgSectionBody returns an empty list for a blank body", {
  expect_equal(list(), .parseArgSectionBody("   \n  \n"))
})

test_that(".parseArgSectionBody parses a single argument with no type", {
  result <- .parseArgSectionBody("    name: the entity name")
  expect_equal("", result$name$type)
  expect_equal("the entity name", result$name$description)
})

test_that(".parseArgSectionBody parses a type annotation in parentheses", {
  result <- .parseArgSectionBody("    name (str): the entity name")
  expect_equal("str", result$name$type)
  expect_equal("the entity name", result$name$description)
})

test_that(".parseArgSectionBody parses multiple arguments at the same indent", {
  body <- "    entity: the synapse entity\n    version: the version number"
  result <- .parseArgSectionBody(body)
  expect_true(all(c("entity", "version") %in% names(result)))
  expect_equal("the synapse entity", result$entity$description)
  expect_equal("the version number", result$version$description)
})

test_that(".parseArgSectionBody joins a deeper-indented continuation line with a space", {
  body <- "    entity: the synapse\n        entity to store"
  result <- .parseArgSectionBody(body)
  expect_equal("the synapse entity to store", result$entity$description)
})

test_that(".parseArgSectionBody preserves a blank-line paragraph break in the description", {
  body <- "    entity: first paragraph\n\n        second paragraph"
  result <- .parseArgSectionBody(body)
  expect_true(grepl(
    "first paragraph\n\nsecond paragraph",
    result$entity$description
  ))
})

# ---------------------------------------------------------------------------
# parseArgDescriptionsFromDetails
# ---------------------------------------------------------------------------

test_that("parseArgDescriptionsFromDetails returns empty list for plain description", {
  result <- parseArgDescriptionsFromDetails("Just a description, no params.")
  expect_equal(0L, length(result))
})

test_that("parseArgDescriptionsFromDetails extracts a single Arguments: entry", {
  doc <- "A function.\nArguments:\n    name: the entity name"
  result <- parseArgDescriptionsFromDetails(doc)
  expect_true("name" %in% names(result))
  expect_true(grepl("entity name", result$name$description))
})

test_that("parseArgDescriptionsFromDetails extracts multiple Arguments: entries", {
  doc <- "Arguments:\n    entity: the synapse entity\n    version: the version number"
  result <- parseArgDescriptionsFromDetails(doc)
  expect_equal(
    list(
      entity = list(type = "", description = "the synapse entity"),
      version = list(type = "", description = "the version number")
    ),
    result
  )
})

test_that("parseArgDescriptionsFromDetails accepts Attributes: as well as Arguments:", {
  doc <- "Attributes:\n    entity: the synapse entity"
  result <- parseArgDescriptionsFromDetails(doc)
  expect_true("entity" %in% names(result))
})

test_that("parseArgDescriptionsFromDetails joins a soft-wrapped continuation line with a space", {
  doc <- "Arguments:\n    entity: the synapse\n        entity to store"
  result <- parseArgDescriptionsFromDetails(doc)
  expect_equal(
    list(entity = list(type = "", description = "the synapse entity to store")),
    result
  )
})

test_that("parseArgDescriptionsFromDetails does not drop earlier attributes when a later attribute's description embeds a fenced code sample", {
  doc <- paste(
    "Attributes:",
    "    id: The unique id",
    "    columns: The columns of this table.",
    "",
    "        ```python",
    "        do_thing()",
    "        ```",
    "    etag: The etag value",
    sep = "\n"
  )
  result <- parseArgDescriptionsFromDetails(doc)
  expect_equal("The unique id", result$id$description)
  expect_true(grepl("do_thing\\(\\)", result$columns$description))
  expect_equal("The etag value", result$etag$description)
})

test_that("parseArgDescriptionsFromDetails drops underscore-prefixed (private) params", {
  # e.g. `_progress_bar`/`_benefactor_tracker`: internal bookkeeping params
  # that pyPkgInfo.py's argspec_content already excludes from the real
  # signature, but which are still documented in the docstring for
  # maintainers. If parseArgDescriptionsFromDetails kept them, usage()/
  # formatArgsForArgumentSection() would treat them as undocumented kwargs
  # and re-add them to the generated Rd.
  doc <- paste(
    "Arguments:",
    "    entity: the synapse entity",
    "    _progress_bar (Optional[tqdm]): internal progress bar",
    "    _benefactor_tracker: internal use tracker",
    sep = "\n"
  )
  result <- parseArgDescriptionsFromDetails(doc)
  expect_equal(
    list(entity = list(type = "", description = "the synapse entity")),
    result
  )
})

# ---------------------------------------------------------------------------
# generateFunctionalInterfaceInfo
# ---------------------------------------------------------------------------

test_that("generateFunctionalInterfaceInfo returns empty list for class with no methods", {
  classInfo <- list(list(
    name = "MyClass",
    methods = NULL,
    constructorArgs = list(),
    doc = ""
  ))
  expect_equal(list(), generateFunctionalInterfaceInfo(classInfo))
})

test_that("generateFunctionalInterfaceInfo skips the constructor method", {
  classInfo <- list(list(
    name = "MyClass",
    methods = list(list(
      name = "MyClass",
      doc = "",
      args = list(
        args = list("self"),
        defaults = list(),
        varargs = NULL,
        keywords = NULL
      )
    )),
    constructorArgs = list(),
    doc = ""
  ))
  expect_equal(list(), generateFunctionalInterfaceInfo(classInfo))
})

test_that("generateFunctionalInterfaceInfo creates correct generic name with syn prefix", {
  classInfo <- list(list(
    name = "File",
    methods = list(list(
      name = "get",
      doc = "get the file",
      args = list(
        args = list("self", "synapse_id"),
        defaults = list(),
        varargs = NULL,
        keywords = NULL
      )
    )),
    constructorArgs = list(),
    doc = ""
  ))
  result <- generateFunctionalInterfaceInfo(classInfo, functionPrefix = "syn")
  expect_equal(
    list(
      list(
        pyName = "get",
        rName = "synGet",
        fileName = "File_Get",
        targetClass = "File",
        functionContainerName = "File.get",
        args = list(
          args = list("instance", "synapse_id"),
          defaults = list(),
          varargs = NULL,
          keywords = NULL
        ),
        argDescriptions = list(
          instance = list(
            type = "File",
            description = "The File instance to operate on."
          )
        ),
        doc = "get the file",
        title = "File :  get",
        returned = "NULL"
      )
    ),
    result
  )
})

test_that("generateFunctionalInterfaceInfo gives two classes sharing a method the same rName but different fileName", {
  classInfo <- list(
    list(
      name = "File",
      methods = list(list(
        name = "get_acl",
        doc = "",
        args = list(
          args = list("self"),
          defaults = list(),
          varargs = NULL,
          keywords = NULL
        )
      )),
      constructorArgs = list(),
      doc = ""
    ),
    list(
      name = "Folder",
      methods = list(list(
        name = "get_acl",
        doc = "",
        args = list(
          args = list("self"),
          defaults = list(),
          varargs = NULL,
          keywords = NULL
        )
      )),
      constructorArgs = list(),
      doc = ""
    )
  )
  result <- generateFunctionalInterfaceInfo(classInfo, functionPrefix = "syn")
  expect_equal(2L, length(result))
  expect_equal(result[[1]]$rName, result[[2]]$rName)
  expect_false(result[[1]]$fileName == result[[2]]$fileName)
  expect_equal("File_GetAcl", result[[1]]$fileName)
  expect_equal("Folder_GetAcl", result[[2]]$fileName)
})

test_that("generateFunctionalInterfaceInfo's fileName reflects the mapped rName, not the default", {
  classInfo <- list(list(
    name = "Team",
    methods = list(list(
      name = "invite",
      doc = "",
      args = list(
        args = list("self"),
        defaults = list(),
        varargs = NULL,
        keywords = NULL
      )
    )),
    constructorArgs = list(),
    doc = ""
  ))
  mapping <- list(explicit = list("synInvite" = "synInviteToTeam"))
  result <- generateFunctionalInterfaceInfo(
    classInfo,
    functionPrefix = "syn",
    functionNameMapping = mapping
  )
  expect_equal("synInviteToTeam", result[[1]]$rName)
  expect_equal("Team_InviteToTeam", result[[1]]$fileName)
})

test_that("generateFunctionalInterfaceInfo strips self and prepends instance in its place", {
  classInfo <- list(list(
    name = "File",
    methods = list(list(
      name = "store",
      doc = "",
      args = list(
        args = list("self", "force"),
        defaults = list(),
        varargs = NULL,
        keywords = NULL
      )
    )),
    constructorArgs = list(),
    doc = ""
  ))
  result <- generateFunctionalInterfaceInfo(classInfo)
  expect_false("self" %in% result[[1]]$args$args)
  expect_equal("instance", result[[1]]$args$args[[1]])
  expect_true("force" %in% result[[1]]$args$args)
  expect_equal(
    list(
      instance = list(
        type = "File",
        description = "The File instance to operate on."
      )
    ),
    result[[1]]$argDescriptions
  )
})

test_that("generateFunctionalInterfaceInfo omits instance for a static method", {
  classInfo <- list(list(
    name = "Table",
    methods = list(list(
      name = "query",
      doc = "",
      args = list(
        args = list("query"),
        defaults = list(),
        varargs = NULL,
        keywords = NULL
      ),
      is_static = TRUE,
      is_classmethod = FALSE
    )),
    constructorArgs = list(),
    doc = ""
  ))
  result <- generateFunctionalInterfaceInfo(classInfo, functionPrefix = "syn")
  expect_false("instance" %in% result[[1]]$args$args)
  expect_equal(list("query"), result[[1]]$args$args)
  expect_null(result[[1]]$argDescriptions)
})

test_that("generateFunctionalInterfaceInfo prepends cls (not instance) for a classmethod, with a description", {
  classInfo <- list(list(
    name = "Table",
    methods = list(list(
      name = "make",
      doc = "",
      args = list(
        args = list("x"),
        defaults = list(),
        varargs = NULL,
        keywords = NULL
      ),
      is_static = FALSE,
      is_classmethod = TRUE
    )),
    constructorArgs = list(),
    doc = ""
  ))
  result <- generateFunctionalInterfaceInfo(classInfo, functionPrefix = "syn")
  expect_false("instance" %in% result[[1]]$args$args)
  expect_equal(list("cls", "x"), result[[1]]$args$args)
  expect_equal("Table", result[[1]]$argDescriptions$cls$type)
})

test_that("generateFunctionalInterfaceInfo drops a raw leading cls from Python introspection before re-adding its own", {
  # Some classmethods (those also wrapped by otel_trace_method) leak a raw
  # 'cls' into the introspected args; it must not be duplicated alongside
  # the synthesized dispatch formal.
  classInfo <- list(list(
    name = "Team",
    methods = list(list(
      name = "from_name",
      doc = "",
      args = list(
        args = list("cls", "name"),
        defaults = list(),
        varargs = NULL,
        keywords = NULL
      ),
      is_static = FALSE,
      is_classmethod = TRUE
    )),
    constructorArgs = list(),
    doc = ""
  ))
  result <- generateFunctionalInterfaceInfo(classInfo, functionPrefix = "syn")
  expect_equal(list("cls", "name"), result[[1]]$args$args)
})

test_that("generateFunctionalInterfaceInfo iterates all classes and all methods", {
  classInfo <- list(
    list(
      name = "File",
      methods = list(
        list(
          name = "get_acl",
          doc = "",
          args = list(
            args = list("self"),
            defaults = list(),
            varargs = NULL,
            keywords = NULL
          )
        ),
        list(
          name = "snapshot",
          doc = "",
          args = list(
            args = list("self"),
            defaults = list(),
            varargs = NULL,
            keywords = NULL
          )
        )
      ),
      constructorArgs = list(),
      doc = ""
    ),
    list(
      name = "Project",
      methods = list(
        list(
          name = "delete",
          doc = "",
          args = list(
            args = list("self"),
            defaults = list(),
            varargs = NULL,
            keywords = NULL
          )
        )
      ),
      constructorArgs = list(),
      doc = ""
    )
  )
  result <- generateFunctionalInterfaceInfo(classInfo, functionPrefix = "syn")
  rNames <- sapply(result, function(x) x$rName)
  targetClasses <- sapply(result, function(x) x$targetClass)

  expect_equal(3L, length(result))
  expect_true("synGetAcl" %in% rNames)
  expect_true("synSnapshot" %in% rNames)
  expect_true("synDelete" %in% rNames)
  expect_equal(2L, sum(targetClasses == "File"))
  expect_equal(1L, sum(targetClasses == "Project"))
})

# ---------------------------------------------------------------------------
# createFunctionRdContent
# ---------------------------------------------------------------------------

test_that("createFunctionRdContent fills \\name and \\alias from separate values", {
  templateDir <- system.file("templates", package = "synapser")
  content <- createFunctionRdContent(
    templateDir = templateDir,
    name = "synGetAcl",
    alias = "File_synGetAcl",
    title = "File :  get_acl",
    description = "Get the ACL.",
    usage = "synGetAcl(instance)",
    argument = "\\item{instance}{(File) The File instance to operate on.}",
    returned = "NULL"
  )
  expect_true(grepl("\\name{synGetAcl}", content, fixed = TRUE))
  expect_true(grepl("\\alias{File_synGetAcl}", content, fixed = TRUE))
})

# ---------------------------------------------------------------------------
# autoGenerateRdFiles
# ---------------------------------------------------------------------------

test_that("autoGenerateRdFiles prefixes the alias with the target class but keeps \\name as the bare rName", {
  srcRootDir <- tempfile("synapser-test-")
  dir.create(srcRootDir)
  on.exit(unlink(srcRootDir, recursive = TRUE, force = TRUE), add = TRUE)

  functionInfo <- list(list(
    rName = "synGetAcl",
    fileName = "File_GetAcl",
    targetClass = "File",
    args = list(args = list("instance"), defaults = list()),
    doc = "",
    title = "File :  get_acl",
    returned = "NULL"
  ))

  autoGenerateRdFiles(
    srcRootDir = srcRootDir,
    functionInfo = functionInfo,
    classInfo = list(),
    keepContent = FALSE,
    templateDir = system.file("templates", package = "synapser")
  )

  rdPath <- file.path(srcRootDir, "auto-man", "File_GetAcl.Rd")
  expect_true(file.exists(rdPath))
  content <- paste(readLines(rdPath), collapse = "\n")
  expect_true(grepl("\\name{synGetAcl}", content, fixed = TRUE))
  expect_true(grepl("\\alias{File_synGetAcl}", content, fixed = TRUE))
})

test_that("autoGenerateRdFiles leaves the alias unprefixed for functions with no target class", {
  srcRootDir <- tempfile("synapser-test-")
  dir.create(srcRootDir)
  on.exit(unlink(srcRootDir, recursive = TRUE, force = TRUE), add = TRUE)

  functionInfo <- list(list(
    rName = "synLogin",
    targetClass = NULL,
    args = list(args = list("authToken"), defaults = list()),
    doc = "",
    title = "login"
  ))

  autoGenerateRdFiles(
    srcRootDir = srcRootDir,
    functionInfo = functionInfo,
    classInfo = list(),
    keepContent = FALSE,
    templateDir = system.file("templates", package = "synapser")
  )

  rdPath <- file.path(srcRootDir, "auto-man", "synLogin.Rd")
  expect_true(file.exists(rdPath))
  content <- paste(readLines(rdPath), collapse = "\n")
  expect_true(grepl("\\name{synLogin}", content, fixed = TRUE))
  expect_true(grepl("\\alias{synLogin}", content, fixed = TRUE))
})

# ---------------------------------------------------------------------------
# .removeEmptyRdSections
# ---------------------------------------------------------------------------

test_that(".removeEmptyRdSections strips several empty sections from the same content", {
  content <- paste(
    "before",
    "\\details{}",
    "\\note{   }",
    "\\seealso{}",
    "\\examples{\n  \n}",
    "\\section{Errors}{}",
    "\\section{Methods}{}",
    "\\details{Has real content}",
    "after",
    sep = "\n"
  )
  result <- .removeEmptyRdSections(content)
  expect_equal(
    "before\n\\section{Methods}{}\n\\details{Has real content}\nafter",
    result
  )
})

# ---------------------------------------------------------------------------
# .buildMethodsListContent
# ---------------------------------------------------------------------------

test_that(".buildMethodsListContent replaces the constructor's own description", {
  methods <- list(
    list(
      name = "File",
      description = "Should be ignored for the constructor entry",
      args = list(args = list(), defaults = list()),
      argDescriptionsFromDoc = list()
    )
  )
  result <- .buildMethodsListContent(methods, "File", NULL)
  expect_equal(
    "\\item \\code{File()}: Constructor for \\code{\\link{File}}",
    result
  )
})

test_that(".buildMethodsListContent runs a non-constructor method's doc through the Google-docstring pipeline", {
  methods <- list(
    list(
      name = "get_acl",
      description = "Gets the ACL.\nReturns:\n    the ACL",
      args = list(args = list("self", "recursive"), defaults = list(FALSE)),
      argDescriptionsFromDoc = list()
    )
  )
  result <- .buildMethodsListContent(methods, "File", NULL)
  expect_equal(
    "\\item \\code{get_acl(recursive=FALSE)}: Gets the ACL.",
    result
  )
})

test_that(".buildMethodsListContent leaves a NULL description empty rather than erroring", {
  methods <- list(
    list(
      name = "no_desc",
      description = NULL,
      args = list(args = list(), defaults = list()),
      argDescriptionsFromDoc = list()
    )
  )
  result <- .buildMethodsListContent(methods, "File", NULL)
  expect_equal("\\item \\code{no_desc()}: ", result)
})

test_that(".buildMethodsListContent joins multiple methods with a newline, one \\item per method", {
  methods <- list(
    list(
      name = "File",
      description = "ignored",
      args = list(args = list(), defaults = list()),
      argDescriptionsFromDoc = list()
    ),
    list(
      name = "get_acl",
      description = "Gets the ACL.",
      args = list(args = list("self"), defaults = list()),
      argDescriptionsFromDoc = list()
    )
  )
  result <- .buildMethodsListContent(methods, "File", NULL)
  expect_equal(
    "\\item \\code{File()}: Constructor for \\code{\\link{File}}\n\\item \\code{get_acl()}: Gets the ACL.",
    result
  )
})

test_that(".buildMethodsListContent swaps in a matching functional-interface entry's name and args", {
  methods <- list(
    list(
      name = "add_column",
      description = "Add column(s) to the table.",
      args = list(
        args = list("self", "column", "index"),
        defaults = list(NULL)
      ),
      argDescriptionsFromDoc = list()
    )
  )
  functionalInterfaceInfo <- list(
    list(
      pyName = "add_column",
      rName = "synAddColumn",
      targetClass = "Dataset",
      args = list(
        args = list("instance", "column", "index"),
        defaults = list(NULL)
      )
    )
  )
  result <- .buildMethodsListContent(
    methods,
    "Dataset",
    NULL,
    functionalInterfaceInfo
  )
  expect_equal(
    "\\item \\code{synAddColumn(instance, column, index=NULL)}: Add column(s) to the table.",
    result
  )
})

test_that(".buildMethodsListContent ignores a functional-interface entry belonging to a different class", {
  methods <- list(
    list(
      name = "get_acl",
      description = "Gets the ACL.",
      args = list(args = list("self"), defaults = list()),
      argDescriptionsFromDoc = list()
    )
  )
  functionalInterfaceInfo <- list(
    list(
      pyName = "get_acl",
      rName = "synGetAcl",
      targetClass = "Folder",
      args = list(args = list("instance"), defaults = list())
    )
  )
  result <- .buildMethodsListContent(
    methods,
    "File",
    NULL,
    functionalInterfaceInfo
  )
  expect_equal("\\item \\code{get_acl()}: Gets the ACL.", result)
})

test_that(".buildMethodsListContent ignores a functional-interface entry for a different method name", {
  methods <- list(
    list(
      name = "add_column",
      description = "Add column(s) to the table.",
      args = list(args = list("self", "column"), defaults = list()),
      argDescriptionsFromDoc = list()
    )
  )
  functionalInterfaceInfo <- list(
    list(
      pyName = "delete_column",
      rName = "synDeleteColumn",
      targetClass = "Dataset",
      args = list(args = list("instance", "name"), defaults = list())
    )
  )
  result <- .buildMethodsListContent(
    methods,
    "Dataset",
    NULL,
    functionalInterfaceInfo
  )
  expect_equal(
    "\\item \\code{add_column(column)}: Add column(s) to the table.",
    result
  )
})

test_that(".buildMethodsListContent leaves the constructor bullet untouched even when functionalInterfaceInfo is supplied", {
  methods <- list(
    list(
      name = "File",
      description = "ignored",
      args = list(args = list(), defaults = list()),
      argDescriptionsFromDoc = list()
    )
  )
  # generateFunctionalInterfaceInfo never emits an entry for the constructor,
  # but this pins that .buildMethodsListContent doesn't rely on that to keep
  # the constructor bullet special-cased.
  functionalInterfaceInfo <- list(
    list(
      pyName = "File",
      rName = "synFile",
      targetClass = "File",
      args = list(args = list("instance"), defaults = list())
    )
  )
  result <- .buildMethodsListContent(
    methods,
    "File",
    NULL,
    functionalInterfaceInfo
  )
  expect_equal(
    "\\item \\code{File()}: Constructor for \\code{\\link{File}}",
    result
  )
})

test_that(".buildMethodsListContent omits instance for a static/classmethod entry, matching generateFunctionalInterfaceInfo", {
  methods <- list(
    list(
      name = "query",
      description = "Run a query.",
      args = list(args = list("query"), defaults = list()),
      argDescriptionsFromDoc = list()
    )
  )
  functionalInterfaceInfo <- list(
    list(
      pyName = "query",
      rName = "synQuery",
      targetClass = "Table",
      args = list(args = list("query"), defaults = list())
    )
  )
  result <- .buildMethodsListContent(
    methods,
    "Table",
    NULL,
    functionalInterfaceInfo
  )
  expect_equal("\\item \\code{synQuery(query)}: Run a query.", result)
})

# ---------------------------------------------------------------------------
# defineConstructor (requires Python / gateway module)
# ---------------------------------------------------------------------------

test_that("defineConstructor calls setGenericCallback with the class name", {
  # stand-in for setGeneric; records registered functions by name
  captured <- list()
  mockCb <- function(name, def) {
    captured[[name]] <<- def
  }

  pyParams <- list(
    args = list(),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  defineConstructor("synapseclient.models", mockCb, "File", pyParams)

  expect_true("File" %in% names(captured))
})

test_that("defineConstructor registers a no-arg constructor with empty formals", {
  # stand-in for setGeneric; records registered functions by name
  captured <- list()
  mockCb <- function(name, def) {
    captured[[name]] <<- def
  }

  pyParams <- list(
    args = list(),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  defineConstructor("synapseclient.models", mockCb, "Project", pyParams)

  expect_length(formals(captured[["Project"]]), 1) # the ... in rFn
})

test_that("defineConstructor registers correct formals from pyParams args and defaults", {
  # stand-in for setGeneric; records registered functions by name
  captured <- list()
  mockCb <- function(name, def) {
    captured[[name]] <<- def
  }

  pyParams <- list(
    args = list("name", "parent", "description"),
    defaults = list("text"),
    varargs = NULL,
    keywords = NULL
  )
  defineConstructor("synapseclient.models", mockCb, "Folder", pyParams)

  fn_formals <- formals(captured[["Folder"]])
  expect_named(fn_formals, c("name", "parent", "description"))
  expect_identical(fn_formals$name, quote(expr = ))
  expect_identical(fn_formals$parent, quote(expr = ))
  expect_identical(fn_formals$description, "text")
})

test_that("defineConstructor adds dots when pyParams has keywords", {
  # stand-in for setGeneric; records registered functions by name
  captured <- list()
  mockCb <- function(name, def) {
    captured[[name]] <<- def
  }

  pyParams <- list(
    args = list("name"),
    defaults = list(),
    varargs = NULL,
    keywords = "kwargs"
  )
  defineConstructor("synapseclient.models", mockCb, "Table", pyParams)

  expect_true("..." %in% names(formals(captured[["Table"]])))
})

test_that("defineConstructor registered function prepends class name to returned object's class vector", {
  # Mock gateway$invoke so no real Python constructor is called
  # unlockBinding is needed because a prior test may have called .getGateway()
  ns <- environment(defineConstructor)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  # Ensure "sys" is in the Python namespace so py_eval("sys") succeeds
  reticulate::py_run_string("import sys")

  captured <- list()
  mockCb <- function(name, def) {
    captured[[name]] <<- def
  }

  pyParams <- list(
    args = list(),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  defineConstructor("sys", mockCb, "File", pyParams)

  result <- captured[["File"]]()

  expect_equal("File", class(result)[1])
})

# ---------------------------------------------------------------------------
# defineClassMethod (requires Python / gateway module)
# ---------------------------------------------------------------------------

test_that("defineClassMethod registers function as ClassName_methodName", {
  ns <- environment(defineClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)
  # stand-in for setGeneric; records registered functions by name
  captured <- list()
  mockCb <- function(name, def) {
    captured[[name]] <<- def
  }

  pyParams <- list(
    args = list("self"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  defineClassMethod("synapseclient.models", mockCb, "File", "get", pyParams)

  expect_true("File_get" %in% names(captured))
})

test_that("defineClassMethod puts instance as first formal and drops self", {
  ns <- environment(defineClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  captured <- list()
  mockCb <- function(name, def) {
    captured[[name]] <<- def
  }

  pyParams <- list(
    args = list("self", "entity", "version"),
    defaults = list(NULL),
    varargs = NULL,
    keywords = NULL
  )
  defineClassMethod("synapseclient.models", mockCb, "File", "get", pyParams)

  fn_formals <- names(formals(captured[["File_get"]]))
  expect_equal("instance", fn_formals[1])
  expect_false("self" %in% fn_formals)
  expect_true("entity" %in% fn_formals)
  expect_true("version" %in% fn_formals)
})

test_that("defineClassMethod adds dots when pyParams has keywords", {
  ns <- environment(defineClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  captured <- list()
  mockCb <- function(name, def) {
    captured[[name]] <<- def
  }

  pyParams <- list(
    args = list("self"),
    defaults = list(),
    varargs = NULL,
    keywords = "kwargs"
  )
  defineClassMethod("synapseclient.models", mockCb, "File", "store", pyParams)

  expect_true("..." %in% names(formals(captured[["File_store"]])))
})

test_that("defineClassMethod R function name comes from methodName, not pythonMethodName", {
  ns <- environment(defineClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  captured <- list()
  mockCb <- function(name, def) {
    captured[[name]] <<- def
  }

  pyParams <- list(
    args = list("self"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  defineClassMethod(
    "synapseclient.models",
    mockCb,
    "File",
    "store",
    pyParams,
    pythonMethodName = "store_async"
  )

  expect_true("File_store" %in% names(captured))
})

test_that("defineClassMethod calling wrapper with NULL instance errors with class name", {
  ns <- environment(defineClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  captured <- list()
  mockCb <- function(name, def) {
    captured[[name]] <<- def
  }

  pyParams <- list(
    args = list("self"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  defineClassMethod("synapseclient.models", mockCb, "File", "get", pyParams)

  expect_error(captured[["File_get"]](NULL), regexp = "File")
})

# ---------------------------------------------------------------------------
# defineFunctionalClassMethod (requires Python / gateway module)
# ---------------------------------------------------------------------------

test_that("defineFunctionalClassMethod registers a generic name for the method", {
  ns <- environment(defineFunctionalClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  pyParams <- list(
    args = list("self"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  defineFunctionalClassMethod(
    "synapseclient.models",
    "Project",
    "store",
    pyParams
  )

  expect_true(exists("synStore", mode = "function", inherits = TRUE))
  expect_false(exists("synStoreProject", mode = "function", inherits = TRUE))
})

test_that("defineFunctionalClassMethod stores inner worker in dispatch table", {
  ns <- environment(defineFunctionalClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  pyParams <- list(
    args = list("self"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  defineFunctionalClassMethod("synapseclient.models", "File", "store", pyParams)

  expect_true(exists(
    "synStore_File",
    envir = .functionalMethodDispatch,
    inherits = FALSE
  ))

  worker <- get(
    "synStore_File",
    envir = .functionalMethodDispatch,
    inherits = FALSE
  )
  expect_true(is.function(worker))
  expect_equal("instance", names(formals(worker))[1])

  fake_instance <- structure(list(), class = "File") # pass a fake instance to the worker
  expect_equal(list(), worker(fake_instance))
})

test_that("defineFunctionalClassMethod generic errors with pipe-hint when called without instance", {
  ns <- environment(defineFunctionalClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  localNs <- new.env(parent = ns)
  localDefineFunctionalClassMethod <- defineFunctionalClassMethod
  environment(localDefineFunctionalClassMethod) <- localNs

  # Use get_acl — not a real registered function — so defineFunctionalClassMethod
  # registers a fresh generic rather than skipping due to the !exists() guard.
  pyParams <- list(
    args = list("self"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  localDefineFunctionalClassMethod(
    "synapseclient.models",
    "Project",
    "get_acl",
    pyParams
  )

  fn <- get("synGetAcl", envir = localNs)
  expect_error(
    fn(),
    regexp = "Pass an object as the first argument, e.g. ClassName\\(...\\) \\|> synGetAcl\\(\\)"
  )
})

test_that("defineFunctionalClassMethod generic errors for unregistered class", {
  ns <- environment(defineFunctionalClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  localNs <- new.env(parent = ns)
  localDefineFunctionalClassMethod <- defineFunctionalClassMethod
  environment(localDefineFunctionalClassMethod) <- localNs

  pyParams <- list(
    args = list("self"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  localDefineFunctionalClassMethod(
    "synapseclient.models",
    "Project",
    "get_acl",
    pyParams
  )

  fn <- get("synGetAcl", envir = localNs)
  obj <- structure(list(), class = "UnknownClass")
  expect_error(
    fn(obj),
    regexp = "No 'synGetAcl' method registered for class 'UnknownClass'"
  )
})

test_that("defineFunctionalClassMethod generic dispatches on a dotted Python class tag", {
  # Objects taken out of a returned tuple/list keep reticulate's full dotted
  # class path, e.g. the CurationTask in
  # synCreateRecordBasedMetadataTask(...)[[2]].
  ns <- environment(defineFunctionalClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  invoked <- new.env()
  assign(
    ".gateway",
    list(invoke = function(method, args, kwargs) {
      invoked$instance <- method[[1]]
      invoked$methodName <- method[[2]]
      "ok"
    }),
    envir = ns
  )
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  localNs <- new.env(parent = ns)
  localDefineFunctionalClassMethod <- defineFunctionalClassMethod
  environment(localDefineFunctionalClassMethod) <- localNs

  pyParams <- list(
    args = list("self"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  localDefineFunctionalClassMethod(
    "synapseclient.models",
    "CurationTask",
    "dotted_dispatch_check",
    pyParams
  )
  on.exit(
    rm(
      list = "synDottedDispatchCheck_CurationTask",
      envir = .functionalMethodDispatch
    ),
    add = TRUE
  )

  fn <- get("synDottedDispatchCheck", envir = localNs)
  obj <- structure(
    list(),
    class = c(
      "synapseclient.models.curation.CurationTask",
      "python.builtin.object"
    )
  )
  expect_equal(fn(obj), "ok")
  expect_identical(invoked$instance, obj)
  expect_equal(invoked$methodName, "dotted_dispatch_check")
})

test_that("defineFunctionalClassMethod applies functionNameMapping to generic name", {
  ns <- environment(defineFunctionalClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  localNs <- new.env(parent = ns)
  localDefineFunctionalClassMethod <- defineFunctionalClassMethod
  environment(localDefineFunctionalClassMethod) <- localNs

  pyParams <- list(
    args = list("self"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  mapping <- list(explicit = list("synInvite" = "synInviteToTeam_test"))
  localDefineFunctionalClassMethod(
    "synapseclient.models",
    "Team",
    "invite",
    pyParams,
    functionNameMapping = mapping
  )

  expect_true(exists(
    "synInviteToTeam_test",
    envir = localNs,
    mode = "function",
    inherits = FALSE
  ))
  expect_false(exists(
    "synInviteTeam",
    envir = localNs,
    mode = "function",
    inherits = FALSE
  ))
  expect_true(exists(
    "synInviteToTeam_Team",
    envir = .functionalMethodDispatch,
    inherits = FALSE
  ))
})

test_that("defineFunctionalClassMethod static: registers plain function without instance/cls formal", {
  ns <- environment(defineFunctionalClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  localNs <- new.env(parent = ns)
  localDefineFunctionalClassMethod <- defineFunctionalClassMethod
  environment(localDefineFunctionalClassMethod) <- localNs

  pyParams <- list(
    args = list("query"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  # A fictional method name, not the real query() -- Table.query is a real,
  # already-registered static method once the package is properly loaded,
  # so reusing "query" here would silently inherit the real synQuery
  # generic (via the !exists(genericName, inherits = TRUE) guard) instead
  # of registering a fresh one scoped to this test.
  localDefineFunctionalClassMethod(
    "synapseclient.models",
    "Table",
    "xtest_query",
    pyParams,
    isStatic = TRUE
  )

  expect_true(exists(
    "synXtestQuery",
    envir = localNs,
    mode = "function",
    inherits = FALSE
  ))
  expect_equal(
    names(formals(get("synXtestQuery", envir = localNs))),
    c("query", "...")
  )
})

test_that("defineFunctionalClassMethod static: forwards named formals to kwargs", {
  ns <- environment(defineFunctionalClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  reticulate::py_run_string("import builtins")

  localNs <- new.env(parent = ns)
  localNs$cleanUpStackTrace <- function(callable, args) args
  localDefineFunctionalClassMethod <- defineFunctionalClassMethod
  environment(localDefineFunctionalClassMethod) <- localNs

  pyParams <- list(
    args = list("query", "timeout"),
    defaults = list(250L),
    varargs = NULL,
    keywords = NULL
  )
  localDefineFunctionalClassMethod(
    "builtins",
    "dict",
    "xtest_query",
    pyParams,
    isStatic = TRUE
  )

  result <- get("synXtestQuery", envir = localNs)(
    query = "select * from syn123 limit 2",
    timeout = 42L
  )
  expect_equal(result$kwargs$query, "select * from syn123 limit 2")
  expect_equal(result$kwargs$timeout, 42L)
})

test_that("defineFunctionalClassMethod static: forwards positional arg to args (not kwargs)", {
  ns <- environment(defineFunctionalClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  reticulate::py_run_string("import builtins")

  localNs <- new.env(parent = ns)
  localNs$cleanUpStackTrace <- function(callable, args) args
  localDefineFunctionalClassMethod <- defineFunctionalClassMethod
  environment(localDefineFunctionalClassMethod) <- localNs

  pyParams <- list(
    args = list("query", "timeout"),
    defaults = list(250L),
    varargs = NULL,
    keywords = NULL
  )
  localDefineFunctionalClassMethod(
    "builtins",
    "dict",
    "xtest_query",
    pyParams,
    isStatic = TRUE
  )

  result <- get("synXtestQuery", envir = localNs)("select * from syn123")
  expect_equal(result$args[[1]], "select * from syn123")
  expect_equal(length(result$kwargs), 0L)
})

test_that("defineFunctionalClassMethod static: DOES register in functional dispatch table", {
  ns <- environment(defineFunctionalClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  localNs <- new.env(parent = ns)
  localDefineFunctionalClassMethod <- defineFunctionalClassMethod
  environment(localDefineFunctionalClassMethod) <- localNs

  pyParams <- list(
    args = list("query"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  localDefineFunctionalClassMethod(
    "synapseclient.models",
    "Table",
    "xtest_query",
    pyParams,
    isStatic = TRUE
  )

  # Static methods now register in .functionalMethodDispatch just like instance
  # methods/classmethods do — this is what lets an explicit class marker still
  # route to a specific class's copy (see the dispatch-by-marker test below).
  expect_true(exists(
    "synXtestQuery_Table",
    envir = .functionalMethodDispatch,
    inherits = FALSE
  ))
})

test_that("defineFunctionalClassMethod static: falls back to the originally-registered class, but still dispatches explicitly by marker", {
  ns <- environment(defineFunctionalClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  reticulate::py_run_string("import builtins")

  localNs <- new.env(parent = ns)
  localNs$cleanUpStackTrace <- function(callable, args) args
  localDefineFunctionalClassMethod <- defineFunctionalClassMethod
  environment(localDefineFunctionalClassMethod) <- localNs

  pyParams <- list(
    args = list("value"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  # "dict" registers first and becomes the no-marker fallback target; "list"
  # registers second and is only reachable by passing an explicit marker —
  # this is the shape of the real synQuery/synQueryPartMask collisions.
  localDefineFunctionalClassMethod(
    "builtins",
    "dict",
    "shared_static",
    pyParams,
    isStatic = TRUE
  )
  localDefineFunctionalClassMethod(
    "builtins",
    "list",
    "shared_static",
    pyParams,
    isStatic = TRUE
  )

  noMarkerResult <- get("synSharedStatic", envir = localNs)(value = "x")
  expect_equal(
    reticulate::py_id(reticulate::py_eval("builtins.dict")),
    reticulate::py_id(noMarkerResult$method[[1]])
  )

  listMarker <- structure(list(), class = "list")
  explicitResult <- get("synSharedStatic", envir = localNs)(
    listMarker,
    value = "y"
  )
  expect_equal(
    reticulate::py_id(reticulate::py_eval("builtins.list")),
    reticulate::py_id(explicitResult$method[[1]])
  )
})

test_that("defineFunctionalClassMethod classmethod: registers with cls as the first formal, no fallback", {
  ns <- environment(defineFunctionalClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  localNs <- new.env(parent = ns)
  localDefineFunctionalClassMethod <- defineFunctionalClassMethod
  environment(localDefineFunctionalClassMethod) <- localNs

  pyParams <- list(
    args = list("cls", "id"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  localDefineFunctionalClassMethod(
    "synapseclient.models",
    "Team",
    "formal_shape_check",
    pyParams,
    isClassmethod = TRUE
  )

  fn <- get("synFormalShapeCheck", envir = localNs)
  expect_equal(names(formals(fn)), c("cls", "id", "..."))
})

test_that("defineFunctionalClassMethod classmethod: invokes on the resolved class so Python auto-binds cls", {
  ns <- environment(defineFunctionalClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  reticulate::py_run_string("import builtins")

  localNs <- new.env(parent = ns)
  localNs$cleanUpStackTrace <- function(callable, args) args
  localDefineFunctionalClassMethod <- defineFunctionalClassMethod
  environment(localDefineFunctionalClassMethod) <- localNs

  pyParams <- list(
    args = list("query"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  localDefineFunctionalClassMethod(
    "builtins",
    "dict",
    "xtest_make",
    pyParams,
    isClassmethod = TRUE
  )

  marker <- structure(list(), class = "dict")
  result <- get("synXtestMake", envir = localNs)(
    marker,
    query = "select * from syn123"
  )

  expect_equal(
    reticulate::py_id(result$method[[1]]),
    reticulate::py_id(reticulate::py_eval("builtins.dict"))
  )
  expect_equal(result$method[[2]], "xtest_make")
})

test_that("defineFunctionalClassMethod classmethod: dispatches to the correct class's worker based on a tagged marker", {
  ns <- environment(defineFunctionalClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  reticulate::py_run_string("import builtins")

  localNs <- new.env(parent = ns)
  localNs$cleanUpStackTrace <- function(callable, args) args
  localDefineFunctionalClassMethod <- defineFunctionalClassMethod
  environment(localDefineFunctionalClassMethod) <- localNs

  pyParams <- list(
    args = list("cls", "id"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  # Two different classes sharing one classmethod name -- exactly the shape
  # of the real synGetFromId collision across Team/UserProfile/File. Using a
  # fictional method name ("xtest_from_id" rather than "from_id") since
  # from_id is a real, already-registered classmethod once the package is
  # properly loaded -- reusing it here would inherit the real synGetFromId
  # generic instead of registering a fresh one scoped to this test.
  localDefineFunctionalClassMethod(
    "builtins",
    "dict",
    "xtest_from_id",
    pyParams,
    isClassmethod = TRUE
  )
  localDefineFunctionalClassMethod(
    "builtins",
    "list",
    "xtest_from_id",
    pyParams,
    isClassmethod = TRUE
  )

  dictMarker <- structure(list(), class = "dict")
  listMarker <- structure(list(), class = "list")

  dictResult <- get("synXtestFromId", envir = localNs)(dictMarker, id = "123")
  listResult <- get("synXtestFromId", envir = localNs)(listMarker, id = "456")

  expect_equal(
    reticulate::py_id(reticulate::py_eval("builtins.dict")),
    reticulate::py_id(dictResult$method[[1]])
  )
  expect_equal(
    reticulate::py_id(reticulate::py_eval("builtins.list")),
    reticulate::py_id(listResult$method[[1]])
  )
  expect_equal("123", dictResult$kwargs$id)
  expect_equal("456", listResult$kwargs$id)
})

test_that("defineFunctionalClassMethod classmethod: errors when called with no arguments (no direct-call fallback)", {
  ns <- environment(defineFunctionalClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  localNs <- new.env(parent = ns)
  localDefineFunctionalClassMethod <- defineFunctionalClassMethod
  environment(localDefineFunctionalClassMethod) <- localNs

  pyParams <- list(
    args = list("cls", "id"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  localDefineFunctionalClassMethod(
    "synapseclient.models",
    "Team",
    "no_marker_check",
    pyParams,
    isClassmethod = TRUE
  )

  fn <- get("synNoMarkerCheck", envir = localNs)
  expect_error(
    fn(),
    regexp = "Pass an object as the first argument, e.g. ClassName\\(...\\) \\|> synNoMarkerCheck\\(\\)"
  )
})

test_that("defineFunctionalClassMethod classmethod: errors when the first argument's class isn't registered", {
  ns <- environment(defineFunctionalClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  localNs <- new.env(parent = ns)
  localDefineFunctionalClassMethod <- defineFunctionalClassMethod
  environment(localDefineFunctionalClassMethod) <- localNs

  pyParams <- list(
    args = list("cls", "id"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  localDefineFunctionalClassMethod(
    "synapseclient.models",
    "Team",
    "unrecognized_marker_check",
    pyParams,
    isClassmethod = TRUE
  )

  fn <- get("synUnrecognizedMarkerCheck", envir = localNs)
  wrongObj <- structure(list(), class = "UserProfile")
  expect_error(
    fn(wrongObj, id = "123"),
    regexp = "No 'synUnrecognizedMarkerCheck' method registered for class 'UserProfile'"
  )
})

# Returns a copy of defineFunctionalClassMethod that puts the generics it
# builds in a throwaway environment (read them back with
# get(name, envir = environment(define))) and never calls Python: each worker
# returns list(method, args, kwargs), what it would have sent to Python.
.localDefineFunctionalClassMethod <- function() {
  localNs <- new.env(parent = environment(defineFunctionalClassMethod))
  localNs$cleanUpStackTrace <- function(callable, args) args
  define <- defineFunctionalClassMethod
  environment(define) <- localNs
  define
}

test_that("defineFunctionalClassMethod generic finds the dispatch object among its arguments", {
  define <- .localDefineFunctionalClassMethod()
  define(
    "synapseclient.models",
    "InstanceFixture",
    "xtest_pick",
    list(args = list("self", "x"), defaults = list())
  )
  fn <- get("synXtestPick", envir = environment(define))
  obj <- structure(list(), class = "InstanceFixture")

  # A named `instance` is used wherever it appears...
  result <- fn(x = "hi", instance = obj)
  expect_identical(result$method[[1]], obj)
  expect_equal(result$kwargs, list(x = "hi"))
  # an earlier unnamed argument.
  expect_identical(fn("positional", instance = obj)$method[[1]], obj)
  expect_equal(fn("positional", instance = obj)$args, list("positional"))
  # Otherwise the first unnamed argument, even after named ones.
  expect_identical(fn(x = "hi", obj)$method[[1]], obj)
  expect_equal(fn(x = "hi", obj)$kwargs, list(x = "hi"))
  # Dotted reticulate class tags match on their last component.
  dotted <- structure(
    list(),
    class = c("synapseclient.models.InstanceFixture", "python.builtin.object")
  )
  expect_identical(fn(instance = dotted)$method[[1]], dotted)
})

test_that("defineFunctionalClassMethod static-built generic routes named `cls`/`instance` to later classes, as synList does", {
  # The real case is synList. Column.list is a staticmethod and
  # registers first. Then CurationTask.list and Grid.list (classmethods)
  # and FormGroup.list (an instance method) register under the same name.
  # Their docs show cls or instance, so users will pass those names even
  # though synList itself doesn't list them as arguments.
  reticulate::py_run_string("import builtins")
  define <- .localDefineFunctionalClassMethod()
  # This stores a worker under the key synXtestListLike_list in the
  # dispatch table and marks it as class-level.
  define(
    "builtins",
    "list",
    "xtest_list_like",
    list(args = list("x"), defaults = list()),
    pythonMethodName = "list",
    isStatic = TRUE
  )
  # This stores a worker under the key synXtestListLike_dict in the
  # dispatch table and marks it as class-level.
  define(
    "builtins",
    "dict",
    "xtest_list_like",
    list(args = list("cls", "x"), defaults = list()),
    pythonMethodName = "dict",
    isClassmethod = TRUE
  )
  # This stores a worker under the key synXtestListLike_InstanceFixture in the
  # dispatch table and marks it as instance-level.
  define(
    "synapseclient.models",
    "InstanceFixture",
    "xtest_list_like",
    list(args = list("self", "x"), defaults = list()),
    pythonMethodName = "InstanceFixture"
  )
  fn <- get("synXtestListLike", envir = environment(define))
  # The generic doesn't declare instance or cls, as this function is registered
  # as a staticmethod
  expect_false(any(c("instance", "cls") %in% names(formals(fn))))

  # The `cls` marker picks the classmethod worker and is not forwarded.
  clsResult <- fn(x = 1, cls = structure(list(), class = "dict"))
  expect_equal(clsResult$method[[2]], "dict")
  expect_equal(clsResult$kwargs, list(x = 1))
  expect_length(clsResult$args, 0)

  obj <- structure(list(), class = "InstanceFixture")
  expect_identical(fn(x = 1, instance = obj)$method[[1]], obj)

  # With no dispatch object, the static class's worker runs.
  expect_equal(fn(x = 1)$method[[2]], "list")
})

test_that("defineFunctionalClassMethod generic names the unregistered class in its error", {
  define <- .localDefineFunctionalClassMethod()
  define(
    "synapseclient.models",
    "InstanceFixture",
    "xtest_unknown",
    list(args = list("self", "x"), defaults = list())
  )
  fn <- get("synXtestUnknown", envir = environment(define))

  expect_error(
    fn(x = "hi", instance = structure(list(), class = "UnknownClass")),
    regexp = "No 'synXtestUnknown' method registered for class 'UnknownClass'"
  )
  # With every argument named and none is `instance`, the first one's class.
  expect_error(
    fn(x = "hi"),
    regexp = "No 'synXtestUnknown' method registered for class 'character'"
  )
})

# ---------------------------------------------------------------------------
# defineFunction (requires Python / gateway module)
# ---------------------------------------------------------------------------

test_that("defineFunction registers function under the given R name", {
  ns <- environment(defineFunction)
  original_gateway <- get(".gateway", envir = ns)
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  captured <- list()
  mockCb <- function(name, def) {
    captured[[name]] <<- def
  }
  pyParams <- list(
    args = list("synapse_id"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  defineFunction("synGet", "get", "synapseclient.operations", pyParams, mockCb)

  expect_true("synGet" %in% names(captured))
  expect_true(is.function(captured[["synGet"]]))
})

test_that("defineFunction creates formals matching pyParams args", {
  ns <- environment(defineFunction)
  original_gateway <- get(".gateway", envir = ns)
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  captured <- list()
  mockCb <- function(name, def) {
    captured[[name]] <<- def
  }
  pyParams <- list(
    args = list("entity", "version", "downloadFile"),
    defaults = list(NULL, TRUE),
    varargs = NULL,
    keywords = NULL
  )
  defineFunction("synGet", "get", "synapseclient.operations", pyParams, mockCb)

  fn_formals <- formals(captured[["synGet"]])
  expect_equal(c("entity", "version", "downloadFile"), names(fn_formals))
  expect_identical(fn_formals$version, NULL)
  expect_identical(fn_formals$downloadFile, TRUE)
})

test_that("defineFunction adds dots and preserves args when pyParams has varargs", {
  ns <- environment(defineFunction)
  original_gateway <- get(".gateway", envir = ns)
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  captured <- list()
  mockCb <- function(name, def) {
    captured[[name]] <<- def
  }

  defineFunction(
    "synStore",
    "store",
    "synapseclient.operations",
    list(
      args = list("entity"),
      defaults = list(),
      varargs = "args",
      keywords = NULL
    ),
    mockCb
  )
  varargs_formals <- names(formals(captured[["synStore"]]))
  expect_true("entity" %in% varargs_formals)
  expect_true("..." %in% varargs_formals)
})

test_that("defineFunction synStore has entity as first formal for pipe compatibility", {
  ns <- environment(defineFunction)
  original_gateway <- get(".gateway", envir = ns)
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  captured <- list()
  mockCb <- function(name, def) {
    captured[[name]] <<- def
  }
  pyParams <- list(
    args = list("entity"),
    defaults = list(),
    varargs = NULL,
    keywords = "kwargs"
  )
  defineFunction(
    "synStore",
    "store",
    "synapseclient.operations",
    pyParams,
    mockCb
  )

  expect_equal("entity", names(formals(captured[["synStore"]]))[1])
})

test_that("defineFunction applies functionNameMapping to registered R name", {
  ns <- environment(defineFunction)
  original_gateway <- get(".gateway", envir = ns)
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  captured <- list()
  mockCb <- function(name, def) captured[[name]] <<- def
  pyParams <- list(
    args = list(),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  mapping <- list(explicit = list("synRestGetAsync" = "synRestGet"))

  defineFunction(
    "synRestGetAsync",
    "rest_get_async",
    "synapseclient.Synapse",
    pyParams,
    mockCb,
    functionNameMapping = mapping
  )

  expect_true("synRestGet" %in% names(captured))
  expect_false("synRestGetAsync" %in% names(captured))
})

test_that("defineFunction falls back to original name when not in functionNameMapping", {
  ns <- environment(defineFunction)
  original_gateway <- get(".gateway", envir = ns)
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  captured <- list()
  mockCb <- function(name, def) captured[[name]] <<- def
  pyParams <- list(
    args = list(),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  mapping <- list(explicit = list("synFoo" = "synBar"))

  defineFunction(
    "synGet",
    "get",
    "synapseclient.operations",
    pyParams,
    mockCb,
    functionNameMapping = mapping
  )

  expect_true("synGet" %in% names(captured))
  expect_false("synBar" %in% names(captured))
})

test_that("defineFunction with NULL functionNameMapping uses original name", {
  ns <- environment(defineFunction)
  original_gateway <- get(".gateway", envir = ns)
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  captured <- list()
  mockCb <- function(name, def) captured[[name]] <<- def
  pyParams <- list(
    args = list(),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )

  defineFunction(
    "synRestGetAsync",
    "rest_get_async",
    "synapseclient.Synapse",
    pyParams,
    mockCb,
    functionNameMapping = NULL
  )

  expect_true("synRestGetAsync" %in% names(captured))
})

# ---------------------------------------------------------------------------
# autoGenerateFunctions
# ---------------------------------------------------------------------------

test_that("autoGenerateFunctions registers all functions by rName", {
  ns <- environment(defineFunction)
  original_gateway <- get(".gateway", envir = ns)
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  captured <- list()
  mockCb <- function(name, def) captured[[name]] <<- def
  pyParams <- list(
    args = list(),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  functionInfo <- list(
    list(
      rName = "synGet",
      pyName = "get",
      functionContainerName = "synapseclient.operations",
      args = pyParams
    ),
    list(
      rName = "synStore",
      pyName = "store",
      functionContainerName = "synapseclient.operations",
      args = pyParams
    )
  )

  autoGenerateFunctions(mockCb, functionInfo)

  expect_true("synGet" %in% names(captured))
  expect_true("synStore" %in% names(captured))
})

test_that("autoGenerateFunctions applies functionNameMapping to matching entries", {
  ns <- environment(defineFunction)
  original_gateway <- get(".gateway", envir = ns)
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  captured <- list()
  mockCb <- function(name, def) captured[[name]] <<- def
  pyParams <- list(
    args = list(),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  functionInfo <- list(
    list(
      rName = "synRestGetAsync",
      pyName = "rest_get_async",
      functionContainerName = "synapseclient.Synapse",
      args = pyParams
    ),
    list(
      rName = "synGet",
      pyName = "get",
      functionContainerName = "synapseclient.operations",
      args = pyParams
    )
  )
  mapping <- list(explicit = list("synRestGetAsync" = "synRestGet"))

  autoGenerateFunctions(mockCb, functionInfo, functionNameMapping = mapping)

  expect_true("synRestGet" %in% names(captured))
  expect_false("synRestGetAsync" %in% names(captured))
  expect_true("synGet" %in% names(captured))
})

test_that("autoGenerateFunctions with NULL functionNameMapping uses original rNames", {
  ns <- environment(defineFunction)
  original_gateway <- get(".gateway", envir = ns)
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  captured <- list()
  mockCb <- function(name, def) captured[[name]] <<- def
  pyParams <- list(
    args = list(),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  functionInfo <- list(
    list(
      rName = "synRestGetAsync",
      pyName = "rest_get_async",
      functionContainerName = "synapseclient.Synapse",
      args = pyParams
    )
  )

  autoGenerateFunctions(mockCb, functionInfo, functionNameMapping = NULL)

  expect_true("synRestGetAsync" %in% names(captured))
})

# ---------------------------------------------------------------------------
# generateRWrappers / generateRdFiles: functionNameMapping pass-through to
# getFunctionInfo
# ---------------------------------------------------------------------------

test_that("generateRWrappers forwards functionNameMapping to getFunctionInfo", {
  ns <- environment(generateRWrappers)
  localNs <- new.env(parent = ns)
  captured <- "UNSET"
  localNs$getFunctionInfo <- function(
    pyPkg,
    module,
    functionFilter = NULL,
    functionPrefix = NULL,
    pySingletonName = NULL,
    functionNameMapping = NULL
  ) {
    captured <<- functionNameMapping
    list()
  }
  localNs$getClassInfo <- function(...) list()
  localNs$autoGenerateFunctions <- function(...) NULL
  localNs$autoGenerateClasses <- function(...) NULL
  localGenerateRWrappers <- generateRWrappers
  environment(localGenerateRWrappers) <- localNs

  reticulate::py_run_string("import builtins")
  mapping <- list(explicit = list(synAbs = "synAbsoluteValue"))
  localGenerateRWrappers(
    pyPkg = "builtins",
    container = "builtins",
    setGenericCallback = function(name, def) NULL,
    functionPrefix = "syn",
    functionNameMapping = mapping
  )

  expect_equal(mapping, captured)
})

test_that("generateRdFiles forwards functionNameMapping to getFunctionInfo", {
  ns <- environment(generateRdFiles)
  localNs <- new.env(parent = ns)
  captured <- "UNSET"
  localNs$getFunctionInfo <- function(
    pyPkg,
    module,
    functionFilter = NULL,
    functionPrefix = NULL,
    pySingletonName = NULL,
    functionNameMapping = NULL
  ) {
    captured <<- functionNameMapping
    list()
  }
  localNs$getClassInfo <- function(...) list()
  localNs$autoGenerateRdFiles <- function(...) NULL
  localGenerateRdFiles <- generateRdFiles
  environment(localGenerateRdFiles) <- localNs

  mapping <- list(explicit = list(synFoo = "synBar"))
  localGenerateRdFiles(
    srcRootDir = "unused",
    pyPkg = "builtins",
    container = "builtins",
    functionPrefix = "syn",
    functionNameMapping = mapping
  )

  expect_equal(mapping, captured)
})

# ---------------------------------------------------------------------------
# .isClassLevelFunctionalMethod
# ---------------------------------------------------------------------------

test_that(".isClassLevelFunctionalMethod returns FALSE for unregistered keys", {
  expect_false(.isClassLevelFunctionalMethod("synNoSuchGeneric_NoSuchClass"))
})

test_that(".isClassLevelFunctionalMethod reports what was registered", {
  on.exit(
    suppressWarnings(rm(
      list = c("synTestVerb_ClassLevel", "synTestVerb_Instance"),
      envir = .functionalMethodIsClassLevel
    )),
    add = TRUE
  )
  assign("synTestVerb_ClassLevel", TRUE, envir = .functionalMethodIsClassLevel)
  assign("synTestVerb_Instance", FALSE, envir = .functionalMethodIsClassLevel)

  expect_true(.isClassLevelFunctionalMethod("synTestVerb_ClassLevel"))
  expect_false(.isClassLevelFunctionalMethod("synTestVerb_Instance"))
})

test_that("defineFunctionalClassMethod class-level TRUE for static and classmethod", {
  # .defineOperationsFallbacks() reaches into the dispatch table and calls a
  # worker directly, consulting the class-level table to decide whether to drop
  # the leading dispatch marker first. So the two tables must stay key-for-key
  # in sync, and the flag must be TRUE for both kinds of class-level method.
  ns <- environment(defineFunctionalClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  assign(".gateway", list(invoke = function(...) list()), envir = ns)
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  # A fresh generic gets bound in the environment defineFunctionalClassMethod
  # was defined in, which is sealed once the package is installed. Rebinding to
  # a throwaway child of the namespace gives that binding somewhere to go and
  # keeps the fixture verb out of the real namespace.
  localNs <- new.env(parent = ns)
  defineFixture <- defineFunctionalClassMethod
  environment(defineFixture) <- localNs

  # Diff each table against itself rather than naming keys, so the comparison
  # below sees every key the registrations actually added -- and so cleanup
  # cannot fall out of step with the fixtures.
  tables <- list(.functionalMethodDispatch, .functionalMethodIsClassLevel)
  keysBefore <- lapply(tables, ls, all.names = TRUE)
  addedKeys <- function() {
    Map(
      function(tbl, before) setdiff(ls(tbl, all.names = TRUE), before),
      tables,
      keysBefore
    )
  }
  on.exit(
    Map(function(tbl, keys) rm(list = keys, envir = tbl), tables, addedKeys()),
    add = TRUE
  )

  pyParams <- list(
    args = list("self"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  # isClassLevel is isStatic || isClassmethod, so cover both routes to TRUE.
  defineFixture(
    "synapseclient.models",
    "ClassmethodFixture",
    "test_verb",
    pyParams,
    isClassmethod = TRUE
  )
  defineFixture(
    "synapseclient.models",
    "StaticFixture",
    "test_verb",
    pyParams,
    isStatic = TRUE
  )
  defineFixture(
    "synapseclient.models",
    "InstanceFixture",
    "test_verb",
    pyParams
  )

  added <- addedKeys()
  expect_equal(
    c(
      "synTestVerb_ClassmethodFixture",
      "synTestVerb_InstanceFixture",
      "synTestVerb_StaticFixture"
    ),
    added[[1]]
  )
  expect_equal(added[[1]], added[[2]])

  expect_true(.isClassLevelFunctionalMethod("synTestVerb_ClassmethodFixture"))
  expect_true(.isClassLevelFunctionalMethod("synTestVerb_StaticFixture"))
  expect_false(.isClassLevelFunctionalMethod("synTestVerb_InstanceFixture"))
})

test_that("generic keeps the instance for an instance worker registered after a classmethod", {
  # The generic is built once, by the first class registered under a verb, so
  # its captured isClassLevel belongs to that class. A later instance-method
  # class under the same verb must still receive its instance rather than
  # having it dropped as a classmethod dispatch marker.
  ns <- environment(defineFunctionalClassMethod)
  original_gateway <- get(".gateway", envir = ns)
  if (bindingIsLocked(".gateway", ns)) {
    unlockBinding(".gateway", ns)
  }
  invokedOn <- NULL
  assign(
    ".gateway",
    list(invoke = function(method, args, kwargs) {
      invokedOn <<- method[[1]]
      list()
    }),
    envir = ns
  )
  on.exit(assign(".gateway", original_gateway, envir = ns), add = TRUE)

  localNs <- new.env(parent = ns)
  defineFixture <- defineFunctionalClassMethod
  environment(defineFixture) <- localNs

  tables <- list(.functionalMethodDispatch, .functionalMethodIsClassLevel)
  keysBefore <- lapply(tables, ls, all.names = TRUE)
  #Clean up the dispatch tables afterwards
  on.exit(
    Map(
      function(tbl, before) {
        rm(list = setdiff(ls(tbl, all.names = TRUE), before), envir = tbl)
      },
      tables,
      keysBefore
    ),
    add = TRUE
  )

  pyParams <- list(
    args = list("self"),
    defaults = list(),
    varargs = NULL,
    keywords = NULL
  )
  defineFixture(
    "synapseclient.models",
    "ClassmethodFixture",
    "mixed_verb",
    pyParams,
    isClassmethod = TRUE
  )
  defineFixture(
    "synapseclient.models",
    "InstanceFixture",
    "mixed_verb",
    pyParams
  )

  instance <- structure(list(), class = "InstanceFixture")
  get("synMixedVerb", envir = localNs)(instance)

  expect_identical(invokedOn, instance)
})
