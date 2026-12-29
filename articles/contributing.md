# Add your own theme

New themes are welcome, whether they come from a movie, a show, a video
game or anything else in popular culture. This guide shows how to add
one with a pull request. If you don’t use Git, edit the [theme
template](https://github.com/MatthewBJane/ThemePark/blob/main/inst/theme_template.R)
and send it to <matthewbjane@gmail.com>.

## 1. Get the code

[Fork ThemePark](https://github.com/MatthewBJane/ThemePark/fork) on
GitHub, clone your fork, and open the project in R. Install the tools
you need:

``` r

install.packages("devtools")
devtools::install_dev_deps()
```

## 2. Create the theme file

From the package folder, run this with your own details. The first
argument is the short name used in the code, the second is the full name
of the movie, show or game, and the third is your name.

``` r

devtools::load_all()
new_theme_park_theme("jaws", "Jaws", "Your Name")
```

This creates `R/theme_jaws.R`, which already has a theme, a set of
colors and color scales to edit.

## 3. Make it yours

In the new file:

1.  Delete the first line, which describes the template.
2.  Change the colors. Keep the names `light`, `medium` and `dark`,
    because people use them for their data. Check that all three show up
    against `panel`.
3.  Replace `GOOGLE FONT NAME` with the name of a font from [Google
    Fonts](https://fonts.google.com).
4.  Adjust the settings in the theme function until it looks right.

Run `devtools::load_all()` after each change, and try the theme on a
plot.

## 4. Add it to the lists

- In `R/utils.R`, add the theme and your name to `themepark_themes`.
- In `data-raw/theme_gallery.R`, add a row to `gallery`. This puts your
  theme in the README and the website gallery.
- In `_pkgdown.yml`, add a section for the theme, using the same
  `has_concept()` name as in your theme file.
- In `NEWS.md`, add a line about the new theme.

You don’t need to write tests, because the existing ones cover every
exported theme and scale.

## 5. Check it and open a pull request

``` r

devtools::document()
devtools::install()
source("data-raw/theme_gallery.R") # defines the preview plot
preview_theme("jaws", "Jaws")      # shows your theme as it will appear in the gallery
devtools::check()
```

To refresh the README, run `Rscript data-raw/theme_gallery.R` in a
terminal, and then `devtools::build_readme()`.

When the check passes, push your changes and open a pull request.
Include a picture of a plot that uses your theme.
