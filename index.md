# ThemePark

ThemePark

Fun ggplot2 themes from the movies, shows, games and music you love.
Each one has its own colors and font.

[See the themes](https://matthewbjane.com/ThemePark/articles/gallery.md)
[Get started](https://matthewbjane.com/ThemePark/articles/ThemePark.md)

![Example plot with the Star Wars theme](home/starwars.png)![Example
plot with the Barbie theme](home/barbie.png)![Example plot with the
Finding Nemo theme](home/nemo.png)

## Add a theme in one line

Install ThemePark from GitHub:

``` r

# install.packages("remotes")
remotes::install_github("MatthewBJane/ThemePark")
```

Then add a theme to any ggplot:

``` r

library(ggplot2)
library(ThemePark)

ggplot(barbie_box_office, aes(day, daily / 1e6)) +
  geom_point(color = barbie_theme_colors["medium"]) +
  labs(
    title = "Barbie at the box office",
    x = "Days since release",
    y = "Million USD"
  ) +
  theme_barbie()
```

![Scatter plot of Barbie's daily box office takings with the Barbie
theme](home/example.png)

Most fonts are downloaded from Google Fonts the first time you use a
theme. The [getting started
guide](https://matthewbjane.com/ThemePark/articles/ThemePark.md) covers
fonts, colors, scales and saving plots.

## Pick a ride

[![Example plot with the Legend of Zelda
theme](home/zelda.png)`theme_zelda()`](https://matthewbjane.com/ThemePark/reference/theme_zelda.md)
[![Example plot with the Alien
theme](home/alien.png)`theme_alien()`](https://matthewbjane.com/ThemePark/reference/theme_alien.md)
[![Example plot with the Grand Budapest Hotel
theme](home/grand_budapest.png)`theme_grand_budapest()`](https://matthewbjane.com/ThemePark/reference/theme_wes_anderson.md)
[![Example plot with the Simpsons
theme](home/simpsons.png)`theme_simpsons()`](https://matthewbjane.com/ThemePark/reference/theme_simpsons.md)
[![Example plot with the Game of Thrones
theme](home/gameofthrones.png)`theme_gameofthrones()`](https://matthewbjane.com/ThemePark/reference/theme_gameofthrones.md)
[![Example plot with the Dune
theme](home/dune.png)`theme_dune()`](https://matthewbjane.com/ThemePark/reference/theme_dune.md)

[See the full
gallery](https://matthewbjane.com/ThemePark/articles/gallery.md)

## Build your own

ThemePark grows through themes that people send in. If your favorite
movie, show or game is missing, the [guide to adding a
theme](https://matthewbjane.com/ThemePark/articles/contributing.md)
walks you through it.
