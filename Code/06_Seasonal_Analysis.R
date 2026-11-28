seasons <- c("Winter", "Spring", "Summer", "Fall")
season_by_month <- c("Winter", "Winter", rep(seasons[2:4], each = 3), "Winter")
seasonal_months <- monthly_visits_clean
seasonal_months$Season <- factor(season_by_month[seasonal_months$Month_Number], levels = seasons)

# Group meteorological seasons within each calendar year.
seasonal_year <- aggregate(Recreation_Visits ~ Park + Year + Season, seasonal_months, sum)
seasonal_summary <- aggregate(
  list(Total_Visits = seasonal_year$Recreation_Visits),
  seasonal_year[c("Park", "Season")], sum
)
seasonal_summary$Average_Seasonal_Visits <- seasonal_summary$Total_Visits / length(years)
seasonal_summary$Average_Monthly_Visits <- seasonal_summary$Total_Visits / (3 * length(years))
seasonal_summary$Percent_of_Total <- with(seasonal_summary,
  round(100 * Total_Visits / ave(Total_Visits, Park, FUN = sum), 2))
seasonal_summary <- seasonal_summary[order(seasonal_summary$Park, seasonal_summary$Season), ]
row.names(seasonal_summary) <- NULL
