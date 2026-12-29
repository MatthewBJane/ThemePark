
<!-- README.md is generated from README.Rmd. Please edit that file -->

# ThemePark <img src="man/figures/logo.png" align="right" height="139" alt="ThemePark hex logo" />

<!-- badges: start -->

[![R-CMD-check](https://github.com/MatthewBJane/ThemePark/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/MatthewBJane/ThemePark/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

Welcome to the Theme Park! ThemePark is an R package of fun
[ggplot2](https://ggplot2.tidyverse.org) themes from popular culture. It
has 27 themes from movies, TV shows, video games and music, each with
its own colors and font.

## Installation

You can install the development version of ThemePark from
[GitHub](https://github.com/MatthewBJane/ThemePark) with:

``` r
# install.packages("remotes")
remotes::install_github("MatthewBJane/ThemePark")
```

## Usage

Add a theme to any ggplot. Each theme comes with a set of named colors,
such as `barbie_theme_colors`, that you can use for points, lines and
fills. This example uses the `barbie_box_office` data that is included
in the package.

``` r
library(ggplot2)
library(ThemePark)

ggplot(barbie_box_office, aes(x = day, y = daily / 1e6)) +
  geom_smooth(
    method = "loess", formula = y ~ x,
    color = barbie_theme_colors["dark"],
    fill = barbie_theme_colors["light"]
  ) +
  geom_point(color = barbie_theme_colors["medium"]) +
  labs(
    title = "Barbie at the box office",
    x = "Days since release",
    y = "Daily takings (million USD)",
    caption = "Source: www.boxofficemojo.com"
  ) +
  theme_barbie()
```

<img src="man/figures/README-barbie-1.png" alt="Scatter plot of Barbie's daily box office takings with a smoothed trend line, drawn in pinks with the Barbie theme." width="80%" />

Every theme also has matching color and fill scales.

``` r
ggplot(mpg, aes(x = cty, fill = factor(cyl))) +
  geom_density(alpha = 0.8) +
  labs(
    title = "Fuel economy under the sea",
    x = "City miles per gallon",
    y = "Density",
    fill = "Cylinders"
  ) +
  scale_fill_nemo_d() +
  theme_nemo()
```

<img src="man/figures/README-nemo-1.png" alt="Overlapping density plots of city fuel economy, filled by number of cylinders with the Finding Nemo theme and scale." width="80%" />

Most fonts are downloaded from Google Fonts the first time you use a
theme in an R session. If you are offline, the theme gives a warning and
uses a standard font. To always use a standard font, turn the custom
font off, for example with `theme_barbie(barbie_font = FALSE)`.

The [getting started
guide](https://matthewbjane.com/ThemePark/articles/ThemePark.html)
covers scales, fonts and saving plots.

## Tools for every theme

`theme_park()` picks a theme by name, and `scale_fill_park_d()` and
`scale_color_park_d()` color categories to match. `ggsave_park()` saves
the plot with text in the right size, which `ggsave()` doesn’t.

``` r
ggplot(mpg, aes(y = drv, fill = drv)) +
  geom_bar(show.legend = FALSE) +
  scale_fill_park_d("starwars") +
  theme_park("starwars")

ggsave_park("cars.png", width = 7, height = 4.5)
```

## Themes

`themepark_themes` lists the themes from within R. The [theme
gallery](https://matthewbjane.com/ThemePark/articles/gallery.html) shows
larger previews and the colors in each theme.

<table>

<tr>

<td align="center" width="33%">

<img src="man/figures/gallery/alien.png" alt="Example plot with the Alien theme" width="100%"><br><strong>Alien</strong><br><code>theme_alien()</code><br>by
Luke Pilling
</td>

<td align="center" width="33%">

<img src="man/figures/gallery/avatar.png" alt="Example plot with the Avatar theme" width="100%"><br><strong>Avatar</strong><br><code>theme_avatar()</code><br>by
Velu P.K. Immonen
</td>

<td align="center" width="33%">

<img src="man/figures/gallery/barbie.png" alt="Example plot with the Barbie theme" width="100%"><br><strong>Barbie</strong><br><code>theme_barbie()</code><br>by
Matthew B. Jané
</td>

</tr>

<tr>

<td align="center" width="33%">

<img src="man/figures/gallery/dune.png" alt="Example plot with the Dune theme" width="100%"><br><strong>Dune</strong><br><code>theme_dune()</code><br>by
Luke Pilling
</td>

<td align="center" width="33%">

<img src="man/figures/gallery/elf.png" alt="Example plot with the Elf theme" width="100%"><br><strong>Elf</strong><br><code>theme_elf()</code><br>by
Christopher T. Kenny
</td>

<td align="center" width="33%">

<img src="man/figures/gallery/nemo.png" alt="Example plot with the Finding Nemo theme" width="100%"><br><strong>Finding
Nemo</strong><br><code>theme_nemo()</code><br>by Christopher T. Kenny
</td>

</tr>

<tr>

<td align="center" width="33%">

<img src="man/figures/gallery/godfather.png" alt="Example plot with the The Godfather theme" width="100%"><br><strong>The
Godfather</strong><br><code>theme_godfather()</code><br>by Francisco
Garre-Frutos
</td>

<td align="center" width="33%">

<img src="man/figures/gallery/lordoftherings.png" alt="Example plot with the The Lord of the Rings theme" width="100%"><br><strong>The
Lord of the Rings</strong><br><code>theme_lordoftherings()</code><br>by
Ethan Milne
</td>

<td align="center" width="33%">

<img src="man/figures/gallery/oppenheimer.png" alt="Example plot with the Oppenheimer theme" width="100%"><br><strong>Oppenheimer</strong><br><code>theme_oppenheimer()</code><br>by
Matthew B. Jané & Toki Liam
</td>

</tr>

<tr>

<td align="center" width="33%">

<img src="man/figures/gallery/spiderman.png" alt="Example plot with the Spider-Man theme" width="100%"><br><strong>Spider-Man</strong><br><code>theme_spiderman()</code><br>by
Velu P.K. Immonen
</td>

<td align="center" width="33%">

<img src="man/figures/gallery/starwars.png" alt="Example plot with the Star Wars theme" width="100%"><br><strong>Star
Wars</strong><br><code>theme_starwars()</code><br>by Matthew B. Jané
</td>

<td align="center" width="33%">

<img src="man/figures/gallery/terminator.png" alt="Example plot with the Terminator theme" width="100%"><br><strong>Terminator</strong><br><code>theme_terminator()</code><br>by
Alex Slavenko
</td>

</tr>

<tr>

<td align="center" width="33%">

<img src="man/figures/gallery/gryffindor.png" alt="Example plot with the Gryffindor theme" width="100%"><br><strong>Gryffindor</strong><br><code>theme_gryffindor()</code><br>by
Begum Ozemek
</td>

<td align="center" width="33%">

<img src="man/figures/gallery/hufflepuff.png" alt="Example plot with the Hufflepuff theme" width="100%"><br><strong>Hufflepuff</strong><br><code>theme_hufflepuff()</code><br>by
Begum Ozemek
</td>

<td align="center" width="33%">

<img src="man/figures/gallery/ravenclaw.png" alt="Example plot with the Ravenclaw theme" width="100%"><br><strong>Ravenclaw</strong><br><code>theme_ravenclaw()</code><br>by
Begum Ozemek
</td>

</tr>

<tr>

<td align="center" width="33%">

<img src="man/figures/gallery/slytherin.png" alt="Example plot with the Slytherin theme" width="100%"><br><strong>Slytherin</strong><br><code>theme_slytherin()</code><br>by
Begum Ozemek
</td>

<td align="center" width="33%">

<img src="man/figures/gallery/asteroid_city.png" alt="Example plot with the Asteroid City theme" width="100%"><br><strong>Asteroid
City</strong><br><code>theme_asteroid_city()</code><br>by Ekaterina
Kustova
</td>

<td align="center" width="33%">

<img src="man/figures/gallery/french_dispatch.png" alt="Example plot with the The French Dispatch theme" width="100%"><br><strong>The
French Dispatch</strong><br><code>theme_french_dispatch()</code><br>by
Ekaterina Kustova
</td>

</tr>

<tr>

<td align="center" width="33%">

<img src="man/figures/gallery/grand_budapest.png" alt="Example plot with the The Grand Budapest Hotel theme" width="100%"><br><strong>The
Grand Budapest
Hotel</strong><br><code>theme_grand_budapest()</code><br>by Ekaterina
Kustova
</td>

<td align="center" width="33%">

<img src="man/figures/gallery/moonrise_kingdom.png" alt="Example plot with the Moonrise Kingdom theme" width="100%"><br><strong>Moonrise
Kingdom</strong><br><code>theme_moonrise_kingdom()</code><br>by
Ekaterina Kustova
</td>

<td align="center" width="33%">

<img src="man/figures/gallery/friends.png" alt="Example plot with the Friends theme" width="100%"><br><strong>Friends</strong><br><code>theme_friends()</code><br>by
Alexis van Straaten
</td>

</tr>

<tr>

<td align="center" width="33%">

<img src="man/figures/gallery/futurama.png" alt="Example plot with the Futurama theme" width="100%"><br><strong>Futurama</strong><br><code>theme_futurama()</code><br>by
Tylor J. Harlow
</td>

<td align="center" width="33%">

<img src="man/figures/gallery/gameofthrones.png" alt="Example plot with the Game of Thrones theme" width="100%"><br><strong>Game
of Thrones</strong><br><code>theme_gameofthrones()</code><br>by Brennan
Antone
</td>

<td align="center" width="33%">

<img src="man/figures/gallery/simpsons.png" alt="Example plot with the The Simpsons theme" width="100%"><br><strong>The
Simpsons</strong><br><code>theme_simpsons()</code><br>by Tylor J. Harlow
</td>

</tr>

<tr>

<td align="center" width="33%">

<img src="man/figures/gallery/snes.png" alt="Example plot with the Super Nintendo theme" width="100%"><br><strong>Super
Nintendo</strong><br><code>theme_snes()</code><br>by Christopher T.
Kenny
</td>

<td align="center" width="33%">

<img src="man/figures/gallery/zelda.png" alt="Example plot with the The Legend of Zelda theme" width="100%"><br><strong>The
Legend of Zelda</strong><br><code>theme_zelda()</code><br>by Alex
Slavenko
</td>

<td align="center" width="33%">

<img src="man/figures/gallery/ttpd.png" alt="Example plot with the The Tortured Poets Department theme" width="100%"><br><strong>The
Tortured Poets Department</strong><br><code>theme_ttpd()</code><br>by
Ashley E. Mullan
</td>

</tr>

</table>

## Submit a theme

Please help grow this package by submitting a theme for a movie, show,
video game or anything else in popular culture. The [guide to adding a
theme](https://matthewbjane.com/ThemePark/articles/contributing.html)
walks through the steps. You can open a [pull
request](https://github.com/MatthewBJane/ThemePark/pulls), or edit the
[theme
template](https://github.com/MatthewBJane/ThemePark/blob/main/inst/theme_template.R)
and send it to <matthewbjane@gmail.com>. I will review it and add it or
respond with suggested edits. Have fun with it!

## Citation

If you use ThemePark in your work, please cite it:

> Jané, M. B., Pilling, L. C., & Kenny, C. T. (2026). ThemePark: Themes
> for ggplot2 from Popular Culture. R package.
> <https://github.com/MatthewBJane/ThemePark>

``` bibtex
@Manual{ThemePark,
  title = {{ThemePark}: Themes for ggplot2 from Popular Culture},
  author = {Matthew B. Jané and Luke C. Pilling and Christopher T. Kenny},
  year = {2026},
  note = {R package},
  url = {https://github.com/MatthewBJane/ThemePark},
}
```
