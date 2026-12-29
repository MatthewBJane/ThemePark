# ThemePark 0.1.0

First version prepared for CRAN.

## New themes

* `theme_elf()`, from the movie Elf, with matching scales and palette (@christopherkenny, #39).
* `theme_snes()`, from the Super Nintendo, with matching scales and palette (@christopherkenny, #40).
* `theme_dune()`, from the movie Dune, with matching scales (@lcpilling, #41).
* `theme_ttpd()`, from the album The Tortured Poets Department, with matching scales (@ashleymullan, #43).

## New features

* `theme_park()` picks a theme by name, such as `theme_park("Star Wars")`, or a surprise with `theme_park("random")`.
* `scale_color_park_d()` and `scale_fill_park_d()` give every theme a color scale for categories, and `park_palette()` returns the colors. The matching `_c` scales are for numbers.
* `scale_color_futurama()`, `scale_color_simpsons()` and their fill versions are new, so every theme now has its own color scales.
* `ggsave_park()` saves a plot with text in the right size. With `ggsave()`, the text comes out far too small.

## Bug fixes

* The two Oppenheimer scales were swapped. `scale_color_oppenheimer_flame()` now runs from yellow to red and `scale_color_oppenheimer_smoke()` from grey to black, and the fill versions match. Existing plots that use them will change color.
* Themes now warn and use a standard font when their font can't be downloaded, instead of stopping with an error.
* Arguments passed to a theme, such as `theme_barbie(axis.text = element_blank())`, now override the theme's own settings instead of causing an error. `theme_snes()` no longer ignores them.
* `theme_french_dispatch()` works again. Its font is no longer available from Google Fonts, so it is now included in the package.
* The color scales accept your own `low` and `high` colors instead of stopping with an error.
* `scale_color_dune_discrete()` and `scale_fill_dune_discrete()` work with more than eight categories.
* The `_d` and `_b` scales now draw missing values in grey instead of leaving them out, and accept a title as their first argument.
* A font argument that isn't `TRUE` or `FALSE`, such as `theme_barbie("Lobster")`, now gives a clear error.
* `theme_dune()` works without calling `library(ThemePark)` first.
* `theme_godfather()` facet labels are now readable.
* `theme_avatar()` and `theme_oppenheimer()` legend text is now readable.
* `themepark_themes` lists every theme.

## Other changes

* Every `scale_color_*()` function now has a `scale_colour_*()` alias.

## Documentation

* The README and website now show a preview of every theme.
* ThemePark has a new logo.
* The website has a new design, a getting started guide, a theme gallery and a guide to adding a theme.

# ThemePark 0.0.1

* Initial release, combining themes into a package
