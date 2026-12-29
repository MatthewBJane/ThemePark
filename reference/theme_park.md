# Pick a theme by name

`theme_park("barbie")` is the same as
[`theme_barbie()`](https://matthewbjane.com/ThemePark/reference/theme_barbie.md).
It is handy for trying out several themes in a loop, or for getting a
surprise with `theme_park("random")`.

## Usage

``` r
theme_park(theme, font = TRUE, ...)
```

## Arguments

- theme:

  name of a theme, as listed in
  [themepark_themes](https://matthewbjane.com/ThemePark/reference/themepark_themes.md),
  or `"random"` for a random one. Capitals, spaces and punctuation don't
  matter, so `"Star Wars"` works too.

- font:

  should the theme use its own font? Default is `TRUE`. If `FALSE`, or
  if the font can't be loaded, the default sans font is used.

- ...:

  additional arguments to pass to
  [`ggplot2::theme()`](https://ggplot2.tidyverse.org/reference/theme.html).
  These take priority over the settings of the theme.

## Value

a `ggplot2` theme object, to add to a plot with `+`

## Examples

``` r
library(ggplot2)

p <- ggplot(mpg, aes(cty, hwy, color = drv)) +
  geom_point() +
  labs(title = "City and highway mileage")

p + theme_park("Star Wars") + scale_color_park_d("Star Wars")


p + theme_park("random", font = FALSE)
#> Using theme_spiderman()

```
