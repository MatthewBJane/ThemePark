# Lord of the Rings Inspired Theme

Lord of the Rings Inspired Theme

## Usage

``` r
theme_lordoftherings(lordoftherings_font = TRUE, ...)
```

## Arguments

- lordoftherings_font:

  should `theme_lordoftherings` use the Google Font "MedievalSharp"?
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
  labs(title = 'Lord of the Rings Scatter Plot') +
  theme_lordoftherings()
#> `geom_smooth()` using formula = 'y ~ x'


ggplot(mpg, aes(cty)) +
geom_density(aes(fill=factor(cyl)), alpha=0.8) +
  labs(title="Density plot",
       subtitle="City Mileage Grouped by Number of cylinders",
       caption="Source: mpg",
       x="City Mileage",
       fill="# Cylinders") +
  theme_lordoftherings()

```
