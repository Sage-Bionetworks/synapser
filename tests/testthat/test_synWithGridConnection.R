# One way to run the test is using devtools::test(filter = "synWithGridConnection")
# from the synapser package directory.
context("unit tests for synWithGridConnection")

# A Python @contextmanager shaped like Grid.connect(): it sets a value on
# entry and clears it in a `finally` on exit, and records each step.
fake_cm_module <- reticulate::py_run_string("
from contextlib import contextmanager

class FakeGrid:
    def __init__(self):
        self.replica_id = None
        self.events = []

    @contextmanager
    def connect(self):
        self.replica_id = 'replica-1'
        self.events.append('enter')
        try:
            yield self
        finally:
            self.replica_id = None
            self.events.append('exit')
", local = FALSE)

test_that(".withContextManager passes the entered value to code and returns its result", {
  grid <- fake_cm_module$FakeGrid()
  result <- .withContextManager(grid$connect(), function(g) g$replica_id)
  expect_equal(result, "replica-1")
  expect_equal(unlist(grid$events), c("enter", "exit"))
  expect_null(grid$replica_id)
})

test_that(".withContextManager exits the context manager when code throws an error", {
  grid <- fake_cm_module$FakeGrid()
  expect_error(
    .withContextManager(grid$connect(), function(g) stop("boom")),
    "boom"
  )
  expect_equal(unlist(grid$events), c("enter", "exit"))
  expect_null(grid$replica_id)
})

test_that("synWithGridConnection requires code to be a function", {
  expect_error(
    synWithGridConnection(NULL, "not a function"),
    "`code` must be a function"
  )
})
