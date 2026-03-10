#' Import epigenomic signal files
#'
#' Imports BigWig files and returns a SummarizedExperiment object.
#'
#' @param files Character vector of BigWig file paths
#' @param genome Genome name
#' @return SummarizedExperiment object
#' @export
import_epigenomic_tracks <- function(files, genome = "hg38") {

  requireNamespace("rtracklayer")

  gr_list <- lapply(files, rtracklayer::import)
  names(gr_list) <- basename(files)

  se <- SummarizedExperiment::SummarizedExperiment(
    assays = list(signal = gr_list)
  )

  se
}
