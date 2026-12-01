# Run this once (in RStudio: open the file and click "Source")
# to install the R packages used by the poster template and example.
install.packages(c(
  "tidyverse",      # data wrangling + ggplot2
  "gtsummary",      # summary and regression tables
  "gt",             # presentation tables
  "broom.helpers",  # used by gtsummary::tbl_regression()
  "cardx",          # used by gtsummary
  "flowchart",      # tidy participant flowcharts
  "NHANES",         # example health data set (poster-example.qmd)
  "rmarkdown",      # lets Quarto run R code
  "knitr"
))
