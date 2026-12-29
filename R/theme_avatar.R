## Velu P K Immonen
## theme_avatar
## 07/26/2023

#' Avatar Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept avatar
#'
#' @examples
#' avatar_theme_colors
#'
avatar_theme_colors <- c(
  border = '#0F2347',
  dark   = '#1C3F6E',
  medium = '#2E67A0',
  light  = '#5AACCF',
  point  = '#EFFC93'
)

#' Avatar Inspired Theme
#'
#' @param avatar_font should `theme_avatar` use the Google Font "IM Fell English"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept avatar
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm') +
#'   geom_point() +
#'   labs(title = 'Avatar Scatter Plot') +
#'   theme_avatar()
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_avatar()
#'
theme_avatar <- function(avatar_font = TRUE, ...) {
  font_family <- park_font(avatar_font, "IM Fell English", family = "avatar")

  park_theme(
    text = avatar_theme_colors["border"],
    panel = avatar_theme_colors["dark"],
    border = avatar_theme_colors["border"],
    family = font_family,
    # the text color is too dark for the legend background
    legend.text = element_text(color = avatar_theme_colors["point"]),
    legend.title = element_text(color = avatar_theme_colors["point"]),
    strip.background = element_rect(fill = avatar_theme_colors["point"], color = avatar_theme_colors["border"]),
    strip.text = element_text(color = avatar_theme_colors["border"])
  ) + ggplot2::theme(...)
}

#' Avatar Inspired Color Scales
#'
#' @param ... Additional arguments to pass to `ggplot2::scale_[fill/color]_gradient()`
#'
#' @return a `ggplot2` scale object, to add to a plot with `+`
#'
#' @rdname scale_avatar
#' @export
#' @concept avatar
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
#'   scale_color_avatar()
#'
scale_fill_avatar <- function(...) {
  ggplot2::scale_fill_gradient(low = avatar_theme_colors["medium"], high = avatar_theme_colors["dark"], ...)
}

#' @rdname scale_avatar
#' @export
#' @concept avatar
scale_color_avatar <- function(...) {
  ggplot2::scale_color_gradient(low = avatar_theme_colors["medium"], high = avatar_theme_colors["dark"], ...)
}

#' @rdname scale_avatar
#' @export
scale_colour_avatar <- scale_color_avatar
