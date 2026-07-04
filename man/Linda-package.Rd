\name{Linda-package}
\alias{Linda-package}
\alias{Linda}
\docType{package}
\title{
\packageTitle{Linda}
}
\description{
Linda-an R package for conducting (Lin)e transect-based nearest neighbor (d)istance (a)nalysis
}
\details{
Linda is an R package for calculating one-dimensional nearest neighbor distance (NND) and conducting hypothesis
testing related to local distributional aggregation pattern of species. The reason that such a package is needed is
because traditional two-dimensional NND is not applicable when biodiversity data are sampled via
optimal ecological survey methods, like line transects. In comparison to the entire studied region, line transect-collected local biodiversity data are spatially constrained
and sampling-limited. To this end, two-dimensional NND would tend to over-estimate  distributional aggregation pattern of species when using this limited biodiversity information.
Accordingly, one-dimensional NND is needed and the associated statistical testing should be established for analyzing
line transect-derived biodiversity data. Our package, Linda, is developed to fulfill this biodiversity-inference task.
}
\author{
Youhua Chen (Chengdu Institute of Biology, Chinese Academy of Sciences);\cr
Maintainer:\cr
Youhua Chen <chenyh@cib.ac.cn>
}
\references{
Xiaoqin Shi, Yongbin Wu, Qi Xiao, Youhua Chen (2026) Linda: an R package using Line transect-based nearest neighbor distance analysis to infer distributional aggregation pattern of species. Plant Diversity. 
}

\keyword{ limited sampling efforts }
\keyword{ spatially constrained sampling }
\keyword{ line transect sampling }
\keyword{ distributional aggregation }
\keyword{ nearest neighboring distance }
\keyword{ hypothesis testing }

\examples{
x=cbind(1,runif(100))
x=rbind(x,cbind(2,runif(100)))
x=rbind(x,cbind(3,runif(100)))
lxy=cbind(x,1)
lxy[,2]=sort(lxy[,2]) #sequentially sampled in an economic way
LNND(lxy)
#in empirical data, because we assume individuals have been recorded in sequential order
#so the original data do not need to be sorted.
#By contrast, in simulated data, if we assumed individuals are recorded in sequential order 
#and in an economic way
#sort() function should be used.

}
