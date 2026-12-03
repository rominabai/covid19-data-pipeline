# make_inventory.R
# Purpose:  Profile every raw CSV and record what the data looks like when received.
# Input:    data/raw/*.csv
# Output:   docs/inventory.csv        (one row per file)
#           docs/column_profile.csv   (one row per column)
# Run:      Rscript code/make_inventory.R   (from the repo root)

library(readr)
library(dplyr)
library(tibble)
library(purrr)

# Specify relative paths of input files
raw_dir <- "data/raw"

# Data comes from Synthea, downloaded on 29-11-26
source_url   <- "https://synthea.mitre.org/downloads"
retrieved_on <- "29-11-2026"

files <- list.files(raw_dir, pattern = "\\.csv$", full.names = TRUE)

file_rows   <- list()
column_rows <- list()

for (path in files) {
  name <- basename(path)
  df <- read_csv(path, show_col_types = FALSE, guess_max = 100000)

  # One row describing each file
  file_rows[[name]] <- tibble(
    file = name,
    source_url = source_url,
    retrieved_on = retrieved_on,
    n_rows = nrow(df),  # calculates how many samples in each file
    n_columns = ncol(df),   # shows what is being recorded
    pct_missing_cells = round(100 * sum(is.na(df)) / (nrow(df) * ncol(df)), 2), # percentage of missing data
    size_mb = round(file.size(path) / 1e6, 2),  # calculates size of file
    md5 = unname(tools::md5sum(path)),  # represents fingerprint of the specific dataset, used for checking you're using the same dataset
    inventory_run_on = as.character(Sys.Date()) # shows when the inventory was ran
  )

  # One row per column of each file
  column_rows[[name]] <- tibble(
    file = name,
    column = names(df),
    type = unname(map_chr(df, ~ class(.x)[1])), # specifies the class of each column 
    n_missing = unname(colSums(is.na(df))), # number of missing data from each column
    pct_missing = round(100 * unname(colSums(is.na(df))) / nrow(df), 2),    # percentage of missing data from each column
    n_unique = unname(map_int(df, n_distinct))  # number of distinct values in each column
  )
}

# Specify and create output directory
out_dir <- "docs"
dir.create(out_dir, showWarnings = FALSE)
write_csv(bind_rows(file_rows),   file.path(out_dir, "inventory.csv"))
write_csv(bind_rows(column_rows), file.path(out_dir, "column_profile.csv"))

message("Profiled ", length(files), " files. Outputs written to ", out_dir, "/")