# Data provenance

The approved PDFs cite National Park Service Visitor Use Statistics. The project package and the original project’s `Archive/Original_Downloads/` supply the following workbook pairs. Park names are visible in the first worksheet. SHA-256 hashes match within each pair, which establishes that the packaged standardization consisted of filenames for these supplied copies.

| Archived workbook | Packaged workbook |
| --- | --- |
| Annual Park Recreation Visitation (1904 - Last Calendar Year).xlsx | Joshua_Tree_Annual_Recreation_Visits.xlsx |
| Recreation Visitors By Month (1979 - Last Calendar Year).xlsx | Joshua_Tree_Monthly_Recreation_Visits.xlsx |
| Annual Park Recreation Visitation (1904 - Last Calendar Year) (1).xlsx | Yosemite_Annual_Recreation_Visits.xlsx |
| Recreation Visitors By Month (1979 - Last Calendar Year) (1).xlsx | Yosemite_Monthly_Recreation_Visits.xlsx |

The annual report name above is evidenced by the archive filenames. The monthly worksheet heading is **Recreation Visits by Month**. The original PDF hyperlinks establish the project’s general source and definition references. [NPS Visitor Use Statistics dashboard](https://www.nps.gov/subjects/socialscience/visitor-use-statistics-dashboard.htm), [NPS visit definitions and reporting FAQ](https://www.nps.gov/subjects/socialscience/statistics-faq.htm).

In R, the workflow reads the first worksheet, locates the report header by its labels, parses visit counts as whole numbers, retains calendar years 2021–2025, and reshapes the monthly records. These are transformations performed by the supplied reconstructed workflow. The workbooks are read as supplied.

## Retrieval date

The four workbooks were downloaded from the NPS Integrated Resource Management Applications site (`irma.nps.gov`) on **November 17, 2026**. Three independent records support this date:

- The four archived originals carry the Windows browser download marker (`Zone.Identifier`, internet zone) with host `https://irma.nps.gov/`. The files were created between about 3:13 and 3:20 p.m. Pacific time on November 17, 2026.
- The internal timestamps written into each exported workbook are dated November 17, 2026.
- The project author confirms that the project materials were downloaded and created on November 17 and 18, 2026.

The SHA-256 hash of each archived original matches its packaged workbook in this repository.

## Project timeline

| Date | Event | Evidence |
| --- | --- | --- |
| November 17–18, 2026 | Initial project preparation | Original project files and author confirmation |
| November 17, 2026 | Four NPS workbooks downloaded from `irma.nps.gov` | Download markers, workbook timestamps |
| November 17, 2026 | Four presentation charts in `03_Visualizations/` created. The 11 stage scripts (`01`–`11`) in `Code/` saved. The five reference tables in `05_Data_Tables/` produced by a run of those scripts. | Byte-identical files in the original project, with November 17 timestamps |
| November 17–18, 2026 | Methodology document (November 17) and portfolio narrative (November 18) written | Original project files |
| November 18, 2026 | First project package, including the two PDF reports, assembled | Package file timestamps |
| November 25, 2026 | Revision. `Code/00_Run_All.R` updated for portable runs; README, PDFs, provenance and verification records revised; clean R 4.6.1 rerun reproduced all five reference tables byte for byte | Revision change log and [verification summary](docs/VERIFICATION.md) |
| November 27, 2026 | Repository published, with documentation updates | [CHANGELOG.md](CHANGELOG.md) and Git commit history |

## Remaining evidence gaps

- The four park- and report-specific export URLs or request parameters were not recorded. The download markers identify only the host.
- The download markers and file times use the downloading computer’s clock. Their time-of-day precision is not independently verified.
- The script set that produced the presentation charts, before the reconstructed scripts were saved, is not available for comparison.
- The approved PDFs, prepared before this record, state that the download dates are undocumented. This record supersedes that statement; the PDFs are otherwise unchanged.
