monthly_study <- lapply(monthly_raw, study_rows)
monthly_reported_totals <- do.call(rbind, lapply(parks, function(park) {
  records <- monthly_study[[park]]
  data.frame(Park = rep(park, nrow(records)), Year = records$YEAR,
             Reported_Monthly_Total = parse_visits(records$TOTAL, paste(park, "Total")))
}))

monthly_visits_clean <- do.call(rbind, lapply(parks, function(park) {
  records <- monthly_study[[park]]
  do.call(rbind, lapply(seq_along(months), function(month_number) {
    month <- months[month_number]
    data.frame(
      Park = rep(park, nrow(records)),
      Year = records$YEAR,
      Month_Number = rep(month_number, nrow(records)),
      Month = rep(month, nrow(records)),
      Recreation_Visits = parse_visits(records[[month]], paste(park, month))
    )
  }))
}))
monthly_visits_clean <- monthly_visits_clean[
  order(monthly_visits_clean$Park, monthly_visits_clean$Year,
        monthly_visits_clean$Month_Number), ]
row.names(monthly_visits_clean) <- NULL
