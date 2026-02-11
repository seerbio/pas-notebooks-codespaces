# R Package Installation Reference
# 
# NOTE: This file is for reference only. R packages are now installed 
# directly in the Dockerfile using the pak package manager.
#
# pak automatically handles OS-level dependencies, so no manual system 
# package installation is needed.
#
# The following packages are pre-installed:
#
# Core R packages:
# - sessioninfo: Session information
# - reticulate: R interface to Python
# - tidyverse: Collection of data science packages
# - ggplot2: Data visualization
# - patchwork: Combine ggplot2 plots
# - ggrepel: Better text labels for ggplot2
# - plotly: Interactive visualizations
# - lme4: Linear mixed-effects models
# - performance: Model quality assessment
# - panelr: Panel data analysis (from GitHub: jacob-long/panelr)
# - parameters: Model parameters
# - httr2: HTTP client
# - ellmer: LLM integration
# - paws.common: AWS SDK common utilities
#
# Bioconductor packages:
# - iq: Protein quantification
# - QFeatures: Quantitative features for mass spectrometry
# - msqrob2: Robust differential analysis
#
# Seer custom packages:
# - PASToolsR: Tools for PAS analysis (from GitHub: seerbio/PASToolsR)
# - PASAIUtils: Utilities for PAS AI notebooks (from GitHub: seerbio/pas-ai-notebooks-internal)
#
# Installation command used in Dockerfile:
# pak::pkg_install(c("any::sessioninfo", "reticulate", "tidyverse", "ggplot2", 
#   "patchwork", "ggrepel", "plotly", "lme4", "performance", 
#   "github::jacob-long/panelr", "parameters", "httr2", "ellmer", 
#   "paws.common", "bioc::iq", "bioc::QFeatures", "bioc::msqrob2"), 
#   upgrade=TRUE)
#
# pak::pkg_install(c("github::seerbio/PASToolsR", "github::seerbio/pas-ai-notebooks-internal/PASAIUtils"))

cat("This file is for reference only. Packages are installed in the Dockerfile.\n")
