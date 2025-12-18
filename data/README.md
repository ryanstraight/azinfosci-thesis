# Data Directory

Organize your thesis data files here.

## Structure

- **`raw/`** - Original, unmodified data files exactly as received
- **`processed/`** - Cleaned, transformed, or derived datasets
- **`analysis/`** - Analysis outputs (model results, statistical summaries)

## Best Practices

1. **Never modify raw data** - Keep originals pristine; create processed versions
2. **Document your data** - Include a codebook or data dictionary
3. **Use descriptive filenames** - `survey_responses_2024.csv` not `data.csv`
4. **Version control considerations** - Large data files should be gitignored

## Example Usage in Chapters

```r
# In your .qmd files:
library(readr)
raw_data <- read_csv("data/raw/survey_responses.csv")
```

## Sensitive Data

If your data contains PII or sensitive information:

1. Do NOT commit it to git
2. Add specific files to `.gitignore`
3. Store securely and reference via relative paths
