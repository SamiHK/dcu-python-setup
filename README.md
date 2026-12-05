# DCU Python setup

A one-time setup that installs **Python 3.14 and Jupyter** with the libraries used in two DCU modules:

| Module | Libraries |
|---|---|
| **CSC1181** Statistics and Machine Learning | pandas, numpy, matplotlib, seaborn, scikit-learn, statsmodels, scipy, tensorflow |
| **CSC1143 / CSC1175** Data Management & Visualisation | pandas, numpy, matplotlib, seaborn, bokeh |

It also installs openpyxl, so pandas can read Excel files.

> **Please note:** this is a student-made helper, not an official DCU or module resource. For anything about exams (which libraries are allowed, which machines you use), always follow your lecturer's instructions. The exam lab PCs have their own setup; this is only for your own laptop.

## Why this setup

The aim is a **minimal setup that works for everyone**: one Python version, only the libraries the two modules use, and nothing else. Each extra package is one more thing that can break. Fewer packages mean a smaller download, a faster install, and fewer "it works on my laptop but not on yours" problems in the labs. The test notebook then shows quickly whether everything works, so you can spend your time studying instead of fixing installs.

## What your computer needs

These are estimates. The measured figures come from an Apple Silicon Mac; older or slower laptops will take longer.

| | Minimum | Recommended | Notes |
|---|---|---|---|
| **Operating system** | Windows 10 or 11 (64-bit), or macOS 12 or newer | | Linux: see "What has been tested" below |
| **Free storage** | 3 GB | 5 GB | The environment itself is about 1.8 GB, of which TensorFlow is about 1.2 GB. Miniconda and download caches add about 1 GB. Without TensorFlow you need about 1.5 GB in total |
| **RAM (memory)** | 4 GB | 8 GB or more | The test notebook peaks at about 0.7 GB. Jupyter and your browser need more on top of that |
| **CPU (processor)** | Any 64-bit processor from about 2012 onwards | 4 or more cores | TensorFlow on Windows needs a processor with AVX support (almost every Intel or AMD processor made since about 2012). No graphics card (GPU) is needed |
| **Internet** | Needed during setup | | About 1 to 1.5 GB to download |

**Running times (estimates):**

- **Setup:** about 5 to 15 minutes, mostly downloading.
- **Test notebook:** about 10 seconds on a recent laptop; up to a minute or two on an older one.
- **Starting Jupyter:** a few seconds.

## Before you start

- **Admin rights:** not needed. Everything is installed in your own user folder.
- **Your existing Python:** left as it is. If you already have Anaconda or Miniconda, the setup uses it and only adds one new environment called `dcu`. If you have neither, it installs Miniconda (about 100 MB download) in your user folder.
- **Power and connection:** plug in your laptop and use a stable connection (not a phone hotspot with a data limit). Please don't let the laptop go to sleep during the setup.

## Steps

1. On this page, click the green **Code** button, then **Download ZIP**.
2. Unzip it. Keep all the files together in one folder, for example in Documents.
3. Run the setup **once**:
   - **Windows:** double-click `setup_windows.bat`.
     If a blue box says "Windows protected your PC", click **More info**, then **Run anyway**. This appears for any script downloaded from the internet.
   - **Mac:** open the **Terminal** app. Type `bash` followed by a space, drag `setup_mac.command` from the folder into the Terminal window, then press **Enter**.
4. Wait until you see **"All 19 checks passed"** and **"Done"**. Please don't close the window before then.
5. **Every day after that:** double-click **Start DCU Jupyter** (the setup creates it in the same folder). Jupyter opens in your browser. In each notebook, choose the kernel **DCU (Python 3.14)** (top right).

## How you know it worked

At the end, the setup runs `test_setup.ipynb`, a test notebook that tries each library and each type of data file used in the labs. Every line should start with **OK**:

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
  OK    bokeh interactive chart
  OK    scipy.stats
  OK    statsmodels (OLS and logistic regression)
  OK    scikit-learn (regression, classification, trees, Naive Bayes, clustering)
  OK    TensorFlow / Keras (a small neural network)

All 19 checks passed: Python, Jupyter, the libraries and data loading all work.
```

You can open `test_setup.ipynb` in Jupyter to see the code, tables and plots. It also works as a reference for loading the different file types. It creates its own small sample files in a `sample_data` folder, so it needs no downloads.

To run the check again later, open Terminal (Mac) or **Anaconda Prompt** (Windows) and type:

```
conda activate dcu
python verify.py
```

## What has been tested, and what has not

Please read this before relying on the setup.

**Tested:**

- **Mac with Apple Silicon:** the test notebook passes all 19 checks with Python 3.14.
- **Mac setup script with an existing Miniconda:** an earlier version of the script was run once. It created the environment and passed that version's checks. The current version has not yet been run end to end.

**Not tested yet:**

- **Windows:** the script has not yet been run on a Windows PC.
- **Intel Macs:** not tested. TensorFlow is skipped on purpose there, because Google provides no TensorFlow for Python 3.14 on Intel Macs.
- **Installing Miniconda from scratch:** not tested on either system.
- **Windows on ARM** (for example Surface Pro X or Snapdragon laptops): not tested.
- **Linux:** there is no script, but you can run `conda env create -f environment.yml` yourself.
- **Unusual setups:** Windows user names with spaces or non-English characters, work-managed laptops, antivirus software that blocks scripts, and networks behind a proxy.
- **Automatic tests:** a GitHub Actions workflow (`.github/workflows/test.yml`) is included to test fresh Windows, Apple Silicon Mac and Intel Mac machines. It is switched off for now and has not run yet.

If you try it on one of the untested setups, please open an **Issue** and say whether it worked. That helps everyone.

## Warnings

- **Antivirus or SmartScreen** may warn about the `.bat` file. The scripts are short plain text, so you can open them in a text editor and read what they do before running them.
- **Don't move the folder** after setup. The **Start DCU Jupyter** shortcut points to this folder. If you move it, run the setup again.
- **The Miniconda installer** is downloaded from Anaconda's website (repo.anaconda.com). The Python packages come from conda-forge and PyPI, which are free to use.
- **TensorFlow** is the largest download. If you don't need it, delete the `- tensorflow` line in `environment.yml` before running the setup.
- **Running the setup a second time is safe.** It updates the existing `dcu` environment instead of starting again.

## If something goes wrong

| What you see | What to do |
|---|---|
| The setup stops with an error | Copy the text from the window and open an Issue here (or ask in your class group) |
| "Keep all the downloaded files together in one folder" | Unzip everything into one folder and run the setup from inside it |
| Windows: `conda` is not recognised | You don't need to type `conda`; double-click the `.bat` files instead |
| Intel Mac: "TensorFlow skipped" | Expected (see above). The other checks should still pass |
| A warning about "Kernel is running over TCP without encryption" | Normal for Jupyter on your own laptop; you can ignore it |
| A check says FAIL | Run the setup again once. If it still fails, open an Issue with the output |
| The laptop is slow or runs out of memory | Close other apps and browser tabs. If you don't need TensorFlow, remove it (see Warnings) |
| Low on disk space after setup | In Terminal or Anaconda Prompt, run `conda clean --all -y`, then `conda activate dcu` and `pip cache purge`, to remove download caches (often 0.5 to 1 GB) |

## Removing it

To remove the environment, open Terminal (Mac) or Anaconda Prompt (Windows) and run:

```
conda activate dcu
jupyter kernelspec remove -y dcu
conda deactivate
conda env remove -n dcu
```

If the setup installed Miniconda for you, you can delete the `miniconda3` folder in your user folder as well. Your other Python setups are not affected.

## Changing it for your own needs (fork)

Click **Fork** at the top of this page to get your own copy, then edit `environment.yml`:

- **Add a library:** add a line under `pip:`, for example `- plotly`.
- **Use a different Python version:** change `python=3.14` (for example to `3.12`). The test notebook checks whatever version you put there.
- **Remove TensorFlow:** delete the `- tensorflow` line.
- **Add a test:** add a cell to `test_setup.ipynb`. Its first line must be `# CHECK: what it tests`, and it must print a line starting with `OK`.

Then run the setup script again.

## Licence

MIT: free to use, change and share.

## If this helped you

If this saved you some time, please give the repository a **star** (the ☆ button at the top right of this page). It helps other students find it. Suggestions and fixes are welcome through Issues or pull requests.

Wishing you all the very best with your studies and your exams. **Happy exams!**
