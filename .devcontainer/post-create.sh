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

# Register R kernel with Jupyter (if not already registered)
# Note: The jupyter CLI (from jupyter-core/jupyter-client) is needed for IRkernel registration
# VS Code's Jupyter extension provides the notebook UI, but R kernel registration requires kernelspec
echo "Registering R kernel with Jupyter..."
if command -v jupyter &> /dev/null; then
    # Check if R kernel is already registered
    if jupyter kernelspec list 2>/dev/null | grep -qw '^[[:space:]]*ir'; then
        echo "R kernel 'ir' already registered, skipping..."
    else
        # Register the R kernel
        if Rscript -e 'IRkernel::installspec(name = "ir", displayname = "R")' 2>/dev/null; then
            echo "R kernel registered successfully!"
        else
            echo "Warning: Failed to register R kernel. You may need to run manually:"
            echo "  Rscript -e 'IRkernel::installspec(name = \"ir\", displayname = \"R\")'"
        fi
    fi
else
    echo "Warning: jupyter command not found. Skipping R kernel registration."
    echo "If you need the R kernel, ensure Jupyter is installed and run:"
    echo "  Rscript -e 'IRkernel::installspec(name = \"ir\", displayname = \"R\")'"
fi

# Display environment information
echo "================================"
echo "Environment setup complete!"
echo "================================"
echo "Python version: $(python --version)"
echo "R version: $(R --version | head -n 1)"
echo "Jupyter kernelspec: $(jupyter kernelspec --version 2>&1 || echo 'CLI not available')"
echo "Virtual environment: $PAS_VENV"
echo "================================"
echo "You can now create and run Python and R notebooks!"
echo "Note: VS Code's Jupyter extension provides the notebook interface."
echo "================================"
