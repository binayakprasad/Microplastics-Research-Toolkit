
# ==========================================
# MICROPLASTICS RESEARCH TOOLKIT
# LANGMUIR ADSORPTION ISOTHERM
# ==========================================

# Load experimental dataset
data <- read.csv("data/example_adsorption_data.csv")

# Calculate adsorption capacity
V <- 0.1
m <- 0.2

data$qe_mg_g <- ((data$C0_mg_L - data$Ce_mg_L) * V) / m

# Fit Langmuir model
langmuir_model <- nls(
  qe_mg_g ~ (qmax * KL * Ce_mg_L) /
    (1 + KL * Ce_mg_L),
  data = data,
  start = list(qmax = 15, KL = 0.1)
)

# Display model results
summary(langmuir_model)

# Extract model parameters
coef(langmuir_model)

# Generate predicted Langmuir values

Ce_range <- seq(
  min(data$Ce_mg_L),
  max(data$Ce_mg_L),
  length.out = 100
)

predicted_qe <- predict(
  langmuir_model,
  newdata = data.frame(Ce_mg_L = Ce_range)
)

# Plot experimental observations

plot(
  data$Ce_mg_L,
  data$qe_mg_g,
  pch = 19,
  col = "blue",
  cex = 1.5,
  main = "Langmuir Adsorption Isotherm",
  xlab = "Equilibrium Concentration (mg/L)",
  ylab = "Adsorption Capacity (mg/g)"
)

# Add fitted Langmuir curve

lines(
  Ce_range,
  predicted_qe,
  col = "red",
  lwd = 2
)

legend(
  "bottomright",
  legend = c("Experimental data", "Langmuir fit"),
  col = c("blue", "red"),
  pch = c(19, NA),
  lty = c(NA, 1)
)

# ==========================================
# LANGMUIR MODEL VALIDATION
# ==========================================

# Predicted adsorption capacities
observed <- data$qe_mg_g

predicted <- predict(langmuir_model)

# Calculate residuals
residuals <- observed - predicted

# Calculate R-squared
SSE <- sum(residuals^2)
SST <- sum((observed - mean(observed))^2)

R_squared <- 1 - (SSE / SST)

# Calculate RMSE
RMSE <- sqrt(mean(residuals^2))

# Display results
cat("Langmuir Model Validation\n")
cat("-------------------------\n")
cat("R-squared:", R_squared, "\n")
cat("RMSE:", RMSE, "mg/g\n")

# ==========================================
# FREUNDLICH ADSORPTION ISOTHERM
# ==========================================

# Fit Freundlich model

freundlich_model <- nls(
  qe_mg_g ~ KF * Ce_mg_L^(1/n),
  data = data,
  start = list(KF = 1, n = 2)
)

# Display model summary

summary(freundlich_model)

# Extract model parameters

coef(freundlich_model)


# ==========================================
# FREUNDLICH ADSORPTION ISOTHERM
# ==========================================

freundlich_model <- nls(
  qe_mg_g ~ KF * Ce_mg_L^(1/n),
  data = data,
  start = list(KF = 1, n = 2)
)

# Display model summary
summary(freundlich_model)

# Extract model parameters
coef(freundlich_model)


# ==========================================
# COMPARISON OF ADSORPTION MODELS
# ==========================================

# Predictions from both models

pred_langmuir <- predict(langmuir_model)
pred_freundlich <- predict(freundlich_model)

# Calculate RMSE

rmse_langmuir <- sqrt(mean((data$qe_mg_g - pred_langmuir)^2))

rmse_freundlich <- sqrt(mean((data$qe_mg_g - pred_freundlich)^2))

# Calculate R-squared

r2_langmuir <- 1 - sum((data$qe_mg_g - pred_langmuir)^2) /
  sum((data$qe_mg_g - mean(data$qe_mg_g))^2)

r2_freundlich <- 1 - sum((data$qe_mg_g - pred_freundlich)^2) /
  sum((data$qe_mg_g - mean(data$qe_mg_g))^2)

# Compare model performance

model_comparison <- data.frame(
  Model = c("Langmuir", "Freundlich"),
  R_squared = c(r2_langmuir, r2_freundlich),
  RMSE = c(rmse_langmuir, rmse_freundlich),
  AIC = c(AIC(langmuir_model), AIC(freundlich_model))
)

# Display comparison

print(model_comparison)


# ==========================================
# COMBINED ADSORPTION ISOTHERM PLOT
# ==========================================

# Generate a sequence of equilibrium concentrations
Ce_range <- seq(
  min(data$Ce_mg_L),
  max(data$Ce_mg_L),
  length.out = 200
)

# Generate predictions for smooth curves
new_data <- data.frame(Ce_mg_L = Ce_range)

langmuir_curve <- predict(langmuir_model, newdata = new_data)
freundlich_curve <- predict(freundlich_model, newdata = new_data)

# Plot experimental observations
plot(
  data$Ce_mg_L,
  data$qe_mg_g,
  pch = 19,
  col = "black",
  xlab = "Equilibrium concentration (mg/L)",
  ylab = "Adsorption capacity (mg/g)",
  main = "Comparison of Adsorption Isotherm Models"
)

# Add Langmuir curve
lines(
  Ce_range,
  langmuir_curve,
  col = "blue",
  lwd = 2
)

# Add Freundlich curve
lines(
  Ce_range,
  freundlich_curve,
  col = "red",
  lwd = 2
)

# Add legend
legend(
  "topleft",
  legend = c("Experimental data", "Langmuir", "Freundlich"),
  col = c("black", "blue", "red"),
  pch = c(19, NA, NA),
  lty = c(NA, 1, 1),
  lwd = c(NA, 2, 2)
)
