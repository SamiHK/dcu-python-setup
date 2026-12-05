# Proof: full setup run on a Mac (Apple Silicon)

This is the complete output from when I ran `setup_mac.command` end to end on my Mac. I ran it in an empty test folder, so nothing from my own setup was reused.

| | |
|---|---|
| Date | 2026-12-05 03:15 GMT |
| Computer | Apple Silicon Mac (Apple M5), macOS 27.3 |
| Version tested | commit `4444a8d` of this repository (downloaded as a ZIP would be) |
| Conda | an existing Miniconda (conda 26.7.1) |
| Result | **All 19 checks passed**, exit code 0 |
| Time | about 2 minutes (110 seconds) on a fast connection |
| Space used | environment 2.1 GB, download caches about 0.5 GB |

Later commits only changed wording (README, and the "this can take a while" message in the scripts).

## Installed versions

```
Python 3.14.10
pandas       3.1.2
numpy        2.5.5
matplotlib   3.11.2
seaborn      0.13.2
bokeh        3.10.2
scipy        1.18.1
sklearn      1.9.1
statsmodels  0.15.0
tensorflow   2.22.0
openpyxl     3.1.5
notebook     7.6.6
```

## Test results

```
Running test_setup.ipynb in the 'dcu' kernel (1-3 minutes)...

  OK    Python version and library versions
        Python 3.14.10 on Darwin arm64
  OK    CSV, comma-separated (most lab files)
        read_csv: (3, 2)
  OK    CSV with ';' separator (like student-mat.csv)
        sep=';': (2, 3) (without it: (2, 1) )
  OK    CSV in Windows encoding (like Online_Retail.csv)
        encoding='latin-1': ['Café mug', '£3.50']
  OK    tab-separated .txt with missing values (Weeks 1-4 files like my_dataset.txt)
        sep='	' .txt: (3, 3) missing: 2
  OK    .tsv with read_table, and a '.csv' that is really tab-separated (like iris.data.csv)
        read_table + tab '.csv' + strip names: ['sepal_length', 'species']
  OK    file with no header row and '?' for missing (UCI .data files)
        header=None + names + na_values='?': (3, 5)
  OK    Excel .xlsx with two sheets (needs openpyxl)
        read_excel: ['2025', '2026'] (2, 2)
  OK    JSON file
        read_json: (2, 2)
  OK    data typed into the notebook as a dict (like the admissions data in Lab 8b)
        DataFrame from dict: (4, 3)
  OK    SQLite database (Week 5 data sources; sqlite3 is built into Python)
        sqlite3 + read_sql: (1, 2)
  OK    built-in datasets from scikit-learn (no file needed)
        load_iris / load_diabetes: (150, 5) (442, 11)
  OK    pandas + numpy (summary, groupby, missing values, IQR)
        pandas/numpy: describe, groupby, IQR outliers in bmi = 3
  OK    matplotlib + seaborn plots
        matplotlib + seaborn: 3 plots drawn and saved
  OK    bokeh interactive chart (Data Management & Visualisation labs)
        bokeh 3.10.2: interactive scatter shown and saved as HTML
  OK    scipy.stats (tests and distributions)
        scipy.stats: t-test p = 3.7e-17, chi-square p = 1.0e-23, norm.cdf(1.96) = 0.975
  OK    statsmodels (OLS and logistic regression with p-values)
        statsmodels: OLS R2 = 0.40, logit converged = True
  OK    scikit-learn (split, scale, regression, classification, trees, Naive Bayes, clustering)
        scikit-learn: regression R2 = 0.45 | accuracy: logistic 0.96, tree 0.97, NB 0.95 | KMeans silhouette 0.46, DBSCAN noise 26
  OK    TensorFlow / Keras (a small neural network)
        TensorFlow 2.22.0: 67-parameter network trained, accuracy 0.45

All 19 checks passed: Python, Jupyter, the libraries and data loading all work.

== Done. Every day: double-click 'Start DCU Jupyter.command' in this folder
   (or in Terminal: conda activate dcu, then jupyter notebook).
   In each notebook pick the kernel 'DCU (Python 3.14)'.
real 110.80
user 37.15
sys 13.37
exit=0
```

<details><summary>Full setup log (click to open)</summary>

```
== Using conda: /opt/miniconda3/bin/conda
== Creating the dcu environment (5-10 minutes)...
Retrieving notices: ...working... done
Channels:
 - conda-forge
 - nodefaults
Platform: osx-arm64
Collecting package metadata (repodata.json): ...working... done
Solving environment: ...working... done

## Package Plan ##

  environment location: ~/test/envs/dcu

  added / updated specs:
    - pip
    - python=3.14


The following packages will be downloaded:

    package                    |            build
    ---------------------------|-----------------
    bzip2-1.0.8                |      h4e30115_10         122 KB  conda-forge
    ca-certificates-2026.11.20 |       hbd8a1cb_0         121 KB  conda-forge
    libexpat-2.11.0            |       h367fcd6_0          71 KB  conda-forge
    libffi-3.7.0               |       h47dc5ef_1          43 KB  conda-forge
    liblzma-5.8.5              |       hd9a3630_0          91 KB  conda-forge
    libmpdec-4.0.0             |       h84a0fba_2          72 KB  conda-forge
    libpython-3.14.10          |h0af5753_101_cp314         1.8 MB  conda-forge
    libsqlite-3.54.1           |     h34a968b_101         927 KB  conda-forge
    libzlib-1.3.2              |       hd9a3630_4          48 KB  conda-forge
    ncurses-6.6                |       he64c551_1         785 KB  conda-forge
    openssl-3.6.5              |       h55eecbc_0         3.0 MB  conda-forge
    pip-26.3                   |     pyh145f28c_0         1.1 MB  conda-forge
    python-3.14.10             |h44ed58d_101_cp314        11.9 MB  conda-forge
    python_abi-3.14            |          9_cp314           7 KB  conda-forge
    readline-8.3               |       h8b90a29_1         307 KB  conda-forge
    tk-8.6.13                  |       hbeba79b_4         3.2 MB  conda-forge
    tzdata-2026e               |       h5d301ff_0         116 KB  conda-forge
    zstd-1.6.0                 |       hc9dc16f_0         380 KB  conda-forge
    ------------------------------------------------------------
                                           Total:        23.9 MB

The following NEW packages will be INSTALLED:

  bzip2              conda-forge/osx-arm64::bzip2-1.0.8-h4e30115_10 
  ca-certificates    conda-forge/noarch::ca-certificates-2026.11.20-hbd8a1cb_0 
  libexpat           conda-forge/osx-arm64::libexpat-2.11.0-h367fcd6_0 
  libffi             conda-forge/osx-arm64::libffi-3.7.0-h47dc5ef_1 
  liblzma            conda-forge/osx-arm64::liblzma-5.8.5-hd9a3630_0 
  libmpdec           conda-forge/osx-arm64::libmpdec-4.0.0-h84a0fba_2 
  libpython          conda-forge/osx-arm64::libpython-3.14.10-h0af5753_101_cp314 
  libsqlite          conda-forge/osx-arm64::libsqlite-3.54.1-h34a968b_101 
  libzlib            conda-forge/osx-arm64::libzlib-1.3.2-hd9a3630_4 
  ncurses            conda-forge/osx-arm64::ncurses-6.6-he64c551_1 
  openssl            conda-forge/osx-arm64::openssl-3.6.5-h55eecbc_0 
  pip                conda-forge/noarch::pip-26.3-pyh145f28c_0 
  python             conda-forge/osx-arm64::python-3.14.10-h44ed58d_101_cp314 
  python_abi         conda-forge/noarch::python_abi-3.14-9_cp314 
  readline           conda-forge/osx-arm64::readline-8.3-h8b90a29_1 
  tk                 conda-forge/osx-arm64::tk-8.6.13-hbeba79b_4 
  tzdata             conda-forge/noarch::tzdata-2026e-h5d301ff_0 
  zstd               conda-forge/osx-arm64::zstd-1.6.0-hc9dc16f_0 



Downloading and Extracting Packages: ...working... done
Preparing transaction: ...working... done
Verifying transaction: ...working... done
Executing transaction: ...working... done
Installing pip dependencies: ...working... Ran pip subprocess with arguments:
['~/test/envs/dcu/bin/python', '-m', 'pip', 'install', '-U', '-r', '~/test/repo/condaenv.pugu37ur.requirements.txt', '--exists-action=b']
Pip subprocess output:
Collecting pandas (from -r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 1))
  Downloading pandas-3.1.2-cp314-cp314-macosx_11_0_arm64.whl.metadata (16 kB)
Collecting numpy (from -r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 2))
  Downloading numpy-2.5.5-cp314-cp314-macosx_14_0_arm64.whl.metadata (6.6 kB)
Collecting matplotlib (from -r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 3))
  Downloading matplotlib-3.11.2-cp314-cp314-macosx_11_0_arm64.whl.metadata (80 kB)
Collecting seaborn (from -r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 4))
  Downloading seaborn-0.13.2-py3-none-any.whl.metadata (5.4 kB)
Collecting openpyxl (from -r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 5))
  Downloading openpyxl-3.1.5-py2.py3-none-any.whl.metadata (2.5 kB)
Collecting scikit-learn (from -r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 6))
  Downloading scikit_learn-1.9.1-cp314-cp314-macosx_12_0_arm64.whl.metadata (9.3 kB)
Collecting statsmodels (from -r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 7))
  Downloading statsmodels-0.15.0-cp314-cp314-macosx_11_0_arm64.whl.metadata (9.6 kB)
Collecting scipy (from -r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 8))
  Downloading scipy-1.18.1-cp314-cp314-macosx_14_0_arm64.whl.metadata (62 kB)
Collecting bokeh (from -r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 9))
  Downloading bokeh-3.10.2-py3-none-any.whl.metadata (11 kB)
Collecting notebook (from -r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading notebook-7.6.6-py3-none-any.whl.metadata (10 kB)
Collecting ipykernel (from -r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading ipykernel-7.4.0-py3-none-any.whl.metadata (3.4 kB)
Collecting tensorflow (from -r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading tensorflow-2.22.0-cp314-cp314-macosx_12_0_arm64.whl.metadata (4.5 kB)
Collecting python-dateutil>=2.9.0 (from pandas->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 1))
  Downloading python_dateutil-4.0.0-py3-none-any.whl.metadata (7.3 kB)
Collecting contourpy>=1.0.1 (from matplotlib->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 3))
  Downloading contourpy-1.4.0-cp314-cp314-macosx_11_0_arm64.whl.metadata (3.8 kB)
Collecting cycler>=0.10 (from matplotlib->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 3))
  Downloading cycler-0.12.1-py3-none-any.whl.metadata (3.8 kB)
Collecting fonttools>=4.28.2 (from matplotlib->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 3))
  Downloading fonttools-4.69.1-cp314-cp314-macosx_10_15_universal2.whl.metadata (147 kB)
Collecting kiwisolver>=1.3.1 (from matplotlib->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 3))
  Downloading kiwisolver-1.5.1-cp314-cp314-macosx_11_0_arm64.whl.metadata (5.2 kB)
Collecting packaging>=20.0 (from matplotlib->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 3))
  Downloading packaging-26.4-py3-none-any.whl.metadata (3.5 kB)
Collecting pillow>=9 (from matplotlib->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 3))
  Downloading pillow-13.0.0-cp314-cp314-macosx_11_0_arm64.whl.metadata (9.1 kB)
Collecting pyparsing>=3 (from matplotlib->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 3))
  Downloading pyparsing-3.3.3-py3-none-any.whl.metadata (5.9 kB)
Collecting et-xmlfile (from openpyxl->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 5))
  Downloading et_xmlfile-2.0.0-py3-none-any.whl.metadata (2.7 kB)
Collecting joblib>=1.4.0 (from scikit-learn->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 6))
  Downloading joblib-1.6.0-py3-none-any.whl.metadata (6.5 kB)
Collecting narwhals>=2.0.1 (from scikit-learn->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 6))
  Downloading narwhals-2.30.0-py3-none-any.whl.metadata (15 kB)
Collecting threadpoolctl>=3.5.0 (from scikit-learn->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 6))
  Downloading threadpoolctl-3.8.0-py3-none-any.whl.metadata (29 kB)
Collecting patsy>=0.5.6 (from statsmodels->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 7))
  Downloading patsy-1.0.3-py2.py3-none-any.whl.metadata (3.7 kB)
Collecting formulaic>=1.1.0 (from statsmodels->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 7))
  Downloading formulaic-1.2.2-py3-none-any.whl.metadata (7.0 kB)
Collecting jinja2>=2.9 (from bokeh->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 9))
  Downloading jinja2-3.1.6-py3-none-any.whl.metadata (2.9 kB)
Collecting pyyaml>=3.10 (from bokeh->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 9))
  Downloading pyyaml-6.0.4-cp314-cp314-macosx_11_0_arm64.whl.metadata (2.3 kB)
Collecting tornado>=6.2 (from bokeh->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 9))
  Downloading tornado-6.6.2-cp311-abi3-macosx_10_9_universal2.whl.metadata (2.6 kB)
Collecting xyzservices>=2021.09.1 (from bokeh->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 9))
  Downloading xyzservices-2026.9.1-py3-none-any.whl.metadata (4.1 kB)
Collecting jupyter-builder<2,>=1.0.2 (from notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading jupyter_builder-1.3.1-py3-none-any.whl.metadata (8.5 kB)
Collecting jupyter-server<3,>=2.19.0 (from notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading jupyter_server-2.21.1-py3-none-any.whl.metadata (8.5 kB)
Collecting jupyterlab-server<3,>=2.28.0 (from notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading jupyterlab_server-2.28.1-py3-none-any.whl.metadata (5.8 kB)
Collecting jupyterlab<4.7,>=4.6.7 (from notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading jupyterlab-4.6.7-py3-none-any.whl.metadata (16 kB)
Collecting notebook-shim<0.3,>=0.2 (from notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading notebook_shim-0.2.4-py3-none-any.whl.metadata (4.0 kB)
Collecting jupyter-core (from jupyter-builder<2,>=1.0.2->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading jupyter_core-5.9.1-py3-none-any.whl.metadata (1.5 kB)
Collecting traitlets (from jupyter-builder<2,>=1.0.2->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading traitlets-5.16.1-py3-none-any.whl.metadata (10 kB)
Collecting anyio>=3.1.0 (from jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading anyio-4.16.0-py3-none-any.whl.metadata (4.7 kB)
Collecting argon2-cffi>=21.1 (from jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading argon2_cffi-25.1.0-py3-none-any.whl.metadata (4.1 kB)
Collecting jupyter-client>=7.4.4 (from jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading jupyter_client-8.10.0-py3-none-any.whl.metadata (8.5 kB)
Collecting jupyter-events>=0.11.0 (from jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading jupyter_events-0.12.1-py3-none-any.whl.metadata (5.8 kB)
Collecting jupyter-server-terminals>=0.4.4 (from jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading jupyter_server_terminals-0.5.4-py3-none-any.whl.metadata (5.9 kB)
Collecting nbconvert>=6.4.4 (from jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading nbconvert-7.17.2-py3-none-any.whl.metadata (8.4 kB)
Collecting nbformat>=5.3.0 (from jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading nbformat-5.11.1-py3-none-any.whl.metadata (3.7 kB)
Collecting prometheus-client>=0.9 (from jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading prometheus_client-0.26.0-py3-none-any.whl.metadata (2.1 kB)
Collecting pyzmq>=24 (from jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading pyzmq-27.3.0-cp312-abi3-macosx_10_15_universal2.whl.metadata (3.8 kB)
Collecting send2trash>=1.8.2 (from jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading send2trash-2.2.0-py3-none-any.whl.metadata (4.1 kB)
Collecting terminado>=0.8.3 (from jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading terminado-0.18.1-py3-none-any.whl.metadata (5.8 kB)
Collecting websocket-client>=1.7 (from jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading websocket_client-1.9.2-py3-none-any.whl.metadata (8.3 kB)
Collecting async-lru>=1.0.0 (from jupyterlab<4.7,>=4.6.7->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading async_lru-2.4.0-py3-none-any.whl.metadata (10 kB)
Collecting httpx<1,>=0.25.0 (from jupyterlab<4.7,>=4.6.7->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading httpx-0.29.0-py3-none-any.whl.metadata (7.1 kB)
Collecting jupyter-lsp>=2.0.0 (from jupyterlab<4.7,>=4.6.7->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading jupyter_lsp-2.3.1-py3-none-any.whl.metadata (1.8 kB)
Collecting certifi (from httpx<1,>=0.25.0->jupyterlab<4.7,>=4.6.7->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading certifi-2026.11.20-py3-none-any.whl.metadata (2.5 kB)
Collecting httpcore==1.* (from httpx<1,>=0.25.0->jupyterlab<4.7,>=4.6.7->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading httpcore-1.0.9-py3-none-any.whl.metadata (21 kB)
Collecting idna (from httpx<1,>=0.25.0->jupyterlab<4.7,>=4.6.7->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading idna-3.21-py3-none-any.whl.metadata (7.2 kB)
Collecting h11>=0.16 (from httpcore==1.*->httpx<1,>=0.25.0->jupyterlab<4.7,>=4.6.7->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading h11-0.16.0-py3-none-any.whl.metadata (8.3 kB)
Collecting babel>=2.10 (from jupyterlab-server<3,>=2.28.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading babel-2.19.0-py3-none-any.whl.metadata (2.6 kB)
Collecting json5>=0.9.0 (from jupyterlab-server<3,>=2.28.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading json5-0.17.3-py3-none-any.whl.metadata (27 kB)
Collecting jsonschema>=4.18.0 (from jupyterlab-server<3,>=2.28.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading jsonschema-4.26.0-py3-none-any.whl.metadata (7.6 kB)
Collecting requests>=2.31 (from jupyterlab-server<3,>=2.28.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading requests-2.34.2-py3-none-any.whl.metadata (4.8 kB)
Collecting appnope>=0.1.2 (from ipykernel->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading appnope-1.0.0-py3-none-any.whl.metadata (982 bytes)
Collecting comm>=0.1.1 (from ipykernel->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading comm-0.2.3-py3-none-any.whl.metadata (3.7 kB)
Collecting debugpy>=1.6.5 (from ipykernel->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading debugpy-1.8.22-cp314-cp314-macosx_15_0_universal2.whl.metadata (1.4 kB)
Collecting ipython>=7.23.1 (from ipykernel->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading ipython-9.19.1-py3-none-any.whl.metadata (4.6 kB)
Collecting matplotlib-inline>=0.1 (from ipykernel->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading matplotlib_inline-0.2.2-py3-none-any.whl.metadata (2.4 kB)
Collecting nest-asyncio2>=1.7.0 (from ipykernel->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading nest_asyncio2-1.7.4-py3-none-any.whl.metadata (7.0 kB)
Collecting absl-py>=1.0.0 (from tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading absl_py-2.5.1-py3-none-any.whl.metadata (3.3 kB)
Collecting astunparse>=1.6.0 (from tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading astunparse-1.6.3-py2.py3-none-any.whl.metadata (4.4 kB)
Collecting flatbuffers>=25.9.23 (from tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading flatbuffers-25.12.19-py2.py3-none-any.whl.metadata (1.0 kB)
Collecting gast!=0.5.0,!=0.5.1,!=0.5.2,>=0.2.1 (from tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading gast-0.7.0-py3-none-any.whl.metadata (1.5 kB)
Collecting google_pasta>=0.1.1 (from tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading google_pasta-0.2.0-py3-none-any.whl.metadata (814 bytes)
Collecting libclang>=13.0.0 (from tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading libclang-18.1.1-1-py2.py3-none-macosx_11_0_arm64.whl.metadata (5.2 kB)
Collecting opt_einsum>=2.3.2 (from tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading opt_einsum-3.4.0-py3-none-any.whl.metadata (6.3 kB)
Collecting protobuf<8.0.0,>=6.31.1 (from tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading protobuf-7.36.2-cp310-abi3-macosx_10_9_universal2.whl.metadata (595 bytes)
Collecting six>=1.12.0 (from tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading six-1.17.0-py2.py3-none-any.whl.metadata (1.7 kB)
Collecting termcolor>=1.1.0 (from tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading termcolor-3.3.0-py3-none-any.whl.metadata (6.5 kB)
Collecting typing_extensions>=3.6.6 (from tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading typing_extensions-4.16.0-py3-none-any.whl.metadata (3.3 kB)
Collecting wrapt>=1.11.0 (from tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading wrapt-2.5.2-cp314-cp314-macosx_11_0_arm64.whl.metadata (7.6 kB)
Collecting grpcio<2.0,>=1.24.3 (from tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading grpcio-1.86.0-cp314-cp314-macosx_11_0_universal2.whl.metadata (3.8 kB)
Collecting keras>=3.12.0 (from tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading keras-3.16.0-py3-none-any.whl.metadata (6.7 kB)
Collecting h5py~=3.15.1 (from tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading h5py-3.15.1-cp314-cp314-macosx_11_0_arm64.whl.metadata (3.0 kB)
Collecting ml_dtypes<1.0.0,>=0.5.1 (from tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading ml_dtypes-0.7.0-cp314-cp314-macosx_10_15_universal2.whl.metadata (11 kB)
Collecting charset_normalizer<4,>=2 (from requests>=2.31->jupyterlab-server<3,>=2.28.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading charset_normalizer-3.5.3-cp314-cp314-macosx_10_15_universal2.whl.metadata (43 kB)
Collecting urllib3<3,>=1.26 (from requests>=2.31->jupyterlab-server<3,>=2.28.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading urllib3-2.8.0-py3-none-any.whl.metadata (7.4 kB)
Collecting argon2-cffi-bindings (from argon2-cffi>=21.1->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading argon2_cffi_bindings-26.2.0-cp310-abi3-macosx_11_0_arm64.whl.metadata (7.6 kB)
Collecting wheel<1.0,>=0.23.0 (from astunparse>=1.6.0->tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading wheel-0.48.0-py3-none-any.whl.metadata (2.3 kB)
Collecting interface-meta>=1.2.0 (from formulaic>=1.1.0->statsmodels->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 7))
  Downloading interface_meta-2.0.1-py3-none-any.whl.metadata (6.4 kB)
Collecting wrapt>=1.11.0 (from tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading wrapt-2.6.0.dev1-cp314-cp314-macosx_11_0_arm64.whl.metadata (7.6 kB)
Collecting ipython-pygments-lexers>=1.0.0 (from ipython>=7.23.1->ipykernel->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading ipython_pygments_lexers-1.2.0-py3-none-any.whl.metadata (1.5 kB)
Collecting jedi>=0.18.2 (from ipython>=7.23.1->ipykernel->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading jedi-0.20.1-py2.py3-none-any.whl.metadata (23 kB)
Collecting pexpect>4.6 (from ipython>=7.23.1->ipykernel->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading pexpect-4.9.0-py2.py3-none-any.whl.metadata (2.5 kB)
Collecting prompt_toolkit<3.1.0,>=3.0.41 (from ipython>=7.23.1->ipykernel->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading prompt_toolkit-3.0.53-py3-none-any.whl.metadata (6.4 kB)
Collecting psutil>=7 (from ipython>=7.23.1->ipykernel->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading psutil-7.2.2-cp36-abi3-macosx_11_0_arm64.whl.metadata (22 kB)
Collecting pygments>=2.14.0 (from ipython>=7.23.1->ipykernel->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading pygments-2.21.0-py3-none-any.whl.metadata (2.5 kB)
Collecting stack_data>=0.6.0 (from ipython>=7.23.1->ipykernel->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading stack_data-0.6.3-py3-none-any.whl.metadata (18 kB)
Collecting wcwidth>=0.1.4 (from prompt_toolkit<3.1.0,>=3.0.41->ipython>=7.23.1->ipykernel->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading wcwidth-0.9.6-cp310-abi3-macosx_11_0_arm64.whl.metadata (26 kB)
Collecting parso<0.9.0,>=0.8.7 (from jedi>=0.18.2->ipython>=7.23.1->ipykernel->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading parso-0.8.7-py2.py3-none-any.whl.metadata (8.2 kB)
Collecting MarkupSafe>=2.0 (from jinja2>=2.9->bokeh->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 9))
  Downloading markupsafe-3.0.4-cp314-cp314-macosx_11_0_arm64.whl.metadata (2.7 kB)
Collecting cloudpickle>=3.0 (from joblib>=1.4.0->scikit-learn->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 6))
  Downloading cloudpickle-3.1.3-py3-none-any.whl.metadata (7.1 kB)
Collecting attrs>=22.2.0 (from jsonschema>=4.18.0->jupyterlab-server<3,>=2.28.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading attrs-26.1.0-py3-none-any.whl.metadata (8.8 kB)
Collecting jsonschema-specifications>=2023.03.6 (from jsonschema>=4.18.0->jupyterlab-server<3,>=2.28.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading jsonschema_specifications-2025.9.1-py3-none-any.whl.metadata (2.9 kB)
Collecting referencing>=0.28.4 (from jsonschema>=4.18.0->jupyterlab-server<3,>=2.28.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading referencing-0.37.0-py3-none-any.whl.metadata (2.8 kB)
Collecting rpds-py>=0.25.0 (from jsonschema>=4.18.0->jupyterlab-server<3,>=2.28.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading rpds_py-2026.9.1-cp314-cp314-macosx_11_0_arm64.whl.metadata (4.1 kB)
Collecting platformdirs>=2.5 (from jupyter-core->jupyter-builder<2,>=1.0.2->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading platformdirs-4.14.9-py3-none-any.whl.metadata (5.7 kB)
Collecting python-json-logger>=2.0.4 (from jupyter-events>=0.11.0->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading python_json_logger-4.2.0-py3-none-any.whl.metadata (2.9 kB)
Collecting rfc3339-validator (from jupyter-events>=0.11.0->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading rfc3339_validator-0.1.4-py2.py3-none-any.whl.metadata (1.5 kB)
Collecting rfc3986-validator>=0.1.1 (from jupyter-events>=0.11.0->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading rfc3986_validator-0.1.1-py2.py3-none-any.whl.metadata (1.7 kB)
Collecting fqdn (from jsonschema[format-nongpl]>=4.18.0->jupyter-events>=0.11.0->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading fqdn-1.6.0-py3-none-any.whl.metadata (9.4 kB)
Collecting isoduration (from jsonschema[format-nongpl]>=4.18.0->jupyter-events>=0.11.0->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading isoduration-20.11.0-py3-none-any.whl.metadata (5.7 kB)
Collecting jsonpointer>1.13 (from jsonschema[format-nongpl]>=4.18.0->jupyter-events>=0.11.0->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading jsonpointer-3.12-py3-none-any.whl.metadata (2.7 kB)
Collecting rfc3987-syntax>=1.1.0 (from jsonschema[format-nongpl]>=4.18.0->jupyter-events>=0.11.0->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading rfc3987_syntax-1.1.0-py3-none-any.whl.metadata (7.7 kB)
Collecting uri-template (from jsonschema[format-nongpl]>=4.18.0->jupyter-events>=0.11.0->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading uri_template-1.3.0-py3-none-any.whl.metadata (8.8 kB)
Collecting webcolors>=24.6.0 (from jsonschema[format-nongpl]>=4.18.0->jupyter-events>=0.11.0->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading webcolors-25.10.0-py3-none-any.whl.metadata (2.2 kB)
Collecting rich (from keras>=3.12.0->tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading rich-15.0.0-py3-none-any.whl.metadata (18 kB)
Collecting namex (from keras>=3.12.0->tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading namex-0.1.0-py3-none-any.whl.metadata (322 bytes)
Collecting optree (from keras>=3.12.0->tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading optree-0.20.0-cp314-cp314-macosx_11_0_arm64.whl.metadata (32 kB)
Collecting beautifulsoup4 (from nbconvert>=6.4.4->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading beautifulsoup4-4.15.0-py3-none-any.whl.metadata (3.8 kB)
Collecting bleach!=5.0.0 (from bleach[css]!=5.0.0->nbconvert>=6.4.4->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading bleach-6.4.0-py3-none-any.whl.metadata (32 kB)
Collecting defusedxml (from nbconvert>=6.4.4->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading defusedxml-0.7.1-py2.py3-none-any.whl.metadata (32 kB)
Collecting jupyterlab-pygments (from nbconvert>=6.4.4->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading jupyterlab_pygments-0.3.0-py3-none-any.whl.metadata (4.4 kB)
Collecting mistune<4,>=2.0.3 (from nbconvert>=6.4.4->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading mistune-3.4.0-py3-none-any.whl.metadata (2.1 kB)
Collecting nbclient>=0.5.0 (from nbconvert>=6.4.4->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading nbclient-0.11.0-py3-none-any.whl.metadata (7.3 kB)
Collecting pandocfilters>=1.4.1 (from nbconvert>=6.4.4->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading pandocfilters-1.5.1-py2.py3-none-any.whl.metadata (9.0 kB)
Collecting webencodings (from bleach!=5.0.0->bleach[css]!=5.0.0->nbconvert>=6.4.4->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading webencodings-0.6.1-py3-none-any.whl.metadata (3.4 kB)
Collecting tinycss2>=1.1.0 (from bleach[css]!=5.0.0->nbconvert>=6.4.4->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading tinycss2-1.5.1-py3-none-any.whl.metadata (3.0 kB)
Collecting fastjsonschema>=2.15 (from nbformat>=5.3.0->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading fastjsonschema-2.22.3-py3-none-any.whl.metadata (2.1 kB)
Collecting ptyprocess>=0.5 (from pexpect>4.6->ipython>=7.23.1->ipykernel->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading ptyprocess-0.7.0-py2.py3-none-any.whl.metadata (1.3 kB)
Collecting tzdata (from python-dateutil>=2.9.0->pandas->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 1))
  Downloading tzdata-2026.6-py2.py3-none-any.whl.metadata (1.4 kB)
Collecting lark>=1.2.2 (from rfc3987-syntax>=1.1.0->jsonschema[format-nongpl]>=4.18.0->jupyter-events>=0.11.0->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading lark-1.3.1-py3-none-any.whl.metadata (1.8 kB)
Collecting executing>=1.2.0 (from stack_data>=0.6.0->ipython>=7.23.1->ipykernel->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading executing-2.3.0-py3-none-any.whl.metadata (9.1 kB)
Collecting asttokens>=2.1.0 (from stack_data>=0.6.0->ipython>=7.23.1->ipykernel->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading asttokens-3.0.2-py3-none-any.whl.metadata (5.7 kB)
Collecting pure-eval (from stack_data>=0.6.0->ipython>=7.23.1->ipykernel->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 11))
  Downloading pure_eval-0.2.4-py3-none-any.whl.metadata (6.4 kB)
Collecting cffi>=2 (from argon2-cffi-bindings->argon2-cffi>=21.1->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading cffi-2.1.1-cp314-cp314-macosx_11_0_arm64.whl.metadata (2.5 kB)
Collecting pycparser (from cffi>=2->argon2-cffi-bindings->argon2-cffi>=21.1->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading pycparser-3.12-py3-none-any.whl.metadata (9.7 kB)
Collecting soupsieve>=1.6.1 (from beautifulsoup4->nbconvert>=6.4.4->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading soupsieve-4.1.4-py3-none-any.whl.metadata (4.4 kB)
Collecting arrow>=0.15.0 (from isoduration->jsonschema[format-nongpl]>=4.18.0->jupyter-events>=0.11.0->jupyter-server<3,>=2.19.0->notebook->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 10))
  Downloading arrow-1.4.0-py3-none-any.whl.metadata (7.7 kB)
Collecting markdown-it-py>=2.2.0 (from rich->keras>=3.12.0->tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading markdown_it_py-4.3.0-py3-none-any.whl.metadata (7.9 kB)
Collecting mdurl~=0.1 (from markdown-it-py>=2.2.0->rich->keras>=3.12.0->tensorflow->-r ~/test/repo/condaenv.pugu37ur.requirements.txt (line 12))
  Downloading mdurl-0.1.2-py3-none-any.whl.metadata (1.6 kB)
Downloading pandas-3.1.2-cp314-cp314-macosx_11_0_arm64.whl (11.3 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 11.3/11.3 MB 22.0 MB/s  0:00:00
Downloading numpy-2.5.5-cp314-cp314-macosx_14_0_arm64.whl (5.5 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 5.5/5.5 MB 21.4 MB/s  0:00:00
Downloading matplotlib-3.11.2-cp314-cp314-macosx_11_0_arm64.whl (9.3 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 9.3/9.3 MB 22.2 MB/s  0:00:00
Downloading seaborn-0.13.2-py3-none-any.whl (294 kB)
Downloading openpyxl-3.1.5-py2.py3-none-any.whl (250 kB)
Downloading scikit_learn-1.9.1-cp314-cp314-macosx_12_0_arm64.whl (8.3 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 8.3/8.3 MB 22.0 MB/s  0:00:00
Downloading statsmodels-0.15.0-cp314-cp314-macosx_11_0_arm64.whl (11.6 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 11.6/11.6 MB 22.8 MB/s  0:00:00
Downloading scipy-1.18.1-cp314-cp314-macosx_14_0_arm64.whl (20.5 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 20.5/20.5 MB 22.0 MB/s  0:00:00
Downloading bokeh-3.10.2-py3-none-any.whl (6.7 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 6.7/6.7 MB 21.7 MB/s  0:00:00
Downloading notebook-7.6.6-py3-none-any.whl (5.6 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 5.6/5.6 MB 20.0 MB/s  0:00:00
Downloading jupyter_builder-1.3.1-py3-none-any.whl (950 kB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 950.9/950.9 kB 13.6 MB/s  0:00:00
Downloading jupyter_server-2.21.1-py3-none-any.whl (394 kB)
Downloading jupyterlab-4.6.7-py3-none-any.whl (17.3 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 17.3/17.3 MB 22.2 MB/s  0:00:00
Downloading httpx-0.29.0-py3-none-any.whl (73 kB)
Downloading httpcore-1.0.9-py3-none-any.whl (78 kB)
Downloading jupyterlab_server-2.28.1-py3-none-any.whl (60 kB)
Downloading notebook_shim-0.2.4-py3-none-any.whl (13 kB)
Downloading ipykernel-7.4.0-py3-none-any.whl (123 kB)
Downloading tensorflow-2.22.0-cp314-cp314-macosx_12_0_arm64.whl (245.6 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 245.6/245.6 MB 21.1 MB/s  0:00:11
Downloading grpcio-1.86.0-cp314-cp314-macosx_11_0_universal2.whl (12.6 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 12.6/12.6 MB 19.5 MB/s  0:00:00
Downloading h5py-3.15.1-cp314-cp314-macosx_11_0_arm64.whl (2.8 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 2.8/2.8 MB 21.5 MB/s  0:00:00
Downloading ml_dtypes-0.7.0-cp314-cp314-macosx_10_15_universal2.whl (739 kB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 739.4/739.4 kB 15.0 MB/s  0:00:00
Downloading protobuf-7.36.2-cp310-abi3-macosx_10_9_universal2.whl (456 kB)
Downloading requests-2.34.2-py3-none-any.whl (73 kB)
Downloading charset_normalizer-3.5.3-cp314-cp314-macosx_10_15_universal2.whl (388 kB)
Downloading idna-3.21-py3-none-any.whl (69 kB)
Downloading typing_extensions-4.16.0-py3-none-any.whl (45 kB)
Downloading urllib3-2.8.0-py3-none-any.whl (135 kB)
Downloading absl_py-2.5.1-py3-none-any.whl (137 kB)
Downloading anyio-4.16.0-py3-none-any.whl (134 kB)
Downloading appnope-1.0.0-py3-none-any.whl (4.2 kB)
Downloading argon2_cffi-25.1.0-py3-none-any.whl (14 kB)
Downloading astunparse-1.6.3-py2.py3-none-any.whl (12 kB)
Downloading six-1.17.0-py2.py3-none-any.whl (11 kB)
Downloading wheel-0.48.0-py3-none-any.whl (33 kB)
Downloading async_lru-2.4.0-py3-none-any.whl (10 kB)
Downloading babel-2.19.0-py3-none-any.whl (11.0 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 11.0/11.0 MB 22.1 MB/s  0:00:00
Downloading certifi-2026.11.20-py3-none-any.whl (127 kB)
Downloading comm-0.2.3-py3-none-any.whl (7.3 kB)
Downloading contourpy-1.4.0-cp314-cp314-macosx_11_0_arm64.whl (283 kB)
Downloading cycler-0.12.1-py3-none-any.whl (8.3 kB)
Downloading debugpy-1.8.22-cp314-cp314-macosx_15_0_universal2.whl (2.5 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 2.5/2.5 MB 20.8 MB/s  0:00:00
Downloading flatbuffers-25.12.19-py2.py3-none-any.whl (26 kB)
Downloading fonttools-4.69.1-cp314-cp314-macosx_10_15_universal2.whl (3.8 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 3.8/3.8 MB 21.9 MB/s  0:00:00
Downloading formulaic-1.2.2-py3-none-any.whl (118 kB)
Downloading gast-0.7.0-py3-none-any.whl (22 kB)
Downloading google_pasta-0.2.0-py3-none-any.whl (57 kB)
Downloading h11-0.16.0-py3-none-any.whl (37 kB)
Downloading interface_meta-2.0.1-py3-none-any.whl (15 kB)
Downloading ipython-9.19.1-py3-none-any.whl (649 kB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 649.9/649.9 kB 15.4 MB/s  0:00:00
Downloading prompt_toolkit-3.0.53-py3-none-any.whl (392 kB)
Downloading ipython_pygments_lexers-1.2.0-py3-none-any.whl (8.7 kB)
Downloading jedi-0.20.1-py2.py3-none-any.whl (4.9 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 4.9/4.9 MB 21.6 MB/s  0:00:00
Downloading parso-0.8.7-py2.py3-none-any.whl (107 kB)
Downloading jinja2-3.1.6-py3-none-any.whl (134 kB)
Downloading joblib-1.6.0-py3-none-any.whl (306 kB)
Downloading cloudpickle-3.1.3-py3-none-any.whl (22 kB)
Downloading json5-0.17.3-py3-none-any.whl (34 kB)
Downloading jsonschema-4.26.0-py3-none-any.whl (90 kB)
Downloading attrs-26.1.0-py3-none-any.whl (67 kB)
Downloading jsonschema_specifications-2025.9.1-py3-none-any.whl (18 kB)
Downloading jupyter_client-8.10.0-py3-none-any.whl (110 kB)
Downloading jupyter_core-5.9.1-py3-none-any.whl (29 kB)
Downloading jupyter_events-0.12.1-py3-none-any.whl (19 kB)
Downloading jsonpointer-3.12-py3-none-any.whl (10 kB)
Downloading jupyter_lsp-2.3.1-py3-none-any.whl (77 kB)
Downloading jupyter_server_terminals-0.5.4-py3-none-any.whl (13 kB)
Downloading keras-3.16.0-py3-none-any.whl (1.7 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 1.7/1.7 MB 19.8 MB/s  0:00:00
Downloading kiwisolver-1.5.1-cp314-cp314-macosx_11_0_arm64.whl (64 kB)
Downloading libclang-18.1.1-1-py2.py3-none-macosx_11_0_arm64.whl (25.8 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 25.8/25.8 MB 22.8 MB/s  0:00:01
Downloading markupsafe-3.0.4-cp314-cp314-macosx_11_0_arm64.whl (12 kB)
Downloading matplotlib_inline-0.2.2-py3-none-any.whl (9.5 kB)
Downloading narwhals-2.30.0-py3-none-any.whl (510 kB)
Downloading nbconvert-7.17.2-py3-none-any.whl (262 kB)
Downloading mistune-3.4.0-py3-none-any.whl (70 kB)
Downloading bleach-6.4.0-py3-none-any.whl (165 kB)
Downloading nbclient-0.11.0-py3-none-any.whl (25 kB)
Downloading nbformat-5.11.1-py3-none-any.whl (79 kB)
Downloading fastjsonschema-2.22.3-py3-none-any.whl (28 kB)
Downloading nest_asyncio2-1.7.4-py3-none-any.whl (8.5 kB)
Downloading opt_einsum-3.4.0-py3-none-any.whl (71 kB)
Downloading packaging-26.4-py3-none-any.whl (140 kB)
Downloading pandocfilters-1.5.1-py2.py3-none-any.whl (8.7 kB)
Downloading patsy-1.0.3-py2.py3-none-any.whl (233 kB)
Downloading pexpect-4.9.0-py2.py3-none-any.whl (63 kB)
Downloading pillow-13.0.0-cp314-cp314-macosx_11_0_arm64.whl (4.9 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 4.9/4.9 MB 21.0 MB/s  0:00:00
Downloading platformdirs-4.14.9-py3-none-any.whl (94 kB)
Downloading prometheus_client-0.26.0-py3-none-any.whl (64 kB)
Downloading psutil-7.2.2-cp36-abi3-macosx_11_0_arm64.whl (129 kB)
Downloading ptyprocess-0.7.0-py2.py3-none-any.whl (13 kB)
Downloading pygments-2.21.0-py3-none-any.whl (1.3 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 1.3/1.3 MB 18.1 MB/s  0:00:00
Downloading pyparsing-3.3.3-py3-none-any.whl (126 kB)
Downloading python_dateutil-4.0.0-py3-none-any.whl (92 kB)
Downloading python_json_logger-4.2.0-py3-none-any.whl (14 kB)
Downloading pyyaml-6.0.4-cp314-cp314-macosx_11_0_arm64.whl (181 kB)
Downloading pyzmq-27.3.0-cp312-abi3-macosx_10_15_universal2.whl (1.2 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 1.2/1.2 MB 18.7 MB/s  0:00:00
Downloading referencing-0.37.0-py3-none-any.whl (26 kB)
Downloading rfc3986_validator-0.1.1-py2.py3-none-any.whl (4.2 kB)
Downloading rfc3987_syntax-1.1.0-py3-none-any.whl (8.0 kB)
Downloading lark-1.3.1-py3-none-any.whl (113 kB)
Downloading rpds_py-2026.9.1-cp314-cp314-macosx_11_0_arm64.whl (341 kB)
Downloading send2trash-2.2.0-py3-none-any.whl (17 kB)
Downloading stack_data-0.6.3-py3-none-any.whl (24 kB)
Downloading asttokens-3.0.2-py3-none-any.whl (28 kB)
Downloading executing-2.3.0-py3-none-any.whl (29 kB)
Downloading termcolor-3.3.0-py3-none-any.whl (7.7 kB)
Downloading terminado-0.18.1-py3-none-any.whl (14 kB)
Downloading threadpoolctl-3.8.0-py3-none-any.whl (32 kB)
Downloading tinycss2-1.5.1-py3-none-any.whl (28 kB)
Downloading tornado-6.6.2-cp311-abi3-macosx_10_9_universal2.whl (541 kB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 541.3/541.3 kB 14.3 MB/s  0:00:00
Downloading traitlets-5.16.1-py3-none-any.whl (86 kB)
Downloading wcwidth-0.9.6-cp310-abi3-macosx_11_0_arm64.whl (643 kB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 643.3/643.3 kB 14.8 MB/s  0:00:00
Downloading webcolors-25.10.0-py3-none-any.whl (14 kB)
Downloading webencodings-0.6.1-py3-none-any.whl (8.7 kB)
Downloading websocket_client-1.9.2-py3-none-any.whl (95 kB)
Downloading wrapt-2.6.0.dev1-cp314-cp314-macosx_11_0_arm64.whl (106 kB)
Downloading xyzservices-2026.9.1-py3-none-any.whl (98 kB)
Downloading argon2_cffi_bindings-26.2.0-cp310-abi3-macosx_11_0_arm64.whl (24 kB)
Downloading cffi-2.1.1-cp314-cp314-macosx_11_0_arm64.whl (184 kB)
Downloading beautifulsoup4-4.15.0-py3-none-any.whl (109 kB)
Downloading soupsieve-4.1.4-py3-none-any.whl (62 kB)
Downloading defusedxml-0.7.1-py2.py3-none-any.whl (25 kB)
Downloading et_xmlfile-2.0.0-py3-none-any.whl (18 kB)
Downloading fqdn-1.6.0-py3-none-any.whl (12 kB)
Downloading isoduration-20.11.0-py3-none-any.whl (11 kB)
Downloading arrow-1.4.0-py3-none-any.whl (68 kB)
Downloading jupyterlab_pygments-0.3.0-py3-none-any.whl (15 kB)
Downloading namex-0.1.0-py3-none-any.whl (5.9 kB)
Downloading optree-0.20.0-cp314-cp314-macosx_11_0_arm64.whl (418 kB)
Downloading pure_eval-0.2.4-py3-none-any.whl (11 kB)
Downloading pycparser-3.12-py3-none-any.whl (62 kB)
Downloading rfc3339_validator-0.1.4-py2.py3-none-any.whl (3.5 kB)
Downloading rich-15.0.0-py3-none-any.whl (310 kB)
Downloading markdown_it_py-4.3.0-py3-none-any.whl (96 kB)
Downloading mdurl-0.1.2-py3-none-any.whl (10.0 kB)
Downloading tzdata-2026.6-py2.py3-none-any.whl (348 kB)
Downloading uri_template-1.3.0-py3-none-any.whl (11 kB)
Installing collected packages: pure-eval, ptyprocess, namex, libclang, flatbuffers, xyzservices, wrapt, websocket-client, webencodings, webcolors, wcwidth, urllib3, uri-template, tzdata, typing_extensions, traitlets, tornado, threadpoolctl, termcolor, soupsieve, six, send2trash, rpds-py, rfc3986-validator, pyzmq, pyyaml, python-json-logger, pyparsing, pygments, pycparser, psutil, protobuf, prometheus-client, platformdirs, pillow, pexpect, parso, pandocfilters, packaging, opt_einsum, numpy, nest-asyncio2, narwhals, mistune, mdurl, MarkupSafe, lark, kiwisolver, jupyterlab-pygments, jsonpointer, json5, interface-meta, idna, h11, gast, fqdn, fonttools, fastjsonschema, executing, et-xmlfile, defusedxml, debugpy, cycler, comm, cloudpickle, charset_normalizer, certifi, babel, attrs, async-lru, asttokens, appnope, absl-py, wheel, tinycss2, terminado, stack_data, scipy, rfc3987-syntax, rfc3339-validator, requests, referencing, python-dateutil, prompt_toolkit, patsy, optree, openpyxl, ml_dtypes, matplotlib-inline, markdown-it-py, jupyter-core, joblib, jinja2, jedi, ipython-pygments-lexers, httpcore, h5py, grpcio, google_pasta, contourpy, cffi, bleach, beautifulsoup4, anyio, scikit-learn, rich, pandas, matplotlib, jupyter-server-terminals, jupyter-client, jupyter-builder, jsonschema-specifications, ipython, httpx, bokeh, astunparse, arrow, argon2-cffi-bindings, seaborn, keras, jsonschema, isoduration, ipykernel, formulaic, argon2-cffi, tensorflow, statsmodels, nbformat, nbclient, jupyter-events, nbconvert, jupyter-server, notebook-shim, jupyterlab-server, jupyter-lsp, jupyterlab, notebook

Successfully installed MarkupSafe-3.0.4 absl-py-2.5.1 anyio-4.16.0 appnope-1.0.0 argon2-cffi-25.1.0 argon2-cffi-bindings-26.2.0 arrow-1.4.0 asttokens-3.0.2 astunparse-1.6.3 async-lru-2.4.0 attrs-26.1.0 babel-2.19.0 beautifulsoup4-4.15.0 bleach-6.4.0 bokeh-3.10.2 certifi-2026.11.20 cffi-2.1.1 charset_normalizer-3.5.3 cloudpickle-3.1.3 comm-0.2.3 contourpy-1.4.0 cycler-0.12.1 debugpy-1.8.22 defusedxml-0.7.1 et-xmlfile-2.0.0 executing-2.3.0 fastjsonschema-2.22.3 flatbuffers-25.12.19 fonttools-4.69.1 formulaic-1.2.2 fqdn-1.6.0 gast-0.7.0 google_pasta-0.2.0 grpcio-1.86.0 h11-0.16.0 h5py-3.15.1 httpcore-1.0.9 httpx-0.29.0 idna-3.21 interface-meta-2.0.1 ipykernel-7.4.0 ipython-9.19.1 ipython-pygments-lexers-1.2.0 isoduration-20.11.0 jedi-0.20.1 jinja2-3.1.6 joblib-1.6.0 json5-0.17.3 jsonpointer-3.12 jsonschema-4.26.0 jsonschema-specifications-2025.9.1 jupyter-builder-1.3.1 jupyter-client-8.10.0 jupyter-core-5.9.1 jupyter-events-0.12.1 jupyter-lsp-2.3.1 jupyter-server-2.21.1 jupyter-server-terminals-0.5.4 jupyterlab-4.6.7 jupyterlab-pygments-0.3.0 jupyterlab-server-2.28.1 keras-3.16.0 kiwisolver-1.5.1 lark-1.3.1 libclang-18.1.1 markdown-it-py-4.3.0 matplotlib-3.11.2 matplotlib-inline-0.2.2 mdurl-0.1.2 mistune-3.4.0 ml_dtypes-0.7.0 namex-0.1.0 narwhals-2.30.0 nbclient-0.11.0 nbconvert-7.17.2 nbformat-5.11.1 nest-asyncio2-1.7.4 notebook-7.6.6 notebook-shim-0.2.4 numpy-2.5.5 openpyxl-3.1.5 opt_einsum-3.4.0 optree-0.20.0 packaging-26.4 pandas-3.1.2 pandocfilters-1.5.1 parso-0.8.7 patsy-1.0.3 pexpect-4.9.0 pillow-13.0.0 platformdirs-4.14.9 prometheus-client-0.26.0 prompt_toolkit-3.0.53 protobuf-7.36.2 psutil-7.2.2 ptyprocess-0.7.0 pure-eval-0.2.4 pycparser-3.12 pygments-2.21.0 pyparsing-3.3.3 python-dateutil-4.0.0 python-json-logger-4.2.0 pyyaml-6.0.4 pyzmq-27.3.0 referencing-0.37.0 requests-2.34.2 rfc3339-validator-0.1.4 rfc3986-validator-0.1.1 rfc3987-syntax-1.1.0 rich-15.0.0 rpds-py-2026.9.1 scikit-learn-1.9.1 scipy-1.18.1 seaborn-0.13.2 send2trash-2.2.0 six-1.17.0 soupsieve-4.1.4 stack_data-0.6.3 statsmodels-0.15.0 tensorflow-2.22.0 termcolor-3.3.0 terminado-0.18.1 threadpoolctl-3.8.0 tinycss2-1.5.1 tornado-6.6.2 traitlets-5.16.1 typing_extensions-4.16.0 tzdata-2026.6 uri-template-1.3.0 urllib3-2.8.0 wcwidth-0.9.6 webcolors-25.10.0 webencodings-0.6.1 websocket-client-1.9.2 wheel-0.48.0 wrapt-2.6.0.dev1 xyzservices-2026.9.1

done
WARNING conda.conda_pypi.main:notify_externally_managed_future(156): 
  Did you know? You can install many PyPI packages with conda
  using the conda-pypi beta. Get started:
    https://docs.conda.io/projects/conda/en/stable/new-features.html

#
# To activate this environment, use
#
#     $ conda activate dcu
#
# To deactivate an active environment, use
#
#     $ conda deactivate

Installed kernelspec dcu in ~/test/home/Library/Jupyter/kernels/dcu
[IPKernelApp] WARNING | Kernel is running over TCP without encryption. All communication (including code and outputs) is sent in plain text and is susceptible to eavesdropping. Use IPC transport or launch with kernel manager-provisioned CurveZMQ keys to enable transport encryption.
Running test_setup.ipynb in the 'dcu' kernel (1-3 minutes)...

  OK    Python version and library versions
        Python 3.14.10 on Darwin arm64
  OK    CSV, comma-separated (most lab files)
        read_csv: (3, 2)
  OK    CSV with ';' separator (like student-mat.csv)
        sep=';': (2, 3) (without it: (2, 1) )
  OK    CSV in Windows encoding (like Online_Retail.csv)
        encoding='latin-1': ['Café mug', '£3.50']
  OK    tab-separated .txt with missing values (Weeks 1-4 files like my_dataset.txt)
        sep='	' .txt: (3, 3) missing: 2
  OK    .tsv with read_table, and a '.csv' that is really tab-separated (like iris.data.csv)
        read_table + tab '.csv' + strip names: ['sepal_length', 'species']
  OK    file with no header row and '?' for missing (UCI .data files)
        header=None + names + na_values='?': (3, 5)
  OK    Excel .xlsx with two sheets (needs openpyxl)
        read_excel: ['2025', '2026'] (2, 2)
  OK    JSON file
        read_json: (2, 2)
  OK    data typed into the notebook as a dict (like the admissions data in Lab 8b)
        DataFrame from dict: (4, 3)
  OK    SQLite database (Week 5 data sources; sqlite3 is built into Python)
        sqlite3 + read_sql: (1, 2)
  OK    built-in datasets from scikit-learn (no file needed)
        load_iris / load_diabetes: (150, 5) (442, 11)
  OK    pandas + numpy (summary, groupby, missing values, IQR)
        pandas/numpy: describe, groupby, IQR outliers in bmi = 3
  OK    matplotlib + seaborn plots
        matplotlib + seaborn: 3 plots drawn and saved
  OK    bokeh interactive chart (Data Management & Visualisation labs)
        bokeh 3.10.2: interactive scatter shown and saved as HTML
  OK    scipy.stats (tests and distributions)
        scipy.stats: t-test p = 3.7e-17, chi-square p = 1.0e-23, norm.cdf(1.96) = 0.975
  OK    statsmodels (OLS and logistic regression with p-values)
        statsmodels: OLS R2 = 0.40, logit converged = True
  OK    scikit-learn (split, scale, regression, classification, trees, Naive Bayes, clustering)
        scikit-learn: regression R2 = 0.45 | accuracy: logistic 0.96, tree 0.97, NB 0.95 | KMeans silhouette 0.46, DBSCAN noise 26
  OK    TensorFlow / Keras (a small neural network)
        TensorFlow 2.22.0: 67-parameter network trained, accuracy 0.45

All 19 checks passed: Python, Jupyter, the libraries and data loading all work.

== Done. Every day: double-click 'Start DCU Jupyter.command' in this folder
   (or in Terminal: conda activate dcu, then jupyter notebook).
   In each notebook pick the kernel 'DCU (Python 3.14)'.
real 110.80
user 37.15
sys 13.37
exit=0
```

</details>
