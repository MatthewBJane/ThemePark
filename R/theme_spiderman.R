## Velu P K Immonen
## theme_spiderman
## 07/25/2023

#' Spiderman Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept spiderman
#'
#' @examples
#' spiderman_theme_colors
#'
spiderman_theme_colors <- c(
  text    = '#101010',
  panel   = '#de0619',
  border  = '#101010',
  light   = '#e27B78',
  medium  = '#e55751',
  dark    = '#601a18',
  white   = '#fefefe',
  blue    = '#333399ff'
)


#' Spiderman Inspired Theme
#'
#' @param spiderman_font should `theme_spiderman` use the Google Font "Bangers"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept spiderman
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm') +
#'   geom_point() +
#'   labs(title = 'Spiderman Scatter Plot') +
#'   theme_spiderman()
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_spiderman()
#'
theme_spiderman <- function(spiderman_font = TRUE, ...) {
  font_family <- park_font(spiderman_font, "Bangers", family = "spiderman")

  park_theme(
    text = spiderman_theme_colors["text"],
    panel = spiderman_theme_colors["panel"],
    border = spiderman_theme_colors["border"],
    family = font_family,
    panel.grid.major = element_line(color = '#00000055'),
    strip.background = element_rect(fill = spiderman_theme_colors["medium"], color = spiderman_theme_colors["blue"]),
    strip.text = element_text(color = spiderman_theme_colors["text"])
  ) + ggplot2::theme(...)
}

#' Spiderman Inspired Color Scales
#'
#' @param ... Additional arguments to pass to `ggplot2::scale_[fill/color]_gradient()`
#'
#' @return a `ggplot2` scale object, to add to a plot with `+`
#'
#' @rdname scale_spiderman
#' @export
#' @concept spiderman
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
#'   scale_color_spiderman()
#'
scale_fill_spiderman <- function(...) {
  ggplot2::scale_fill_gradient(low = spiderman_theme_colors["medium"], high = spiderman_theme_colors["blue"], ...)
}

#' @rdname scale_spiderman
#' @export
#' @concept spiderman
scale_color_spiderman <- function(...) {
  ggplot2::scale_color_gradient(low = spiderman_theme_colors["medium"], high = spiderman_theme_colors["blue"], ...)
}

#' @rdname scale_spiderman
#' @export
scale_colour_spiderman <- scale_color_spiderman
