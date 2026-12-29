# Changelog

## ThemePark 0.1.0

First version prepared for CRAN.

### New themes

- [`theme_elf()`](https://matthewbjane.com/ThemePark/reference/theme_elf.md),
  from the movie Elf, with matching scales and palette
  ([@christopherkenny](https://github.com/christopherkenny),
  [\#39](https://github.com/MatthewBJane/ThemePark/issues/39)).
- [`theme_snes()`](https://matthewbjane.com/ThemePark/reference/theme_snes.md),
  from the Super Nintendo, with matching scales and palette
  ([@christopherkenny](https://github.com/christopherkenny),
  [\#40](https://github.com/MatthewBJane/ThemePark/issues/40)).
- [`theme_dune()`](https://matthewbjane.com/ThemePark/reference/theme_dune.md),
  from the movie Dune, with matching scales
  ([@lcpilling](https://github.com/lcpilling),
  [\#41](https://github.com/MatthewBJane/ThemePark/issues/41)).
- [`theme_ttpd()`](https://matthewbjane.com/ThemePark/reference/theme_ttpd.md),
  from the album The Tortured Poets Department, with matching scales
  ([@ashleymullan](https://github.com/ashleymullan),
  [\#43](https://github.com/MatthewBJane/ThemePark/issues/43)).

### New features

- [`theme_park()`](https://matthewbjane.com/ThemePark/reference/theme_park.md)
  picks a theme by name, such as `theme_park("Star Wars")`, or a
  surprise with `theme_park("random")`.
- [`scale_color_park_d()`](https://matthewbjane.com/ThemePark/reference/scale_park.md)
  and
  [`scale_fill_park_d()`](https://matthewbjane.com/ThemePark/reference/scale_park.md)
  give every theme a color scale for categories, and
  [`park_palette()`](https://matthewbjane.com/ThemePark/reference/park_palette.md)
  returns the colors. The matching `_c` scales are for numbers.
- [`scale_color_futurama()`](https://matthewbjane.com/ThemePark/reference/scale_futurama.md),
  [`scale_color_simpsons()`](https://matthewbjane.com/ThemePark/reference/scale_simpsons.md)
  and their fill versions are new, so every theme now has its own color
  scales.
- [`ggsave_park()`](https://matthewbjane.com/ThemePark/reference/ggsave_park.md)
  saves a plot with text in the right size. With
  [`ggsave()`](https://ggplot2.tidyverse.org/reference/ggsave.html), the
  text comes out far too small.

### Bug fixes

- The two Oppenheimer scales were swapped.
  [`scale_color_oppenheimer_flame()`](https://matthewbjane.com/ThemePark/reference/scale_oppenheimer.md)
  now runs from yellow to red and
  [`scale_color_oppenheimer_smoke()`](https://matthewbjane.com/ThemePark/reference/scale_oppenheimer.md)
  from grey to black, and the fill versions match. Existing plots that
  use them will change color.
- Themes now warn and use a standard font when their font can’t be
  downloaded, instead of stopping with an error.
- Arguments passed to a theme, such as
  `theme_barbie(axis.text = element_blank())`, now override the theme’s
  own settings instead of causing an error.
  [`theme_snes()`](https://matthewbjane.com/ThemePark/reference/theme_snes.md)
  no longer ignores them.
- [`theme_french_dispatch()`](https://matthewbjane.com/ThemePark/reference/theme_wes_anderson.md)
  works again. Its font is no longer available from Google Fonts, so it
  is now included in the package.
- The color scales accept your own `low` and `high` colors instead of
  stopping with an error.
- [`scale_color_dune_discrete()`](https://matthewbjane.com/ThemePark/reference/scale_dune.md)
  and
  [`scale_fill_dune_discrete()`](https://matthewbjane.com/ThemePark/reference/scale_dune.md)
  work with more than eight categories.
- The `_d` and `_b` scales now draw missing values in grey instead of
  leaving them out, and accept a title as their first argument.
- A font argument that isn’t `TRUE` or `FALSE`, such as
  `theme_barbie("Lobster")`, now gives a clear error.
- [`theme_dune()`](https://matthewbjane.com/ThemePark/reference/theme_dune.md)
  works without calling
  [`library(ThemePark)`](https://matthewbjane.com/ThemePark/) first.
- [`theme_godfather()`](https://matthewbjane.com/ThemePark/reference/theme_godfather.md)
  facet labels are now readable.
- [`theme_avatar()`](https://matthewbjane.com/ThemePark/reference/theme_avatar.md)
  and
  [`theme_oppenheimer()`](https://matthewbjane.com/ThemePark/reference/theme_oppenheimer.md)
  legend text is now readable.
- `themepark_themes` lists every theme.

### Other changes

- Every `scale_color_*()` function now has a `scale_colour_*()` alias.

### Documentation

- The README and website now show a preview of every theme.
- ThemePark has a new logo.
- The website has a new design, a getting started guide, a theme gallery
  and a guide to adding a theme.

## ThemePark 0.0.1

- Initial release, combining themes into a package
