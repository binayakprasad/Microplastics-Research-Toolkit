
# Load adsorption dataset
data <- read.csv("data/example_adsorption_data.csv")

# Display the dataset
print(data)

# Check the structure
str(data)

# Calculate adsorption capacity (qe)
# Assumed experimental volume = 0.1 L
# Assumed adsorbent mass = 0.2 g

V <- 0.1
m <- 0.2

data$qe_mg_g <- ((data$C0_mg_L - data$Ce_mg_L) * V) / m

# Calculate percentage removal
data$removal_percent <- 
  ((data$C0_mg_L - data$Ce_mg_L) / data$C0_mg_L) * 100

# Display calculated results
print(data)

# Plot adsorption capacity against initial concentration

plot(
  data$C0_mg_L,
  data$qe_mg_g,
  main = "Adsorption Capacity vs Initial Concentration",
  xlab = "Initial Concentration (mg/L)",
  ylab = "Adsorption Capacity (mg/g)",
  pch = 19,
  cex = 1.5
)

# Publication-style adsorption capacity plot

plot(
  data$C0_mg_L,
  data$qe_mg_g,
  main = "Adsorption Capacity vs Initial Concentration",
  xlab = "Initial Concentration (mg/L)",
  ylab = "Adsorption Capacity (mg/g)",
  pch = 19,
  col = "darkblue",
  cex = 1.5,
  las = 1,
  bty = "l"
)

# Add a regression trend line
abline(
  lm(qe_mg_g ~ C0_mg_L, data = data),
  col = "red",
  lwd = 2
)
