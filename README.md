# DCU Python setup

Hi! I'm Sami, a fellow student on CSC1181 and Data Management & Visualisation. Getting Python and all the libraries working on every laptop can eat up a lot of time, so I put together this one-time setup. It installs **Python 3.14 and Jupyter** with the libraries our two modules use:

| Module | Libraries |
|---|---|
| **CSC1181** Statistics and Machine Learning | pandas, numpy, matplotlib, seaborn, scikit-learn, statsmodels, scipy, tensorflow |
| **CSC1143 / CSC1175** Data Management & Visualisation | pandas, numpy, matplotlib, seaborn, bokeh |

It also installs openpyxl, so pandas can read Excel files.

> This is a student project, not an official DCU or module resource. For anything about exams (which libraries are allowed, which machines you use), go by what the lecturers say. The exam lab PCs have their own setup; this is just for your own laptop.

## Why I kept it minimal

I wanted something small that works for all of us: one Python version, only the libraries the modules actually use, and nothing else. Every extra package is one more thing that can break, so fewer packages means a smaller download, a quicker install, and fewer "it works on mine but not on yours" moments. At the end it runs a test notebook, so you know straight away whether everything works.

## What your laptop needs

Rough figures, measured on my Mac (Apple Silicon):

| | Minimum | Notes |
|---|---|---|
| **Operating system** | Windows 10 or 11 (64-bit), or macOS 12 or newer | For Linux, see "What I've tested" below |
| **Free storage** | 3 GB | The environment is about 2.1 GB (TensorFlow is about 1.2 GB of that), plus about 0.5 GB of download caches and Miniconda if you don't have it. Without TensorFlow it's about half |
| **RAM (memory)** | 4 GB | The test notebook peaks at about 0.7 GB; Jupyter and your browser use more on top |
| **CPU (processor)** | Any 64-bit processor from about 2012 onwards | TensorFlow on Windows needs AVX support, which almost every Intel or AMD processor since about 2012 has. No graphics card (GPU) needed |

You don't need admin rights: everything goes into your own user folder. Your existing Python isn't touched either. If you already have Anaconda or Miniconda, the setup uses it and just adds one new environment called `dcu`. If you have neither, it installs Miniconda (about 100 MB) in your user folder.

## How to set it up

1. On this page, click the green **Code** button, then **Download ZIP**.
2. Unzip it and keep all the files together in one folder (Documents is fine).
3. Run the setup **once**:
   - **Windows:** double-click `setup_windows.bat`.
     If a blue box says "Windows protected your PC", click **More info**, then **Run anyway**. Windows shows this for any script downloaded from the internet.
   - **Mac:** open the **Terminal** app, type `bash` and a space, drag `setup_mac.command` from the folder into the Terminal window, and press **Enter**.
4. Leave the window open until you see **"All 19 checks passed"** and **"Done"**.
5. **From then on:** double-click **Start DCU Jupyter** (the setup creates it in the same folder). Jupyter opens in your browser. In each notebook, pick the kernel **DCU (Python 3.14)** (top right).

## How you know it worked

The last step of the setup runs `test_setup.ipynb`, a small test notebook that tries each library and each type of data file we've used in the labs. Every line should start with **OK**:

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

Have a look inside `test_setup.ipynb` too. It doubles as a quick reference for loading the different file types (`sep=';'`, `encoding=`, `header=None`, `na_values=`, Excel sheets, SQLite and so on). It makes its own small sample files in a `sample_data` folder, so it doesn't download anything.

To run the check again later, open Terminal (Mac) or **Anaconda Prompt** (Windows):

```
conda activate dcu
python verify.py
```

## What I've tested, and what I haven't

I want to be upfront about this.

**Tested:**

- **Mac with Apple Silicon:** the full setup script, run end to end in an empty test folder with an existing Miniconda. All 19 checks passed. The complete output is in [proof/mac-apple-silicon.md](proof/mac-apple-silicon.md).

**Not tested yet:**

- **Windows:** I haven't been able to run it on a Windows PC yet.
- **Intel Macs:** not tested. TensorFlow is skipped there on purpose, because Google doesn't provide TensorFlow for Python 3.14 on Intel Macs.
- **Installing Miniconda from scratch:** not tested on either system.
- **Windows on ARM** (for example Surface Pro X or Snapdragon laptops): not tested.
- **Linux:** there's no script, but `conda env create -f environment.yml` should do the job.
- **Unusual setups:** Windows user names with spaces or non-English characters, work-managed laptops, antivirus that blocks scripts, networks behind a proxy.
- **Automatic tests:** there's a GitHub Actions workflow (`.github/workflows/test.yml`) to test fresh Windows, Apple Silicon Mac and Intel Mac machines. It's switched off for now and hasn't run yet.

If you try it on one of these, I'd really appreciate an **Issue** saying whether it worked (even a one-liner). That way the next person knows.

## Good to know

- **Antivirus or SmartScreen** may warn about the `.bat` file. The scripts are short plain text, so feel free to open them in a text editor and read them first.
- **Don't move the folder** after setup: the **Start DCU Jupyter** shortcut points to it. If you do move it, just run the setup again.
- **Where things come from:** the Miniconda installer comes from Anaconda's website (repo.anaconda.com); the Python packages come from conda-forge and PyPI, which are free to use.
- **TensorFlow** is the biggest download. If you don't need it, delete the `- tensorflow` line in `environment.yml` before running the setup.
- **Running the setup again is safe.** It updates the existing `dcu` environment rather than starting over.

## If something goes wrong

| What you see | What to try |
|---|---|
| The setup stops with an error | Copy the text from the window and open an Issue here (or post it in the class group) |
| "Keep all the downloaded files together in one folder" | Unzip everything into one folder and run the setup from inside it |
| Windows: `conda` is not recognised | You don't need to type `conda`; double-click the `.bat` files instead |
| Intel Mac: "TensorFlow skipped" | That's expected (see above). The other checks should still pass |
| A warning about "Kernel is running over TCP without encryption" | Normal for Jupyter on your own laptop; safe to ignore |
| A check says FAIL | Run the setup once more. If it still fails, open an Issue with the output |
| The laptop is slow or runs out of memory | Close other apps and browser tabs. If you don't need TensorFlow, remove it (see "Good to know") |
| Low on disk space after setup | In Terminal or Anaconda Prompt, run `conda clean --all -y`, then `conda activate dcu` and `pip cache purge` to clear the download caches (often 0.5 to 1 GB) |

## Removing it

Open Terminal (Mac) or Anaconda Prompt (Windows) and run:

```
conda activate dcu
jupyter kernelspec remove -y dcu
conda deactivate
conda env remove -n dcu
```

If the setup installed Miniconda for you, you can also delete the `miniconda3` folder in your user folder. Your other Python setups aren't affected.

## Making it your own (fork)

Click **Fork** at the top of this page to get your own copy, then edit `environment.yml`:

- **Add a library:** add a line under `pip:`, for example `- plotly`.
- **Use a different Python version:** change `python=3.14` (for example to `3.12`). The test notebook checks whatever version you put there.
- **Drop TensorFlow:** delete the `- tensorflow` line.
- **Add your own test:** add a cell to `test_setup.ipynb` whose first line is `# CHECK: what it tests` and that prints a line starting with `OK`.

Then run the setup script again. Fixes and improvements are very welcome as pull requests.

## Licence

MIT: free to use, change and share.

## Thanks for stopping by

If this saved you some time, a **star** (the ☆ button at the top right) would mean a lot. It also helps other students find it.

Best of luck with your studies and your exams, everyone. **Happy exams!**

Sami
