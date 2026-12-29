# Get started with ThemePark

## Pick a theme

ThemePark themes work like any other ggplot2 theme: add one to the end
of a plot. `themepark_themes` lists every theme and who made it, and the
[theme gallery](https://matthewbjane.com/ThemePark/articles/gallery.md)
shows what each one looks like.

``` r

library(ggplot2)
library(ThemePark)

head(themepark_themes)
#>         theme                     creator
#> 1      barbie             Matthew B. Jané
#> 2 oppenheimer Matthew B. Jané & Toki Liam
#> 3    starwars             Matthew B. Jané
#> 4       zelda               Alex Slavenko
#> 5  terminator               Alex Slavenko
#> 6   spiderman           Velu P.K. Immonen
```

The theme function is `theme_` followed by the name in that list.

``` r

ggplot(mpg, aes(x = hwy)) +
  geom_density(
    fill = starwars_theme_colors["medium"],
    color = starwars_theme_colors["light"]
  ) +
  labs(title = "Star Wars", x = "Highway miles per gallon", y = "Density") +
  theme_starwars()
```

![Density plot of highway fuel economy with the Star Wars
theme.](ThemePark_files/figure-html/starwars-1.png)

## Use the theme’s colors

A theme changes the background, text and lines around your data. It
doesn’t color the data itself. For that, each theme has a set of named
colors that ends in `_theme_colors`.

``` r

gameofthrones_theme_colors
#> background       text      panel     border    lighter      light     medium 
#>  "#1f0700"  "#D7B257"  "#F2F3B8"  "#BD6D33"  "#F2F3B8"  "#DFCB69"  "#BD6D33" 
#>       dark 
#>  "#8C4522"
```

Nearly every set has `light`, `medium` and `dark`, which are meant for
your data.

``` r

ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_smooth(
    method = "lm", formula = y ~ x,
    color = gameofthrones_theme_colors["dark"],
    fill = gameofthrones_theme_colors["light"]
  ) +
  geom_point(color = gameofthrones_theme_colors["medium"]) +
  labs(
    title = "Game of Thrones",
    x = "Engine size (liters)",
    y = "Highway miles per gallon"
  ) +
  theme_gameofthrones()
```

![Scatter plot of engine size against highway fuel economy with a linear
trend, with the Game of Thrones
theme.](ThemePark_files/figure-html/gameofthrones-1.png)

You can also mix colors from one theme with the look of another.

``` r

ggplot(mpg, aes(x = cty)) +
  geom_density(fill = barbie_theme_colors["medium"]) +
  labs(title = "Barbie visits Westeros", x = "City miles per gallon", y = "Density") +
  theme_gameofthrones()
```

![Density plot filled with Barbie pink on a Game of Thrones
background.](ThemePark_files/figure-html/mix-1.png)

## Use the color scales

When color or fill shows a variable, use a scale. Most themes have a
continuous scale named after the theme, such as
[`scale_color_barbie()`](https://matthewbjane.com/ThemePark/reference/scale_barbie.md)
and
[`scale_fill_barbie()`](https://matthewbjane.com/ThemePark/reference/scale_barbie.md).

``` r

ggplot(mpg, aes(x = displ, y = hwy, color = cyl)) +
  geom_point(size = 2) +
  labs(
    title = "A continuous scale",
    x = "Engine size (liters)", y = "Highway miles per gallon", color = "Cylinders"
  ) +
  scale_color_barbie() +
  theme_barbie()
```

![Scatter plot of engine size against highway fuel economy, colored by
number of cylinders with the Barbie
scale.](ThemePark_files/figure-html/continuous-1.png)

The Elf, Finding Nemo, Friends and Super Nintendo themes have three
versions of each scale. The ending tells you which kind of data it is
for:

- `_c` for continuous data, such as
  [`scale_fill_nemo_c()`](https://matthewbjane.com/ThemePark/reference/scale_nemo.md)
- `_b` for continuous data grouped into bins, such as
  [`scale_fill_nemo_b()`](https://matthewbjane.com/ThemePark/reference/scale_nemo.md)
- `_d` for categories, such as
  [`scale_fill_nemo_d()`](https://matthewbjane.com/ThemePark/reference/scale_nemo.md)

``` r

ggplot(mpg, aes(x = cty, fill = factor(cyl))) +
  geom_density(alpha = 0.8) +
  labs(
    title = "A discrete scale",
    x = "City miles per gallon", y = "Density", fill = "Cylinders"
  ) +
  scale_fill_friends_d() +
  theme_friends()
```

![Overlapping density plots of city fuel economy, filled by number of
cylinders with the Friends discrete
scale.](ThemePark_files/figure-html/discrete-1.png)

Dune also has a scale for categories,
[`scale_fill_dune_discrete()`](https://matthewbjane.com/ThemePark/reference/scale_dune.md).

## Adjust a theme

Add [`theme()`](https://ggplot2.tidyverse.org/reference/theme.html)
after a ThemePark theme to change any part of it. You can also pass the
same settings to the theme function, such as
`theme_alien(legend.position = "bottom")`.

``` r

ggplot(mpg, aes(x = displ, y = hwy, color = cyl)) +
  geom_point(size = 2) +
  labs(
    title = "Legend at the bottom",
    x = "Engine size (liters)", y = "Highway miles per gallon", color = "Cylinders"
  ) +
  scale_color_alien() +
  theme_alien() +
  theme(legend.position = "bottom")
```

![Scatter plot with the Alien theme and the legend moved to the
bottom.](ThemePark_files/figure-html/adjust-1.png)

## Fonts

Most themes use a font from [Google Fonts](https://fonts.google.com). It
is downloaded the first time you use the theme in an R session, so you
need an internet connection. If the download fails, the theme gives a
warning and uses a standard font. The fonts for Dune and The French
Dispatch are included in the package.

To always use a standard font, set the theme’s `_font` argument to
`FALSE`.

``` r

ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point(color = barbie_theme_colors["medium"]) +
  labs(title = "Barbie without the font", x = "Engine size (liters)", y = "Highway miles per gallon") +
  theme_barbie(barbie_font = FALSE)
```

![Scatter plot with the Barbie theme and a standard
font.](ThemePark_files/figure-html/nofont-1.png)

## Save a plot

ThemePark draws text with the
[showtext](https://cran.r-project.org/package=showtext) package.
showtext assumes 96 dots per inch, so text looks too small in an image
saved at a higher resolution. Set the resolution in showtext to match
before you save:

``` r

showtext::showtext_opts(dpi = 300)
ggsave("plot.png", width = 7, height = 4.5, dpi = 300)
```
