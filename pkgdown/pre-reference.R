# pkgdown runs this before it draws the examples on the reference pages.

# Match showtext to the resolution of the images, so that text is full size
showtext::showtext_opts(dpi = 192)

# Themes that don't set a plot background show the page behind them
ggplot2::theme_update(
  plot.background = ggplot2::element_rect(fill = NA, color = NA),
  plot.margin = ggplot2::margin(12, 14, 10, 10)
)
