\name{NND}
\alias{NND}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
main function to compute one-dimensional nearest neighboring distance and conduct hypothesis testing
for a single line transects
}
\description{
find nearest neighbor distance for each distributional point from a single line transect and conduct hypothesis testing
}
\usage{
NND(xy, L = NULL)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{xy}{
xy is two column matrix, the first is x coordinate, and the second is y coordinate.
because for line transect sampling, individuals are collected from sequential sampling, so xy should be ordered in a time-forward way (backward is fine)
In other words, rows of xy matrix should be sorted according to sampling sequential orders.
}
  \item{L}{
L is the length of the line transect, can be given or calculated from the original data (if L=NULL).
L=NULL is recommended and set as a default, because the given line transect length might over-estimate the aggregation pattern!
}
}
\value{
It returns the following quantities:
\item{R }{the one-dimensional NND ratio, which is the average of the observed one-dimensional NND versus the expected NND for a single targeted line transect}
\item{ra }{the average of the observed NND for all distributional points for a single targeted line transect}
\item{re }{the expected NND under one-dimensional perfect regularity pattern for a single line transect. More details can be referred to Chen et al. (2025)}
\item{sig }{standard error for the targeted line transect}
\item{c }{the Z score value for testing significance}
\item{p }{the p value for testing significance}
\item{df }{sample size, i.e., the total number of distributional points for analysis}
\item{L }{the estimated or given line transect length}
}

\references{
Xiaoqin Shi, Yongbin Wu, Qi Xiao, Youhua Chen (2026) Linda: an R package using Line transect-based nearest neighbor distance analysis to infer distributional aggregation pattern of species. Plant Diversity. 
}
\author{
Youhua Chen
}
\note{
in empirical data provided by the users themselves, because we assume individuals have been recorded in xy matrix in a sequential order,
so the original data xy do not need to be sorted and just be used as input directly.
}
\seealso{
\code{\link{LNND}}
}

\examples{
xy=cbind(sort(runif(100)),1) #sequentially sampled in an economic way
NND(xy)
#in empirical data, because we assume individuals have been recorded in sequential order
#so the original data do not need to be sorted.
#By contrast, in simulated data, if we assumed individuals are recorded in sequential order 
#and in an economic way
#sort() function should be used.
}

