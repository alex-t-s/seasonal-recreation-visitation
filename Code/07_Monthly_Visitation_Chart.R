library(ggplot2)

park_colors <- c("Joshua Tree" = "#BD6B34", "Yosemite" = "#24676F")
chart_subtitle <- "Joshua Tree and Yosemite National Parks | 2021\u20132025"
chart_theme <- theme_minimal(base_size = 14) +
  theme(legend.position = "top", panel.grid.minor = element_blank(),
        panel.grid.major.x = element_blank(),
        plot.title = element_text(face = "bold"))
percent_labels <- scales::label_number(suffix = "%")
chart_files <- character()

save_visitation_chart <- function(plot, filename) {
  ggplot2::ggsave(file.path(stage_dir, filename), plot = plot, device = "png",
                  width = 12, height = 7, units = "in", dpi = 300, bg = "white")
  chart_files <<- c(chart_files, filename)
}

monthly_chart <- ggplot(monthly_averages,
                         aes(Month_Number, Average_Visits, color = Park)) +
  geom_line(linewidth = 1.1) +
  geom_point(size = 2.7) +
  scale_x_continuous(breaks = 1:12, labels = months) +
  scale_y_continuous(labels = scales::label_comma(), limits = c(0, NA)) +
  scale_color_manual(values = park_colors) +
  labs(title = "Seasonal Recreation Visitation Patterns",
       subtitle = "Average monthly recreation visits, 2021\u20132025",
       x = NULL, y = "Average Monthly Recreation Visits", color = NULL,
       caption = "Source: National Park Service Visitor Use Statistics | Analysis: 2021\u20132025") +
  chart_theme

save_visitation_chart(monthly_chart, "Monthly_Visitation_Comparison_2021_2025.png")
