# Notebooks Directory

This directory is where you should place all your Jupyter notebooks for analysis.

## Sample Notebooks

We've included two sample notebooks to help you get started:

1. **sample_python_notebook.ipynb** - Demonstrates Python data analysis with pandas, matplotlib, and seaborn
2. **sample_r_notebook.ipynb** - Demonstrates R data analysis with tidyverse and ggplot2

Feel free to explore, modify, or delete these samples as needed.

## Creating New Notebooks

### In VSCode (Recommended)
1. Right-click in this directory
2. Select "New File"
3. Name it with a `.ipynb` extension (e.g., `my_analysis.ipynb`)
4. VSCode will automatically open it as a Jupyter notebook
5. Select your kernel (Python 3 or R) from the top-right

### In Jupyter Lab
1. Launch Jupyter Lab from the terminal: `jupyter lab --ip=0.0.0.0 --no-browser`
2. Navigate to the notebooks folder
3. Click "New" and select your kernel

## Tips

- Use descriptive names for your notebooks (e.g., `psa_analysis_2024.ipynb`)
- Add markdown cells to document your analysis
- Keep related notebooks in subdirectories if you have many files
- Remember to commit your notebooks to Git to save your work

## Data Files

If you need to work with data files:
- Create a `data/` directory in the repository root
- Update `.gitignore` if you don't want to commit large data files
- Use relative paths to reference data: `../data/myfile.csv`
