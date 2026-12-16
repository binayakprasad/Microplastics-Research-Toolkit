# Microplastics Research Toolkit

A small, open-source R toolkit for transparent calculations and visualisation in
laboratory studies of microplastics and contaminant interactions.

**Status:** Early development (v0.1.0)

## Scope

The first release provides functions for:

- adsorption capacity at equilibrium;
- percentage removal during adsorption;
- desorption mass and percentage calculations;
- simple plots from tabular experimental data.

The toolkit is intended as a transparent calculation aid. It does not replace
method validation, appropriate experimental controls, uncertainty analysis, or
statistical review.

## Important assumptions

For the adsorption calculations, the basic equations assume:

- a well-mixed batch system;
- a known initial concentration and equilibrium concentration;
- a known solution volume and dry adsorbent mass;
- concentrations are expressed in compatible units;
- the reported volume and mass correspond to the same experimental vessel.

For desorption, the user must supply the mass initially adsorbed and the mass
released during the desorption step. If desorption is measured as a concentration,
convert it to mass using the relevant desorption-solution volume before using
the function.

## Installation / use

This is currently a collection of base-R scripts and does not require installing
an R package.

1. Download or clone this repository.
2. Open the project directory in RStudio.
3. Source the functions:

```r
source("R/calculations.R")
source("R/plots.R")
```

4. Run the example:

```r
source("scripts/run_example.R")
```

## Core equations

Adsorption capacity:

\[
q_e = \frac{(C_0-C_e)V}{m}
\]

where `C0` and `Ce` are in mg/L, `V` is in L, and `m` is in g. The resulting
capacity is mg/g.

Removal percentage:

\[
\text{Removal (\%)} = \frac{C_0-C_e}{C_0}\times 100
\]

Desorption percentage:

\[
\text{Desorption (\%)} = \frac{M_{\mathrm{released}}}
{M_{\mathrm{initially\ adsorbed}}}\times 100
\]

## Data format

See `data/example_adsorption_data.csv`. The values are **synthetic demonstration
data only** and must not be cited or interpreted as experimental findings.

## Reproducibility and limitations

- Record units explicitly in your study records.
- Use blank-corrected concentrations where required by your validated method.
- Consider dilution factors, sampling-volume corrections, replicates, and
  uncertainty where applicable; these are not automatically inferred.
- Do not compare adsorption capacities across studies without checking
  experimental conditions and calculation conventions.

## Contributing

Bug reports, suggestions, documentation improvements, and tested code
contributions are welcome. Please describe the issue and include a minimal
reproducible example where possible.

## Licence

Released under the MIT License. See `LICENSE`.
