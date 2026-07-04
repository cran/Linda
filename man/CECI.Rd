\name{CECI}
\alias{CECI}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
CECI is a function to compute the Clark and Evans' competition index

}
\description{
CECI is a function to compute the Clark and Evans' competition index,
it computes the first nearest neighbor distance for all the spatial points using
extensive two-dimensional circular area searching method.
}
\usage{
CECI(xy, area = NULL, method = "NP")
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{xy}{
xy is a two-column matrix, containing x and y coordinates of recorded organisms in a single line transect
}
  \item{area}{
area is the size of given study area, the default is NULL and will be estimated from xy data.
}
  \item{method}{
method is the method to compute the index, "NP" is the default, indicating the loop-way computation; "P" indicates parallel computing.
}
}
\value{
It returns the following quantities:
\item{R }{the Clark and Evans' ratio value, which is the average of the observed NND versus the expected NND}
\item{t1 }{the average of the observed NND for all distributional points}
\item{t2 }{the expected NND under the perfect regularity pattern, details can be referred to Clark and Evans (1954).}
\item{c }{the Z score value for testing significance}
\item{p }{the p value for testing significance}
}
\references{
Clark P, Evans F (1954) Distance to nearest neighbor as a measure of spatial relationships in populations. Ecology, 35, 445–453.
}
\author{
Tsung-Jen Shen & Youhua Chen
}

\seealso{
\code{\link{NND}}
\code{\link{LNND}}
}
\examples{
xy=cbind(runif(100),runif(100))
plot(xy)
CECI(xy)
}

