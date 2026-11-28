years <- 2021:2025
parks <- c("Joshua Tree", "Yosemite")
months <- toupper(month.abb)
raw_dir <- file.path(project_root, "Raw Data")
stems <- c("Joshua_Tree", "Yosemite")

read_workbook <- function(stem, report_type) {
  path <- file.path(raw_dir, paste0(stem, "_", report_type, "_Recreation_Visits.xlsx"))
  if (!file.exists(path)) stop("Missing workbook: ", path)
  data <- readxl::read_xlsx(path, sheet = 1, col_names = FALSE,
                           col_types = "text", .name_repair = "minimal")
  cells <- as.matrix(data)
  labels <- matrix(toupper(trimws(cells)), nrow = nrow(cells), ncol = ncol(cells))
  required <- if (report_type == "Annual") {
    c("YEAR", "RECREATION VISITS")
  } else {
    c("YEAR", months, "TOTAL")
  }

  # Match report headers regardless of title rows or leading blank columns.
  matches <- which(apply(labels, 1L, function(row) all(required %in% row)))
  if (length(matches) != 1L) stop("Expected one report header in ", basename(path))
  header <- matches[1L]
  counts <- vapply(required, function(label) sum(labels[header, ] == label, na.rm = TRUE),
                   integer(1))
  if (any(counts != 1L) || header == nrow(cells)) {
    stop("Invalid headers or missing data in ", basename(path))
  }
  columns <- match(required, labels[header, ])
  records <- as.data.frame(cells[seq.int(header + 1L, nrow(cells)), columns, drop = FALSE])
  names(records) <- required
  records
}

annual_raw <- setNames(lapply(stems, read_workbook, report_type = "Annual"), parks)
monthly_raw <- setNames(lapply(stems, read_workbook, report_type = "Monthly"), parks)

study_rows <- function(records) {
  year_text <- trimws(records$YEAR)
  keep <- year_text %in% as.character(years)
  records <- records[keep, , drop = FALSE]
  records$YEAR <- as.integer(year_text[keep])
  records
}

parse_visits <- function(values, context) {
  values <- trimws(values, whitespace = "[\\h\\v]")
  # Accept plain whole numbers and properly grouped thousands.
  valid <- !is.na(values) & grepl(
    "^(?:[0-9]+|[0-9]{1,3}(?:[,\\h][0-9]{3})+)(?:\\.0+)?$",
    values, perl = TRUE
  )
  if (!all(valid)) {
    stop("Missing or invalid visit count in ", context, ": ",
         paste(unique(values[!valid]), collapse = ", "))
  }
  numbers <- as.numeric(gsub("[,\\h]", "", values, perl = TRUE))
  if (any(!is.finite(numbers) | numbers > 2^53 - 1)) {
    stop("Visit count outside the supported range in ", context)
  }
  numbers
}
