
# ==========================================
# DATA VALIDATION TESTS
# ==========================================

source("R/data_validation.R")

# Test 1: Valid dataset
valid_data <- data.frame(
  sample_id = c("S1", "S2", "S3"),
  C0_mg_L = c(10, 20, 30),
  Ce_mg_L = c(2, 5, 8)
)

result <- validate_adsorption_data(valid_data)
stopifnot(result$valid)

# Test 2: Negative concentration
negative_data <- valid_data
negative_data$Ce_mg_L[1] <- -2

result <- validate_adsorption_data(negative_data)
stopifnot(!result$valid)
stopifnot(any(grepl("Negative", result$issues$issue)))

# Test 3: Ce greater than C0
high_ce_data <- valid_data
high_ce_data$Ce_mg_L[1] <- 15

result <- validate_adsorption_data(high_ce_data)
stopifnot(!result$valid)
stopifnot(any(grepl("Ce exceeds C0", result$issues$issue)))

# Test 4: Duplicate sample IDs
duplicate_data <- valid_data
duplicate_data$sample_id[2] <- "S1"

result <- validate_adsorption_data(duplicate_data)
stopifnot(!result$valid)
stopifnot(any(grepl("Duplicate", result$issues$issue)))

# Test 5: Missing values
missing_data <- valid_data
missing_data$Ce_mg_L[2] <- NA

result <- validate_adsorption_data(missing_data)
stopifnot(!result$valid)
stopifnot(any(grepl("Missing", result$issues$issue)))

# Test 6: Missing required column
incomplete_data <- data.frame(
  sample_id = c("S1", "S2"),
  C0_mg_L = c(10, 20)
)

error <- try(
  validate_adsorption_data(incomplete_data),
  silent = TRUE
)

stopifnot(inherits(error, "try-error"))

message("All data validation tests passed.")
