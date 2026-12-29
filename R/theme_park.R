#' Pick a theme by name
#'
#' `theme_park("barbie")` is the same as [theme_barbie()]. It is handy for trying
#' out several themes in a loop, or for getting a surprise with
#' `theme_park("random")`.
#'
#' @param theme name of a theme, as listed in [themepark_themes], or `"random"`
#'   for a random one. Capitals, spaces and punctuation don't matter, so
#'   `"Star Wars"` works too.
#' @param font should the theme use its own font? Default is `TRUE`. If `FALSE`,
#'   or if the font can't be loaded, the default sans font is used.
#' @param ... additional arguments to pass to `ggplot2::theme()`. These take
#'   priority over the settings of the theme.
#'
#' @return a `ggplot2` theme object, to add to a plot with `+`
#' @export
#' @concept park
#'
#' @examples
#' library(ggplot2)
#'
#' p <- ggplot(mpg, aes(cty, hwy, color = drv)) +
#'   geom_point() +
#'   labs(title = "City and highway mileage")
#'
#' p + theme_park("Star Wars") + scale_color_park_d("Star Wars")
#'
#' p + theme_park("random", font = FALSE)
#'
theme_park <- function(theme, font = TRUE, ...) {
  if (identical(theme, "random")) {
    theme <- sample(themepark_themes$theme, 1)
    message("Using theme_", theme, "()")
  }
  park_get("theme_", match_park_theme(theme))(font, ...)
}

#' Colors of a theme for categories
#'
#' @param theme name of a theme, as listed in [themepark_themes]. Capitals,
#'   spaces and punctuation don't matter.
#' @param n number of colors. Default is all the colors of the palette. If `n` is
#'   larger than that, the colors repeat.
#'
#' @return a character vector of hex code strings
#' @seealso [scale_color_park_d()] to use the colors in a plot
#' @export
#' @concept park
#'
#' @examples
#' park_palette("barbie")
#' park_palette("starwars", n = 3)
#'
park_palette <- function(theme, n = NULL) {
  theme <- match_park_theme(theme)
  pal <- if (theme %in% names(park_palettes)) {
    park_palettes[[theme]]
  } else if (theme == "dune") {
    dune_theme_colors_discrete
  } else {
    park_get(theme, "_palette")
  }
  pal <- unname(pal)
  if (is.null(n)) {
    return(pal)
  }
  if (!is.numeric(n) || length(n) != 1 || is.na(n) || n < 0) {
    stop("`n` must be a single number, 0 or larger.", call. = FALSE)
  }
  rot_pal(pal)(n)
}

#' Color scales for any theme
#'
#' These take the name of a theme, and exist for every theme in the package. Use
#' the scales ending in `_d` for categories and those ending in `_c` for numbers.
#'
#' @param theme name of a theme, as listed in [themepark_themes]. Capitals,
#'   spaces and punctuation don't matter.
#' @param ... Additional arguments to pass to `ggplot2::discrete_scale()` for
#'   `_d`, or `ggplot2::scale_[fill/color]_gradient()` for `_c`
#'
#' @details
#' The `_d` scales use the colors of [park_palette()] and repeat them when there
#' are more categories than colors. The `_c` scales are the same as the theme's own
#' scale, such as [scale_color_barbie()]. For Oppenheimer, that is the flame scale.
#'
#' @return a `ggplot2` scale object, to add to a plot with `+`
#'
#' @rdname scale_park
#' @export
#' @concept park
#'
#' @examples
#' library(ggplot2)
#'
#' ggplot(mpg, aes(class, fill = class)) +
#'   geom_bar() +
#'   theme_barbie() +
#'   scale_fill_park_d("barbie")
#'
#' ggplot(mpg, aes(cty, hwy, color = displ)) +
#'   geom_point() +
#'   theme_simpsons() +
#'   scale_color_park_c("simpsons")
#'
scale_color_park_d <- function(theme, ...) {
  park_discrete_scale("color", park_palette(theme), ...)
}

#' @rdname scale_park
#' @export
#' @concept park
scale_fill_park_d <- function(theme, ...) {
  park_discrete_scale("fill", park_palette(theme), ...)
}

#' @rdname scale_park
#' @export
#' @concept park
scale_color_park_c <- function(theme, ...) {
  park_continuous("color", theme)(...)
}

#' @rdname scale_park
#' @export
#' @concept park
scale_fill_park_c <- function(theme, ...) {
  park_continuous("fill", theme)(...)
}

#' @rdname scale_park
#' @export
#' @concept park
scale_colour_park_d <- scale_color_park_d

#' @rdname scale_park
#' @export
#' @concept park
scale_colour_park_c <- scale_color_park_c

# the theme's own continuous scale function
park_continuous <- function(aesthetics, theme) {
  name <- paste0("scale_", aesthetics, "_", match_park_theme(theme))
  for (suffix in c("", "_c", "_flame")) {
    if (exists(paste0(name, suffix), envir = topenv(), inherits = FALSE)) {
      return(park_get(name, suffix))
    }
  }
  stop("No scale called `", name, "()`.", call. = FALSE)
}

# get an object of this package by the parts of its name
park_get <- function(...) {
  get(paste0(...), envir = topenv(), inherits = FALSE)
}

# turn what the user typed into a name from `themepark_themes`
match_park_theme <- function(theme) {
  if (!is.character(theme) || length(theme) != 1 || is.na(theme)) {
    stop("`theme` must be the name of one theme, such as \"barbie\".", call. = FALSE)
  }
  known <- themepark_themes$theme
  simplify <- function(x) gsub("[^a-z0-9]", "", tolower(x))
  typed <- sub("^theme", "", simplify(theme))
  found <- match(typed, simplify(known))
  if (!is.na(found)) {
    return(known[found])
  }
  distance <- utils::adist(typed, simplify(known))[1, ]
  hint <- if (min(distance) <= 2) {
    paste0("Did you mean \"", known[which.min(distance)], "\"?")
  } else {
    "See `themepark_themes` for the available themes."
  }
  stop("There is no theme called \"", theme, "\". ", hint, call. = FALSE)
}

# Colors for categories, for the themes that have no `XXXX_palette` of their own.
# The tests check that they differ enough from each other and from the panel.
park_palettes <- list(
  barbie           = c("#D74EA2", "#3FB8D4", "#F5B72E", "#7A3E9D", "#F2785C", "#8C1D5B"),
  oppenheimer      = c("#FD8532", "#FDC232", "#E8E2D6", "#C93A24", "#9A9A9A", "#8C5A3C"),
  starwars         = c("#F1E81F", "#4FA8E8", "#E5383B", "#5FD35F", "#FFFFFF", "#A56BE0"),
  terminator       = c("#D31A38", "#F69697", "#FFFFFF", "#7F8C99", "#5FB3D9", "#E8862E"),
  spiderman        = c("#333399", "#FEFEFE", "#101010", "#6FB7E8", "#F7C948", "#F2B5A7"),
  avatar           = c("#5AACCF", "#EFFC93", "#4FE0C0", "#B48CF0", "#F58FB0", "#FFFFFF"),
  gryffindor       = c("#890000", "#FFF6E0", "#1A1A1A", "#E2491B", "#7D5A3C", "#5C7FA3"),
  hufflepuff       = c("#38302C", "#E0A100", "#9C5A1A", "#8A8178", "#C9471F", "#5F7F4F"),
  ravenclaw        = c("#5C8FD6", "#C98F4E", "#F2F2F2", "#8A8F99", "#3FC1C0", "#E8D28A"),
  slytherin        = c("#1A472A", "#F0F0F0", "#3FA05A", "#000000", "#5D5D5D", "#D8E04A"),
  futurama         = c("#E74C3C", "#1E8449", "#F4D03F", "#6C3FA0", "#2C7FB8", "#F08A24"),
  simpsons         = c("#3498DB", "#E0433A", "#1E8449", "#FDFEFE", "#9C5B01", "#1C2833"),
  lordoftherings   = c("#34684F", "#AB8D59", "#7A2E1D", "#6BB49E", "#020203", "#5B6C8F"),
  gameofthrones    = c("#8C4522", "#3F6C8F", "#D99A1F", "#1F0700", "#7F8C7A", "#B3261E"),
  godfather        = c("#D3CFC3", "#B02A17", "#D98E32", "#7D7668", "#7A9E87", "#F2E3A0"),
  alien            = c("#76D52F", "#F0F0F0", "#2F9E8F", "#E8C547", "#8A9A86", "#3E7D1A"),
  grand_budapest   = c("#A46B71", "#638BA6", "#EFB4BC", "#6B2D5C", "#C0392B", "#D9A441"),
  asteroid_city    = c("#03A696", "#F28A2E", "#A60303", "#3A403E", "#8FB7D9", "#A88B3A"),
  french_dispatch  = c("#F24535", "#8FBFBF", "#A68F4B", "#1F1F1D", "#4F6D8F", "#F2A93B"),
  moonrise_kingdom = c("#F25D27", "#6C6548", "#7FBAC4", "#E3B81F", "#8B2E16", "#A3A86B"),
  ttpd             = c("#302721", "#A08C78", "#8C3B3B", "#6B7F8C", "#C2A14D", "#7A6A8A")
)
