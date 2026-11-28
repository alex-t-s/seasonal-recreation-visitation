month_groups <- with(monthly_visits_clean,
  list(Park = Park, Month_Number = Month_Number, Month = Month))
monthly_averages <- aggregate(
  list(Average_Visits = monthly_visits_clean$Recreation_Visits), month_groups, mean)
monthly_averages$Minimum_Visits <- aggregate(
  monthly_visits_clean$Recreation_Visits, month_groups, min)$x
monthly_averages$Maximum_Visits <- aggregate(
  monthly_visits_clean$Recreation_Visits, month_groups, max)$x
monthly_averages <- monthly_averages[order(monthly_averages$Park,
                                          monthly_averages$Month_Number), ]
row.names(monthly_averages) <- NULL

peak_months <- subset(monthly_averages,
  Average_Visits == ave(Average_Visits, Park, FUN = max))
low_months <- subset(monthly_averages,
  Average_Visits == ave(Average_Visits, Park, FUN = min))

# Give each annual cycle equal weight, regardless of its total visitation.
monthly_percent <- monthly_visits_clean
annual_index <- match(with(monthly_percent, paste(Park, Year)), annual_keys)
monthly_percent$Monthly_Percent <- 100 * monthly_percent$Recreation_Visits /
  annual_visits_clean$Recreation_Visits[annual_index]
monthly_percent_summary <- aggregate(
  list(Average_Monthly_Percent = monthly_percent$Monthly_Percent), month_groups, mean)
monthly_percent_summary <- monthly_percent_summary[order(monthly_percent_summary$Park,
                                                        monthly_percent_summary$Month_Number), ]
row.names(monthly_percent_summary) <- NULL
stopifnot(all(abs(tapply(monthly_percent_summary$Average_Monthly_Percent,
                        monthly_percent_summary$Park, sum) - 100) < 1e-8))
