# Color scales for any theme

These take the name of a theme, and exist for every theme in the
package. Use the scales ending in `_d` for categories and those ending
in `_c` for numbers.

## Usage

``` r
scale_color_park_d(theme, ...)

scale_fill_park_d(theme, ...)

scale_color_park_c(theme, ...)

scale_fill_park_c(theme, ...)

scale_colour_park_d(theme, ...)

scale_colour_park_c(theme, ...)
```

## Arguments

- theme:

  name of a theme, as listed in
  [themepark_themes](https://matthewbjane.com/ThemePark/reference/themepark_themes.md).
  Capitals, spaces and punctuation don't matter.

- ...:

  Additional arguments to pass to
  [`ggplot2::discrete_scale()`](https://ggplot2.tidyverse.org/reference/discrete_scale.html)
  for `_d`, or `ggplot2::scale_[fill/color]_gradient()` for `_c`

## Value

a `ggplot2` scale object, to add to a plot with `+`

## Details

The `_d` scales use the colors of
[`park_palette()`](https://matthewbjane.com/ThemePark/reference/park_palette.md)
and repeat them when there are more categories than colors. The `_c`
scales are the same as the theme's own scale, such as
[`scale_color_barbie()`](https://matthewbjane.com/ThemePark/reference/scale_barbie.md).
For Oppenheimer, that is the flame scale.

## Examples

``` r
library(ggplot2)

ggplot(mpg, aes(class, fill = class)) +
  geom_bar() +
  theme_barbie() +
  scale_fill_park_d("barbie")


ggplot(mpg, aes(cty, hwy, color = displ)) +
  geom_point() +
  theme_simpsons() +
  scale_color_park_c("simpsons")

```
