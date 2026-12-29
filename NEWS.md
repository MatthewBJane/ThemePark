# ThemePark (development version)

## New themes

* `theme_elf()`, from the movie Elf, with matching scales and palette (@christopherkenny, #39).
* `theme_snes()`, from the Super Nintendo, with matching scales and palette (@christopherkenny, #40).
* `theme_dune()`, from the movie Dune, with matching scales (@lcpilling, #41).
* `theme_ttpd()`, from the album The Tortured Poets Department, with matching scales (@ashleymullan, #43).

## Bug fixes

* The two Oppenheimer scales were swapped. `scale_color_oppenheimer_flame()` now runs from yellow to red and `scale_color_oppenheimer_smoke()` from grey to black, and the fill versions match. Existing plots that use them will change color.
* Themes now warn and use a standard font when their font can't be downloaded, instead of stopping with an error.
* Arguments passed to a theme, such as `theme_barbie(axis.text = element_blank())`, now override the theme's own settings instead of causing an error. `theme_snes()` no longer ignores them.
* `theme_french_dispatch()` works again. Its font is no longer available from Google Fonts, so it is now included in the package.
* `theme_dune()` works without calling `library(ThemePark)` first.
* `theme_godfather()` facet labels are now readable.
* `themepark_themes` lists every theme.

## Other changes

* Every `scale_color_*()` function now has a `scale_colour_*()` alias.

## Documentation

* The README and website now show a preview of every theme.
* ThemePark has a new logo.
* The website has a new design, a getting started guide, a theme gallery and a guide to adding a theme.

# ThemePark 0.0.1

* Initial release, combining themes into a package
