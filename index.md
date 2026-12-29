# ThemePark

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

![Scatter plot of Barbie's daily box office takings with a smoothed
trend line, drawn in pinks with the Barbie
theme.](reference/figures/README-barbie-1.png)

Most themes also have matching color and fill scales.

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

![Overlapping density plots of city fuel economy, filled by number of
cylinders with the Finding Nemo theme and
scale.](reference/figures/README-nemo-1.png)

Most fonts are downloaded from Google Fonts the first time you use a
theme in an R session. If you are offline, the theme gives a warning and
uses a standard font. To always use a standard font, turn the custom
font off, for example with `theme_barbie(barbie_font = FALSE)`.

The [getting started
guide](https://matthewbjane.com/ThemePark/articles/ThemePark.html)
covers scales, fonts and saving plots.

## Themes

`themepark_themes` lists the themes from within R. The [theme
gallery](https://matthewbjane.com/ThemePark/articles/gallery.html) shows
larger previews and the colors in each theme.

[TABLE]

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

> Jané, M. B., Pilling, L. C., & Kenny, C. T. (2023). ThemePark: Themes
> for ggplot2 from Popular Culture. R package.
> <https://github.com/MatthewBJane/ThemePark>

``` bibtex
@Manual{ThemePark,
  title = {{ThemePark}: Themes for ggplot2 from Popular Culture},
  author = {Matthew B. Jané and Luke C. Pilling and Christopher T. Kenny},
  year = {2023},
  note = {R package},
  url = {https://github.com/MatthewBJane/ThemePark},
}
```
