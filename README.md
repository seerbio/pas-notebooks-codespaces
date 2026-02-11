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

To connect to the Proteograph Analysis Suite (PAS) API, you'll need your PAS credentials. When you first open the Codespace, you'll be prompted to enter these credentials. They will be stored securely in your home directory and automatically loaded in future sessions.

**You can also set them later by running:**
```bash
source .devcontainer/setup-pas-credentials.sh
```

The following environment variables will be configured:
- `PAS_USERNAME` - Your PAS username
- `PAS_PASSWORD` - Your PAS password
- `PAS_INSTANCE` - Your PAS instance (e.g., US, EU)
- `PAS_TENANT` - Your PAS tenant name

These credentials are stored locally in your Codespace and are not committed to the repository.

## 🚀 Quick Start

### Option 1: Using GitHub Codespaces (Recommended for Beginners)

1. **Create a Codespace:**
   - Click the green `<> Code` button at the top of this repository
   - Select the `Codespaces` tab
   - Click `Create codespace on main` (or your desired branch)
   - Wait for the environment to build (first time may take 5-10 minutes)

2. **Configure PAS Credentials:**
   - When the Codespace opens, you'll be prompted to enter your PAS username and password
   - These credentials will be stored securely and loaded automatically in future sessions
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

### Option 2: Using Jupyter Lab Interface

If you prefer the traditional Jupyter interface:

1. Open a terminal in your Codespace (Terminal → New Terminal)
2. Run: `jupyter lab --ip=0.0.0.0 --no-browser`
3. Click on the link that appears (it will open Jupyter Lab in a new tab)

## 📚 What's Included

This environment comes pre-configured with:

### Python Packages
- **Seer Packages:** seer-pas-sdk
- **Core Scientific Computing:** NumPy, Pandas, SciPy
- **Visualization:** Matplotlib, Seaborn, Plotly
- **Machine Learning:** scikit-learn
- **Statistical Analysis:** statsmodels
- **Jupyter:** JupyterLab, Notebook, IPython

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
- **performance:** Model quality assessment
- **panelr:** Panel data analysis
- **parameters:** Extract and describe model parameters

**Utilities:**
- **sessioninfo:** Session and package information
- **httr2:** Modern HTTP client
- **ellmer:** LLM (Large Language Model) integration
- **paws.common:** AWS SDK utilities

**Bioconductor Packages:**
- **iq:** Protein quantification
- **QFeatures:** Quantitative mass spectrometry features
- **msqrob2:** Robust differential analysis for proteomics

**Seer Custom Packages:**
- **PASToolsR:** Tools for PAS analysis (includes utilities previously in PASAIUtils)

**Note:** This environment uses the `pak` package manager for R, which automatically handles system dependencies.

### VSCode Extensions
- Python
- Jupyter
- R Language Support
- Quarto

## 📝 Creating Your First Notebook

### Python Notebook

1. Create a new file: `notebooks/my_notebook.ipynb`
2. VSCode will open it as a Jupyter notebook
3. Click `+ Code` to add a code cell
4. Select Python kernel from the top-right
5. Write your code:
   ```python
   import pandas as pd
   import matplotlib.pyplot as plt
   
   # Your analysis here
   df = pd.DataFrame({'x': [1, 2, 3], 'y': [4, 5, 6]})
   df.plot(x='x', y='y')
   plt.show()
   ```
6. Press `Shift + Enter` to run the cell

### R Notebook

1. Create a new file: `notebooks/my_r_notebook.ipynb`
2. Click the kernel selector (top-right) and choose `R`
3. Add a code cell and write your R code:
   ```r
   library(ggplot2)
   
   # Your analysis here
   df <- data.frame(x = c(1, 2, 3), y = c(4, 5, 6))
   ggplot(df, aes(x=x, y=y)) + geom_line()
   ```
4. Press `Shift + Enter` to run the cell

## 🔗 Connecting to PAS

To use the Seer PAS SDK in your Python notebooks:

```python
import os
from seer_pas_sdk import SeerSDK

# Credentials are automatically loaded from environment variables
username = os.getenv("PAS_USERNAME")
password = os.getenv("PAS_PASSWORD")
instance = os.getenv("PAS_INSTANCE")
tenant = os.getenv("PAS_TENANT")

if not all([username, password, instance, tenant]):
    print("⚠️  PAS credentials not found!")
    print("Run: source .devcontainer/setup-pas-credentials.sh")
else:
    # Connect to PAS
    sdk = SeerSDK(username, password, instance=instance, tenant=tenant)
    print("✓ Connected to PAS successfully!")
```

If you haven't set up your credentials yet, run this in a terminal:
```bash
source .devcontainer/setup-pas-credentials.sh
```

## 🔧 Customization

### Adding Python Packages

Edit `notebooks/pyproject.toml` and add your package to the dependencies list:
```toml
[project]
dependencies = [
    "your-package-name>=version",
    # ... other packages
]
```

Then rebuild your Codespace or run:
```bash
pip install -e notebooks/
```

### Adding R Packages

The easiest way to add R packages is using the `pak` package manager, which automatically handles system dependencies.

In an R console or notebook:
```r
# Install from CRAN
pak::pkg_install("package-name")

# Install from GitHub
pak::pkg_install("github::username/repo")

# Install from Bioconductor
pak::pkg_install("bioc::package-name")
```

To make the package permanent, add it to the Dockerfile:
1. Edit `.devcontainer/Dockerfile`
2. Add your package to the pak::pkg_install() command
3. Rebuild the container

### Rebuilding the Container

After making changes to configuration files:
1. Press `F1` (or `Cmd/Ctrl + Shift + P`)
2. Type "Rebuild Container"
3. Select `Codespaces: Rebuild Container`

## 💡 Tips for Beginners

1. **Save Your Work:** Codespaces automatically save your files, but remember to commit and push to GitHub to preserve your work permanently
   
2. **Keyboard Shortcuts:**
   - `Shift + Enter`: Run current cell and move to next
   - `Ctrl + Enter`: Run current cell
   - `A`: Insert cell above (in command mode)
   - `B`: Insert cell below (in command mode)

3. **Stopping Your Codespace:**
   - Codespaces automatically stop after 30 minutes of inactivity
   - You can manually stop it from the Codespaces menu
   - Don't forget to commit your changes before stopping!

4. **Getting Help:**
   - Python: Use `help(function_name)` or `?function_name` in IPython
   - R: Use `?function_name` or `help(function_name)`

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

## 🤝 Contributing

If you need additional packages or have suggestions for improving this environment:
1. Edit the relevant configuration files
2. Test in your Codespace
3. Submit a pull request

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
