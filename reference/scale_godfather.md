# Godfather Inspired Color Scales

Godfather Inspired Color Scales

## Usage

``` r
scale_fill_godfather(...)

scale_color_godfather(...)

scale_colour_godfather(...)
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
  scale_color_godfather() +
  theme_godfather(godfather_font = TRUE)

```
