## Luke Pilling
## theme_alien
## 2nd August 2023

#' ALIEN Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept alien
#'
#' @examples
#' alien_theme_colors
#'
alien_theme_colors <- c(
  background = '#000000',
  text       = '#F0F0F0',
  panel      = '#0B0C07',
  border     = '#81CF47',
  lighter    = '#CAF6A7',
  light      = '#ACF570',
  medium     = '#76D52F',
  dark       = '#1D6001'
)

#' ALIEN Inspired Theme
#'
#' @param alien_font should `theme_alien` use the Google Font "Archivo Black"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept alien
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm',
#'              color = alien_theme_colors["dark"],
#'              fill =  alien_theme_colors["light"]) +
#'  geom_point(color =  alien_theme_colors["medium"]) +
#'  labs(title = 'ALIEN Scatter Plot') +
#'  theme_alien()
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_alien()
#'
theme_alien <- function(alien_font = TRUE, ...) {
  font_family <- park_font(alien_font, "Archivo Black", family = "alien")

  park_theme(
    text = alien_theme_colors["text"],
    panel = alien_theme_colors["panel"],
    border = alien_theme_colors["border"],
    family = font_family,
    background = alien_theme_colors["background"],
    strip.background = element_rect(fill = alien_theme_colors["panel"], color = alien_theme_colors["border"]),
    strip.text = element_text(color = alien_theme_colors["text"])
  ) + ggplot2::theme(...)
}

#' ALIEN Inspired Color Scales
#'
#' @param ... Additional arguments to pass to `ggplot2::scale_[fill/color]_gradient()`
#'
#' @return a `ggplot2` scale object, to add to a plot with `+`
#'
#' @rdname scale_alien
#' @export
#' @concept alien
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
#'   theme_alien() +
#'   scale_color_alien() +
#'   facet_grid(. ~ class)
#'
scale_fill_alien <- function(...) {
  ggplot2::scale_fill_gradient(low = alien_theme_colors["dark"], high = alien_theme_colors["lighter"], ...)
}

#' @rdname scale_alien
#' @export
#' @concept alien
scale_color_alien <- function(...) {
  ggplot2::scale_color_gradient(low = alien_theme_colors["dark"], high = alien_theme_colors["lighter"], ...)
}

#' @rdname scale_alien
#' @export
scale_colour_alien <- scale_color_alien
