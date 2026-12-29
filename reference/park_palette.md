# Colors of a theme for categories

Colors of a theme for categories

## Usage

``` r
park_palette(theme, n = NULL)
```

## Arguments

- theme:

  name of a theme, as listed in
  [themepark_themes](https://matthewbjane.com/ThemePark/reference/themepark_themes.md).
  Capitals, spaces and punctuation don't matter.

- n:

  number of colors. Default is all the colors of the palette. If `n` is
  larger than that, the colors repeat.

## Value

a character vector of hex code strings

## See also

[`scale_color_park_d()`](https://matthewbjane.com/ThemePark/reference/scale_park.md)
to use the colors in a plot

## Examples

``` r
park_palette("barbie")
#> [1] "#D74EA2" "#3FB8D4" "#F5B72E" "#7A3E9D" "#F2785C" "#8C1D5B"
park_palette("starwars", n = 3)
#> [1] "#F1E81F" "#4FA8E8" "#E5383B"
```
