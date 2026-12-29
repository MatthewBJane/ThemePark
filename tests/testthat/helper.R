# every exported theme gets tested, so new themes need no test file of their own
theme_names <- function() {
  names <- sub("^theme_", "", grep("^theme_", getNamespaceExports("ThemePark"), value = TRUE))
  setdiff(names, "park") # theme_park() picks one of the other themes
}

theme_fun <- function(name) {
  getExportedValue("ThemePark", paste0("theme_", name))
}

# has a title, facet labels and a legend, so that it shows most theme elements
example_plot <- function() {
  df <- data.frame(x = 1:4, y = c(2, 4, 1, 3), group = c("a", "b"), panel = c("one", "one", "two", "two"))
  ggplot2::ggplot(df, ggplot2::aes(x, y, color = group)) +
    ggplot2::geom_point() +
    ggplot2::facet_wrap(~panel) +
    ggplot2::labs(title = "Title", subtitle = "Subtitle", caption = "Caption")
}
