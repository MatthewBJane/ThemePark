# Christopher T. Kenny
## theme_elf
## 2023-12-14


#' Elf Inspired Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept elf
#'
#' @examples
#' elf_theme_colors
#'
elf_theme_colors <- c(
  background = '#F9CC14',
  fill       = '#1B8B24',
  text       = '#DF1F2B',
  panel      = '#CAEBF2',
  strip_text = '#DF1F2B',
  leg_text   = '#4E829E',
  border     = '#0D101B',
  lighter    = '#CAF6A7',
  light      = '#9EB64F',
  medium     = '#335C1A',
  dark       = '#2A4F1E'
)

#' Elf Inspired Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept elf
#'
#' @examples
#' elf_palette
#'
elf_palette <- c(
  '#F4F3EF', '#F9CC14', '#921B0D', '#9EB64F', '#DF1F2B',
  '#2A4F1E', '#432D23', '#15375B','#11131E'
)

#' Elf Inspired Theme
#'
#' @param elf_font should `theme_elf` use the Google Font "Rufina"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept elf
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm') +
#'   geom_point() +
#'   labs(title = 'Elf Scatter Plot') +
#'   theme_elf()
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8, color = NA) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_elf() +
#'   scale_fill_elf_d()
#'
#'
theme_elf <- function(elf_font = TRUE, ...) {
  font_family <- park_font(elf_font, "Rufina", family = "elf")

  park_theme(
    text = elf_theme_colors["text"],
    panel = elf_theme_colors["fill"],
    border = elf_theme_colors["border"],
    family = font_family,
    background = elf_theme_colors["background"],
    panel_outline = elf_theme_colors["panel"],
    line = element_line(color = 'white'),
    legend.background = element_rect(fill = elf_theme_colors["lighter"], color = NA),
    legend.text = element_text(size = 13, color = elf_theme_colors["leg_text"]),
    legend.title = element_text(size = 13, color = elf_theme_colors["leg_text"]),
    strip.background = element_rect(fill = elf_theme_colors["lighter"], color = elf_theme_colors["border"]),
    strip.text = element_text(color = elf_theme_colors["strip_text"], size = 10)
  ) + ggplot2::theme(...)
}

#' Elf Inspired Color Scales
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
#' @rdname scale_elf
#' @export
#' @concept elf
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
#'   theme_elf() +
#'   scale_fill_elf_d()
#'
scale_color_elf_c <- function(...) {
  ggplot2::scale_color_gradient(..., low = elf_theme_colors["light"], high = elf_theme_colors["dark"])
}

#' @rdname scale_elf
#' @export
scale_fill_elf_c <- function(...) {
  ggplot2::scale_fill_gradient(..., low = elf_theme_colors["light"], high = elf_theme_colors["dark"])
}

#' @rdname scale_elf
#' @export
scale_color_elf_b <- function(...) {
  park_binned_scale("color", low = elf_theme_colors["light"], high = elf_theme_colors["dark"], ...)
}

#' @rdname scale_elf
#' @export
scale_fill_elf_b <- function(...) {
  park_binned_scale("fill", low = elf_theme_colors["light"], high = elf_theme_colors["dark"], ...)
}


#' @rdname scale_elf
#' @export
scale_color_elf_d <- function(...) {
  ggplot2::discrete_scale(aesthetics = 'color',
                          palette = rot_pal(elf_palette), ...)
}

#' @rdname scale_elf
#' @export
scale_fill_elf_d <- function(...) {
  ggplot2::discrete_scale(aesthetics = 'fill', ...,
                          palette = rot_pal(elf_palette))
}

#' @rdname scale_elf
#' @export
scale_colour_elf_d <- scale_color_elf_d

#' @rdname scale_elf
#' @export
scale_colour_elf_c <- scale_color_elf_c

#' @rdname scale_elf
#' @export
scale_colour_elf_b <- scale_color_elf_b
