# TTPD Inspired Color Scales

TTPD Inspired Color Scales

## Usage

``` r
scale_fill_ttpd(...)

scale_color_ttpd(...)

scale_colour_ttpd(...)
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
  scale_color_ttpd()

```
