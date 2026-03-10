#' Fit CP decomposition
#'
#' @param tensor 3D array
#' @param rank Rank of decomposition
#' @param max_iter Maximum iterations
#' @return List of factor matrices
#' @export
fit_epitensor <- function(tensor, rank = 3, max_iter = 50) {

  res <- cp_als_cpp(tensor, rank, max_iter)

  class(res) <- "EpiTensorModel"
  res
}
