# Plots for the website's home page, pkgdown/index.md. They are saved with a
# transparent background, so that themes without a background of their own blend
# into the page. Install the package and run this from the package root:
#
#   Rscript data-raw/website_home.R

library(ThemePark)
source("data-raw/theme_gallery.R")

dir <- "pkgdown/assets/home"
dir.create(dir, recursive = TRUE, showWarnings = FALSE)
showtext::showtext_opts(dpi = 150)
ggplot2::theme_update(
  plot.background = ggplot2::element_rect(fill = NA, color = NA),
  plot.margin = ggplot2::margin(12, 14, 10, 10)
)

save_plot <- function(name, plot) {
  ggplot2::ggsave(
    file.path(dir, paste0(name, ".png")), plot,
    width = 6, height = 4, dpi = 150, bg = "transparent"
  )
}

home <- c(
  "starwars", "barbie", "nemo", # at the top of the page
  "zelda", "alien", "grand_budapest", "simpsons", "gameofthrones", "dune"
)
for (theme in home) {
  save_plot(theme, preview_theme(theme, gallery$title[gallery$theme == theme]))
}

# The same code as the example on the page
save_plot("example", {
  ggplot2::ggplot(barbie_box_office, ggplot2::aes(day, daily / 1e6)) +
    ggplot2::geom_point(color = barbie_theme_colors["medium"]) +
    ggplot2::labs(
      title = "Barbie at the box office",
      x = "Days since release",
      y = "Million USD"
    ) +
    theme_barbie()
})
