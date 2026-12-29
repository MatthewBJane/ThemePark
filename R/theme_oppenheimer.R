## Matthew B Jané
## theme_oppenheimer
## 07/24/2023

#' Oppenheimer Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept oppenheimer
#'
#' @examples
#' oppenheimer_theme_colors
#'
oppenheimer_theme_colors <- c(
  coolflame = '#fdc232ff',
  flame     = '#fd8532ff',
  hotflame  = '#fd4b32ff',
  panel     = '#222222ff',
  border    = '#000000ff',
  lightmain = '#eeb4d7ff',
  text      = '#393939ff',
  light     = '#6b6b6bff',
  medium    = '#323232ff',
  dark      = '#000000ff'
)


#' Oppenheimer Inspired Theme
#'
#' @param oppenheimer_font should `theme_oppenheimer` use the Google Font "IM Fell English"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept oppenheimer
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm') +
#'   geom_point() +
#'   labs(title = 'Oppenheimer Scatter Plot') +
#'   theme_oppenheimer()
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_oppenheimer()
#'
theme_oppenheimer <- function(oppenheimer_font = TRUE, ...) {
  font_family <- park_font(oppenheimer_font, "IM Fell English", family = "Oppenheimer")

  park_theme(
    text = oppenheimer_theme_colors["text"],
    panel = oppenheimer_theme_colors["panel"],
    border = oppenheimer_theme_colors["border"],
    family = font_family,
    axis_text_size = 15,
    border_width = 1.4,
    # the text color is too dark for the legend background
    legend.text = element_text(color = oppenheimer_theme_colors["coolflame"]),
    legend.title = element_text(color = oppenheimer_theme_colors["coolflame"]),
    strip.background = element_rect(fill = oppenheimer_theme_colors["light"], color = oppenheimer_theme_colors["light"]),
    strip.text = element_text(color = oppenheimer_theme_colors["text"])
  ) + ggplot2::theme(...)
}


#' Oppenheimer Inspired Color Scales
#'
#' The `_flame` scales run from yellow to red, and the `_smoke` scales from grey to
#' black.
#'
#' @param ... Additional arguments to pass to `ggplot2::scale_[fill/color]_gradient()`
#'
#' @return a `ggplot2` scale object, to add to a plot with `+`
#'
#' @rdname scale_oppenheimer
#' @export
#' @concept oppenheimer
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
#'   scale_color_oppenheimer_flame()
#'
#' ggplot(mpg) +
#'   geom_point(aes(y = class, x = hwy, color = cyl)) +
#'   labs(title="MPG by Vehicle Type",
#'        caption="Source: mpg",
#'        x = "Highway Mileage",
#'        color ="# Cylinders") +
#'   scale_color_oppenheimer_smoke()
#'
scale_fill_oppenheimer_flame <- function(...) {
  ggplot2::scale_fill_gradient(low = oppenheimer_theme_colors["coolflame"], high = oppenheimer_theme_colors["hotflame"], ...)
}

#' @rdname scale_oppenheimer
#' @export
#' @concept oppenheimer
scale_color_oppenheimer_flame <- function(...) {
  ggplot2::scale_color_gradient(low = oppenheimer_theme_colors["coolflame"], high = oppenheimer_theme_colors["hotflame"], ...)
}

#' @rdname scale_oppenheimer
#' @export
#' @concept oppenheimer
scale_fill_oppenheimer_smoke <- function(...) {
  ggplot2::scale_fill_gradient(low = oppenheimer_theme_colors["light"], high = oppenheimer_theme_colors["dark"], ...)
}

#' @rdname scale_oppenheimer
#' @export
#' @concept oppenheimer
scale_color_oppenheimer_smoke <- function(...) {
  ggplot2::scale_color_gradient(low = oppenheimer_theme_colors["light"], high = oppenheimer_theme_colors["dark"], ...)
}

#' @rdname scale_oppenheimer
#' @export
scale_colour_oppenheimer_smoke <- scale_color_oppenheimer_smoke

#' @rdname scale_oppenheimer
#' @export
scale_colour_oppenheimer_flame <- scale_color_oppenheimer_flame
