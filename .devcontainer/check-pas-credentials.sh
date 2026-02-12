#!/bin/bash

# Check if PAS credentials are properly configured
# If not, show instructions for setting them via GitHub Codespaces secrets

echo ""
echo "=========================================="
echo "PAS Credentials Check"
echo "=========================================="
echo ""

# Check if all credentials are set and not placeholder values
if [ -n "$PAS_USERNAME" ] && [ -n "$PAS_PASSWORD" ] && \
   [ -n "$PAS_INSTANCE" ] && [ -n "$PAS_TENANT" ] && \
   [[ ! "$PAS_USERNAME" =~ \$\{secret: ]] && \
   [[ ! "$PAS_PASSWORD" =~ \$\{secret: ]]; then
    echo "✓ PAS credentials are configured"
    echo ""
    echo "  Username: $PAS_USERNAME"
    echo "  Instance: $PAS_INSTANCE"
    echo "  Tenant:   $PAS_TENANT"
    echo ""
else
    echo "⚠️  PAS credentials not configured"
    echo ""
    echo "You can set credentials as GitHub Codespaces secrets in two ways:"
    echo ""
    echo "OPTION 1: USER SECRETS (Recommended - works across ALL your Codespaces)"
    echo "  → Visit: https://github.com/settings/codespaces"
    echo "  → Click 'New secret' and add: PAS_USERNAME, PAS_PASSWORD, PAS_INSTANCE, PAS_TENANT"
    echo ""
    echo "OPTION 2: REPOSITORY SECRETS (Only for this repository's Codespaces)"
    echo "  → Go to: Repository Settings → Secrets and variables → Codespaces"
    echo "  → Click 'New repository secret' and add the same secrets"
    echo ""
    echo "Required secrets:"
    echo "  • PAS_USERNAME  - Your PAS username"
    echo "  • PAS_PASSWORD  - Your PAS password"
    echo "  • PAS_INSTANCE  - US or EU"
    echo "  • PAS_TENANT    - Your tenant name (e.g., 'PAS AI Data Team Testing')"
    echo ""
    echo "After adding secrets, rebuild: Cmd/Ctrl+Shift+P → 'Codespaces: Rebuild Container'"
    echo ""
    echo "💡 Quick setup via VS Code Command Palette (Cmd/Ctrl+Shift+P):"
    echo "   → 'Codespaces: Manage User Secrets'"
    echo ""
fi
