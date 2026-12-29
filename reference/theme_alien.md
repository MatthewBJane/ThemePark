# ALIEN Inspired Theme

ALIEN Inspired Theme

## Usage

``` r
theme_alien(alien_font = TRUE, ...)
```

## Arguments

- alien_font:

  should `theme_alien` use the Google Font "Archivo Black"? Default is
  `TRUE`. If `FALSE`, or if the font can't be loaded, the default sans
  font is used.

- ...:

  additional arguments to pass to
  [`ggplot2::theme()`](https://ggplot2.tidyverse.org/reference/theme.html).
  These take priority over the settings of the theme.

## Value

a `ggplot2` theme object, to add to a plot with `+`

## Examples

``` r
library(ggplot2)

ggplot(data = data.frame(x = rnorm(50, 0, 1), y = rnorm(50,0,1)), aes(x = x, y = y)) +
  geom_smooth(method = 'lm',
             color = alien_theme_colors["dark"],
             fill =  alien_theme_colors["light"]) +
 geom_point(color =  alien_theme_colors["medium"]) +
 labs(title = 'ALIEN Scatter Plot') +
 theme_alien()
#> `geom_smooth()` using formula = 'y ~ x'


ggplot(mpg, aes(cty)) +
geom_density(aes(fill=factor(cyl)), alpha=0.8) +
  labs(title="Density plot",
       subtitle="City Mileage Grouped by Number of cylinders",
       caption="Source: mpg",
       x="City Mileage",
       fill="# Cylinders") +
  theme_alien()

```
