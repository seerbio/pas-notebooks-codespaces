# Base image with Python and system dependencies
FROM mcr.microsoft.com/devcontainers/python:3.11

# GitHub Personal Access Token for private repositories
# Set this as a Codespace secret: GITHUB_PAT_GITHUB_COM or SEERBIO_GITHUB_PAT
# If not set, installation of private packages (PASToolsR) may fail
ARG GITHUB_PAT_GITHUB_COM=DEFINEME

# Set GITHUB_PAT environment variable for pak to use when accessing private repos
ENV GITHUB_PAT=${GITHUB_PAT_GITHUB_COM}

# Install R and basic system dependencies
# Note: pak will handle most R package system dependencies automatically
RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get -y install --no-install-recommends \
    r-base \
    r-base-dev \
    pandoc \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Install Python packages from pyproject.toml
COPY pyproject.toml /tmp/pip-tmp/
RUN pip3 --disable-pip-version-check --no-cache-dir install /tmp/pip-tmp \
    && rm -rf /tmp/pip-tmp

# Install R development packages (pak package manager)
RUN Rscript \
    -e 'install.packages("pak")' \
    -e 'quit(save="no", runLast=FALSE, status = !require("pak", character.only = TRUE))'

# Install IRkernel for Jupyter
RUN Rscript \
    -e 'pak::pkg_install(c("IRkernel"))' \
    -e 'IRkernel::installspec(name = "ir", displayname = "R")'

# Pre-install public R packages required by PAS AI notebooks
RUN Rscript \
    -e 'pak::pkg_install(c("any::sessioninfo", "reticulate", "tidyverse", "ggplot2", "patchwork", "ggrepel", "plotly", "lme4", "performance", "github::jacob-long/panelr", "parameters", "httr2", "ellmer", "paws.common", "bioc::iq", "bioc::QFeatures", "bioc::msqrob2"), upgrade=TRUE)'

# Pre-install Seer R packages (public or bound to PAS AI) required by PAS AI notebooks
RUN Rscript \
    -e 'pak::pkg_install("github::seerbio/PASToolsR")'

# Set up working directory
WORKDIR /workspace
