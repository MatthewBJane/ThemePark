test_that("a font that can't be loaded gives a warning and the sans font", {
  local_mocked_bindings(
    font_add_google = function(...) stop("no internet"),
    .package = "sysfonts"
  )
  expect_warning(
    family <- ThemePark:::park_font(TRUE, "Some Font", family = "not_loaded"),
    "Some Font.*no internet"
  )
  expect_identical(family, "sans")
})

test_that("no font is loaded when the font is turned off", {
  local_mocked_bindings(
    font_add_google = function(...) stop("should not be called"),
    .package = "sysfonts"
  )
  expect_identical(ThemePark:::park_font(FALSE, "Some Font", family = "not_loaded"), "sans")
})

test_that("the bundled fonts load without internet", {
  local_mocked_bindings(
    font_add_google = function(...) stop("should not be called"),
    .package = "sysfonts"
  )
  expect_no_warning(x <- theme_dune())
  expect_identical(x$text$family, "Dune_Rise")
  expect_no_warning(x <- theme_french_dispatch())
  expect_identical(x$text$family, "french_dispatch")
})

test_that("all Google Fonts load", {
  skip_on_cran()
  skip_if_offline("fonts.gstatic.com")
  for (name in setdiff(theme_names(), c("dune", "french_dispatch"))) {
    expect_no_warning(x <- theme_fun(name)())
    expect_false(identical(x$text$family, "sans"), label = name)
  }
})

test_that("a font argument that isn't TRUE or FALSE gives a clear error", {
  for (font in list(NULL, NA, "Lobster", c(TRUE, FALSE))) {
    expect_error(theme_barbie(font), "must be `TRUE` or `FALSE`")
  }
})
