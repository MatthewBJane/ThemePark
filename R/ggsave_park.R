#' Save a plot with text in the right size
#'
#' With [ggplot2::ggsave()], the text of a ThemePark plot comes out far too small,
#' because the showtext package that draws the fonts assumes 96 dots per inch and
#' `ggsave()` uses 300. `ggsave_park()` works like `ggsave()`, but tells showtext
#' the right resolution while it saves.
#'
#' @param filename file name to create, such as `"plot.png"`
#' @param plot plot to save. Default is the last plot displayed.
#' @param ... other arguments to pass to [ggplot2::ggsave()], such as `width` and
#'   `height`
#' @param dpi resolution in dots per inch, or one of `"retina"` (320), `"print"`
#'   (300) and `"screen"` (72)
#'
#' @return the file name, invisibly
#' @export
#' @concept park
#'
#' @examples
#' library(ggplot2)
#'
#' p <- ggplot(barbie_box_office, aes(date, daily / 1e6)) +
#'   geom_line() +
#'   labs(title = "Barbie box office", y = "Million USD") +
#'   theme_barbie()
#'
#' file <- tempfile(fileext = ".png")
#' ggsave_park(file, p, width = 6, height = 4)
#'
ggsave_park <- function(filename, plot = ggplot2::last_plot(), ..., dpi = 300) {
  named <- c(retina = 320, print = 300, screen = 72)
  if (is.character(dpi) && length(dpi) == 1 && dpi %in% names(named)) {
    dpi <- named[[dpi]]
  }
  if (!is.numeric(dpi) || length(dpi) != 1 || is.na(dpi) || dpi <= 0) {
    stop("`dpi` must be a single positive number, \"retina\", \"print\" or \"screen\".", call. = FALSE)
  }
  old <- showtext::showtext_opts(dpi = dpi)
  on.exit(showtext::showtext_opts(old))
  ggplot2::ggsave(filename, plot, ..., dpi = dpi)
}
