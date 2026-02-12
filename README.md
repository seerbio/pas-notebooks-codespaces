# PAS Notebooks Codespaces

This repository provides a ready-to-use GitHub Codespaces environment for running PAS (Prostate-specific Antigen Study) notebooks with both Python and R support.

## 🔐 Prerequisites

Before using this Codespace, you need to configure a GitHub Personal Access Token for accessing private Seer R packages:

- **SEERBIO_GITHUB_PAT** (recommended) or **GITHUB_PAT_GITHUB_COM**: GitHub Personal Access Token with access to seerbio organization private repositories (needed for PASToolsR package)

### Setting up the GitHub secret:
1. Go to repository Settings → Secrets and variables → Codespaces
2. Click "New repository secret"
3. Name: `SEERBIO_GITHUB_PAT` (recommended) or `GITHUB_PAT_GITHUB_COM`
4. Value: Your GitHub PAT with repo access to seerbio organization
5. Click "Add secret"

**Note:** Set only one of these secrets. If both are set, SEERBIO_GITHUB_PAT takes precedence.

The devcontainer will automatically use this secret during build and at runtime for `pak` to install private packages.

## 🔑 PAS Credentials Setup

To connect to the Proteograph Analysis Suite (PAS) API, you need to configure PAS credentials as GitHub Codespaces secrets.

### Two Ways to Set Secrets:

#### Option 1: User Secrets (Recommended)
**Available to ALL your Codespaces across any repository**

1. Go to your personal settings: https://github.com/settings/codespaces
2. Click "New secret" and add each of the following:

| Secret name | Example value | Description |
|------------|---------------|-------------|
| `PAS_USERNAME` | your_username | Your PAS username |
| `PAS_PASSWORD` | your_password | Your PAS password |
| `PAS_INSTANCE` | US | Your PAS instance (US or EU) |
| `PAS_TENANT` | PAS AI Data Team Testing | Your PAS tenant name |

3. After adding secrets, rebuild your Codespace: `Cmd/Ctrl+Shift+P` → "Codespaces: Rebuild Container"

**Benefits:** Set once, available in all your Codespaces (any repository). Great for personal use.

#### Option 2: Repository Secrets
**Only available to Codespaces created from THIS repository**

1. Go to this repository's Settings → Secrets and variables → Codespaces
2. Click "New repository secret" and add the same secrets as above
3. Rebuild your Codespace after adding secrets

**Benefits:** Good for team/shared credentials that should only work with this specific repository.

---

**💡 Quick Setup via VS Code Command Palette** (`Cmd/Ctrl+Shift+P`):
- **"Codespaces: Manage User Secrets"** - Native VS Code UI to add/edit your secrets
- **"Tasks: Run Task" → "Check PAS Credentials Status"** - Verifies your credentials are configured

The credentials are stored securely by GitHub and automatically injected as environment variables when your Codespace starts.


## 🚀 Quick Start

### Option 1: Using GitHub Codespaces (Recommended for Beginners)

1. **Create a Codespace:**
   - Click the green `<> Code` button at the top of this repository
   - Select the `Codespaces` tab
   - Click `Create codespace on main` (or your desired branch)
   - Wait for the environment to build (first time may take 5-10 minutes)

2. **Verify PAS Credentials:**
   - When the Codespace opens, check the terminal for credential status
   - If not configured, open Command Palette (`Cmd/Ctrl+Shift+P`) → "Codespaces: Manage User Secrets"
   - After adding secrets, rebuild your Codespace for changes to take effect
   - You can skip this step and configure credentials later if needed

3. **Start Working:**
   - Once setup is complete, you'll have a full VSCode environment in your browser
   - All dependencies (Python, R, Jupyter) are pre-installed
   - Create your notebooks in the `notebooks/` folder

4. **Run Jupyter Notebooks:**
   - Open or create a `.ipynb` file
   - VSCode will automatically detect it as a Jupyter notebook
   - Select your kernel (Python 3 or R) from the top-right corner
   - Start coding!

**Note:** This environment uses VS Code's built-in Jupyter extension for running notebooks. If you need the traditional JupyterLab interface, you can install it separately with `pip install jupyterlab`.

## 📚 What's Included

This environment comes pre-configured with:

### Python Packages
- **Seer Packages:** seer-pas-sdk
- **Core Scientific Computing:** NumPy, Pandas, SciPy
- **Visualization:** Matplotlib, Seaborn, Plotly
- **Machine Learning:** scikit-learn
- **Statistical Analysis:** statsmodels
- **Jupyter:** IPython kernel support (notebooks run via VS Code's Jupyter extension)

### R Packages
**Core Data Science:**
- **tidyverse:** Complete suite of data science packages
- **dplyr, tidyr, readr:** Data manipulation (part of tidyverse)
- **ggplot2:** Data visualization
- **patchwork:** Combine multiple plots
- **ggrepel:** Better text positioning in plots
- **plotly:** Interactive visualizations
- **reticulate:** R interface to Python

**Statistical Analysis:**
- **lme4:** Linear mixed-effects models

**Bioconductor Packages:**
- **iq:** Protein quantification
- **QFeatures:** Quantitative mass spectrometry features
- **msqrob2:** Robust differential analysis for proteomics

**Seer Custom Packages:**
- **PASToolsR:** Tools for PAS analysis

**Note:** This environment uses the `pak` package manager for R, which automatically handles system dependencies.

### VSCode Extensions
- Python
- Jupyter
- R Language Support
- Quarto

## 🔍 Directory Structure

```
pas_notebooks_codespaces/
├── .devcontainer/           # Dev container configuration
│   ├── devcontainer.json    # Codespaces settings
│   ├── Dockerfile           # Container image definition
│   └── post-create.sh       # Post-creation setup script
├── notebooks/               # Place your notebooks here
│   ├── pyproject.toml       # Python dependencies and project configuration
│   ├── sample_python_notebook.ipynb
│   └── sample_r_notebook.ipynb
└── README.md               # This file
```

## 📖 Additional Resources

- [Jupyter Notebook Documentation](https://jupyter-notebook.readthedocs.io/)
- [Python Data Science Handbook](https://jakevdp.github.io/PythonDataScienceHandbook/)
- [R for Data Science](https://r4ds.had.co.nz/)
- [GitHub Codespaces Documentation](https://docs.github.com/en/codespaces)

## ⚠️ Notes

- **Storage:** Codespaces have storage limits. Keep an eye on your usage.
- **Compute Hours:** Free tier has limited compute hours. See [GitHub pricing](https://github.com/features/codespaces).
- **Data Privacy:** Be mindful of sensitive data in public repositories.

## 🆘 Troubleshooting

**Problem: Kernel not found**
- Solution: Rebuild the container (see Customization section)

**Problem: Package not found**
- Solution: Add it to `pyproject.toml` (Python) or install via `pak::pkg_install()` (R) and rebuild

**Problem: Out of memory**
- Solution: Try a larger Codespace machine type (requires paid plan)

**Problem: PAS connection failed or credentials not set**
- Solution: Run `source .devcontainer/setup-pas-credentials.sh` to enter your credentials
- Check that environment variables are set: `echo $PAS_USERNAME`
- Credentials are stored in `~/.pas_credentials` (not committed to git)

---

Happy analyzing! 🎉
