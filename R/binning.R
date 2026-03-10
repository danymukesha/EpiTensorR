#' Bin genome into fixed windows
#'
#' @param se SummarizedExperiment
#' @param bin_size Bin size in bp
#' @param seqlengths Named vector of chromosome lengths
#' @return Binned matrix
#' @export
bin_genome <- function(se, bin_size = 100000, seqlengths) {

  bins <- GenomicRanges::tileGenome(
    seqlengths = seqlengths,
    tilewidth = bin_size,
    cut.last.tile.in.chrom = TRUE
  )

  gr_list <- SummarizedExperiment::assays(se)$signal

  mat <- sapply(gr_list, function(gr) {
    overlaps <- GenomicRanges::findOverlaps(bins, gr)
    counts <- tapply(gr$score[subjectHits(overlaps)],
                     queryHits(overlaps),
                     sum)
    out <- numeric(length(bins))
    out[as.numeric(names(counts))] <- counts
    out
  })

  normalize_matrix(mat)
}
