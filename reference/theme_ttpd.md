# TTPD Inspired Theme

TTPD Inspired Theme

## Usage

``` r
theme_ttpd(ttpd_font = TRUE, ...)
```

## Arguments

- ttpd_font:

  should `theme_ttpd` use the Google Font "Libre Caslon Text"? Default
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
  labs(title = 'TTPD Scatter Plot') +
  theme_ttpd()
#> `geom_smooth()` using formula = 'y ~ x'

```
