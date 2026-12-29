scale_names <- function(pattern) {
  grep(pattern, getNamespaceExports("ThemePark"), value = TRUE)
}

test_that("fill, color and colour scales come in sets", {
  color <- scale_names("^scale_color_")
  expect_setequal(sub("_color_", "_fill_", color), scale_names("^scale_fill_"))
  expect_setequal(sub("_color_", "_colour_", color), scale_names("^scale_colour_"))
  for (name in color) {
    colour <- sub("_color_", "_colour_", name)
    expect_identical(getExportedValue("ThemePark", colour), getExportedValue("ThemePark", name))
  }
})

test_that("every scale maps data to colors", {
  skip_if_not_installed("scales") # for the binned scales
  # the scale_*_park_*() scales need a theme name, see test-park.R
  for (name in setdiff(scale_names("^scale_"), scale_names("_park_[cd]$"))) {
    scale <- getExportedValue("ThemePark", name)(name = "A title")
    expect_s3_class(scale, "Scale")
    expect_identical(scale$aesthetics, if (grepl("_fill_", name)) "fill" else "colour")
    expect_identical(scale$name, "A title")
    discrete <- grepl("_(d|discrete)$", name)
    x <- if (discrete) letters[1:4] else c(0, 3, 6, 10)
    scale$train(x)
    colors <- unname(scale$map(x))
    expect_no_error(grDevices::col2rgb(colors))
    expect_length(unique(colors), 4)
  }
})

test_that("discrete palettes repeat when there are more levels than colors", {
  pal <- ThemePark:::rot_pal(c(a = "red", b = "blue"))
  expect_identical(pal(1), "red")
  expect_identical(pal(5), c("red", "blue", "red", "blue", "red"))
})

test_that("the Oppenheimer flame scales are fiery and the smoke scales are grey", {
  ends <- function(scale) {
    scale$train(c(0, 1))
    toupper(unname(scale$map(c(0, 1))))
  }
  expect_identical(ends(scale_color_oppenheimer_flame()), c("#FDC232", "#FD4B32"))
  expect_identical(ends(scale_fill_oppenheimer_flame()), c("#FDC232", "#FD4B32"))
  expect_identical(ends(scale_color_oppenheimer_smoke()), c("#6B6B6B", "#000000"))
  expect_identical(ends(scale_fill_oppenheimer_smoke()), c("#6B6B6B", "#000000"))
})

test_that("`low` and `high` can be replaced", {
  for (name in grep("_(d|discrete)$", scale_names("^scale_(color|fill)_"), value = TRUE, invert = TRUE)) {
    fun <- getExportedValue("ThemePark", name)
    if (grepl("_park_c$", name)) fun <- function(...) getExportedValue("ThemePark", name)("barbie", ...)
    scale <- fun("A title", low = "#FF0000", high = "#0000FF")
    expect_identical(scale$name, "A title")
    if (grepl("_b$", name)) next # binned scales map to the middle of each bin
    scale$train(c(0, 1))
    expect_identical(toupper(unname(scale$map(c(0, 1)))), c("#FF0000", "#0000FF"))
  }
})

test_that("the Dune discrete scales work with more than eight levels", {
  scale <- scale_fill_dune_discrete()
  scale$train(letters[1:10])
  expect_false(anyNA(scale$map(letters[1:10])))
})

test_that("discrete scales take a title first and draw missing values", {
  for (name in setdiff(scale_names("_(d|discrete)$"), scale_names("_park_d$"))) {
    scale <- getExportedValue("ThemePark", name)("A title")
    expect_identical(scale$name, "A title")
    scale$train(c("a", "b"))
    expect_identical(scale$map(NA), "grey50")
  }
  expect_identical(scale_fill_park_d("barbie", "A title")$name, "A title")
})
