# Release verification — November 25, 2026

One clean `Rscript --vanilla` run completed under R 4.6.1 from a working directory outside the curated release. The command supplied the absolute script path without a project-root argument or output override, validating script-relative root detection and the default `Output/Reconstructed/` destination. Dependencies were read from an existing R package library.

- Stages 01–11 executed exactly once and exported nine files.
- All 10 park-years reconciled exactly across the monthly sum, monthly-report total, and annual-report total.
- Coverage passed for 10 annual records and 120 monthly records, with no missing or duplicate expected keys.
- All five rerun CSVs are byte-identical to the supplied reference CSVs.
- All four regenerated PNGs decode at 3600 × 2100 pixels.
- All twelve R scripts, four workbooks, five reference CSVs, and four numbered presentation charts retain their supplied bytes.
- The two PDFs retain the exact approved final-handoff bytes.
- Relative Markdown document links resolve.

The original presentation charts are retained in `03_Visualizations/`. Regenerated PNGs are kept in a separate ignored output directory; rendering differences do not imply analytical differences.

The [reference R session](reference-sessionInfo.txt) records the package versions used. The raw local run log is retained outside the public release.

Exact reconciliation verifies consistency between supplied reports. It does not independently validate NPS counting estimates, establish causal effects, or document operational use by park teams.
