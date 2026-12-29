# DUNE Inspired Color Scales

DUNE Inspired Color Scales

## Usage

``` r
scale_fill_dune(...)

scale_color_dune(...)

scale_fill_dune_discrete(...)

scale_color_dune_discrete(...)

scale_colour_dune(...)

scale_colour_dune_discrete(...)
```

## Arguments

- ...:

  Additional arguments to pass to
  `ggplot2::scale_[fill/color]_gradient()`, or to
  [`ggplot2::discrete_scale()`](https://ggplot2.tidyverse.org/reference/discrete_scale.html)
  for the `_discrete` scales, which have eight colors and reuse them
  when there are more levels

## Value

a `ggplot2` scale object, to add to a plot with `+`

## Examples

``` r
library(ggplot2)

ggplot(mpg) +
  geom_point(aes(y = class, x = hwy, color = cyl)) +
  labs(title="MPG by Vehicle Type",
       caption="Source: mpg",
       x = "Highway Mileage",
       color ="# Cylinders") +
  theme_dune() +
  scale_color_dune()


ggplot(mpg, aes(cty)) +
geom_density(aes(fill=factor(cyl)), alpha=0.8) +
  labs(title="Density plot",
       subtitle="Mileage Grouped by cylinders",
       caption="Source: mpg",
       x="City Mileage",
       fill="# Cylinders") +
  theme_dune()+
  scale_fill_dune_discrete()

```
