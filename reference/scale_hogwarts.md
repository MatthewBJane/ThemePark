# Harry Potter Inspired Color Scales

Harry Potter Inspired Color Scales

## Usage

``` r
scale_fill_gryffindor(...)

scale_color_gryffindor(...)

scale_fill_ravenclaw(...)

scale_color_ravenclaw(...)

scale_fill_hufflepuff(...)

scale_color_hufflepuff(...)

scale_fill_slytherin(...)

scale_color_slytherin(...)

scale_colour_gryffindor(...)

scale_colour_ravenclaw(...)

scale_colour_hufflepuff(...)

scale_colour_slytherin(...)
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
  scale_color_gryffindor()

```
