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
  for (name in scale_names("^scale_")) {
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
