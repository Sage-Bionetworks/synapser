#' @title Run code against a connected Grid session
#' @description Connect to a Grid session, pass the connected Grid to
#' \code{code}, and unbind the replica from the Grid when \code{code} finishes,
#' whether it returns normally or throws an error. Unbinding only affects the
#' local Grid object; nothing is deleted on Synapse.
#'
#' This is the R equivalent of Python's
#' \code{with grid.connect() as session:} block, so you don't need
#' reticulate's \code{with()} and \code{\%as\%}. It calls
#' \code{\link[=Grid_synConnect]{synConnect}()}, which creates the Grid session
#' first if \code{session_id} is not set, then binds one replica that every
#' \code{\link[=Grid_synValidateRows]{synValidateRows}()} call inside
#' \code{code} reuses.
#' @param grid A \code{\link{Grid}} object, for example
#' \code{Grid(record_set_id = "syn123")} or the result of
#' \code{\link[=CurationTask_synCreateGridSession]{synCreateGridSession}()}.
#' @param code A function that takes one argument, the connected Grid. Its
#' return value is returned by \code{synWithGridConnection()}.
#' @param ... Further arguments passed to
#' \code{\link[=Grid_synConnect]{synConnect}()}, such as
#' \code{attach_to_previous_session} or \code{timeout}.
#' @return The value returned by \code{code}.
#' @examples
#' \dontrun{
#' query_request <- QueryRequest(
#'   query = GridQuery(column_selection = list(SelectAll()))
#' )
#' result <- Grid(record_set_id = "syn123") |>
#'   synWithGridConnection(function(grid) {
#'     grid |> synValidateRows(query_request = query_request)
#'   })
#' }
synWithGridConnection <- function(grid, code, ...) {
  if (!is.function(code)) {
    stop(
      "`code` must be a function that takes the connected Grid, e.g. ",
      "function(grid) grid |> synValidateRows(query_request = query_request)"
    )
  }
  .withContextManager(synConnect(grid, ...), code)
}

# Enter a Python context manager, call `code` with the value it yields, and
# exit it when `code` finishes. on.exit() makes sure the exit step runs even
# if `code` throws an error, which is what Python's `with` statement does.
.withContextManager <- function(contextManager, code) {
  value <- contextManager$`__enter__`()
  on.exit(contextManager$`__exit__`(NULL, NULL, NULL), add = TRUE)
  code(value)
}
