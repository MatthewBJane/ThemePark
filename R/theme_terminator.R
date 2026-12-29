## Alex Slavenko
## theme_terminator
## 26/07/2023

#' Terminator Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept terminator
#'
#' @examples
#' terminator_theme_colors
#'
terminator_theme_colors <- c(
  panel   = '#000000ff',
  border  = '#5A5A5A',
  strip   = '#242526',
  text    = '#ffffffff',
  point   = '#FF0000',
  lighter = '#F69697',
  light   = '#D31A38',
  medium  = '#B11226',
  dark    = '#800808'
)


#' Terminator Inspired Theme
#'
#' @param terminator_font should `theme_terminator` use the Google Font "Orbitron"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept terminator
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm') +
#'   geom_point(color = 'white') +
#'   labs(title = 'Terminator Scatter Plot') +
#'   theme_terminator()
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_terminator()
#'
theme_terminator <- function(terminator_font = TRUE, ...) {
  font_family <- park_font(terminator_font, "Orbitron", family = "terminator")

  park_theme(
    text = terminator_theme_colors["text"],
    panel = terminator_theme_colors["panel"],
    border = terminator_theme_colors["border"],
    family = font_family,
    background = terminator_theme_colors["panel"],
    axis_text_size = 15,
    border_width = 1.4,
    strip.background = element_rect(fill = terminator_theme_colors["strip"], color = terminator_theme_colors["border"]),
    strip.text = element_text(color = terminator_theme_colors["text"])
  ) + ggplot2::theme(...)
}

#' Terminator Inspired Color Scales
#'
#' @param ... Additional arguments to pass to `ggplot2::scale_[fill/color]_gradient()`
#'
#' @return a `ggplot2` scale object, to add to a plot with `+`
#'
#' @rdname scale_terminator
#' @export
#' @concept terminator
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(mpg) +
#'   geom_point(aes(y = class, x = hwy, color = cyl)) +
#'   labs(title="MPG by Vehicle Type",
#'        caption="Source: mpg",
#'        x = "Highway Mileage",
#'        color ="# Cylinders") +
#'   scale_color_terminator() +
#'   theme_terminator(terminator_font = TRUE)
#'
scale_fill_terminator <- function(...) {
  ggplot2::scale_fill_gradient(low = terminator_theme_colors["lighter"], high = terminator_theme_colors["dark"], ...)
}

#' @rdname scale_terminator
#' @export
#' @concept terminator
scale_color_terminator <- function(...) {
  ggplot2::scale_color_gradient(low = terminator_theme_colors["lighter"], high = terminator_theme_colors["dark"], ...)
}

#' @rdname scale_terminator
#' @export
scale_colour_terminator <- scale_color_terminator
