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
