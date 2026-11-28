annual_keys <- with(annual_visits_clean, paste(Park, Year))
monthly_keys <- with(monthly_visits_clean, paste(Park, Year, Month_Number))
total_keys <- with(monthly_reported_totals, paste(Park, Year))
expected_annual <- with(expand.grid(Park = parks, Year = years), paste(Park, Year))
expected_monthly <- with(expand.grid(Park = parks, Year = years, Month = 1:12),
                         paste(Park, Year, Month))

check_coverage <- function(keys, expected, report) {
  if (anyDuplicated(keys) || !setequal(keys, expected)) {
    stop(report, " has missing or duplicate study records. Missing: ",
         paste(setdiff(expected, keys), collapse = ", "),
         "; duplicates: ", paste(unique(keys[duplicated(keys)]), collapse = ", "))
  }
}
check_coverage(annual_keys, expected_annual, "Annual report")
check_coverage(monthly_keys, expected_monthly, "Monthly report")
check_coverage(total_keys, expected_annual, "Monthly report totals")

monthly_sums <- aggregate(Recreation_Visits ~ Park + Year, monthly_visits_clean, sum)
names(monthly_sums)[3L] <- "Sum_of_Months"
reconciliation_qa <- merge(annual_visits_clean, monthly_sums, by = c("Park", "Year"))
reconciliation_qa <- merge(reconciliation_qa, monthly_reported_totals, by = c("Park", "Year"))
reconciliation_qa$Difference_vs_Annual <- with(reconciliation_qa,
  Sum_of_Months - Recreation_Visits)
reconciliation_qa$Difference_vs_Monthly_Total <- with(reconciliation_qa,
  Sum_of_Months - Reported_Monthly_Total)
failed <- with(reconciliation_qa,
  Difference_vs_Annual != 0 | Difference_vs_Monthly_Total != 0 | Recreation_Visits <= 0)
if (any(failed)) {
  print(reconciliation_qa[failed, ], row.names = FALSE)
  stop("Reconciliation failed. See the park-year differences above.")
}
print(reconciliation_qa, row.names = FALSE)
message("QA passed: ", length(annual_keys), " annual and ", length(monthly_keys),
        " monthly observations. All three totals agree for every park-year.")
