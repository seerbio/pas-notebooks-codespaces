# Install essential R packages for data science and notebook rendering

# Set CRAN mirror
options(repos = c(CRAN = "https://cloud.r-project.org/"))

# Core tidyverse packages
install.packages("tidyverse")

# Data manipulation
install.packages("dplyr")
install.packages("tidyr")
install.packages("readr")
install.packages("tibble")

# Visualization
install.packages("ggplot2")
install.packages("plotly")

# Statistical analysis
install.packages("stats")

# Notebook rendering
install.packages("rmarkdown")
install.packages("knitr")

# Reading/writing various file formats
install.packages("readxl")
install.packages("writexl")
install.packages("jsonlite")

# String manipulation
install.packages("stringr")

# Date/time handling
install.packages("lubridate")

# Additional useful packages
install.packages("devtools")
install.packages("here")

cat("R packages installation completed successfully!\n")
