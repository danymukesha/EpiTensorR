#' Normalize signal matrix
#'
#' Performs column-wise z-score normalization.
#'
#' @param mat Numeric matrix
#' @return Normalized matrix
#' @export
normalize_matrix <- function(mat) {
  scale(mat)
}
