#!/bin/bash

# Post-create script for PAS Notebooks Codespace
echo "Setting up PAS Notebooks environment..."

# Ensure Jupyter extensions are installed
echo "Installing Jupyter extensions..."
jupyter labextension install @jupyter-widgets/jupyterlab-manager --no-build 2>/dev/null || true

# Create notebooks directory if it doesn't exist
mkdir -p notebooks

# Display environment information
echo "================================"
echo "Environment setup complete!"
echo "================================"
echo "Python version: $(python --version)"
echo "R version: $(R --version | head -n 1)"
echo "Jupyter version: $(jupyter --version 2>&1 | head -n 1)"
echo "================================"
echo "You can now create and run Python and R notebooks!"
echo "To start JupyterLab, run: jupyter lab --ip=0.0.0.0 --no-browser"
echo "================================"
