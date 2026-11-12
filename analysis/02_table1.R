
# --------------------------------------------------
# Script: 02_table1.R
# Purpose: Generate Table 1 - antibiotic
#          prescribing by geographical area.
# Study period: 2016-2025
#
# Input: data/uti_analysis.csv
# Output: outputs/table1.csv
# Requires: dplyr
#
# Definition:
# Percentage of UTI consultations associated
# with an antibiotic prescription, by region.
#
# Denominator:
# All UTI consultations within each region.
# Consultations with missing geographical
# information are shown separately.
# --------------------------------------------------

# 1. Load packages and prepared data

library(dplyr)

uti_data <- read.csv("data/uti_analysis.csv")

# 2. Calculate antibiotic prescribing by region
# Missing regions are retained as a separate
# category rather than excluded.
#
# Each consultation is counted once.

table1 <- uti_data %>%
  mutate(
    region = if_else(
      is.na(region),
      "Missing",
      region
    )
  ) %>%
  group_by(region) %>%
  summarise(
    Consultations = n(),
    With_antibiotic = sum(antibiotic_prescribed),
    Percentage = round(
      100 * With_antibiotic / Consultations, 1
    ),
    .groups = "drop"
  )

# 3. Arrange regions in a consistent order

table1$region <- factor(
  table1$region,
  levels = c("Midlands", "North", "South", "Missing")
)

table1 <- table1 %>%
  arrange(region) %>%
  mutate(region = as.character(region))

# 4. Add an overall total
# The total includes consultations with
# missing geographical information.

table1 <- bind_rows(
  table1,
  data.frame(
    region = "Total",
    Consultations = nrow(uti_data),
    With_antibiotic =
      sum(uti_data$antibiotic_prescribed),
    Percentage = round(
      100 * mean(uti_data$antibiotic_prescribed),
      1
    )
  )
)

# 5. Display and save Table 1

print(table1)

dir.create("outputs", showWarnings = FALSE)

write.csv(
  table1,
  "outputs/table1.csv",
  row.names = FALSE
)
