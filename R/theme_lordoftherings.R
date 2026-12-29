## Ethan Milne
## theme_lordoftherings
## 24/07/2023

#' Lord of the Rings Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept lordoftherings
#'
#' @examples
#' lordoftherings_theme_colors
#'
lordoftherings_theme_colors <- c(
  text    = '#020203',
  panel   = '#e0dcce',
  border  = '#ab8d59',
  lighter = '#6bb49e',
  light   = '#89b498',
  medium  = '#559468',
  dark    = '#34684f'
)

#' Sauron Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept lordoftherings
#'
#' @examples
#' sauron_palette
#'
sauron_palette <- c('#fcd882', '#e8a578','#df7b75','#4e2828','#180109')

#' Lord of the Rings Inspired Theme
#'
#' @param lordoftherings_font should `theme_lordoftherings` use the Google Font "MedievalSharp"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept lordoftherings
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm') +
#'   geom_point() +
#'   labs(title = 'Lord of the Rings Scatter Plot') +
#'   theme_lordoftherings()
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_lordoftherings()
#'
theme_lordoftherings <- function(lordoftherings_font = TRUE, ...) {
  font_family <- park_font(lordoftherings_font, "MedievalSharp", family = "lordoftherings")

  park_theme(
    text = lordoftherings_theme_colors["text"],
    panel = lordoftherings_theme_colors["panel"],
    border = lordoftherings_theme_colors["border"],
    family = font_family,
    axis_text = NULL,
    border_width = 2,
    tick_width = 1.2
  ) + ggplot2::theme(...)
}

#' Lord of the Rings Inspired Color Scales
#'
#' @param ... Additional arguments to pass to `ggplot2::scale_[fill/color]_gradient()`
#'
#' @return a `ggplot2` scale object, to add to a plot with `+`
#'
#' @rdname scale_lordoftherings
#' @export
#' @concept lordoftherings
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
#'   scale_color_lordoftherings()
#'
scale_fill_lordoftherings <- function(...) {
  ggplot2::scale_fill_gradient(low = lordoftherings_theme_colors["lighter"], high = lordoftherings_theme_colors["dark"], ...)
}

#' @rdname scale_lordoftherings
#' @export
#' @concept lordoftherings
scale_color_lordoftherings <- function(...) {
  ggplot2::scale_color_gradient(low = lordoftherings_theme_colors["lighter"], high = lordoftherings_theme_colors["dark"], ...)
}

#' @rdname scale_lordoftherings
#' @export
scale_colour_lordoftherings <- scale_color_lordoftherings
