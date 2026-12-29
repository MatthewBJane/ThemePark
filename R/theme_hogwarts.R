## Begum Ozemek
## theme_slytherin, theme_ravenclaw, theme_hufflepuff, theme_gryffindor
## 25.07.2023

## gryffindor
#' Gryffindor Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept hogwarts
#'
#' @examples
#' gryffindor_theme_colors
#'
gryffindor_theme_colors <- c(
  text    = '#000000',
  panel   = '#ffb832',
  border  = '#5c0000',
  lighter = '#ffa700',
  light   = '#fb7e00',
  medium  = '#c50000',
  dark    = '#890000'
)

#' Harry Potter Inspired Themes
#'
#' @param gryffindor_font should `theme_gryffindor` use the Google Font "Henny Penny"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ravenclaw_font should `theme_ravenclaw` use the Google Font "Henny Penny"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param hufflepuff_font should `theme_hufflepuff` use the Google Font "Henny Penny"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param slytherin_font should `theme_slytherin` use the Google Font "Henny Penny"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#'
#' @rdname theme_hogwarts
#' @export
#' @concept hogwarts
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm', color = '#890000') +
#'   geom_point() +
#'   labs(title = 'Gryffindor Scatter Plot') +
#'   theme_gryffindor()
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_ravenclaw()
#'
theme_gryffindor <- function(gryffindor_font = TRUE, ...) {
  font_family <- park_font(gryffindor_font, "Henny Penny", family = "harrypotter")

  park_theme(
    text = gryffindor_theme_colors["text"],
    panel = gryffindor_theme_colors["panel"],
    border = gryffindor_theme_colors["border"],
    family = font_family
  ) + ggplot2::theme(...)
}


#' Harry Potter Inspired Color Scales
#'
#' @param ... Additional arguments to pass to `ggplot2::scale_[fill/color]_gradient()`
#'
#' @return a `ggplot2` scale object, to add to a plot with `+`
#'
#' @name scale_hogwarts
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
#'   scale_color_gryffindor()
#'
NULL

#' @rdname scale_hogwarts
#' @export
#' @concept hogwarts
scale_fill_gryffindor <- function(...) {
  ggplot2::scale_fill_gradient(low = gryffindor_theme_colors["light"], high = gryffindor_theme_colors["dark"], ...)
}

#' @rdname scale_hogwarts
#' @export
#' @concept hogwarts
scale_color_gryffindor <- function(...) {
  ggplot2::scale_color_gradient(low = gryffindor_theme_colors["light"], high = gryffindor_theme_colors["dark"], ...)
}

## RAVENCLAW ######

#' Ravenclaw Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept hogwarts
#'
#' @examples
#' ravenclaw_theme_colors
#'
ravenclaw_theme_colors <- c(
  text    = "grey60",
  panel   = '#0e1a40',
  border  = 'grey80',
  lighter = 'grey30',
  light   = '#5d5d5d',
  medium  = 'grey60',
  dark    = 'grey95'
)

#' @rdname theme_hogwarts
#' @export
#' @concept hogwarts
theme_ravenclaw <- function(ravenclaw_font = TRUE, ...) {
  font_family <- park_font(ravenclaw_font, "Henny Penny", family = "harrypotter")

  park_theme(
    text = ravenclaw_theme_colors["text"],
    panel = ravenclaw_theme_colors["panel"],
    border = ravenclaw_theme_colors["border"],
    family = font_family,
    legend.text = element_text(color = ravenclaw_theme_colors["dark"]),
    legend.title = element_text(color = ravenclaw_theme_colors["dark"])
  ) + ggplot2::theme(...)
}

#' @rdname scale_hogwarts
#' @export
#' @concept hogwarts
scale_fill_ravenclaw <- function(...) {
  ggplot2::scale_fill_gradient(low = ravenclaw_theme_colors["lighter"], high = ravenclaw_theme_colors["dark"], ...)
}

#' @rdname scale_hogwarts
#' @export
#' @concept hogwarts
scale_color_ravenclaw <- function(...) {
  ggplot2::scale_color_gradient(low = ravenclaw_theme_colors["lighter"], high = ravenclaw_theme_colors["dark"], ...)
}

## hufflepuff #########
#' Hufflepuff Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept hogwarts
#'
#' @examples
#' hufflepuff_theme_colors
#'
hufflepuff_theme_colors <- c(
  text    = "#38302c",
  panel   = '#f8e7be',
  border  = '#38302c',
  lighter = '#eec55d',
  light   = '#eeb527',
  medium  = '#6d6158',
  dark    = '#38302c'
)

#' @rdname theme_hogwarts
#' @export
#' @concept hogwarts
theme_hufflepuff <- function(hufflepuff_font = TRUE, ...) {
  font_family <- park_font(hufflepuff_font, "Henny Penny", family = "harrypotter")

  park_theme(
    text = hufflepuff_theme_colors["text"],
    panel = hufflepuff_theme_colors["panel"],
    border = hufflepuff_theme_colors["border"],
    family = font_family,
    legend.text = element_text(color = hufflepuff_theme_colors["dark"]),
    legend.title = element_text(color = hufflepuff_theme_colors["dark"])
  ) + ggplot2::theme(...)
}

#' @rdname scale_hogwarts
#' @export
#' @concept hogwarts
scale_fill_hufflepuff <- function(...) {
  ggplot2::scale_fill_gradient(low = hufflepuff_theme_colors["light"], high = hufflepuff_theme_colors["dark"], ...)
}

#' @rdname scale_hogwarts
#' @export
#' @concept hogwarts
scale_color_hufflepuff <- function(...) {
  ggplot2::scale_color_gradient(low = hufflepuff_theme_colors["light"], high = hufflepuff_theme_colors["dark"], ...)
}

### slytherin ######
#' Slytherin Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept hogwarts
#'
#' @examples
#' slytherin_theme_colors
#'
slytherin_theme_colors <- c(
  text    = "#1a472a",
  panel   = '#aaaaaa',
  border  = '#2a623d',
  lighter = '#aaaaaa',
  light   = '#5d5d5d',
  medium  = '#2a623d',
  dark    = '#1a472a'
)

#' @rdname theme_hogwarts
#' @export
#' @concept hogwarts
theme_slytherin <- function(slytherin_font = TRUE, ...) {
  font_family <- park_font(slytherin_font, "Henny Penny", family = "harrypotter")

  park_theme(
    text = slytherin_theme_colors["text"],
    panel = slytherin_theme_colors["panel"],
    border = slytherin_theme_colors["border"],
    family = font_family,
    title_size = 16,
    legend.background = element_rect(fill = slytherin_theme_colors["panel"], color = slytherin_theme_colors["border"]),
    legend.text = element_text(color = slytherin_theme_colors["text"]),
    legend.title = element_text(color = slytherin_theme_colors["text"])
  ) + ggplot2::theme(...)
}

#' @rdname scale_hogwarts
#' @export
#' @concept hogwarts
scale_fill_slytherin<- function(...) {
  ggplot2::scale_fill_gradient(low = slytherin_theme_colors["light"], high = slytherin_theme_colors["dark"], ...)
}

#' @rdname scale_hogwarts
#' @export
#' @concept hogwarts
scale_color_slytherin <- function(...) {
  ggplot2::scale_color_gradient(low = slytherin_theme_colors["light"], high = slytherin_theme_colors["dark"], ...)
}

#' @rdname scale_hogwarts
#' @export
scale_colour_gryffindor <- scale_color_gryffindor

#' @rdname scale_hogwarts
#' @export
scale_colour_ravenclaw <- scale_color_ravenclaw

#' @rdname scale_hogwarts
#' @export
scale_colour_hufflepuff <- scale_color_hufflepuff

#' @rdname scale_hogwarts
#' @export
scale_colour_slytherin <- scale_color_slytherin
