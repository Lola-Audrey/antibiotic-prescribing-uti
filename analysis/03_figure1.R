
# --------------------------------------------------
# Script: 03_figure1.R
# Purpose: Generate Figure 1 - antibiotic
#          prescribing trends by age group.
# Study period: 2016-2025
#
# Input: data/uti_analysis.csv
# Output: outputs/figure1.png
# Requires: dplyr, ggplot2
#
# Definition:
# Percentage of UTI consultations associated
# with an antibiotic prescription, by year
# and age group.
#
# Denominator:
# All UTI consultations within each year
# and age group, including those without
# an antibiotic prescription.
# --------------------------------------------------

# 1. Load packages and prepared data

library(dplyr)
library(ggplot2)

uti_data <- read.csv("data/uti_analysis.csv")

# Set age groups in the intended order

uti_data$age_group <- factor(
  uti_data$age_group,
  levels = c("18-39", "40-59", "60-79", "80+")
)

# 2. Calculate annual prescribing percentages
# Each consultation is counted once.
# Prescribing is measured as a binary outcome:
# 1 = antibiotic prescription recorded
# 0 = no antibiotic prescription recorded

figure_data <- uti_data %>%
  group_by(year, age_group) %>%
  summarise(
    consultations = n(),
    prescribed = sum(antibiotic_prescribed),
    percentage = 100 * prescribed / consultations,
    .groups = "drop"
  )

# 3. Define colour-blind-friendly colours
# Okabe-Ito palette, with one colour
# assigned consistently to each age group.

age_colours <- c(
  "18-39" = "#0072B2",  # Blue
  "40-59" = "#E69F00",  # Orange
  "60-79" = "#009E73",  # Green
  "80+"   = "#CC79A7"   # Purple
)

# 4. Generate Figure 1
# Years are shown on the x-axis and
# prescribing percentages on the y-axis.

figure1 <- ggplot(
  figure_data,
  aes(
    x = year,
    y = percentage,
    colour = age_group,
    group = age_group
  )
) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 2.5) +
  scale_colour_manual(values = age_colours) +
  scale_x_continuous(
    breaks = 2016:2025
  ) +
  scale_y_continuous(
    limits = c(0, 70),
    breaks = seq(0, 70, 10),
    labels = function(x) paste0(x, "%")
  ) +
  labs(
    title = "Antibiotic prescribing for UTI consultations",
    subtitle = "By age group, England, 2016-2025",
    x = "Year",
    y = "Percentage of UTI consultations",
    colour = "Age group",
  ) +
  theme_minimal(base_size = 13) +
  theme(
    legend.position = "bottom",
    panel.grid.minor = element_blank(),
    plot.title = element_text(face = "bold")
  )

# 5. Display and save the published figure

print(figure1)

dir.create("outputs", showWarnings = FALSE)

ggsave(
  "outputs/figure1.png",
  plot = figure1,
  width = 6,
  height = 4,
  dpi = 300
)
