test_that("the index lists every theme", {
  expect_setequal(themepark_themes$theme, theme_names())
  expect_named(themepark_themes, c("theme", "creator"))
})

test_that("every theme returns a theme and draws a plot", {
  for (name in theme_names()) {
    x <- theme_fun(name)(FALSE)
    expect_s3_class(x, "theme")
    expect_no_error(ggplot2::ggplotGrob(example_plot() + x))
  }
})

test_that("every theme has a font switch and a color palette", {
  for (name in theme_names()) {
    expect_identical(names(formals(theme_fun(name))), c(paste0(name, "_font"), "..."))
    expect_true(paste0(name, "_theme_colors") %in% getNamespaceExports("ThemePark"))
  }
})

test_that("arguments in `...` override every theme's own settings", {
  for (name in theme_names()) {
    x <- theme_fun(name)(
      FALSE,
      legend.position = "bottom",
      axis.ticks = ggplot2::element_blank(),
      strip.text = ggplot2::element_text(size = 31),
      text = ggplot2::element_text(face = "bold")
    )
    expect_identical(x$legend.position, "bottom")
    expect_s3_class(x$axis.ticks, "element_blank")
    expect_equal(x$strip.text$size, 31)
    expect_equal(x$text$face, "bold")
    expect_equal(x$text$family, "sans")
  }
})

test_that("facet labels differ from their background", {
  for (name in theme_names()) {
    full <- ggplot2::theme_gray() + theme_fun(name)(FALSE)
    text <- ggplot2::calc_element("strip.text.x", full)$colour
    fill <- ggplot2::calc_element("strip.background", full)$fill
    expect_false(identical(grDevices::col2rgb(text), grDevices::col2rgb(fill)), label = name)
  }
})

test_that("the look of every theme is stable", {
  skip_if_not_installed("vdiffr")
  for (name in sort(theme_names())) {
    set.seed(1) # theme_friends() shuffles its colors
    vdiffr::expect_doppelganger(paste0("theme_", name), example_plot() + theme_fun(name)(FALSE))
  }
})

test_that("legend text is readable on the dark Avatar and Oppenheimer legends", {
  luminance <- function(color) {
    x <- grDevices::col2rgb(color)[, 1] / 255
    x <- ifelse(x <= 0.03928, x / 12.92, ((x + 0.055) / 1.055)^2.4)
    sum(x * c(0.2126, 0.7152, 0.0722))
  }
  for (name in c("avatar", "oppenheimer")) {
    full <- ggplot2::theme_gray() + theme_fun(name)(FALSE)
    fill <- ggplot2::calc_element("legend.background", full)$fill
    for (element in c("legend.text", "legend.title")) {
      text <- ggplot2::calc_element(element, full)$colour
      # 4.5 is the minimum contrast that WCAG asks for
      expect_gt((luminance(text) + 0.05) / (luminance(fill) + 0.05), 4.5)
    }
  }
})
