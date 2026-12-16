# Lightweight tests using base R. Run from repository root:
# source("tests/test_calculations.R")

source("R/calculations.R")

stopifnot(isTRUE(all.equal(
  adsorption_capacity(10, 2, 0.05, 0.1), 4
)))
stopifnot(isTRUE(all.equal(
  removal_percentage(10, 2), 80
)))
stopifnot(isTRUE(all.equal(
  desorption_percentage(0.2, 0.8), 25
)))
stopifnot(isTRUE(all.equal(
  desorbed_mass_mg(4, 0.05), 0.2
)))

# Invalid inputs should fail.
stopifnot(inherits(
  try(adsorption_capacity(10, 12, 0.05, 0.1), silent = TRUE),
  "try-error"
))

message("All basic calculation tests passed.")
