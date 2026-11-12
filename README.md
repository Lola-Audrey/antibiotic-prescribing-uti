## Project-level documentation

**Purpose:** Analyse antibiotic prescribing associated with UTI consultations in England between 2016 and 2025, including differences by age group and geographical area.

**Requirements:** R and the required packages (dplyr, ggplot2). 
See renv.lock for recorded package versions.


### Set up:

#### Environment
- Clone or download repository
- Open R console
- Run following commands in R console: 

```{r}
install.packages("renv")
renv::init()
renv::restore()
```

#### Analysis
- Run 01_prepare_data.R to create the analysis dataset.
- See manual_checks.md for details of the additional data checks and how records were handled.
- Run 02_table1.R to summarise prescribing by geographical area.
- Run 03_figure1.R to generate prescribing trends by age group.

**Outputs:**
Results are saved in outputs/ as table1.csv and figure1.png.


