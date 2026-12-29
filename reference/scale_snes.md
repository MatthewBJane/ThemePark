# Super Nintendo Inspired Color Scales

Super Nintendo Inspired Color Scales

## Usage

``` r
scale_color_snes_c(...)

scale_fill_snes_c(...)

scale_color_snes_b(...)

scale_fill_snes_b(...)

scale_color_snes_d(...)

scale_fill_snes_d(...)

scale_colour_snes_d(...)

scale_colour_snes_c(...)

scale_colour_snes_b(...)
```

## Arguments

- ...:

  Additional arguments to pass to
  [`ggplot2::binned_scale()`](https://ggplot2.tidyverse.org/reference/binned_scale.html)
  for `_b`, `ggplot2::scale_[fill/color]_gradient()` for `_c`, or
  [`ggplot2::discrete_scale()`](https://ggplot2.tidyverse.org/reference/discrete_scale.html)
  for `_d`

## Value

a `ggplot2` scale object, to add to a plot with `+`

## Details

Scales ending in `_b` are binned and those ending in `_c` are
continuous, both for numeric variables. Scales ending in `_d` are
discrete, for categorical variables, and reuse colors when there are
more levels than colors.

## Examples

``` r
library(ggplot2)

ggplot(mpg, aes(cty)) +
  geom_density(aes(fill=factor(cyl)), alpha=0.8) +
  labs(title="Density plot",
       subtitle="City Mileage Grouped by Number of cylinders",
       caption="Source: mpg",
       x="City Mileage",
       fill="# Cylinders") +
  facet_wrap(~(hwy > 29)) +
  theme_snes() +
  scale_fill_snes_d()


ggplot(mpg) +
  geom_point(aes(x = cty, y  = hwy, color = year)) +
  labs(title = 'Mileage comparisons',
    x = 'City Mileage', y = 'Highway Mileage', color = 'Year') +
  theme_snes() +
  scale_color_snes_c()

```
