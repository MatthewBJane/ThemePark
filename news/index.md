# Changelog

## ThemePark (development version)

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
- [`theme_dune()`](https://matthewbjane.com/ThemePark/reference/theme_dune.md)
  works without calling
  [`library(ThemePark)`](https://matthewbjane.com/ThemePark/) first.
- [`theme_godfather()`](https://matthewbjane.com/ThemePark/reference/theme_godfather.md)
  facet labels are now readable.
- `themepark_themes` lists every theme.

### Other changes

- Every `scale_color_*()` function now has a `scale_colour_*()` alias.

### Documentation

- The README and website now show a preview of every theme.
- The website has a new design, a getting started guide, a theme gallery
  and a guide to adding a theme.

## ThemePark 0.0.1

- Initial release, combining themes into a package
