# ALIEN Inspired Color Scales

ALIEN Inspired Color Scales

## Usage

``` r
scale_fill_alien(...)

scale_color_alien(...)

scale_colour_alien(...)
```

## Arguments

- ...:

  Additional arguments to pass to
  `ggplot2::scale_[fill/color]_gradient()`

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
  theme_alien() +
  scale_color_alien() +
  facet_grid(. ~ class)

```
