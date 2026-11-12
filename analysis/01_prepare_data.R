
# --------------------------------------------------
# Script: 01_prepare_data.R
# Purpose: Generate and prepare fictional UTI
#          consultation data for analysis.
# Study period: 2016-2025
#
# Input: None (data are simulated)
# Output: data/uti_analysis.csv
# Requires: dplyr
#
# Description:
# Creates 10,000 fictional UTI consultations,
# including year, age group, geographical area
# and antibiotic prescribing status.
#
# Important:
# All data are simulated. No real patient records
# or clinical codelists are used.
# --------------------------------------------------

# 1. Load packages and set random seed
# The seed allows the same simulated data to
# be generated when the script is rerun.

library(dplyr)

set.seed(123)

# 2. Generate fictional consultation records

n <- 10000

uti_data <- data.frame(
  consultation_id = 1:n,
  year = sample(2016:2025, n, replace = TRUE),
  age_group = sample(
    c("18-39", "40-59", "60-79", "80+"),
    n, replace = TRUE,
    prob = c(0.30, 0.30, 0.25, 0.15)
  ),
  region = sample(
    c("North", "Midlands", "South"),
    n, replace = TRUE,
    prob = c(0.35, 0.325, 0.325)
  )
)

# 3. Introduce missing geographical information
# Five percent of consultations are assigned
# a missing region to illustrate how missing
# data are handled in the analysis.
#
# These consultations are retained in the
# dataset and included in the overall results.

uti_data$region[
  sample(
    seq_len(nrow(uti_data)),
    size = round(0.05 * nrow(uti_data))
  )
] <- NA

# 4. Set the order of age groups
# This ensures a consistent order in Figure 1.

uti_data$age_group <- factor(
  uti_data$age_group,
  levels = c("18-39", "40-59", "60-79", "80+")
)

# 5. Simulate antibiotic prescribing
# The probability of prescribing increases
# over time and varies by age group.
#
# These probabilities are fictional and
# are not intended as clinical estimates.
#
# antibiotic_prescribed:
# 1 = consultation associated with an
#     antibiotic prescription
# 0 = no antibiotic prescription recorded

age_effect <- c(
  "18-39" = 0.00,
  "40-59" = -0.04,
  "60-79" = -0.08,
  "80+"   = -0.14
)

uti_data <- uti_data %>%
  mutate(
    prescribing_probability =
      0.36 +
      0.025 * (year - 2016) +
      age_effect[as.character(age_group)],
    
    antibiotic_prescribed = rbinom(
      n(),
      size = 1,
      prob = prescribing_probability
    )
  )

# 6. Save the prepared analysis dataset
# This file is used by both Table 1 and Figure 1.

dir.create("data", showWarnings = FALSE)

write.csv(
  uti_data,
  "data/uti_analysis.csv",
  row.names = FALSE
)
