# EpiTensorR

**Tensor-Based Inference of Chromatin Interactions from Epigenomic Data**

`EpiTensorR` is an R package for reconstructing chromatin interactions 
from epigenomic signals using **tensor decomposition**. The package implements
 **CP-ALS (CANDECOMP/PARAFAC Alternating Least Squares)** factorization to model 
multi-dimensional epigenomic datasets and infer potential regulatory interactions.

The methodology is inspired by the EpiTensor framework described in:

> Zhu et al., *Reconstructing spatial chromatin organization from epigenomic data*
> Nature Communications (2016)
> [https://www.nature.com/articles/ncomms10812](https://www.nature.com/articles/ncomms10812)

---

## Features

* Import **epigenomic signal tracks (BigWig)**
* Bin genome into fixed windows
* Construct **multi-dimensional tensors**
* Perform **CP-ALS tensor decomposition** via optimized **Rcpp + Armadillo**
* Infer **chromatin interactions**
* Visualize interaction maps

---

## Installation

### Development version

```r
# install.packages("devtools")
devtools::install_github("danymukesha/EpiTensorR")
```

### Local installation

```r
devtools::install("path/to/EpiTensorR")
```

---

## Dependencies

Major dependencies include:

* **Bioconductor**

  * GenomicRanges
  * SummarizedExperiment
  * rtracklayer
  * DelayedArray
  * HDF5Array
  * BiocParallel

* **CRAN**

  * Rcpp
  * RcppArmadillo
  * ggplot2
  * Matrix

Install Bioconductor dependencies with:

```r
if (!requireNamespace("BiocManager"))
    install.packages("BiocManager")

BiocManager::install(c(
  "GenomicRanges",
  "SummarizedExperiment",
  "rtracklayer",
  "DelayedArray",
  "HDF5Array",
  "BiocParallel"
))
```

---

# Workflow

Typical workflow using **EpiTensorR**

```
BigWig tracks
     │
     ▼
Import epigenomic tracks
     │
     ▼
Genome binning
     │
     ▼
Tensor construction
     │
     ▼
CP decomposition
     │
     ▼
Interaction inference
     │
     ▼
Visualization
```

---

# Example Usage

## 1 Import epigenomic tracks

```r
library(EpiTensorR)

files <- c(
  "H3K27ac.bigWig",
  "H3K4me3.bigWig"
)

se <- import_epigenomic_tracks(files)
```

---

## 2 Bin genome

```r
library(GenomicRanges)

seqlengths <- c(
  chr1 = 248956422,
  chr2 = 242193529
)

mat <- bin_genome(
  se,
  bin_size = 100000,
  seqlengths = seqlengths
)
```

---

## 3 Construct tensor

```r
tensor <- construct_tensor(mat, cell_types = 1)
```

---

## 4 Fit tensor decomposition model

```r
model <- fit_epitensor(
  tensor,
  rank = 3,
  max_iter = 50
)
```

The model contains factor matrices:

```
model$A  # genomic bins
model$B  # epigenomic marks
model$C  # cell types
```

---

## 5 Infer chromatin interactions

```r
interactions <- infer_interactions(
  model,
  threshold = 0.8
)
```

Output:

```
bin1  bin2  score
```

---

## 6 Visualize interactions

```r
plot_interactions(interactions)
```

---

# Method Overview

The package models epigenomic data as a **3-dimensional tensor**

```
Tensor dimensions:

genomic_bins × epigenomic_marks × cell_types
```

The tensor is decomposed using **CP decomposition**:

```
X ≈ Σ_r (A_r ∘ B_r ∘ C_r)
```

Where:

* **A** — genomic factors
* **B** — epigenomic mark factors
* **C** — cell type factors

Correlations between genomic factor vectors are then used to infer **potential chromatin interactions**.

---

# Performance

The tensor decomposition core is implemented in **C++ using RcppArmadillo**, 
allowing efficient handling of large genomic datasets.

---

# Testing

Run tests with:

```r
devtools::test()
```

---

# License

MIT License

Copyright (c) 2026
**Dany Mukesha**

---

# Citation

If you use this package, please cite:

```
Zhu Y et al. (2016)
Reconstructing spatial chromatin organization from epigenomic data.
Nature Communications.
```

