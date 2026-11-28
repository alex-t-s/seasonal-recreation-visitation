percentage_chart <- ggplot(monthly_percent_summary,
                           aes(Month_Number, Average_Monthly_Percent, color = Park)) +
  geom_line(linewidth = 1.1) +
  geom_point(size = 2.7) +
  scale_x_continuous(breaks = 1:12, labels = months) +
  scale_y_continuous(labels = percent_labels, limits = c(0, NA), breaks = seq(0, 100, 5)) +
  scale_color_manual(values = park_colors) +
  labs(title = "Monthly Share of Annual Recreation Visits",
       subtitle = "Average monthly percentage of annual visits | 2021\u20132025",
       x = NULL, y = "Average Share of Annual Visits", color = NULL,
       caption = paste("Source: National Park Service Visitor Use Statistics.",
                       "Monthly shares calculated within each year and averaged across 2021\u20132025.")) +
  chart_theme

save_visitation_chart(percentage_chart, "Monthly_Visitation_Percentage_2021_2025.png")
