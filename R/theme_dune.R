## Luke Pilling
## theme_dune
## 20-Mar-2024

## Font from the amazing https://www.dafont.com/dune-rise.font

#' DUNE Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept dune
#'
#' @examples
#' dune_theme_colors
#'
dune_theme_colors <- c(
  background = '#FAEDAB',
  text       = '#433012',
  panel      = '#FFEB82',
  border     = '#A44E11',
  lighter    = '#F7EEE1',
  light      = '#DB9128',
  medium     = '#B67523',
  dark       = '#433012'
)

dune_theme_colors_discrete <- c("#220F08", "#471C09", "#642F07", "#A2510F", "#B67523", "#DAA849", "#F3D867", "#FFEA7F")

#' DUNE Inspired Theme
#'
#' @param dune_font should `theme_dune` use the bundled "Dune Rise" font? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept dune
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm',
#'               color = dune_theme_colors["dark"],
#'               fill =  dune_theme_colors["light"]) +
#'  geom_point(color =  dune_theme_colors["medium"]) +
#'  labs(title = 'DUNE Scatter Plot') +
#'  theme_dune()
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="Mileage Grouped by cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_dune()+
#'   scale_fill_dune_discrete()
#'
theme_dune <- function(dune_font = TRUE, ...) {
  font_family <- park_font(dune_font, "Dune_Rise", local = "Dune_Rise.ttf")

  park_theme(
    text = dune_theme_colors["text"],
    panel = dune_theme_colors["panel"],
    border = dune_theme_colors["border"],
    family = font_family,
    background = dune_theme_colors["background"],
    strip.background = element_rect(fill = dune_theme_colors["lighter"], color = dune_theme_colors["border"]),
    strip.text = element_text(color = dune_theme_colors["text"])
  ) + ggplot2::theme(...)
}

#' DUNE Inspired Color Scales
#'
#' @param ... Additional arguments to pass to `ggplot2::scale_[fill/color]_gradient()`,
#'   or to `ggplot2::scale_[fill/color]_manual()` for the `_discrete` scales, which
#'   have eight colors
#'
#' @return a `ggplot2` scale object, to add to a plot with `+`
#'
#' @rdname scale_dune
#' @export
#' @concept dune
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
#'   theme_dune() +
#'   scale_color_dune()
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="Mileage Grouped by cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_dune()+
#'   scale_fill_dune_discrete()
#'
scale_fill_dune <- function(...) {
  ggplot2::scale_fill_gradient(low = dune_theme_colors["dark"], high = dune_theme_colors["light"], ...)
}

#' @rdname scale_dune
#' @export
#' @concept dune
scale_color_dune <- function(...) {
  ggplot2::scale_color_gradient(low = dune_theme_colors["dark"], high = dune_theme_colors["light"], ...)
}

#' @rdname scale_dune
#' @export
#' @concept dune
scale_fill_dune_discrete <- function(...) {
  ggplot2::scale_fill_manual(values = dune_theme_colors_discrete, ...)
}

#' @rdname scale_dune
#' @export
#' @concept dune
scale_color_dune_discrete <- function(...) {
  ggplot2::scale_color_manual(values = dune_theme_colors_discrete, ...)
}

#' @rdname scale_dune
#' @export
scale_colour_dune <- scale_color_dune

#' @rdname scale_dune
#' @export
scale_colour_dune_discrete <- scale_color_dune_discrete
