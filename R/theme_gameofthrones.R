## Brennan Antone
## theme_gameofthrones
## 07/26/2023

#' Game of Thrones Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept gameofthrones
#'
#' @examples
#' gameofthrones_theme_colors
#'
gameofthrones_theme_colors <- c(
  background    = '#1f0700',
  text = '#D7B257',
  panel = '#F2F3B8',
  border  = '#BD6D33',
  lighter = '#F2F3B8',
  light   = '#DFCB69',
  medium  = '#BD6D33',
  dark = '#8C4522'
)
#' Game of Thrones Inspired Theme
#'
#' @param gameofthrones_font should `theme_gameofthrones` use the Google Font "Cinzel"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept gameofthrones
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm') +
#'   geom_point() +
#'   labs(title = 'Game of Thrones Scatter Plot') +
#'   theme_gameofthrones()
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_gameofthrones()
#'
theme_gameofthrones <- function(gameofthrones_font = TRUE, ...) {
  font_family <- park_font(gameofthrones_font, "Cinzel", family = "gameofthrones")

  park_theme(
    text = gameofthrones_theme_colors["text"],
    panel = gameofthrones_theme_colors["panel"],
    border = gameofthrones_theme_colors["border"],
    family = font_family,
    background = gameofthrones_theme_colors["background"],
    strip.background = element_rect(fill = gameofthrones_theme_colors["lighter"], color = gameofthrones_theme_colors["border"]),
    strip.text = element_text(color = gameofthrones_theme_colors["text"])
  ) + ggplot2::theme(...)
}

#' Game of Thrones Inspired Color Scales
#'
#' @param ... Additional arguments to pass to `ggplot2::scale_[fill/color]_gradient()`
#'
#' @return a `ggplot2` scale object, to add to a plot with `+`
#'
#' @rdname scale_gameofthrones
#' @export
#' @concept gameofthrones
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
#'   scale_color_gameofthrones()
#'
scale_fill_gameofthrones <- function(...) {
  ggplot2::scale_fill_gradient(low = gameofthrones_theme_colors["lighter"], high = gameofthrones_theme_colors["dark"], ...)
}

#' @rdname scale_gameofthrones
#' @export
#' @concept gameofthrones
scale_color_gameofthrones <- function(...) {
  ggplot2::scale_color_gradient(low = gameofthrones_theme_colors["lighter"], high = gameofthrones_theme_colors["dark"], ...)
}

#' @rdname scale_gameofthrones
#' @export
scale_colour_gameofthrones <- scale_color_gameofthrones
