## Matthew B Jané
## theme_starwars
## 06/24/2023

#' Star Wars Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept starwars
#'
#' @examples
#' starwars_theme_colors
#'
starwars_theme_colors <- c(
  panel     = '#000000ff',
  border    = '#ffffffff',
  lightmain = '#eeb4d7ff',
  text      = '#f1e81fff',
  goldtext  = '#f1e81fff',
  darktext  = '#111111ff',
  star      = '#ffffffff',
  light     = '#faf7b5ff',
  medium    = '#f1e81fff',
  dark      = '#989209ff'
)

#' Star Wars Inspired Theme
#'
#' @param starwars_font should `theme_starwars` use the Google Font "Russo One"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept starwars
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm') +
#'   geom_point(color = 'white') +
#'   labs(title = 'Star Wars Scatter Plot') +
#'   theme_starwars()
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_starwars()
#'
theme_starwars <- function(starwars_font = TRUE, ...) {
  font_family <- park_font(starwars_font, "Russo One", family = "starwars")

  park_theme(
    text = starwars_theme_colors["goldtext"],
    panel = starwars_theme_colors["panel"],
    border = starwars_theme_colors["border"],
    family = font_family,
    background = starwars_theme_colors["panel"],
    axis_text_size = 15,
    border_width = 1.4,
    strip.background = element_rect(fill = starwars_theme_colors["darktext"], color = starwars_theme_colors["border"]),
    strip.text = element_text(color = starwars_theme_colors["text"])
  ) + ggplot2::theme(...)
}

#' Star Wars Inspired Color Scales
#'
#' @param ... Additional arguments to pass to `ggplot2::scale_[fill/color]_gradient()`
#'
#' @return a `ggplot2` scale object, to add to a plot with `+`
#'
#' @rdname scale_starwars
#' @export
#' @concept starwars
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
#'   scale_color_starwars()+
#'   theme_starwars(starwars_font = TRUE)
#'
scale_fill_starwars <- function(...) {
  ggplot2::scale_fill_gradient(low = starwars_theme_colors["light"], high = starwars_theme_colors["dark"], ...)
}

#' @rdname scale_starwars
#' @export
#' @concept starwars
scale_color_starwars <- function(...) {
  ggplot2::scale_color_gradient(low = starwars_theme_colors["light"], high = starwars_theme_colors["dark"], ...)
}

#' @rdname scale_starwars
#' @export
scale_colour_starwars <- scale_color_starwars
