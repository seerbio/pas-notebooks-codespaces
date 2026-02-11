#!/bin/bash

# Setup script for PAS credentials
# This script prompts the user to enter PAS credentials if they haven't been set yet

CREDS_FILE="$HOME/.pas_credentials"

# Check if credentials are already set
if [ -f "$CREDS_FILE" ]; then
    # Source existing credentials
    source "$CREDS_FILE"
    
    # Check if all required variables are set and not empty
    if [ -n "$PAS_USERNAME" ] && [ -n "$PAS_PASSWORD" ] && [ -n "$PAS_INSTANCE" ] && [ -n "$PAS_TENANT" ]; then
        echo "✓ PAS credentials already configured"
        exit 0
    fi
fi

# Display information message
echo ""
echo "=========================================="
echo "PAS Credentials Setup"
echo "=========================================="
echo ""
echo "To connect to the Proteograph Analysis Suite (PAS), please provide your credentials."
echo "These will be stored securely in your home directory (~/.pas_credentials)."
echo ""
echo "If you don't have PAS credentials yet, you can skip this step and set them later"
echo "by running: source .devcontainer/setup-pas-credentials.sh"
echo ""

# Prompt for username
read -p "Enter your PAS username (or press Enter to skip): " username

# If user skipped, exit
if [ -z "$username" ]; then
    echo ""
    echo "⚠ Skipped PAS credentials setup."
    echo "To configure later, run: source .devcontainer/setup-pas-credentials.sh"
    echo ""
    exit 0
fi

# Prompt for password (hidden input)
read -s -p "Enter your PAS password: " password
echo ""

# Validate password is not empty
if [ -z "$password" ]; then
    echo ""
    echo "⚠ Password cannot be empty. Credentials not saved."
    echo "To configure later, run: source .devcontainer/setup-pas-credentials.sh"
    echo ""
    exit 0
fi

# Prompt for PAS instance
read -p "Enter your PAS instance (e.g., US, EU): " instance

# Validate instance is not empty
if [ -z "$instance" ]; then
    echo ""
    echo "⚠ PAS instance cannot be empty. Credentials not saved."
    echo "To configure later, run: source .devcontainer/setup-pas-credentials.sh"
    echo ""
    exit 0
fi

# Prompt for PAS tenant
read -p "Enter your PAS tenant name: " tenant

# Validate tenant is not empty
if [ -z "$tenant" ]; then
    echo ""
    echo "⚠ PAS tenant cannot be empty. Credentials not saved."
    echo "To configure later, run: source .devcontainer/setup-pas-credentials.sh"
    echo ""
    exit 0
fi

# Save credentials to file
echo "export PAS_USERNAME=\"$username\"" > "$CREDS_FILE"
echo "export PAS_PASSWORD=\"$password\"" >> "$CREDS_FILE"
echo "export PAS_INSTANCE=\"$instance\"" >> "$CREDS_FILE"
echo "export PAS_TENANT=\"$tenant\"" >> "$CREDS_FILE"

# Secure the file (only owner can read/write)
chmod 600 "$CREDS_FILE"

# Source the credentials file to make them available in current session
source "$CREDS_FILE"

# Add to bashrc if not already there
if ! grep -q ".pas_credentials" "$HOME/.bashrc"; then
    echo "" >> "$HOME/.bashrc"
    echo "# Source PAS credentials if they exist" >> "$HOME/.bashrc"
    echo "if [ -f \"\$HOME/.pas_credentials\" ]; then" >> "$HOME/.bashrc"
    echo "    source \"\$HOME/.pas_credentials\"" >> "$HOME/.bashrc"
    echo "fi" >> "$HOME/.bashrc"
fi

echo ""
echo "✓ PAS credentials saved successfully!"
echo ""
echo "Your credentials are stored in: $CREDS_FILE"
echo "They will be automatically loaded in future terminal sessions."
echo ""
echo "Environment variables set:"
echo "  - PAS_USERNAME"
echo "  - PAS_PASSWORD"
echo "  - PAS_INSTANCE"
echo "  - PAS_TENANT"
echo ""
