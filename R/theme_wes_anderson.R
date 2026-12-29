## Ekaterina Kustova
## theme_grand_budapest, theme_asteroid_city, theme_french_dispatch, theme_moonrise_kingdom
## 28.07.2023

## theme_grand_budapest
#' Grand Budapest Inspired Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept wes_anderson
#'
#' @examples
#' grand_budapest_theme_colors
#'
grand_budapest_theme_colors <- c(
  text    = '#42292F',
  panel   = '#FFF5F1',
  border  = '#B6665A',
  lighter = '#F5E4D0',
  light   = '#EFB4BC',
  medium  = '#638BA6',
  dark    = '#A46B71'
)

#' Wes Anderson Movies Inspired Themes
#'
#' @param grand_budapest_font should `theme_grand_budapest` use the Google Font "Limelight"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param asteroid_city_font should `theme_asteroid_city` use the Google Font "Bungee Shade"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param french_dispatch_font should `theme_french_dispatch` use the bundled "Montserrat Subrayada" font? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param moonrise_kingdom_font should `theme_moonrise_kingdom` use the Google Font "Lobster"? Default is `TRUE`.
#'   If `FALSE`, or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#'
#' @rdname theme_wes_anderson
#' @export
#' @concept wes_anderson
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
#'   geom_smooth(method = 'lm', color = '#890000') +
#'   geom_point() +
#'   labs(title = 'Grand Budapest Scatter Plot') +
#'   theme_grand_budapest()
#'
#' ggplot(mpg, aes(cty)) +
#' geom_density(aes(fill=factor(cyl)), alpha=0.8) +
#'   labs(title="Density plot",
#'        subtitle="City Mileage Grouped by Number of cylinders",
#'        caption="Source: mpg",
#'        x="City Mileage",
#'        fill="# Cylinders") +
#'   theme_asteroid_city()
#'
theme_grand_budapest <- function(grand_budapest_font = TRUE, ...) {
  font_family <- park_font(grand_budapest_font, "Limelight", family = "grand_budapest")

  park_theme(
    text = grand_budapest_theme_colors["text"],
    panel = grand_budapest_theme_colors["panel"],
    border = grand_budapest_theme_colors["border"],
    family = font_family
  ) + ggplot2::theme(...)
}

#' Wes Anderson Movies Inspired Color Scales
#'
#' @param ... Additional arguments to pass to `ggplot2::scale_[fill/color]_gradient()`
#'
#' @return a `ggplot2` scale object, to add to a plot with `+`
#'
#' @name scale_wes_anderson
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
#'   scale_color_grand_budapest()
#'
NULL

#' @rdname scale_wes_anderson
#' @export
#' @concept wes_anderson
scale_fill_grand_budapest <- function(...) {
  ggplot2::scale_fill_gradient(low = grand_budapest_theme_colors["light"], high = grand_budapest_theme_colors["dark"], ...)
}

#' @rdname scale_wes_anderson
#' @export
#' @concept wes_anderson
scale_color_grand_budapest <- function(...) {
  ggplot2::scale_color_gradient(low = grand_budapest_theme_colors["light"], high = grand_budapest_theme_colors["dark"], ...)
}


## theme_asteroid_city
#' Asteroid City Inspired Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept wes_anderson
#'
#' @examples
#' asteroid_city_theme_colors
#'
asteroid_city_theme_colors <- c(
  text    = "#F28A2E",
  panel   = '#FFE9C7',
  border  = '#A60303',
  lighter = '#90D3B2',
  light   = '#D9B471',
  medium  = '#03A696',
  dark    = '#3A403E'
)

#' @rdname theme_wes_anderson
#' @export
#' @concept wes_anderson
theme_asteroid_city <- function(asteroid_city_font = TRUE, ...) {
  font_family <- park_font(asteroid_city_font, "Bungee Shade", family = "asteroid_city")

  park_theme(
    text = asteroid_city_theme_colors["text"],
    panel = asteroid_city_theme_colors["panel"],
    border = asteroid_city_theme_colors["border"],
    family = font_family,
    legend.text = element_text(color = asteroid_city_theme_colors["dark"]),
    legend.title = element_text(color = asteroid_city_theme_colors["dark"])
  ) + ggplot2::theme(...)
}


#' @rdname scale_wes_anderson
#' @export
#' @concept wes_anderson
scale_fill_asteroid_city <- function(...) {
  ggplot2::scale_fill_gradient(low = asteroid_city_theme_colors["lighter"], high = asteroid_city_theme_colors["dark"], ...)
}

#' @rdname scale_wes_anderson
#' @export
#' @concept wes_anderson
scale_color_asteroid_city <- function(...) {
  ggplot2::scale_color_gradient(low = asteroid_city_theme_colors["lighter"], high = asteroid_city_theme_colors["dark"], ...)
}

## theme_french_dispatch
#' French Dispatch Inspired Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept wes_anderson
#'
#' @examples
#' french_dispatch_theme_colors
#'
french_dispatch_theme_colors <- c(
  text    = "#1F1F1D",
  panel   = '#F7EEDF',
  border  = '#F24535',
  lighter = '#8FBFBF',
  light   = '#9A9A9A',
  medium  = '#A68F4B',
  dark    = '#F28D35'
)

#' @rdname theme_wes_anderson
#' @export
#' @concept wes_anderson
theme_french_dispatch <- function(french_dispatch_font = TRUE, ...) {
  # bundled, because Google Fonts no longer lists this font
  font_family <- park_font(
    french_dispatch_font, "Montserrat Subrayada",
    family = "french_dispatch",
    local = c("MontserratSubrayada-Regular.ttf", "MontserratSubrayada-Bold.ttf")
  )

  park_theme(
    text = french_dispatch_theme_colors["text"],
    panel = french_dispatch_theme_colors["panel"],
    border = french_dispatch_theme_colors["border"],
    family = font_family,
    legend.text = element_text(color = french_dispatch_theme_colors["dark"]),
    legend.title = element_text(color = french_dispatch_theme_colors["dark"])
  ) + ggplot2::theme(...)
}

#' @rdname scale_wes_anderson
#' @export
#' @concept wes_anderson
scale_fill_french_dispatch <- function(...) {
  ggplot2::scale_fill_gradient(low = french_dispatch_theme_colors["light"], high = french_dispatch_theme_colors["dark"], ...)
}

#' @rdname scale_wes_anderson
#' @export
#' @concept wes_anderson
scale_color_french_dispatch <- function(...) {
  ggplot2::scale_color_gradient(low = french_dispatch_theme_colors["light"], high = french_dispatch_theme_colors["dark"], ...)
}

### theme_moonrise_kingdom
#' Moonrise Kingdom Inspired Theme Color Palette
#'
#' @format character vector of hex code strings
#' @export
#' @concept wes_anderson
#'
#' @examples
#' moonrise_kingdom_theme_colors
#'
moonrise_kingdom_theme_colors <- c(
  text    = "#C76734",
  panel   = '#F3EDD2',
  border  = '#F2D649',
  lighter = '#B8DEE2',
  light   = '#C9CD9B',
  medium  = '#F25D27',
  dark    = '#6C6548'
)

#' @rdname theme_wes_anderson
#' @export
#' @concept wes_anderson
theme_moonrise_kingdom <- function(moonrise_kingdom_font = TRUE, ...) {
  font_family <- park_font(moonrise_kingdom_font, "Lobster", family = "moonrise_kingdom")

  park_theme(
    text = moonrise_kingdom_theme_colors["text"],
    panel = moonrise_kingdom_theme_colors["panel"],
    border = moonrise_kingdom_theme_colors["border"],
    family = font_family,
    title_size = 16,
    legend.background = element_rect(fill = moonrise_kingdom_theme_colors["panel"], color = moonrise_kingdom_theme_colors["border"]),
    legend.text = element_text(color = moonrise_kingdom_theme_colors["text"]),
    legend.title = element_text(color = moonrise_kingdom_theme_colors["text"])
  ) + ggplot2::theme(...)
}

#' @rdname scale_wes_anderson
#' @export
#' @concept wes_anderson
scale_fill_moonrise_kingdom<- function(...) {
  ggplot2::scale_fill_gradient(low = moonrise_kingdom_theme_colors["light"], high = moonrise_kingdom_theme_colors["dark"], ...)
}

#' @rdname scale_wes_anderson
#' @export
#' @concept wes_anderson
scale_color_moonrise_kingdom <- function(...) {
  ggplot2::scale_color_gradient(low = moonrise_kingdom_theme_colors["light"], high = moonrise_kingdom_theme_colors["dark"], ...)
}

#' @rdname scale_wes_anderson
#' @export
scale_colour_grand_budapest <- scale_color_grand_budapest

#' @rdname scale_wes_anderson
#' @export
scale_colour_asteroid_city <- scale_color_asteroid_city

#' @rdname scale_wes_anderson
#' @export
scale_colour_french_dispatch <- scale_color_french_dispatch

#' @rdname scale_wes_anderson
#' @export
scale_colour_moonrise_kingdom <- scale_color_moonrise_kingdom
