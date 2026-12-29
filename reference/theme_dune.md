# DUNE Inspired Theme

DUNE Inspired Theme

## Usage

``` r
theme_dune(dune_font = TRUE, ...)
```

## Arguments

- dune_font:

  should `theme_dune` use the bundled "Dune Rise" font? Default is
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
              color = dune_theme_colors["dark"],
              fill =  dune_theme_colors["light"]) +
 geom_point(color =  dune_theme_colors["medium"]) +
 labs(title = 'DUNE Scatter Plot') +
 theme_dune()
#> `geom_smooth()` using formula = 'y ~ x'


ggplot(mpg, aes(cty)) +
geom_density(aes(fill=factor(cyl)), alpha=0.8) +
  labs(title="Density plot",
       subtitle="Mileage Grouped by cylinders",
       caption="Source: mpg",
       x="City Mileage",
       fill="# Cylinders") +
  theme_dune()+
  scale_fill_dune_discrete()

```
