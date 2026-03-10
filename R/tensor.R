#' Construct tensor from binned matrix
#'
#' @param mat Numeric matrix (bins x marks)
#' @param cell_types Number of cell types
#' @return 3D array
#' @export
construct_tensor <- function(mat, cell_types = 1) {

  bins <- nrow(mat)
  marks <- ncol(mat)

  array(mat, dim = c(bins, marks, cell_types))
}
