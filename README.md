# covid19-data-pipeline


Reproducible data quality control, SQL cohort building and data governance workflow for **synthetic** COVID-19 patient records (Synthea).

> **All data in this project are synthetic.** They come from the Synthea simulator and describe no real people.

## Purpose

This is a personal portfolio project that practises the workflow of a data analyst:

## Status

- [x] Step 1: repository structure, raw data kept untouched
- [x] Step 2: data inventory (file-level and column-level profile)
- [ ] Step 3: corrupted copy with known errors
- [ ] Step 4: QC rules and QC report
- [ ] Step 5: issue log, correction log, versioned clean data
- [ ] Step 6: data dictionary
- [ ] Step 7: DuckDB database and code lists
- [ ] Step 8: cohort, outcomes and drug features in SQL
- [ ] Step 9: pseudonymisation script
- [ ] Step 10: Data Management Plan, FAIR checklist, GDPR note, SOPs

## Repository structure

```
code/        analysis and pipeline scripts
data/raw/    original Synthea files (not tracked in git, see below)
data/clean/  cleaned, versioned data
docs/        inventory, data dictionary, QC reports and governance documents
logs/        issue log and correction log
renv.lock    exact R package versions
```

## Getting the data

The raw files are too large for GitHub, so `data/raw/` is not tracked.

1. Download **COVID-19 10K, CSV** (10,000 synthetic patients) from https://synthea.mitre.org/downloads (mirror: https://synthetichealth.github.io/synthea-sample-data/downloads/10k_synthea_covid19_csv.zip). The zip file is about 54 MB.
2. Unzip the CSV files into `data/raw/`.
3. Compare your files with `docs/inventory.csv`: the `md5` column should match, which confirms you have identical files.

Data downloaded on: 29-11-2026.

## How to run

Requires R (version 4.5.2).

```bash
git clone https://github.com/rominabai/covid19-data-pipeline.git
```

Restore environment used, from the repo root:

```r
install.packages("renv")
renv::restore()
```