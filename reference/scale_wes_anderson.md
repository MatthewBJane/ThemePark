# Wes Anderson Movies Inspired Color Scales

Wes Anderson Movies Inspired Color Scales

## Usage

``` r
scale_fill_grand_budapest(...)

scale_color_grand_budapest(...)

scale_fill_asteroid_city(...)

scale_color_asteroid_city(...)

scale_fill_french_dispatch(...)

scale_color_french_dispatch(...)

scale_fill_moonrise_kingdom(...)

scale_color_moonrise_kingdom(...)

scale_colour_grand_budapest(...)

scale_colour_asteroid_city(...)

scale_colour_french_dispatch(...)

scale_colour_moonrise_kingdom(...)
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
  scale_color_grand_budapest()

```
