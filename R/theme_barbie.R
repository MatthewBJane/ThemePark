## Matthew B Jané
## theme_barbie
## 06/24/2023

#' Barbie Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept barbie
#'
#' @examples
#' barbie_theme_colors
#'
barbie_theme_colors <- c(
  text    = '#a62675ff',
  panel   = '#fdf6faff',
  border  = '#d74ea2ff',
  lighter = '#f5d1e6ff',
  light   = '#eeb4d7ff',
  medium  = '#d74ea2ff',
  dark    = '#bf2986ff'
)

#' Barbie Inspired Theme
#'
#' @param barbie_font should `theme_barbie` use the Google Font "Sansita Swashed"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept barbie
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm') +
#'   geom_point() +
#'   labs(title = 'Barbie Scatter Plot') +
#'   theme_barbie()
#'
theme_barbie <- function(barbie_font = TRUE, ...) {
  font_family <- park_font(barbie_font, "Sansita Swashed", family = "barbie")

  park_theme(
    text = barbie_theme_colors["text"],
    panel = barbie_theme_colors["panel"],
    border = barbie_theme_colors["border"],
    family = font_family,
    strip.background = element_rect(fill = barbie_theme_colors["lighter"], color = barbie_theme_colors["border"]),
    strip.text = element_text(color = barbie_theme_colors["text"])
  ) + ggplot2::theme(...)
}

#' Barbie Inspired Color Scales
#'
#' @param ... Additional arguments to pass to `ggplot2::scale_[fill/color]_gradient()`
#'
#' @return a `ggplot2` scale object, to add to a plot with `+`
#'
#' @rdname scale_barbie
#' @export
#' @concept barbie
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
#'   scale_color_barbie()
#'
scale_fill_barbie <- function(...) {
  ggplot2::scale_fill_gradient(low = barbie_theme_colors["light"], high = barbie_theme_colors["dark"], ...)
}

#' @rdname scale_barbie
#' @export
#' @concept barbie
scale_color_barbie <- function(...) {
  ggplot2::scale_color_gradient(low = barbie_theme_colors["light"], high = barbie_theme_colors["dark"], ...)
}

#' @rdname scale_barbie
#' @export
scale_colour_barbie <- scale_color_barbie
