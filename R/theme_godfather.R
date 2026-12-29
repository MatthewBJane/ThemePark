## Francisco Garre - Frutos
## theme_godfather
## 07/27/2023

#' Godfather Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept godfather
#'
#' @examples
#' godfather_theme_colors
#'
godfather_theme_colors <- c(
  text    = '#d3cfc3',
  panel   = '#030303',
  border  = '#d3cfc3',
  lighter = '#d3cfc3',
  light   = '#912411',
  medium  = '#d3cfc3',
  dark    = '#912411'
)

#' Godfather Inspired Theme
#'
#' @param godfather_font should `theme_godfather` use the Google Font "Philosopher"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept godfather
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm') +
#'   geom_point(color = 'white') +
#'   labs(title = 'Godfather Scatter Plot') +
#'   theme_godfather()
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_godfather()
#'
theme_godfather <- function(godfather_font = TRUE, ...) {
  font_family <- park_font(godfather_font, "Philosopher", family = "godfather")

  park_theme(
    text = godfather_theme_colors["text"],
    panel = godfather_theme_colors["panel"],
    border = godfather_theme_colors["border"],
    family = font_family,
    background = godfather_theme_colors["panel"],
    strip.background = element_rect(fill = godfather_theme_colors["lighter"], color = godfather_theme_colors["border"]),
    # the strip is the same beige as the text color, so its labels use the black panel color
    strip.text = element_text(color = godfather_theme_colors["panel"])
  ) + ggplot2::theme(...)
}

#' Godfather Inspired Color Scales
#'
#' @param ... Additional arguments to pass to `ggplot2::scale_[fill/color]_gradient()`
#'
#' @return a `ggplot2` scale object, to add to a plot with `+`
#'
#' @rdname scale_godfather
#' @export
#' @concept godfather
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
#'   scale_color_godfather() +
#'   theme_godfather(godfather_font = TRUE)
#'
scale_fill_godfather <- function(...) {
  ggplot2::scale_fill_gradient(low = godfather_theme_colors["lighter"], high = godfather_theme_colors["dark"], ...)
}

#' @rdname scale_godfather
#' @export
#' @concept godfather
scale_color_godfather <- function(...) {
  ggplot2::scale_color_gradient(low = godfather_theme_colors["lighter"], high = godfather_theme_colors["dark"], ...)
}

#' @rdname scale_godfather
#' @export
scale_colour_godfather <- scale_color_godfather
