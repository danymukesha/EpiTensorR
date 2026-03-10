#' Infer chromatin interactions
#'
#' @param model EpiTensorModel
#' @param threshold Numeric threshold
#' @return Data frame of interactions
#' @export
infer_interactions <- function(model, threshold = 0.8) {

  A <- model$A

  cor_mat <- cor(A)

  idx <- which(cor_mat > threshold, arr.ind = TRUE)

  data.frame(
    bin1 = idx[,1],
    bin2 = idx[,2],
    score = cor_mat[idx]
  )
}
