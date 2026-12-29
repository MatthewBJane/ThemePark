# Save a plot with text in the right size

With
[`ggplot2::ggsave()`](https://ggplot2.tidyverse.org/reference/ggsave.html),
the text of a ThemePark plot comes out far too small, because the
showtext package that draws the fonts assumes 96 dots per inch and
[`ggsave()`](https://ggplot2.tidyverse.org/reference/ggsave.html) uses
300. `ggsave_park()` works like
[`ggsave()`](https://ggplot2.tidyverse.org/reference/ggsave.html), but
tells showtext the right resolution while it saves.

## Usage

``` r
ggsave_park(filename, plot = ggplot2::last_plot(), ..., dpi = 300)
```

## Arguments

- filename:

  file name to create, such as `"plot.png"`

- plot:

  plot to save. Default is the last plot displayed.

- ...:

  other arguments to pass to
  [`ggplot2::ggsave()`](https://ggplot2.tidyverse.org/reference/ggsave.html),
  such as `width` and `height`

- dpi:

  resolution in dots per inch, or one of `"retina"` (320),
  `"print"` (300) and `"screen"` (72)

## Value

the file name, invisibly

## Examples

``` r
library(ggplot2)

p <- ggplot(barbie_box_office, aes(date, daily / 1e6)) +
  geom_line() +
  labs(title = "Barbie box office", y = "Million USD") +
  theme_barbie()

file <- tempfile(fileext = ".png")
ggsave_park(file, p, width = 6, height = 4)
```
