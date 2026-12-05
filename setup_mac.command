#!/bin/bash
# DCU Python setup (CSC1181, CSC1143/CSC1175), one-time, for Mac. Keep all the downloaded files together in one folder.
# Run:  open Terminal, type  bash  and a space, drag this file in, press Enter.
set -e
cd "$(dirname "$0")"
[ -f environment.yml ] && [ -f verify.py ] && [ -f test_setup.ipynb ] || { echo "Keep all the downloaded files together in one folder."; exit 1; }

# 1. Find conda (Anaconda / Miniconda / Miniforge), or install Miniconda
CONDA=""
for d in "$HOME/miniconda3" "$HOME/anaconda3" "$HOME/miniforge3" "$HOME/opt/anaconda3" "$HOME/opt/miniconda3" /opt/anaconda3 /opt/miniconda3 /opt/homebrew/anaconda3 /opt/homebrew/Caskroom/miniconda/base; do
  if [ -x "$d/bin/conda" ]; then CONDA="$d/bin/conda"; break; fi
done
if [ -z "$CONDA" ]; then
  echo "== Installing Miniconda (about 100 MB)..."
  curl -fsSL -o /tmp/miniconda.sh "https://repo.anaconda.com/miniconda/Miniconda3-latest-MacOSX-$(uname -m).sh"
  bash /tmp/miniconda.sh -b -p "$HOME/miniconda3"
  rm -f /tmp/miniconda.sh
  CONDA="$HOME/miniconda3/bin/conda"
  "$CONDA" init zsh bash >/dev/null   # so 'conda' works in new Terminal windows
fi
echo "== Using conda: $CONDA"

# 2. Intel Macs: TensorFlow has no build for Python 3.14, so leave it out
YML=environment.yml
if [ "$(uname -m)" = "x86_64" ]; then
  echo "== Intel Mac: installing everything except TensorFlow (quiz-only)"
  grep -v -- "- tensorflow" environment.yml > /tmp/dcu_environment.yml; YML=/tmp/dcu_environment.yml
fi

# 3. Create the environment, or update it if it already exists
if "$CONDA" env list | grep -q "^dcu "; then
  echo "== Updating the dcu environment..."; "$CONDA" env update -n dcu -f "$YML"
else
  echo "== Creating the dcu environment (this can take a while)..."; "$CONDA" env create -f "$YML"
fi

# 4. Add it to Jupyter, test, and make a launcher
"$CONDA" run -n dcu python -m ipykernel install --user --name dcu --display-name "DCU (Python 3.14)"
"$CONDA" run --no-capture-output -n dcu python verify.py
printf '#!/bin/bash\ncd "$(dirname "$0")"\n"%s" run --no-capture-output -n dcu jupyter notebook\n' "$CONDA" > "Start DCU Jupyter.command"
chmod +x "Start DCU Jupyter.command"

echo
echo "== Done. Every day: double-click 'Start DCU Jupyter.command' in this folder"
echo "   (or in Terminal: conda activate dcu, then jupyter notebook)."
echo "   In each notebook pick the kernel 'DCU (Python 3.14)'."
