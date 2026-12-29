## Submission

This is a new submission. ThemePark has not been on CRAN before.

## Test environments

* Local: Linux (x86_64), R 4.6.2
* GitHub Actions: Ubuntu (R-devel, R-release and R-oldrelease), macOS
  (R-release) and Windows (R-release)
* win-builder: Windows, R-devel

## R CMD check results

0 errors | 0 warnings | 1 note

* This is a new submission.

## Notes for the reviewer

* The themes use fonts from Google Fonts, downloaded through 'sysfonts' when a
  theme is first used. If a font can't be downloaded, the theme gives a warning
  and uses a standard font.
* The package bundles two fonts, Dune Rise and Montserrat Subrayada, in
  `inst/fonts`. Both are licensed under the SIL Open Font License 1.1. The
  license texts are in the same folder, and the copyright holders are listed in
  `Authors@R`.
