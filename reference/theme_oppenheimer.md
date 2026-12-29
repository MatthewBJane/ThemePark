# Oppenheimer Inspired Theme

Oppenheimer Inspired Theme

## Usage

``` r
theme_oppenheimer(oppenheimer_font = TRUE, ...)
```

## Arguments

- oppenheimer_font:

  should `theme_oppenheimer` use the Google Font "IM Fell English"?
  Default is `TRUE`. If `FALSE`, or if the font can't be loaded, the
  default sans font is used.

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
  labs(title = 'Oppenheimer Scatter Plot') +
  theme_oppenheimer()
#> `geom_smooth()` using formula = 'y ~ x'


ggplot(mpg, aes(cty)) +
geom_density(aes(fill=factor(cyl)), alpha=0.8) +
  labs(title="Density plot",
       subtitle="City Mileage Grouped by Number of cylinders",
       caption="Source: mpg",
       x="City Mileage",
       fill="# Cylinders") +
  theme_oppenheimer()

```
