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

**Remaining evidence gaps.** The exact retrieval dates and the four park/report-specific export URLs or request parameters are undocumented in the supplied workbooks and approved PDFs. Local file timestamps do not establish the retrieval dates. The materials do not establish any workbook handling before the archived copies were created. A separately identified pre-reconstruction RStudio script set was unavailable for comparison.
