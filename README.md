# Seasonal Recreation Visitation — Joshua Tree and Yosemite

An independent R analysis of National Park Service recreation visits, 2021–2025.
Joshua Tree's largest pooled seasonal share was spring (33.56%); Yosemite's was summer (41.04%).
All 10 park-years reconcile exactly across monthly sums, monthly-report totals, and annual-report totals.

## Read the project

- [Project overview (PDF)](docs/01_Project_Overview.pdf)
- [Methodology and findings (PDF)](docs/02_Methodology_and_Findings.pdf)
- [Original seasonal-shares chart](03_Visualizations/2-Seasonal_Visitation_Shares_2021_2025.png)
- [Source provenance and evidence gaps](Provenance.md)
- [Release verification](docs/VERIFICATION.md)

## Requirements and setup

Install R and make `Rscript` available on your terminal PATH. Validated with R 4.6.1 on Windows.
In an R console, install the dependencies once:

```r
install.packages(c("readxl", "ggplot2", "scales"))
```

The reference environment used readxl 1.6.0, ggplot2 4.0.3, and scales 1.4.0.
See [reference session information](docs/reference-sessionInfo.txt). Other versions may render charts differently.

From the repository root:

```text
Rscript --vanilla Code/00_Run_All.R
```

From another working directory (replace the example path):

```text
Rscript --vanilla "/path/to/seasonal-recreation-visitation/Code/00_Run_All.R"
```

The runner resolves its project root from its own script path. You may also supply the project root and a dedicated output directory:

```text
Rscript --vanilla "/path/to/seasonal-recreation-visitation/Code/00_Run_All.R" "/path/to/seasonal-recreation-visitation" "/path/to/rerun-output"
```

In RStudio, set the root before sourcing:

```r
Sys.setenv(VISITATION_PROJECT_ROOT = "/path/to/seasonal-recreation-visitation")
source(file.path(Sys.getenv("VISITATION_PROJECT_ROOT"), "Code", "00_Run_All.R"))
visitation_results$reconciliation_qa
```

## Files and outputs

| Path | Purpose |
| --- | --- |
| `Code/` | Twelve unchanged R scripts; run `00_Run_All.R`, not stages individually |
| `Raw Data/` | Four supplied Excel inputs, read without modification |
| `05_Data_Tables/` | Five reference CSV tables |
| `03_Visualizations/` | Four original approved presentation charts |
| `docs/` | Approved PDFs, verification summary, reference environment |
| `Output/Reconstructed/` | Five regenerated CSVs and four regenerated PNGs; ignored by Git |

Reruns overwrite files in their output destination. Keep the default dedicated destination or choose another dedicated directory; do not point it at reference tables or presentation assets.
Presentation charts are preserved separately. Reconstructed rendering can differ from those originals while yielding identical calculations.

## Measures and QA

- 10 annual records and 120 monthly records covering both parks in 2021–2025.
- Checks reject invalid counts, missing keys, duplicates, and reconciliation failures before export.
- Each park-year's twelve months must match the monthly-report total and annual-report total exactly.
- Monthly counts are five-year means (plus minima and maxima in the table).
- Seasonal shares pool all visits across the five years. Winter is January, February, and December within each calendar year; spring March–May; summer June–August; fall September–November.
- Monthly percentage averages first divide by each park-year's annual total, then weight all five years equally.
- Joshua Tree's independently rounded seasonal shares sum to 99.99%.
- Exports are read back for comparison; PNG signatures and 3600 × 2100 dimensions are checked.

Joshua Tree's March average is 410,905.2 visits. Yosemite's August average is 537,020, with July close behind at 535,577.

## Scope and provenance

These are park-wide recreation visit counts, not unique visitors, site-level crowding measures, or forecasts.
The results provide a historical baseline for reviewing seasonal staffing and visitor information; actual adoption by park teams was not established. Causes were not tested.
The four workbooks were downloaded from the NPS IRMA site (`irma.nps.gov`) on November 17, 2026, during initial project preparation on November 17–18. The park-specific export URLs were not recorded. See [Provenance.md](Provenance.md) for the evidence, the project timeline, and the remaining gaps.

This workflow reconstructs the analysis from supplied workbooks and saved exports. It may differ byte for byte from pre-reconstruction RStudio code; chart typography and spacing may differ.

This repository does not include a license file, and no open-source license has been selected. Visit counts come from National Park Service Visitor Use Statistics; source attribution and the remaining provenance gaps are documented in [Provenance.md](Provenance.md).

The portfolio case study for this project is at https://www.atsgeo.com/project-seasonal-visitation.html.
