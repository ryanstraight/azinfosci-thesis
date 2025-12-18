# Scripts Directory

Organize your R/Python scripts here, separate from your thesis chapters.

## Structure

- **`data-processing/`** - Data cleaning, transformation, and munging scripts
- **`analysis/`** - Statistical analysis and modeling scripts
- **`figures/`** - Figure and visualization generation scripts

## Naming Convention

Use numbered prefixes to indicate execution order:

```
data-processing/
├── 01-import-raw-data.R
├── 02-clean-survey-responses.R
└── 03-merge-datasets.R

analysis/
├── 01-descriptive-stats.R
├── 02-regression-models.R
└── 03-sensitivity-analysis.R

figures/
├── 01-demographics-plot.R
├── 02-results-visualization.R
└── 03-model-diagnostics.R
```

## Best Practices

1. **Source scripts in chapters** rather than duplicating code:
   ```r
   source("scripts/figures/01-demographics-plot.R")
   ```

2. **Use relative paths** from the project root:
   ```r
   raw_data <- read_csv("data/raw/survey.csv")
   write_csv(clean_data, "data/processed/survey_clean.csv")
   ```

3. **Save figures to assets/**:
   ```r
   ggsave("assets/fig-demographics.png", width = 8, height = 6)
   ```

4. **Document dependencies** at the top of each script:
   ```r
   # Required packages
   library(tidyverse)
   library(here)
   ```
