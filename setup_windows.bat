@echo off
rem FML (CSC1181) one-time setup for Windows. Keep all the downloaded files together in one folder.
rem Run: double-click this file.
setlocal
cd /d "%~dp0"
if not exist environment.yml (echo Keep all the downloaded files together in one folder. & goto fail)
if not exist verify.py (echo Keep all the downloaded files together in one folder. & goto fail)
if not exist test_setup.ipynb (echo Keep all the downloaded files together in one folder. & goto fail)

rem 1. Find conda (Anaconda / Miniconda / Miniforge), or install Miniconda
set "CONDA="
for %%D in ("%UserProfile%\miniconda3" "%UserProfile%\anaconda3" "%UserProfile%\miniforge3" "%LocalAppData%\miniconda3" "%LocalAppData%\anaconda3" "%ProgramData%\miniconda3" "%ProgramData%\anaconda3") do (
  if not defined CONDA if exist "%%~D\Scripts\conda.exe" set "CONDA=%%~D\Scripts\conda.exe"
)
if defined CONDA goto have_conda
echo == Installing Miniconda (about 100 MB)...
curl -fL -o "%TEMP%\miniconda.exe" https://repo.anaconda.com/miniconda/Miniconda3-latest-Windows-x86_64.exe || goto fail
start /wait "" "%TEMP%\miniconda.exe" /InstallationType=JustMe /RegisterPython=0 /AddToPath=0 /S /D=%UserProfile%\miniconda3
del "%TEMP%\miniconda.exe"
set "CONDA=%UserProfile%\miniconda3\Scripts\conda.exe"
if not exist "%CONDA%" (echo Miniconda did not install. & goto fail)
:have_conda
echo == Using conda: %CONDA%

rem 2. Create the environment, or update it if it already exists
"%CONDA%" env list | findstr /b /c:"fml " >nul
if %errorlevel%==0 (
  echo == Updating the fml environment...
  "%CONDA%" env update -n fml -f environment.yml || goto fail
) else (
  echo == Creating the fml environment, 5-10 minutes...
  "%CONDA%" env create -f environment.yml || goto fail
)

rem 3. Add it to Jupyter, test, and make a launcher
"%CONDA%" run -n fml python -m ipykernel install --user --name fml --display-name "FML (Python 3.14)" || goto fail
"%CONDA%" run --no-capture-output -n fml python verify.py || goto fail
> "Start FML Jupyter.bat" (
  echo @echo off
  echo cd /d "%%~dp0"
  echo "%CONDA%" run --no-capture-output -n fml jupyter notebook
  echo pause
)

echo.
echo == Done. Every day: double-click "Start FML Jupyter.bat" in this folder.
echo    In each notebook pick the kernel "FML (Python 3.14)".
if not defined CI pause
exit /b 0

:fail
echo.
echo == Setup stopped. Copy the error above and send it to the group.
if not defined CI pause
exit /b 1
