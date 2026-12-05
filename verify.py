"""Runs test_setup.ipynb in the fml kernel and reports each check.

Run:  conda activate fml   then   python verify.py
Every line should say OK. Exit code 0 = ready, 1 = something failed.
You can also open test_setup.ipynb in Jupyter and run it yourself.
"""
import os
import sys

import nbformat
from nbclient import NotebookClient

HERE = os.path.dirname(os.path.abspath(__file__))
KERNEL = os.environ.get("FML_KERNEL", "fml")

nb = nbformat.read(os.path.join(HERE, "test_setup.ipynb"), as_version=4)
print(f"Running test_setup.ipynb in the '{KERNEL}' kernel (1-3 minutes)...\n")
try:
    NotebookClient(nb, kernel_name=KERNEL, timeout=600, allow_errors=True,
                   resources={"metadata": {"path": HERE}}).execute()
except Exception as e:  # kernel missing or would not start
    print(f"  FAIL  Jupyter kernel '{KERNEL}': {type(e).__name__}: {e}")
    sys.exit(1)

failed = 0
checks = [c for c in nb.cells if c.cell_type == "code" and c.source.startswith("# CHECK:")]
for cell in checks:
    name = cell.source.splitlines()[0].removeprefix("# CHECK:").strip()
    errors = [o for o in cell.outputs if o.output_type == "error"]
    text = "".join(o.get("text", "") for o in cell.outputs if o.output_type == "stream")
    ok_lines = [line[3:].strip() for line in text.splitlines() if line.startswith("OK")]
    if errors or not ok_lines:
        failed += 1
        why = f"{errors[0].ename}: {errors[0].evalue}" if errors else "no OK line printed"
        print(f"  FAIL  {name}\n        {why}")
    else:
        print(f"  OK    {name}\n        {ok_lines[-1]}")

print()
if failed:
    print(f"{failed} of {len(checks)} checks FAILED. Copy the output above and ask for help.")
else:
    print(f"All {len(checks)} checks passed: Python, Jupyter, the libraries and data loading all work.")
sys.exit(1 if failed else 0)
