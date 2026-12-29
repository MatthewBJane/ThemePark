## Alex Slavenko
## theme_zelda
## 25/07/2023

#' Legend of Zelda Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept zelda
#'
#' @examples
#' zelda_theme_colors
#'
zelda_theme_colors <- c(
  text    = '#1F4C73',
  panel   = '#F2EED8',
  border  = '#FBF6E2',
  lighter = '#C4F9F3',
  light   = '#65D6B8',
  medium  = '#3C92A6',
  dark    = '#1F4C73'
)

#' Legend of Zelda Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept zelda
#'
#' @examples
#' zelda_palette
#'
zelda_palette <- c('#494b4b', '#0e5135','#0d9263','#4aba91','#d4ce46')


#' Legend of Zelda Inspired Theme
#'
#' @param zelda_font should `theme_zelda` use the Google Font "Spectral SC"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept zelda
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm') +
#'   geom_point() +
#'   labs(title = 'Zelda Scatter Plot') +
#'   theme_zelda()
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_zelda()
#'
theme_zelda <- function(zelda_font = TRUE, ...) {
  font_family <- park_font(zelda_font, "Spectral SC", family = "zelda")

  park_theme(
    text = zelda_theme_colors["text"],
    panel = zelda_theme_colors["panel"],
    border = zelda_theme_colors["border"],
    family = font_family,
    axis_text = NULL,
    strip.background = element_rect(fill = zelda_theme_colors["lighter"], color = zelda_theme_colors["border"]),
    strip.text = element_text(color = zelda_theme_colors["text"])
  ) + ggplot2::theme(...)
}

#' Legend of Zelda Inspired Color Scales
#'
#' @param ... Additional arguments to pass to `ggplot2::scale_[fill/color]_gradient()`
#'
#' @return a `ggplot2` scale object, to add to a plot with `+`
#'
#' @rdname scale_zelda
#' @export
#' @concept zelda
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
#'   scale_color_zelda() +
#'   theme_zelda(zelda_font = TRUE)
#'
scale_fill_zelda <- function(...) {
  ggplot2::scale_fill_gradient(low = zelda_theme_colors["lighter"], high = zelda_theme_colors["dark"], ...)
}

#' @rdname scale_zelda
#' @export
#' @concept zelda
scale_color_zelda <- function(...) {
  ggplot2::scale_color_gradient(low = zelda_theme_colors["lighter"], high = zelda_theme_colors["dark"], ...)
}

#' @rdname scale_zelda
#' @export
scale_colour_zelda <- scale_color_zelda
