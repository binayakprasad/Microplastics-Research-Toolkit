
# ==========================================
# MICROPLASTICS RESEARCH TOOLKIT
# DATA VALIDATION MODULE
# ==========================================

validate_adsorption_data <- function(data) {
  
  # 1. Check input structure
  if (!is.data.frame(data)) {
    stop("Input must be a data frame.", call. = FALSE)
  }
  
  required_columns <- c("sample_id", "C0_mg_L", "Ce_mg_L")
  
  missing_columns <- setdiff(required_columns, names(data))
  
  if (length(missing_columns) > 0) {
    stop(
      "Missing required columns: ",
      paste(missing_columns, collapse = ", "),
      call. = FALSE
    )
  }
  
  # 2. Check data types
  if (!is.character(data$sample_id)) {
    stop("sample_id must be character.", call. = FALSE)
  }
  
  if (!is.numeric(data$C0_mg_L) ||
      !is.numeric(data$Ce_mg_L)) {
    stop("Concentration columns must be numeric.", call. = FALSE)
  }
  
  # 3. Identify data-quality issues
  issues <- data.frame(
    row = integer(),
    sample_id = character(),
    issue = character(),
    stringsAsFactors = FALSE
  )
  
  add_issue <- function(rows, description) {
    if (length(rows) > 0) {
      issues <<- rbind(
        issues,
        data.frame(
          row = rows,
          sample_id = as.character(data$sample_id[rows]),
          issue = description,
          stringsAsFactors = FALSE
        )
      )
    }
  }
  
  # Missing values
  add_issue(which(is.na(data$sample_id)), "Missing sample ID")
  add_issue(which(is.na(data$C0_mg_L)), "Missing initial concentration")
  add_issue(which(is.na(data$Ce_mg_L)), "Missing equilibrium concentration")
  
  # Empty sample IDs
  add_issue(
    which(!is.na(data$sample_id) & trimws(data$sample_id) == ""),
    "Empty sample ID"
  )
  
  # Non-finite concentrations
  add_issue(
    which(!is.na(data$C0_mg_L) & !is.finite(data$C0_mg_L)),
    "Non-finite initial concentration"
  )
  
  add_issue(
    which(!is.na(data$Ce_mg_L) & !is.finite(data$Ce_mg_L)),
    "Non-finite equilibrium concentration"
  )
  
  # Negative concentrations
  add_issue(
    which(!is.na(data$C0_mg_L) &
            is.finite(data$C0_mg_L) &
            data$C0_mg_L < 0),
    "Negative initial concentration"
  )
  
  add_issue(
    which(!is.na(data$Ce_mg_L) &
            is.finite(data$Ce_mg_L) &
            data$Ce_mg_L < 0),
    "Negative equilibrium concentration"
  )
  
  # Equilibrium concentration greater than initial concentration
  add_issue(
    which(
      !is.na(data$C0_mg_L) &
        !is.na(data$Ce_mg_L) &
        is.finite(data$C0_mg_L) &
        is.finite(data$Ce_mg_L) &
        data$Ce_mg_L > data$C0_mg_L
    ),
    "Ce exceeds C0: investigate experimental result"
  )
  
  # Duplicate sample IDs
  valid_ids <- !is.na(data$sample_id) &
    trimws(data$sample_id) != ""
  
  duplicate_rows <- which(
    valid_ids & (
      duplicated(data$sample_id) |
        duplicated(data$sample_id, fromLast = TRUE)
    )
  )
  
  add_issue(duplicate_rows, "Duplicate sample ID")
  
  # 4. Return diagnostic report without modifying original data
  result <- list(
    valid = nrow(issues) == 0,
    total_samples = nrow(data),
    issue_count = nrow(issues),
    issues = issues,
    original_data = data
  )
  
  class(result) <- "adsorption_validation"
  
  if (result$valid) {
    message("Validation passed: no issues detected.")
  } else {
    message(
      "Validation completed: ",
      result$issue_count,
      " data-quality issue(s) detected."
    )
  }
  
  return(result)
}
