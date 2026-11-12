# Data source

This study uses stimulated data representing urinary tract infection (UTI) consulations in England between 2016 and 2025.

The data is generated using `analysis/prepare_data.R`, which set a random seed to support reproducibility.

the simulation includes age groups, geographical regions and a binary variable indicating whether a consulation was associated with an antiobiotic prescription. Missing values are deliberately introduced into the geographical information.

The resulting dataset is saved as `data/uti_data.csv`for use in subsequent analysis scripts.

The simulated prescribing probablities are fictional and should not be interpreted as reflecting actual prescribing behaviour in England.
