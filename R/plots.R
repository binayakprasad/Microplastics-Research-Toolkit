# Basic plotting helper. Requires base R only.

plot_adsorption <- function(data, x = "Ce_mg_L", y = "qe_mg_g") {
  required <- c(x, y)
  missing <- setdiff(required, names(data))
  if (length(missing) > 0L) {
    stop("Missing column(s): ", paste(missing, collapse = ", "),
         call. = FALSE)
  }
  if (!is.numeric(data[[x]]) || !is.numeric(data[[y]])) {
    stop("The selected x and y columns must be numeric.", call. = FALSE)
  }

  graphics::plot(
    data[[x]], data[[y]],
    xlab = x, ylab = y,
    pch = 19,
    main = "Adsorption data"
  )
}
