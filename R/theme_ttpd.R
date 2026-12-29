## Ashley E. Mullan
## theme_ttpd
## 2024

#' TTPD Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept ttpd
#'
#' @examples
#' ttpd_theme_colors
#'
ttpd_theme_colors <- c(
  text    = '#302721',
  panel   = '#ECE8E3',
  border  = '#484139',
  lighter = '#EEE2D2',
  light   = '#776e65',
  medium  = '#484139',
  dark    = '#3A342C'
)

#' TTPD Inspired Theme
#'
#' @param ttpd_font should `theme_ttpd` use the Google Font "Libre Caslon Text"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept ttpd
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm') +
#'   geom_point() +
#'   labs(title = 'TTPD Scatter Plot') +
#'   theme_ttpd()
#'
theme_ttpd <- function(ttpd_font = TRUE, ...) {

  font_family <- park_font(ttpd_font, "Libre Caslon Text", family = "ttpd")

  park_theme(
    text = ttpd_theme_colors["text"],
    panel = ttpd_theme_colors["panel"],
    border = ttpd_theme_colors["border"],
    family = font_family,
    strip.background = element_rect(fill = ttpd_theme_colors["lighter"], color = ttpd_theme_colors["border"]),
    strip.text = element_text(color = ttpd_theme_colors["text"])
  ) + ggplot2::theme(...)
}

#' TTPD Inspired Color Scales
#'
#' @param ... Additional arguments to pass to `ggplot2::scale_[fill/color]_gradient()`
#'
#' @return a `ggplot2` scale object, to add to a plot with `+`
#'
#' @rdname scale_ttpd
#' @export
#' @concept ttpd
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
#'   scale_color_ttpd()
#'
scale_fill_ttpd <- function(...) {
  ggplot2::scale_fill_gradient(low = ttpd_theme_colors["light"], high = ttpd_theme_colors["dark"], ...)
}

#' @rdname scale_ttpd
#' @export
#' @concept ttpd
scale_color_ttpd <- function(...) {
  ggplot2::scale_color_gradient(low = ttpd_theme_colors["light"], high = ttpd_theme_colors["dark"], ...)
}

#' @rdname scale_ttpd
#' @export
scale_colour_ttpd <- scale_color_ttpd
