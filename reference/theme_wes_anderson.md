# Wes Anderson Movies Inspired Themes

Wes Anderson Movies Inspired Themes

## Usage

``` r
theme_grand_budapest(grand_budapest_font = TRUE, ...)

theme_asteroid_city(asteroid_city_font = TRUE, ...)

theme_french_dispatch(french_dispatch_font = TRUE, ...)

theme_moonrise_kingdom(moonrise_kingdom_font = TRUE, ...)
```

## Arguments

- grand_budapest_font:

  should `theme_grand_budapest` use the Google Font "Limelight"? Default
  is `TRUE`. If `FALSE`, or if the font can't be loaded, the default
  sans font is used.

- ...:

  additional arguments to pass to
  [`ggplot2::theme()`](https://ggplot2.tidyverse.org/reference/theme.html).
  These take priority over the settings of the theme.

- asteroid_city_font:

  should `theme_asteroid_city` use the Google Font "Bungee Shade"?
  Default is `TRUE`. If `FALSE`, or if the font can't be loaded, the
  default sans font is used.

- french_dispatch_font:

  should `theme_french_dispatch` use the bundled "Montserrat Subrayada"
  font? Default is `TRUE`. If `FALSE`, or if the font can't be loaded,
  the default sans font is used.

- moonrise_kingdom_font:

  should `theme_moonrise_kingdom` use the Google Font "Lobster"? Default
  is `TRUE`. If `FALSE`, or if the font can't be loaded, the default
  sans font is used.

## Value

a `ggplot2` theme object, to add to a plot with `+`

## Examples

``` r
library(ggplot2)

ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
  geom_smooth(method = 'lm', color = '#890000') +
  geom_point() +
  labs(title = 'Grand Budapest Scatter Plot') +
  theme_grand_budapest()
#> `geom_smooth()` using formula = 'y ~ x'


ggplot(mpg, aes(cty)) +
geom_density(aes(fill=factor(cyl)), alpha=0.8) +
  labs(title="Density plot",
       subtitle="City Mileage Grouped by Number of cylinders",
       caption="Source: mpg",
       x="City Mileage",
       fill="# Cylinders") +
  theme_asteroid_city()

```
