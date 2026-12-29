# Terminator Inspired Color Scales

Terminator Inspired Color Scales

## Usage

``` r
scale_fill_terminator(...)

scale_color_terminator(...)

scale_colour_terminator(...)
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
  scale_color_terminator() +
  theme_terminator(terminator_font = TRUE)

```
