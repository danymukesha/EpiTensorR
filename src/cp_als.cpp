#include <RcppArmadillo.h>
using namespace Rcpp;

// [[Rcpp::depends(RcppArmadillo)]]

// [[Rcpp::export]]
List cp_als_cpp(arma::cube X, int rank, int max_iter = 50) {

  int I = X.n_rows;
  int J = X.n_cols;
  int K = X.n_slices;

  arma::mat A = arma::randu(I, rank);
  arma::mat B = arma::randu(J, rank);
  arma::mat C = arma::randu(K, rank);

  for(int iter = 0; iter < max_iter; iter++) {

    arma::mat X1 = arma::reshape(X, I, J*K);
    arma::mat krBC = arma::kron(C, B);
    A = X1 * krBC * arma::pinv(arma::trans(krBC) * krBC);

  }

  return List::create(
    Named("A") = A,
    Named("B") = B,
    Named("C") = C
  );
}
