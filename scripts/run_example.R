# Run from the repository root in R or RStudio.

source("R/calculations.R")
source("R/plots.R")

example_data <- read.csv("data/example_adsorption_data.csv")

example_data$qe_mg_g <- mapply(
  adsorption_capacity,
  C0 = example_data$C0_mg_L,
  Ce = example_data$Ce_mg_L,
  MoreArgs = list(
    volume_L = 0.050,
    adsorbent_mass_g = 0.100
  )
)

example_data$removal_percent <- mapply(
  removal_percentage,
  C0 = example_data$C0_mg_L,
  Ce = example_data$Ce_mg_L
)

print(example_data)
plot_adsorption(example_data, x = "Ce_mg_L", y = "qe_mg_g")

# Demonstration only: 0.20 mg released from 0.80 mg initially adsorbed.
cat(
  "Example desorption (%):",
  desorption_percentage(0.20, 0.80),
  "\n"
)
