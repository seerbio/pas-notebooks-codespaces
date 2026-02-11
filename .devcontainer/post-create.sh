#!/bin/bash

# Post-create script for PAS Notebooks Codespace
echo "Setting up PAS Notebooks environment..."

# Create notebooks directory if it doesn't exist
mkdir -p notebooks

# Create virtual environment in notebooks/.venv
echo "Creating virtual environment in notebooks/.venv..."
python3 -m venv notebooks/.venv

# Activate the virtual environment
source notebooks/.venv/bin/activate

# Upgrade pip in the virtual environment
echo "Upgrading pip in virtual environment..."
pip install --upgrade pip

# Install packages from pyproject.toml
echo "Installing packages from notebooks/pyproject.toml..."
pip install -e notebooks/

# Set PAS_VENV environment variable for current session
export PAS_VENV="${PWD}/notebooks/.venv"

# Add PAS_VENV to bash profile for persistence
echo "export PAS_VENV=\"${PWD}/notebooks/.venv\"" >> ~/.bashrc

# Ensure Jupyter extensions are installed
echo "Installing Jupyter extensions..."
jupyter labextension install @jupyter-widgets/jupyterlab-manager --no-build 2>/dev/null || true

# Display environment information
echo "================================"
echo "Environment setup complete!"
echo "================================"
echo "Python version: $(python --version)"
echo "R version: $(R --version | head -n 1)"
echo "Jupyter version: $(jupyter --version 2>&1 | head -n 1)"
echo "Virtual environment: $PAS_VENV"
echo "================================"
echo "You can now create and run Python and R notebooks!"
echo "To start JupyterLab, run: jupyter lab --ip=0.0.0.0 --no-browser"
echo "================================"
