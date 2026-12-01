# useful_from_transformers
Useful parts and pipelines for the Transformers topic comprehension 

Install the locked dependencies with `uv` and Python 3.12. The same lockfile supports Intel and Apple Silicon Macs and glibc-based Linux on x86-64 and ARM64.

```bash
uv sync --locked --python 3.12
```

To register the project environment as a Jupyter kernel, run:
```bash
.venv/bin/python -m ipykernel install --user --name transformer-kernel --display-name "Python 3.12 (transformer)"

uv run --locked --python 3.12 jupyter kernelspec list
```
In VS Code, open the Command Palette and run **Developer: Reload Window** to refresh the kernel list.

Open .ipynb file -> Select Kernel -> Python Environments -> choose necessary kernel -> go on working in the opened file. 

