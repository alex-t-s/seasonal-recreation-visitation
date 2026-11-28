# Run the R analysis

See the [repository setup and run instructions](../README.md), [verification summary](../docs/VERIFICATION.md), and [source provenance](../Provenance.md).

From the repository root:

```text
Rscript --vanilla Code/00_Run_All.R
```

Scripts 01–11 share the environment created by the master script. Do not run them as independent entry points.
The master executes the stages once, verifies the exports, and writes nine files to `Output/Reconstructed/` by default.
The original handoff README is retained in the separate private evidence folder; this navigation copy describes only the curated release.
