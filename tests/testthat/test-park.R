test_that("theme_park() finds every theme by name", {
  for (name in setdiff(theme_names(), "friends")) { # friends shuffles its colors
    expect_equal(theme_park(name, font = FALSE), theme_fun(name)(FALSE))
  }
  expect_s3_class(theme_park("friends", font = FALSE), "theme")
})

test_that("theme names can be typed loosely", {
  expect_equal(theme_park("Star Wars", FALSE), theme_starwars(FALSE))
  expect_equal(theme_park("grand-budapest", FALSE), theme_grand_budapest(FALSE))
  expect_equal(theme_park("theme_barbie", FALSE), theme_barbie(FALSE))
})

test_that("unknown theme names give a helpful error", {
  expect_error(theme_park("barbi"), 'Did you mean "barbie"')
  expect_error(theme_park("the matrix"), "themepark_themes")
  for (bad in list(NULL, NA_character_, 1, c("barbie", "alien"))) {
    expect_error(theme_park(bad), "name of one theme")
  }
})

test_that("theme_park() passes on extra arguments", {
  expect_identical(theme_park("alien", FALSE, legend.position = "top")$legend.position, "top")
})

test_that("a random theme says which one it is", {
  expect_message(x <- theme_park("random", font = FALSE), "Using theme_")
  expect_s3_class(x, "theme")
})

test_that("park_palette() returns the number of colors asked for", {
  for (name in theme_names()) {
    expect_no_error(grDevices::col2rgb(park_palette(name)))
    expect_length(park_palette(name, 12), 12)
  }
  expect_identical(park_palette("nemo"), unname(nemo_palette))
  expect_identical(park_palette("barbie", 2), park_palette("barbie")[1:2])
  expect_error(park_palette("barbie", "two"), "single number")
})

test_that("palette colors are easy to tell apart, also from the panel", {
  lab <- function(colors) {
    grDevices::convertColor(t(grDevices::col2rgb(colors)) / 255, from = "sRGB", to = "Lab")
  }
  # the other palettes are older than this rule
  for (name in names(ThemePark:::park_palettes)) {
    panel <- theme_fun(name)(FALSE)$panel.background$fill
    distances <- stats::dist(lab(c(park_palette(name), panel)))
    expect_gt(min(distances), 18, label = paste("smallest color difference in", name))
  }
})

test_that("the park scales work for every theme", {
  for (name in theme_names()) {
    for (aesthetic in c("color", "fill")) {
      d <- getExportedValue("ThemePark", paste0("scale_", aesthetic, "_park_d"))(name, name = "A title")
      d$train(letters[1:12])
      expect_identical(d$map(letters[1:12]), park_palette(name, 12))
      expect_identical(d$name, "A title")
      expect_identical(d$aesthetics, if (aesthetic == "fill") "fill" else "colour")
      c <- getExportedValue("ThemePark", paste0("scale_", aesthetic, "_park_c"))(name)
      c$train(c(0, 1))
      expect_length(unique(c$map(c(0, 1))), 2)
    }
  }
})

test_that("ggsave_park() sets the text resolution and puts it back", {
  before <- showtext::showtext_opts()$dpi
  seen <- NULL
  local_mocked_bindings(
    ggsave = function(filename, plot, ..., dpi) {
      seen <<- c(showtext::showtext_opts()$dpi, dpi)
      invisible(filename)
    },
    .package = "ggplot2"
  )
  ggsave_park("plot.png", example_plot())
  expect_equal(seen, c(300, 300))
  ggsave_park("plot.png", example_plot(), dpi = "retina")
  expect_equal(seen, c(320, 320))
  expect_equal(showtext::showtext_opts()$dpi, before)
  expect_error(ggsave_park("plot.png", example_plot(), dpi = "huge"), "positive number")
})

test_that("ggsave_park() writes a file", {
  file <- tempfile(fileext = ".png")
  on.exit(unlink(file))
  ggsave_park(file, example_plot() + theme_barbie(FALSE), width = 4, height = 3, dpi = 72)
  expect_gt(file.size(file), 0)
})
