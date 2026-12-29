## Christopher T. Kenny
## theme_nemo
## 2023-07-27

#' Finding Nemo Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept nemo
#'
#' @examples
#' nemo_theme_colors
#'
nemo_theme_colors <- c(
  background = '#0739B9',
  text       = '#FEFFFE',
  fill       = '#00B4EF',
  panel      = '#FDF122',
  strip_text = '#010203',
  border     = '#000000',
  lighter    = '#FDF122',
  light      = 'white',
  medium     = '#FE691D',
  dark       = '#FA3C2E'
)

#' Finding Nemo Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept nemo
#'
#' @examples
#' nemo_palette
#'
nemo_palette <- c(
  '#E9F4FB', '#FE691D', '#015DC2', '#FCDD2E', '#7867A0',
  '#BE1D57', '#798A5A', '#005478','#1B1A3D'
)

#' Finding Nemo Inspired Theme
#'
#' @param nemo_font should `theme_nemo` use the Google Font "Bowlby One SC"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept nemo
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm') +
#'   geom_point() +
#'   labs(title = 'Nemo Scatter Plot') +
#'   theme_nemo()
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_nemo() +
#'   scale_fill_nemo_d()
#'
#'
theme_nemo <- function(nemo_font = TRUE, ...) {
  font_family <- park_font(nemo_font, "Bowlby One SC")

  park_theme(
    text = nemo_theme_colors["text"],
    panel = nemo_theme_colors["fill"],
    border = nemo_theme_colors["border"],
    family = font_family,
    background = nemo_theme_colors["background"],
    panel_outline = nemo_theme_colors["panel"],
    strip.background = element_rect(fill = nemo_theme_colors["lighter"], color = nemo_theme_colors["border"]),
    strip.text = element_text(color = nemo_theme_colors["strip_text"], size = 10)
  ) + ggplot2::theme(...)
}

#' Finding Nemo Inspired Color Scales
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
#' @rdname scale_nemo
#' @export
#' @concept nemo
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   facet_wrap(~(hwy > 29)) +
#'   theme_nemo(nemo_font = TRUE) +
#'   scale_fill_nemo_d()
#'
scale_color_nemo_c <- function(...) {
  ggplot2::scale_color_gradient(..., low = nemo_theme_colors["light"], high = nemo_theme_colors["dark"])
}

#' @rdname scale_nemo
#' @export
#' @concept nemo
scale_fill_nemo_c <- function(...) {
  ggplot2::scale_fill_gradient(..., low = nemo_theme_colors["light"], high = nemo_theme_colors["dark"])
}

#' @rdname scale_nemo
#' @export
#' @concept nemo
scale_color_nemo_b <- function(...) {
  park_binned_scale("color", low = nemo_theme_colors["light"], high = nemo_theme_colors["dark"], ...)
}

#' @rdname scale_nemo
#' @export
#' @concept nemo
scale_fill_nemo_b <- function(...) {
  park_binned_scale("fill", low = nemo_theme_colors["light"], high = nemo_theme_colors["dark"], ...)
}

#' @rdname scale_nemo
#' @export
#' @concept nemo
scale_color_nemo_d <- function(...) {
  ggplot2::discrete_scale(aesthetics = 'color',
                          palette = rot_pal(nemo_palette), ...)
}

#' @rdname scale_nemo
#' @export
#' @concept nemo
scale_fill_nemo_d <- function(...) {
  ggplot2::discrete_scale(aesthetics = 'fill', ...,
                          palette = rot_pal(nemo_palette))
}

#' @rdname scale_nemo
#' @export
#' @concept nemo
scale_colour_nemo_d <- scale_color_nemo_d

#' @rdname scale_nemo
#' @export
#' @concept nemo
scale_colour_nemo_c <- scale_color_nemo_c

#' @rdname scale_nemo
#' @export
#' @concept nemo
scale_colour_nemo_b <- scale_color_nemo_b
