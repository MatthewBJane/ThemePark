## Tylor J Harlow
## theme_simpsons
## 06/25/2023

#' Simpsons Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept simpsons
#'
#' @examples
#' simpsons_theme_colors
#'
simpsons_theme_colors <- c(
  text    = '#3498dbff',
  panel   = '#f7dc6fff',
  border  = '#3498dbff',
  lighter = '#fdfefeff',
  light   = '#1e8449ff',
  medium  = '#9c5b01ff',
  dark    = '#1c2833ff'
)


#' Simpsons Inspired Theme
#'
#' @param simpsons_font should `theme_simpsons` use the Google Font "Rock Salt"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept simpsons
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm') +
#'   geom_point() +
#'   labs(title = 'Simpsons Scatter Plot') +
#'   theme_simpsons()
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_simpsons()
#'
theme_simpsons <- function(simpsons_font = TRUE, ...) {
  font_family <- park_font(simpsons_font, "Rock Salt", family = "simpsons")

  park_theme(
    text = simpsons_theme_colors["text"],
    panel = simpsons_theme_colors["panel"],
    border = simpsons_theme_colors["border"],
    family = font_family,
    border_width = 2,
    tick_width = 1.7,
    strip.background = element_rect(fill = simpsons_theme_colors["lighter"], color = simpsons_theme_colors["border"]),
    strip.text = element_text(color = simpsons_theme_colors["text"])
  ) + ggplot2::theme(...)
}

#' Simpsons Inspired Color Scales
#'
#' The colors run from blue to almost black.
#'
#' @param ... Additional arguments to pass to `ggplot2::scale_[fill/color]_gradient()`
#'
#' @return a `ggplot2` scale object, to add to a plot with `+`
#'
#' @rdname scale_simpsons
#' @export
#' @concept simpsons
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
#'   theme_simpsons() +
#'   scale_color_simpsons()
#'
scale_fill_simpsons <- function(...) {
  park_gradient("fill", simpsons_theme_colors["text"], simpsons_theme_colors["dark"], ...)
}

#' @rdname scale_simpsons
#' @export
#' @concept simpsons
scale_color_simpsons <- function(...) {
  park_gradient("color", simpsons_theme_colors["text"], simpsons_theme_colors["dark"], ...)
}

#' @rdname scale_simpsons
#' @export
#' @concept simpsons
scale_colour_simpsons <- scale_color_simpsons
