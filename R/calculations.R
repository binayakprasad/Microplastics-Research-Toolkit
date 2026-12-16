# Core calculations for Microplastics Research Toolkit
# All functions validate basic inputs and return numeric results.

.check_positive <- function(x, name, allow_zero = FALSE) {
  if (!is.numeric(x) || length(x) != 1L || is.na(x) || !is.finite(x)) {
    stop(name, " must be one finite numeric value.", call. = FALSE)
  }
  if (if (allow_zero) x < 0 else x <= 0) {
    comparator <- if (allow_zero) "non-negative" else "greater than zero"
    stop(name, " must be ", comparator, ".", call. = FALSE)
  }
}

adsorption_capacity <- function(C0, Ce, volume_L, adsorbent_mass_g) {
  .check_positive(C0, "C0")
  .check_positive(Ce, "Ce", allow_zero = TRUE)
  .check_positive(volume_L, "volume_L")
  .check_positive(adsorbent_mass_g, "adsorbent_mass_g")
  if (Ce > C0) {
    stop("Ce cannot exceed C0 for this simple adsorption calculation.",
         call. = FALSE)
  }
  ((C0 - Ce) * volume_L) / adsorbent_mass_g
}

removal_percentage <- function(C0, Ce) {
  .check_positive(C0, "C0")
  .check_positive(Ce, "Ce", allow_zero = TRUE)
  if (Ce > C0) {
    stop("Ce cannot exceed C0 for this simple removal calculation.",
         call. = FALSE)
  }
  ((C0 - Ce) / C0) * 100
}

desorption_percentage <- function(mass_released_mg,
                                  mass_initially_adsorbed_mg) {
  .check_positive(mass_released_mg, "mass_released_mg", allow_zero = TRUE)
  .check_positive(mass_initially_adsorbed_mg,
                  "mass_initially_adsorbed_mg")
  if (mass_released_mg > mass_initially_adsorbed_mg) {
    warning(
      "Released mass exceeds the supplied initially adsorbed mass. ",
      "Check units, blanks, mass balance, and the experimental definition.",
      call. = FALSE
    )
  }
  (mass_released_mg / mass_initially_adsorbed_mg) * 100
}

desorbed_mass_mg <- function(concentration_mg_L, volume_L) {
  .check_positive(concentration_mg_L, "concentration_mg_L",
                  allow_zero = TRUE)
  .check_positive(volume_L, "volume_L")
  concentration_mg_L * volume_L
}
