seasonal_chart <- ggplot(seasonal_summary, aes(Season, Percent_of_Total, fill = Park)) +
  geom_col(position = "dodge", width = 0.72) +
  geom_text(aes(label = sprintf("%.2f%%", Percent_of_Total)),
            position = position_dodge(width = 0.72), vjust = -0.35, size = 3.5) +
  scale_y_continuous(labels = percent_labels, limits = c(0, 50), breaks = seq(0, 50, 10)) +
  scale_fill_manual(values = park_colors) +
  labs(title = "Seasonal Distribution of Recreation Visits", subtitle = chart_subtitle,
       x = NULL, y = "Share of Recreation Visits", fill = NULL,
       caption = paste("Source: National Park Service Visitor Use Statistics.",
                       "Percentages represent each park's total visits.")) +
  chart_theme

save_visitation_chart(seasonal_chart, "Seasonal_Visitation_Shares_2021_2025.png")
