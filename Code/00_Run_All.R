# Run the full analysis in a fresh environment.
run_visitation <- function() {
  args <- commandArgs(trailingOnly = TRUE)
  if (length(args) > 2L) {
    stop("Usage: Rscript Code/00_Run_All.R [project_root] [output_directory]")
  }
  project_root <- if (length(args)) args[1L] else Sys.getenv("VISITATION_PROJECT_ROOT")
  if (!nzchar(project_root)) {
    script_arg <- grep("^--file=", commandArgs(trailingOnly = FALSE), value = TRUE)
    if (length(script_arg) != 1L) {
      stop("Set VISITATION_PROJECT_ROOT to the extracted project folder before sourcing.")
    }
    script_path <- normalizePath(sub("^--file=", "", script_arg), winslash = "/",
                                 mustWork = TRUE)
    project_root <- dirname(dirname(script_path))
  }
  project_root <- normalizePath(project_root, winslash = "/", mustWork = TRUE)
  output_dir <- if (length(args) == 2L) args[2L] else Sys.getenv(
    "VISITATION_OUTPUT_DIR", file.path(project_root, "Output", "Reconstructed")
  )

  script_dir <- file.path(project_root, "Code")
  scripts <- c(
    "01_Import_Data.R", "02_Clean_Annual_Data.R", "03_Clean_Monthly_Data.R",
    "04_Data_Quality_Assurance.R", "05_Monthly_Analysis.R", "06_Seasonal_Analysis.R",
    "07_Monthly_Visitation_Chart.R", "08_Seasonal_Visitation_Chart.R",
    "09_Annual_Visitation_Chart.R", "10_Monthly_Percentage_Chart.R",
    "11_Export_Final_Tables.R"
  )
  missing <- scripts[!file.exists(file.path(script_dir, scripts))]
  if (length(missing)) stop("Missing scripts in Code: ", paste(missing, collapse = ", "))

  packages <- c("readxl", "ggplot2", "scales")
  missing <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]
  if (length(missing)) stop("Install required R packages: ", paste(missing, collapse = ", "))

  analysis <- new.env(parent = globalenv())
  analysis$project_root <- project_root
  analysis$output_dir <- output_dir
  analysis$stage_dir <- tempfile("visitation-")
  dir.create(analysis$stage_dir)
  on.exit(unlink(analysis$stage_dir, recursive = TRUE), add = TRUE)

  for (script in scripts) {
    message("Running ", script)
    sys.source(file.path(script_dir, script), envir = analysis)
  }

  filenames <- c(analysis$chart_files, names(analysis$export_tables))
  if (!dir.exists(output_dir)) dir.create(output_dir, recursive = TRUE)
  if (!dir.exists(output_dir)) stop("Cannot create output directory: ", output_dir)
  if (!all(file.copy(file.path(analysis$stage_dir, filenames), output_dir, overwrite = TRUE))) {
    stop("Could not publish all verified outputs to ", output_dir)
  }
  message("Verified and saved ", length(filenames), " files in ", output_dir)
  invisible(analysis)
}

visitation_results <- run_visitation()

print(sessionInfo(), locale = FALSE)
