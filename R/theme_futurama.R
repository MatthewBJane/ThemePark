## Tylor J Harlow
## theme_futurama
## 06/25/2023

#' Futurama Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept futurama
#'
#' @examples
#' futurama_theme_colors
#'
futurama_theme_colors <- c(
  text    = '#e74c3cff',
  panel   = '#abebc6ff',
  border  = '#abb2b9ff',
  lighter = '#f4d03fff',
  light   = '#1e8449ff',
  medium  = '#ec7063ff',
  dark    = '#e74c3cff'
)

#' Futurama Inspired Theme
#'
#' @param futurama_font should `theme_futurama` use the Google Font "Dongle"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept futurama
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm') +
#'   geom_point() +
#'   labs(title = 'Futurama Scatter Plot') +
#'   theme_futurama()
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_futurama()
#'
theme_futurama <- function(futurama_font = TRUE, ...) {
  font_family <- park_font(futurama_font, "Dongle", family = "futurama")
  text_size_increase <- if (font_family == "futurama") 6 else 0 # Dongle draws small

  park_theme(
    text = futurama_theme_colors["text"],
    panel = futurama_theme_colors["panel"],
    border = futurama_theme_colors["border"],
    family = font_family,
    title_size = 20 + text_size_increase,
    axis_title_size = 17 + text_size_increase,
    axis_text_size = 13 + text_size_increase,
    text_size = 10,
    border_width = 2,
    tick_width = 1.7,
    strip.background = element_rect(fill = futurama_theme_colors["lighter"], color = futurama_theme_colors["border"]),
    strip.text = element_text(color = futurama_theme_colors["text"])
  ) + ggplot2::theme(...)
}

#' Futurama Inspired Color Scales
#'
#' The colors run from yellow to red.
#'
#' @param ... Additional arguments to pass to `ggplot2::scale_[fill/color]_gradient()`
#'
#' @return a `ggplot2` scale object, to add to a plot with `+`
#'
#' @rdname scale_futurama
#' @export
#' @concept futurama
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
#'   theme_futurama() +
#'   scale_color_futurama()
#'
scale_fill_futurama <- function(...) {
  park_gradient("fill", futurama_theme_colors["lighter"], futurama_theme_colors["dark"], ...)
}

#' @rdname scale_futurama
#' @export
#' @concept futurama
scale_color_futurama <- function(...) {
  park_gradient("color", futurama_theme_colors["lighter"], futurama_theme_colors["dark"], ...)
}

#' @rdname scale_futurama
#' @export
#' @concept futurama
scale_colour_futurama <- scale_color_futurama
