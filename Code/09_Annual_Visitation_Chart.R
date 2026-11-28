annual_chart <- ggplot(annual_visits_clean, aes(Year, Recreation_Visits, color = Park)) +
  geom_line(linewidth = 1.1) +
  geom_point(size = 2.7) +
  scale_x_continuous(breaks = years) +
  scale_y_continuous(labels = scales::label_number(scale = 1e-6, suffix = "M"),
                     limits = c(0, NA)) +
  scale_color_manual(values = park_colors) +
  labs(title = "Annual Recreation Visitation Trends", subtitle = chart_subtitle,
       x = NULL, y = "Annual Recreation Visits (Millions)", color = NULL,
       caption = "Source: National Park Service Visitor Use Statistics") +
  chart_theme

save_visitation_chart(annual_chart, "Annual_Visitation_Trends_2021_2025.png")
