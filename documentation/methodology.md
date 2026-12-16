# Methodology notes

## Adsorption capacity

For a batch experiment, the apparent adsorption capacity at equilibrium is
calculated as:

`qe = ((C0 - Ce) * V) / m`

Use `C0` and `Ce` in mg/L, `V` in L, and adsorbent mass `m` in g to obtain
`qe` in mg/g.

This simple expression assumes that the reduction in aqueous concentration is
attributable to the adsorbent. In real experiments, account for degradation,
precipitation, vessel-wall sorption, sampling losses, and other relevant
processes using appropriate controls and a validated mass-balance approach.

## Desorption

When desorption concentration is measured in mg/L, calculate released mass as:

`mass_released_mg = concentration_mg_L * desorption_volume_L`

Then calculate desorption percentage relative to the initially adsorbed mass.
Apply dilution factors and sampling corrections before calculating mass.

## Data integrity

Never replace missing observations with zero without a justified method.
Retain raw measurements, units, dilution factors, replicate identifiers, and
calculation steps. The example CSV supplied with this repository is synthetic.
