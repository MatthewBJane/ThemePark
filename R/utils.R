# repeat discrete colors up to n times for a given palette pal
# removes names from pal if they have user-helpful names, but dev-annoying names
rot_pal <- function(pal) {
  pal <- unname(pal)
  function(n) {
    if (n <= length(pal)) {
      pal[seq_len(n)]
    } else {
      rep(pal, ceiling(n / length(pal)))[seq_len(n)]
    }
  }
}

# discrete color scale that repeats the colors of `pal` when it runs out.
# Missing values are grey, as in ggplot2's own scales, and not invisible.
park_discrete_scale <- function(aesthetics, pal, name = ggplot2::waiver(), ..., na.value = "grey50") {
  ggplot2::discrete_scale(aesthetics, palette = rot_pal(pal), name = name, ..., na.value = na.value)
}

# continuous color scale running between two colors of the theme, which
# users can replace with their own `low` and `high`
# `aesthetics` is "color" or "fill"
park_gradient <- function(aesthetics, from, to, ..., low = from, high = to) {
  scale <- switch(aesthetics,
    color = ggplot2::scale_color_gradient,
    fill = ggplot2::scale_fill_gradient
  )
  scale(..., low = low, high = high)
}

# the same, for a binned color scale
# `aesthetics` is "color" or "fill"
park_binned_scale <- function(aesthetics, from, to, name = ggplot2::waiver(), ...,
                              low = from, high = to, na.value = "grey50") {
  if (!requireNamespace("scales", quietly = TRUE)) {
    stop("This function requires the `scales` R package.", call. = FALSE)
  }
  ggplot2::binned_scale(
    aesthetics,
    palette = scales::colour_ramp(c(low, high)), name = name, ..., na.value = na.value
  )
}

#' Load a theme's font and get the font family to use
#'
#' Fonts come from Google Fonts, or from `inst/fonts/` when `local` is given.
#' If the font can't be loaded, for example with no internet connection, this
#' warns and falls back to "sans", so that the plot can still be drawn.
#'
#' @param use_font the theme's `XXXX_font` argument
#' @param name name of the font on Google Fonts
#' @param family family name to register the font under
#' @param local file name of a font in `inst/fonts/`, optionally followed by the
#'   file name of its bold version
#'
#' @return the font family, as a string
#' @noRd
park_font <- function(use_font, name, family = name, local = NULL) {
  if (!is.logical(use_font) || length(use_font) != 1 || is.na(use_font)) {
    stop("The font argument of a theme must be `TRUE` or `FALSE`.", call. = FALSE)
  }
  if (!use_font) {
    return("sans")
  }
  if (family %in% sysfonts::font_families()) {
    return(family)
  }
  tryCatch(
    {
      if (is.null(local)) {
        sysfonts::font_add_google(name = name, family = family)
      } else {
        files <- system.file("fonts", local, package = "ThemePark", mustWork = TRUE)
        # without a bold file, bold text uses the regular one
        sysfonts::font_add(family, regular = files[1], bold = if (length(files) > 1) files[2])
      }
      family
    },
    error = function(e) {
      warning(
        "Could not load the font '", name, "', so the default sans font is used instead. ",
        "Fonts from Google Fonts need an internet connection.\n",
        "Reason: ", conditionMessage(e),
        call. = FALSE
      )
      "sans"
    }
  )
}

#' The parts that all themes share
#'
#' Themes add their own elements through `...`. Add the user's own arguments
#' with `+ ggplot2::theme(...)` afterwards, so that they can override anything
#' set here.
#'
#' @param text,panel,border colors of the text, the panel and legend background,
#'   and the panel border and axis ticks
#' @param family font family from `park_font()`
#' @param ... more elements for `ggplot2::theme()`
#' @param background plot background color, or `NULL` to leave it unset
#' @param panel_outline outline color of the panel background, or `NULL`
#' @param axis_text axis text color, or `NULL` to leave it unset
#' @param title_size,axis_title_size,axis_text_size,text_size text sizes
#' @param border_width,tick_width line widths of the panel border and axis ticks
#'
#' @return a `ggplot2` `theme` object
#' @noRd
park_theme <- function(text, panel, border, family, ...,
                       background = NULL, panel_outline = NULL, axis_text = text,
                       title_size = 20, axis_title_size = 17, axis_text_size = 13,
                       text_size = NULL, border_width = 1.2, tick_width = 1) {
  base <- ggplot2::theme(
    text = element_text(color = text, family = family, size = text_size),
    title = element_text(size = title_size),
    panel.grid.minor = element_blank(),
    panel.grid.major = element_blank(),
    panel.background = element_rect(fill = panel, color = panel_outline),
    panel.border = element_rect(fill = NA, color = border, linewidth = border_width),
    axis.title = element_text(size = axis_title_size),
    axis.text = element_text(size = axis_text_size, color = axis_text),
    axis.ticks = element_line(color = border, linewidth = tick_width),
    legend.background = element_rect(fill = panel, color = NA)
  )
  if (!is.null(background)) {
    base <- base + ggplot2::theme(plot.background = element_rect(fill = background))
  }
  base + ggplot2::theme(...)
}

#' (Internal) Add a new theme to `theme_park`
#'
#' @param theme_name the theme name, the XXXX part of `theme_XXXX`
#' @param inspiration_name the name of the inspiring movie, show, or other pop culture
#' reference, such as "Barbie" or "Finding Nemo"
#' @param your_name Your name as a string
#' @param file_name the file name to use, default is `'theme_{theme_name}.R`
#'
#' @return path to new file, invisibly
#' @noRd
#'
#' @examples
#' new_theme_park_theme('thor', 'Thor', 'A. N. Author')
new_theme_park_theme <- function(theme_name, inspiration_name, your_name,
                                    file_name = paste0('theme_', theme_name, '.R')) {
  txt <- readLines(con = system.file('theme_template.R', package = 'ThemePark'))
  txt <- gsub(x = txt, pattern = 'XXXX Inspired', replacement = paste0(inspiration_name, ' Inspired'))
  txt <- gsub(x = txt, pattern = 'XXXX', replacement = theme_name)
  txt <- gsub(x = txt, pattern = 'YOUR NAME', replacement = your_name)
  txt <- gsub(x = txt, pattern = 'Date Created', replacement = Sys.Date())
  writeLines(txt, con = paste0('R/', file_name))
  invisible(paste0('R/', file_name))

}

#' Index of themes in ThemePark
#'
#' @format A data frame with one row per theme and two columns:
#' \describe{
#'   \item{`theme`}{name of the theme, the `XXXX` part of `theme_XXXX()`}
#'   \item{`creator`}{who created the theme}
#' }
#' @export
#'
#' @examples
#' themepark_themes
#'
themepark_themes <- as.data.frame(matrix(
  c(
    "barbie", "Matthew B. Jan\u00E9",
    "oppenheimer", "Matthew B. Jan\u00E9 & Toki Liam",
    "starwars", "Matthew B. Jan\u00E9",
    "zelda", "Alex Slavenko",
    "terminator", "Alex Slavenko",
    "spiderman", "Velu P.K. Immonen",
    "avatar", "Velu P.K. Immonen",
    "gryffindor", "Begum Ozemek",
    "hufflepuff", "Begum Ozemek",
    "ravenclaw", "Begum Ozemek",
    "slytherin", "Begum Ozemek",
    "futurama", "Tylor J. Harlow",
    "simpsons", "Tylor J. Harlow",
    "lordoftherings", "Ethan Milne",
    "gameofthrones", "Brennan Antone",
    "godfather", "Francisco Garre-Frutos",
    "nemo", "Christopher T. Kenny",
    "friends", "Alexis van Straaten",
    "alien", "Luke Pilling",
    "grand_budapest", "Ekaterina Kustova",
    "asteroid_city", "Ekaterina Kustova",
    "french_dispatch", "Ekaterina Kustova",
    "moonrise_kingdom", "Ekaterina Kustova",
    "elf", "Christopher T. Kenny",
    "snes", "Christopher T. Kenny",
    "dune", "Luke Pilling",
    "ttpd", "Ashley E. Mullan"
  ),
  ncol = 2, byrow = TRUE, dimnames = list(NULL, c("theme", "creator"))
))
