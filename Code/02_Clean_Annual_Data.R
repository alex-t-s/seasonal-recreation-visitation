annual_visits_clean <- do.call(rbind, lapply(parks, function(park) {
  records <- study_rows(annual_raw[[park]])
  data.frame(
    Park = rep(park, nrow(records)),
    Year = records$YEAR,
    Recreation_Visits = parse_visits(records[["RECREATION VISITS"]], paste(park, "annual"))
  )
}))
annual_visits_clean <- annual_visits_clean[
  order(annual_visits_clean$Park, annual_visits_clean$Year), ]
row.names(annual_visits_clean) <- NULL
