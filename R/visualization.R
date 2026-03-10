#' Plot interaction heatmap
#'
#' @param interactions Data frame
#' @return ggplot object
#' @export
plot_interactions <- function(interactions) {

  ggplot2::ggplot(interactions,
                  ggplot2::aes(bin1, bin2, fill = score)) +
    ggplot2::geom_tile() +
    ggplot2::scale_fill_viridis_c() +
    ggplot2::theme_minimal()
}
