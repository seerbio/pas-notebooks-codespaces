# PAS Notebooks Codespaces

This repository provides a ready-to-use GitHub Codespaces environment for running PAS (Prostate-specific Antigen Study) notebooks with both Python and R support.

## 🚀 Quick Start

### Option 1: Using GitHub Codespaces (Recommended for Beginners)

1. **Create a Codespace:**
   - Click the green `<> Code` button at the top of this repository
   - Select the `Codespaces` tab
   - Click `Create codespace on main` (or your desired branch)
   - Wait for the environment to build (first time may take 5-10 minutes)

2. **Start Working:**
   - Once the Codespace opens, you'll have a full VSCode environment in your browser
   - All dependencies (Python, R, Jupyter) are pre-installed
   - Create your notebooks in the `notebooks/` folder

3. **Run Jupyter Notebooks:**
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
- **Core Scientific Computing:** NumPy, Pandas, SciPy
- **Visualization:** Matplotlib, Seaborn, Plotly
- **Machine Learning:** scikit-learn
- **Statistical Analysis:** statsmodels
- **Jupyter:** JupyterLab, Notebook, IPython

### R Packages
- **Tidyverse:** Complete suite of data science packages
- **Visualization:** ggplot2, plotly
- **Data Manipulation:** dplyr, tidyr, readr
- **Notebook Support:** rmarkdown, knitr
- **Utilities:** readxl, writexl, lubridate, stringr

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

## 🔧 Customization

### Adding Python Packages

Edit `requirements.txt` and add your package:
```
your-package-name>=version
```

Then rebuild your Codespace or run:
```bash
pip install -r requirements.txt
```

### Adding R Packages

Edit `.devcontainer/install-r-packages.R` and add:
```r
install.packages("your-package-name")
```

Then rebuild your Codespace or run in R:
```r
install.packages("your-package-name")
```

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
│   ├── install-r-packages.R # R packages to install
│   └── post-create.sh       # Post-creation setup script
├── notebooks/               # Place your notebooks here
├── requirements.txt         # Python dependencies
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
- Solution: Add it to `requirements.txt` (Python) or `install-r-packages.R` (R) and rebuild

**Problem: Out of memory**
- Solution: Try a larger Codespace machine type (requires paid plan)

---

Happy analyzing! 🎉
