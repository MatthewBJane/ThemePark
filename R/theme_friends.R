## Alexis van Straaten
## theme_friends
## 2023-07-30

#' Friends Theme Color Palette
#'
#' @format list of color strings. `text` holds the six colors of the logo, and
#'   the other elements hold one color each.
#' @export
#' @concept friends
#'
#' @examples
#' friends_theme_colors
#'
friends_theme_colors <- list(
  background = 'white',
  text       = c("#29afc8", "#e05e2d", "#304f23",
                 "#8174ce", "#83694e", "#fbec8b"),
  fill       = '#ece4df',
  panel      = '#651a18',
  strip_text = '#010203',
  border     = '#000000',
  lighter    = '#b09169',
  light      = '#901a18',
  medium     = '#651a18',
  dark       = '#401a18'
)

#' Friends Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept friends
#'
#' @examples
#' friends_palette
#'
friends_palette <- c("#29afc8", "#e05e2d", "#304f23",
                     "#8174ce", "#83694e", "#fbec8b")

#' Friends Inspired Theme
#'
#' The axis labels use the colors of the Friends logo in a random order, which
#' changes each time. Call `set.seed()` first to get the same order again.
#'
#' @param friends_font should `theme_friends` use the Google Font "Permanent Marker"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept friends
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm') +
#'   geom_point() +
#'   labs(title = 'Friends Scatter Plot') +
#'   theme_friends()
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_friends() +
#'   scale_fill_friends_d()
#'
#'
theme_friends <- function(friends_font = TRUE, ...) {
  font_family <- park_font(friends_font, "Permanent Marker")

  # Text and axis labels take the six logo colors in a new random order each time.
  # ggplot2 warns that vectorized colors are not officially supported.
  base <- suppressWarnings(
    park_theme(
      text = sample(friends_theme_colors$text),
      panel = friends_theme_colors$fill,
      border = friends_theme_colors$border,
      family = font_family,
      background = friends_theme_colors$background,
      panel_outline = friends_theme_colors$panel,
      axis_text = NULL,
      title = element_text(size = 20, color = "#000000"),
      axis.title.x = element_text(size = 17, color = "#4d4d4d"),
      axis.title.y = element_text(size = 17, color = "#4d4d4d"),
      axis.text.x = element_text(size = 13, color = sample(friends_theme_colors$text)),
      axis.text.y = element_text(size = 13, color = sample(friends_theme_colors$text)),
      legend.title = element_text(color = "#000000"),
      legend.text = element_text(color = "#000000"),
      strip.background = element_rect(fill = friends_theme_colors$lighter, color = friends_theme_colors$border),
      strip.text = element_text(color = friends_theme_colors$strip_text, size = 10)
    )
  )
  base + ggplot2::theme(...)
}

#' Friends Inspired Color Scales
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
#' @rdname scale_friends
#' @export
#' @concept friends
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
#'   theme_friends() +
#'   scale_fill_friends_d()
#'
scale_color_friends_c <- function(...) {
  ggplot2::scale_color_gradient(..., low = friends_theme_colors$light, high = friends_theme_colors$dark)
}

#' @rdname scale_friends
#' @export
#' @concept friends
scale_fill_friends_c <- function(...) {
  ggplot2::scale_fill_gradient(..., low = friends_theme_colors$light, high = friends_theme_colors$dark)
}

#' @rdname scale_friends
#' @export
#' @concept friends
scale_color_friends_b <- function(...) {
  park_binned_scale("color", low = friends_theme_colors$light, high = friends_theme_colors$dark, ...)
}

#' @rdname scale_friends
#' @export
#' @concept friends
scale_fill_friends_b <- function(...) {
  park_binned_scale("fill", low = friends_theme_colors$light, high = friends_theme_colors$dark, ...)
}

#' @rdname scale_friends
#' @export
#' @concept friends
scale_color_friends_d <- function(...) {
  ggplot2::discrete_scale(aesthetics = 'color',
                          palette = rot_pal(friends_palette), ...)
}

#' @rdname scale_friends
#' @export
#' @concept friends
scale_fill_friends_d <- function(...) {
  ggplot2::discrete_scale(aesthetics = 'fill', ...,
                          palette = rot_pal(friends_palette))
}

#' @rdname scale_friends
#' @export
#' @concept friends
scale_colour_friends_d <- scale_color_friends_d

#' @rdname scale_friends
#' @export
#' @concept friends
scale_colour_friends_c <- scale_color_friends_c

#' @rdname scale_friends
#' @export
#' @concept friends
scale_colour_friends_b <- scale_color_friends_b
