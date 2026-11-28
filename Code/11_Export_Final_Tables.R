export_tables <- list(
  "Annual_Visitation_Clean_2021_2025.csv" = annual_visits_clean,
  "Monthly_Visitation_Clean_2021_2025.csv" = monthly_visits_clean,
  "Monthly_Visitation_Averages_2021_2025.csv" = monthly_averages,
  "Seasonal_Visitation_Summary_2021_2025.csv" = seasonal_summary,
  "Monthly_Visitation_Percentages_2021_2025.csv" = monthly_percent_summary
)
expected_rows <- c(10L, 120L, 24L, 8L, 24L)
stopifnot(identical(unname(vapply(export_tables, nrow, integer(1))), expected_rows))

for (filename in names(export_tables)) {
  path <- file.path(stage_dir, filename)
  table <- export_tables[[filename]]
  write.table(table, path, sep = ",", row.names = FALSE, quote = FALSE, fileEncoding = "UTF-8")
  csv <- read.csv(path, stringsAsFactors = FALSE, check.names = FALSE)
  table[] <- lapply(table, function(column) if (is.factor(column)) as.character(column) else column)
  if (!isTRUE(all.equal(csv, table, tolerance = 1e-12))) stop("CSV verification failed: ", filename)
}

stopifnot(length(chart_files) == 4L, !anyDuplicated(chart_files))
for (filename in chart_files) {
  path <- file.path(stage_dir, filename)
  header <- readBin(path, "raw", 24L)
  signature <- as.raw(c(137, 80, 78, 71, 13, 10, 26, 10))
  if (length(header) != 24L || !identical(header[1:8], signature)) {
    stop("Invalid PNG: ", filename)
  }
  dimensions <- readBin(header[17:24], "integer", 2L, size = 4L, endian = "big")
  if (!identical(dimensions, c(3600L, 2100L))) stop("Unexpected chart dimensions: ", filename)
}
