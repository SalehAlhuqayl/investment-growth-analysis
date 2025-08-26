#!/usr/bin/env Rscript

suppressPackageStartupMessages({
  library(rmarkdown)
})

input <- "../analysis/investment_growth_analysis.Rmd"
output <- "../analysis/analysis.html"

if (!file.exists(input)) {
  stop(sprintf("Input file not found: %s", input))
}

render(input = input, output_format = "html_document", output_file = output)
cat(sprintf("\nRendered %s -> %s\n", input, output))


