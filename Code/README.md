# Run the R analysis

See the [repository setup and run instructions](../README.md), [verification summary](../docs/VERIFICATION.md), and [source provenance](../Provenance.md).

From the repository root:

```text
Rscript --vanilla Code/00_Run_All.R
```

Scripts 01–11 share the environment created by the master script. Do not run them as independent entry points.
The master executes the stages once, verifies the exports, and writes nine files to `Output/Reconstructed/` by default.
## Check a rerun

Everything needed to reproduce and check the results is in this repository.

1. The run prints the reconciliation table. Every park-year should show a difference of zero between the monthly sum, the monthly-report total, and the annual-report total. In RStudio, view it with `visitation_results$reconciliation_qa`.
2. Compare the five CSVs in `Output/Reconstructed/` with the reference copies in `05_Data_Tables/`. The reference run produced byte-identical files.
3. The four regenerated PNGs should be 3600 × 2100 pixels. Their rendering can differ from the presentation charts in `03_Visualizations/` without any change in the calculations.
4. To confirm your copy matches the published files, compare file hashes with `SHA256SUMS.json`.

The reference run is described in [docs/VERIFICATION.md](../docs/VERIFICATION.md), and its package versions are in [docs/reference-sessionInfo.txt](../docs/reference-sessionInfo.txt).
