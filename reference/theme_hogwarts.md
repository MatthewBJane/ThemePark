# Harry Potter Inspired Themes

Harry Potter Inspired Themes

## Usage

``` r
theme_gryffindor(gryffindor_font = TRUE, ...)

theme_ravenclaw(ravenclaw_font = TRUE, ...)

theme_hufflepuff(hufflepuff_font = TRUE, ...)

theme_slytherin(slytherin_font = TRUE, ...)
```

## Arguments

- gryffindor_font:

  should `theme_gryffindor` use the Google Font "Henny Penny"? Default
  is `TRUE`. If `FALSE`, or if the font can't be loaded, the default
  sans font is used.

- ...:

  additional arguments to pass to
  [`ggplot2::theme()`](https://ggplot2.tidyverse.org/reference/theme.html).
  These take priority over the settings of the theme.

- ravenclaw_font:

  should `theme_ravenclaw` use the Google Font "Henny Penny"? Default is
  `TRUE`. If `FALSE`, or if the font can't be loaded, the default sans
  font is used.

- hufflepuff_font:

  should `theme_hufflepuff` use the Google Font "Henny Penny"? Default
  is `TRUE`. If `FALSE`, or if the font can't be loaded, the default
  sans font is used.

- slytherin_font:

  should `theme_slytherin` use the Google Font "Henny Penny"? Default is
  `TRUE`. If `FALSE`, or if the font can't be loaded, the default sans
  font is used.

## Value

a `ggplot2` theme object, to add to a plot with `+`

## Examples

``` r
library(ggplot2)

ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
  geom_smooth(method = 'lm', color = '#890000') +
  geom_point() +
  labs(title = 'Gryffindor Scatter Plot') +
  theme_gryffindor()
#> `geom_smooth()` using formula = 'y ~ x'


ggplot(mpg, aes(cty)) +
geom_density(aes(fill=factor(cyl)), alpha=0.8) +
  labs(title="Density plot",
       subtitle="City Mileage Grouped by Number of cylinders",
       caption="Source: mpg",
       x="City Mileage",
       fill="# Cylinders") +
  theme_ravenclaw()

```
