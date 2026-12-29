# Theme gallery: the list of themes shown in the README and on the website, and
# the plot used to preview each one.
#
# README.Rmd and vignettes/articles/gallery.Rmd both source this file, so a new
# theme only needs a new row in `gallery`. To refresh the README previews in
# man/figures/gallery/ after adding or changing a theme, install the package and
# run this from the package root:
#
#   Rscript data-raw/theme_gallery.R

gallery <- read.csv(strip.white = TRUE, text = "
theme,            title,                          group,       creator
alien,            Alien,                          Movies,      Luke Pilling
avatar,           Avatar,                         Movies,      Velu P.K. Immonen
barbie,           Barbie,                         Movies,      Matthew B. Jané
dune,             Dune,                           Movies,      Luke Pilling
elf,              Elf,                            Movies,      Christopher T. Kenny
nemo,             Finding Nemo,                   Movies,      Christopher T. Kenny
godfather,        The Godfather,                  Movies,      Francisco Garre-Frutos
lordoftherings,   The Lord of the Rings,          Movies,      Ethan Milne
oppenheimer,      Oppenheimer,                    Movies,      Matthew B. Jané & Toki Liam
spiderman,        Spider-Man,                     Movies,      Velu P.K. Immonen
starwars,         Star Wars,                      Movies,      Matthew B. Jané
terminator,       Terminator,                     Movies,      Alex Slavenko
gryffindor,       Gryffindor,                     Harry Potter, Begum Ozemek
hufflepuff,       Hufflepuff,                     Harry Potter, Begum Ozemek
ravenclaw,        Ravenclaw,                      Harry Potter, Begum Ozemek
slytherin,        Slytherin,                      Harry Potter, Begum Ozemek
asteroid_city,    Asteroid City,                  Wes Anderson, Ekaterina Kustova
french_dispatch,  The French Dispatch,            Wes Anderson, Ekaterina Kustova
grand_budapest,   The Grand Budapest Hotel,       Wes Anderson, Ekaterina Kustova
moonrise_kingdom, Moonrise Kingdom,               Wes Anderson, Ekaterina Kustova
friends,          Friends,                        TV,          Alexis van Straaten
futurama,         Futurama,                       TV,          Tylor J. Harlow
gameofthrones,    Game of Thrones,                TV,          Brennan Antone
simpsons,         The Simpsons,                   TV,          Tylor J. Harlow
snes,             Super Nintendo,                 Video games, Christopher T. Kenny
zelda,            The Legend of Zelda,            Video games, Alex Slavenko
ttpd,             The Tortured Poets Department,  Music,       Ashley E. Mullan
")

# Look up an exported object, such as theme_barbie() or barbie_theme_colors
from_themepark <- function(...) {
  getExportedValue("ThemePark", paste0(...))
}

# The same plot for every theme, drawn in colors from that theme's palette
preview_theme <- function(theme, title) {
  colors <- unlist(from_themepark(theme, "_theme_colors"))
  # Names of the palette colors to use. Most themes read well with the defaults,
  # but a few have a panel that hides them.
  use <- switch(theme,
    avatar      = c(point = "point", line = "light", band = "light"),
    elf         = c(point = "background", line = "text", band = "lighter"),
    oppenheimer = c(point = "coolflame", line = "hotflame", band = "flame"),
    spiderman   = c(point = "white", line = "blue", band = "white"),
    terminator  = c(point = "point", line = "light", band = "light"),
    c(point = "medium", line = "dark", band = "light")
  )
  box_office <- ThemePark::barbie_box_office
  box_office$daily <- box_office$daily / 1e6

  ggplot2::ggplot(box_office, ggplot2::aes(day, daily)) +
    ggplot2::geom_smooth(
      method = "loess", formula = y ~ x,
      color = colors[[use[["line"]]]], fill = colors[[use[["band"]]]]
    ) +
    ggplot2::geom_point(color = colors[[use[["point"]]]], size = 2) +
    ggplot2::labs(title = title, x = "Days since release", y = "Million USD") +
    from_themepark("theme_", theme)()
}

# Write the README previews when run as a script, but not when sourced
if (sys.nframe() == 0L) {
  library(ThemePark)
  dir <- "man/figures/gallery"
  dir.create(dir, recursive = TRUE, showWarnings = FALSE)
  showtext::showtext_opts(dpi = 100)
  for (i in seq_len(nrow(gallery))) {
    ggplot2::ggsave(
      file.path(dir, paste0(gallery$theme[i], ".png")),
      preview_theme(gallery$theme[i], gallery$title[i]),
      width = 6, height = 4, dpi = 100
    )
  }
}
