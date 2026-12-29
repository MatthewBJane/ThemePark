## Christopher T. Kenny
## theme_snes
## 2024-03-18

#' Super Nintendo Inspired Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept snes
#'
#' @examples
#' snes_theme_colors
#'
snes_theme_colors <- c(
  background = '#B7B7B7',
  text       = '#515051',
  panel      = '#E5E5E5',
  border     = '#000000',
  strip_text = '#000000',
  lighter    = '#FFFFFF',
  light      = '#CCCCEB',
  medium     = '#7F7F7F',
  dark       = '#8C78C7'
)

#' Super Nintendo Inspired Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept snes
#'
#' @examples
#' snes_palette
#'
snes_palette <- c(
  '#806BBA',  # original buttons 1
  '#00926C', '#0150A5', '#DC3A4A', '#FFBC56', # PAL region buttons
  '#C7C7E6', # original buttons 2
  '#444872' # Japanese dpad (other colors too close)
)

#' Super Nintendo Inspired Theme
#'
#' @param snes_font should `theme_snes` use the Google Font "League Gothic"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept snes
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm') +
#'   geom_point() +
#'   labs(title = 'SNES Scatter Plot') +
#'   theme_snes()
#'
#' ggplot(mpg, aes(cty)) +
#'   geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_snes() +
#'   scale_fill_snes_d()
#'
#'
theme_snes <- function(snes_font = TRUE, ...) {
  font_family <- park_font(snes_font, "League Gothic", family = "snes")

  park_theme(
    text = snes_theme_colors["text"],
    panel = snes_theme_colors["panel"],
    border = snes_theme_colors["border"],
    family = font_family,
    background = snes_theme_colors["background"],
    panel_outline = snes_theme_colors["medium"],
    axis_title_size = 22,
    axis_text_size = 18,
    legend.text = element_text(size = 16, color = snes_theme_colors["text"]),
    strip.background = element_rect(fill = snes_theme_colors["lighter"], color = snes_theme_colors["border"]),
    strip.text = element_text(color = snes_theme_colors["strip_text"], size = 14)
  ) + ggplot2::theme(...)
}

#' Super Nintendo Inspired Color Scales
#'
#' @param ... Additional arguments to pass to `ggplot2::binned_scale()` for `_b`,
#'   `ggplot2::scale_[fill/color]_gradient()` for `_c`, or
#'   `ggplot2::discrete_scale()` for `_d`
#'
#' @details
#' Scales ending in `_b` are binned and those ending in `_c` are continuous, both
#' for numeric variables. Scales ending in `_d` are discrete, for categorical
#' variables, and reuse colors when there are more levels than colors.
#'
#' @return a `ggplot2` scale object, to add to a plot with `+`
#'
#' @rdname scale_snes
#' @export
#' @concept snes
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(mpg, aes(cty)) +
#'   geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   facet_wrap(~(hwy > 29)) +
#'   theme_snes() +
#'   scale_fill_snes_d()
#'
#' ggplot(mpg) +
#'   geom_point(aes(x = cty, y  = hwy, color = year)) +
#'   labs(title = 'Mileage comparisons',
#'     x = 'City Mileage', y = 'Highway Mileage', color = 'Year') +
#'   theme_snes() +
#'   scale_color_snes_c()
#'
scale_color_snes_c <- function(...) {
  ggplot2::scale_color_gradient(..., low = snes_theme_colors["light"], high = snes_theme_colors["dark"])
}

#' @rdname scale_snes
#' @export
#' @concept snes
scale_fill_snes_c <- function(...) {
  ggplot2::scale_fill_gradient(..., low = snes_theme_colors["light"], high = snes_theme_colors["dark"])
}

#' @rdname scale_snes
#' @export
#' @concept snes
scale_color_snes_b <- function(...) {
  park_binned_scale("color", low = snes_theme_colors["light"], high = snes_theme_colors["dark"], ...)
}

#' @rdname scale_snes
#' @export
#' @concept snes
scale_fill_snes_b <- function(...) {
  park_binned_scale("fill", low = snes_theme_colors["light"], high = snes_theme_colors["dark"], ...)
}

#' @rdname scale_snes
#' @export
#' @concept snes
scale_color_snes_d <- function(...) {
  ggplot2::discrete_scale(aesthetics = 'color',
                          palette = rot_pal(snes_palette), ...)
}

#' @rdname scale_snes
#' @export
#' @concept snes
scale_fill_snes_d <- function(...) {
  ggplot2::discrete_scale(aesthetics = 'fill', ...,
                          palette = rot_pal(snes_palette))
}

#' @rdname scale_snes
#' @export
#' @concept snes
scale_colour_snes_d <- scale_color_snes_d

#' @rdname scale_snes
#' @export
#' @concept snes
scale_colour_snes_c <- scale_color_snes_c

#' @rdname scale_snes
#' @export
#' @concept snes
scale_colour_snes_b <- scale_color_snes_b
