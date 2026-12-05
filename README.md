# FML Python setup (CSC1181)

[![setup works](https://github.com/SamiHK/fml-python-setup/actions/workflows/test.yml/badge.svg)](https://github.com/SamiHK/fml-python-setup/actions/workflows/test.yml)

One-click setup of **Python 3.14 + Jupyter** with exactly the libraries allowed in the FML exam: pandas, numpy, matplotlib, seaborn, scikit-learn, statsmodels, scipy and tensorflow (plus openpyxl for Excel files). Nothing else.

It uses your Anaconda or Miniconda if you have one; if not, it installs Miniconda (~100 MB) for you. It only adds one environment called `fml`, so your other Python setups are untouched.

## Use it

1. Click **Code → Download ZIP** above and unzip it (or `git clone` it).
2. Run the setup once (5–10 minutes):
   - **Windows:** double-click `setup_windows.bat`. If a blue "Windows protected your PC" box appears: **More info → Run anyway**.
   - **Mac:** open Terminal, type `bash ` (with a space), drag `setup_mac.command` into the window, press Enter.
3. Every day: double-click **Start FML Jupyter** (the setup creates it in the same folder). In each notebook pick the kernel **FML (Python 3.14)**.

## How you know it worked

The setup ends by running `test_setup.ipynb`, a test notebook that tries every library and every kind of data file used in the labs:

```
  OK    Python version and library versions
  OK    CSV, comma-separated (most lab files)
  OK    CSV with ';' separator (like student-mat.csv)
  OK    CSV in Windows encoding (like Online_Retail.csv)
  OK    tab-separated .txt with missing values
  OK    .tsv with read_table, and a '.csv' that is really tab-separated
  OK    file with no header row and '?' for missing (UCI .data files)
  OK    Excel .xlsx with two sheets (needs openpyxl)
  OK    JSON file
  OK    data typed into the notebook as a dict
  OK    SQLite database
  OK    built-in datasets from scikit-learn
  OK    pandas + numpy
  OK    matplotlib + seaborn plots
  OK    scipy.stats
  OK    statsmodels (OLS and logistic regression)
  OK    scikit-learn (regression, classification, trees, Naive Bayes, clustering)
  OK    TensorFlow / Keras (a small neural network)

All 18 checks passed: Python, Jupyter, the libraries and data loading all work.
```

Open `test_setup.ipynb` in Jupyter to see the code, the tables and the plots; it is also a handy reference for loading awkward files. It makes its own small sample files in `sample_data/`, so nothing needs downloading.

Run the check again any time: `conda activate fml` then `python verify.py`.

The badge at the top is the same test running automatically on fresh **Windows**, **Apple Silicon Mac** and **Intel Mac** machines (GitHub Actions), on every change and every Monday.

## Make it yours (fork it)

Click **Fork**, then edit `environment.yml`:

- **Add a library:** add a line under `pip:`, e.g. `- plotly`.
- **Different Python:** change `python=3.14` (e.g. `3.12`). The test notebook checks against whatever you put there.
- **Skip TensorFlow** (large download, quiz-only): delete the `- tensorflow` line.
- **Add a test:** add a cell to `test_setup.ipynb` whose first line is `# CHECK: what it tests` and that prints a line starting with `OK`.

Re-run the setup script: it updates the existing `fml` environment instead of starting over. Your fork runs the same automatic tests in its **Actions** tab.

## If something goes wrong

| Problem | Fix |
|---|---|
| Setup stops with an error | Copy the output and ask in the group, or open an Issue here |
| "Keep all the downloaded files together" | Unzip everything into one folder and run the setup from there |
| Windows: `conda` not recognised | You don't need to type `conda`: just double-click the `.bat` files |
| Intel Mac: TensorFlow skipped | Expected: Google has no TensorFlow build for Python 3.14 on Intel Macs. It's only needed to read Keras code in the quiz |
| `Kernel is running over TCP without encryption` warning | Normal for local Jupyter, ignore it |
| Want to start over | `conda env remove -n fml`, then run the setup again |

This is for your own laptop. The exam lab PCs already have Anaconda with these libraries.
