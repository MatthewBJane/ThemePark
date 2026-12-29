# Barbie Inspired Theme

Barbie Inspired Theme

## Usage

``` r
theme_barbie(barbie_font = TRUE, ...)
```

## Arguments

- barbie_font:

  should `theme_barbie` use the Google Font "Sansita Swashed"? Default
  is `TRUE`. If `FALSE`, or if the font can't be loaded, the default
  sans font is used.

- ...:

  additional arguments to pass to
  [`ggplot2::theme()`](https://ggplot2.tidyverse.org/reference/theme.html).
  These take priority over the settings of the theme.

## Value

a `ggplot2` theme object, to add to a plot with `+`

## Examples

``` r
library(ggplot2)

ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
  geom_smooth(method = 'lm') +
  geom_point() +
  labs(title = 'Barbie Scatter Plot') +
  theme_barbie()
#> `geom_smooth()` using formula = 'y ~ x'

```
