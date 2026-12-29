# Oppenheimer Inspired Color Scales

The `_flame` scales run from yellow to red, and the `_smoke` scales from
grey to black.

## Usage

``` r
scale_fill_oppenheimer_flame(...)

scale_color_oppenheimer_flame(...)

scale_fill_oppenheimer_smoke(...)

scale_color_oppenheimer_smoke(...)

scale_colour_oppenheimer_smoke(...)

scale_colour_oppenheimer_flame(...)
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
  scale_color_oppenheimer_flame()


ggplot(mpg) +
  geom_point(aes(y = class, x = hwy, color = cyl)) +
  labs(title="MPG by Vehicle Type",
       caption="Source: mpg",
       x = "Highway Mileage",
       color ="# Cylinders") +
  scale_color_oppenheimer_smoke()

```
