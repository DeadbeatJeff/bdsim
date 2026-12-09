# bdsim: Block Diagram Simulation for Python & GNU Octave


<div align="center">
  <img src="[https://raw.githubusercontent.com/petercorke/bdsim/main/docs/figs/bdsim_logo.png](https://raw.githubusercontent.com/petercorke/bdsim/main/docs/figs/bdsim_logo.png)" width="500" alt="bdsim logo">
  <br>
  <strong>A Pythonic block-diagram environment for the simulation and analysis of dynamic systems.</strong>
  <br><br>

<p style="font-size: 1.5em;"><em>Block diagram thinking → Python &amp; GNU Octave coding</em></p>


[![JupyterLite](https://img.shields.io/badge/Try_it_Now-JupyterLite-orange?style=for-the-badge&logo=jupyter)](https://petercorke.github.io/bdsim/lite/lab?path=notebooks/index.ipynb)
  [![PyPI version](https://img.shields.io/pypi/v/bdsim?style=for-the-badge&color=blue)](https://pypi.org/project/bdsim/)
  [![Documentation](https://img.shields.io/badge/Docs-View_Online-blue?style=for-the-badge)](https://petercorke.github.io/bdsim/)

  <p>
    <a href="[https://github.com/petercorke/bdsim](https://github.com/petercorke/bdsim)">GitHub</a> •
    <a href="[https://github.com/petercorke/bdsim/wiki](https://github.com/petercorke/bdsim/wiki)">Wiki</a> •
    <a href="[https://github.com/petercorke/bdsim/blob/main/CHANGELOG.md](https://github.com/petercorke/bdsim/blob/main/CHANGELOG.md)">Changelog</a> •
    <a href="[https://petercorke.github.io/bdsim/installation.html](https://petercorke.github.io/bdsim/installation.html)">Installation</a>
  </p>
</div>

---
### Status & Project Health
[![Build Status](https://github.com/petercorke/bdsim/actions/workflows/ci.yml/badge.svg)](https://github.com/petercorke/bdsim/actions/workflows/ci.yml)
[![Downloads](https://static.pepy.tech/badge/bdsim/month)](https://pepy.tech/projects/bdsim)
![Python Version](https://img.shields.io/pypi/pyversions/bdsim.svg)
[![Coverage](https://codecov.io/gh/petercorke/bdsim/branch/main/graph/badge.svg)](https://codecov.io/gh/petercorke/bdsim)
[![Codacy Badge](https://app.codacy.com/project/badge/Grade/d2353237272a4db4b74830da2eab0d07)](https://app.codacy.com/gh/petercorke/bdsim/dashboard)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)



### Ecosystem & Dependencies
[![A Python Robotics Package](https://raw.githubusercontent.com/petercorke/robotics-toolbox-python/master/.github/svg/py_collection.min.svg)](https://github.com/petercorke/robotics-toolbox-python)
[![QUT Centre for Robotics Open Source](https://github.com/qcr/qcr.github.io/raw/master/misc/badge.svg)](https://qcr.github.io)

[![powered by NumPy](https://img.shields.io/badge/powered_by-NumPy-013243?logo=numpy&logoColor=white)](https://numpy.org)
[![powered by SciPy](https://img.shields.io/badge/powered_by-SciPy-0054a6?logo=scipy&logoColor=white)](https://scipy.org)
[![powered by Matplotlib](https://img.shields.io/badge/powered_by-Matplotlib-11557c?logo=matplotlib&logoColor=white)](https://matplotlib.org)
[![Powered by Spatial Maths](https://raw.githubusercontent.com/petercorke/spatialmath-python/master/.github/svg/sm_powered.min.svg)](https://github.com/petercorke/spatialmath-python)

## Synopsis

**bdsim** bridges the gap between mathematical block diagrams and executable Python code. Unlike traditional graphical-only tools, it treats modelling as code, allowing you to define, simulate, and analyze continuous-time, discrete-time, or hybrid systems within a modern software engineering workflow. Wires in bdsim aren't limited to scalars; they pass NumPy arrays, dictionaries, or even SpatialMath objects seamlessly through your system, integrating directly with the Robotics and Machine Vision toolboxes.

This fork (`DeadbeatJeff/bdsim`) also bundles a native **GNU Octave package wrapper** (`DESCRIPTION`, `INDEX`, `PKG_ADD`, `PKG_DEL`, `post_install.m`, and `inst/*.m`) so `bdsim` can be installed, loaded via `pkg load bdsim`, and launched from Octave in a Simulink-like workflow.

## 🚀 Key Features

* **Python-First Workflow**: Define your systems in pure Python code. Use your preferred IDE (like VS Code), manage versions with Git, and integrate with standard unit-testing frameworks.
* **GNU Octave Integration**: Installable as an Octave package (`pkg install` / `pkg load bdsim`) backed by a local Python `.venv` subprocess bridge (`bdsim` to launch `bdedit`, `bdsim_run` to execute `.bd` diagrams and return native Octave structs, and `bdsim_bridge` to locate the `.venv` interpreter).
* **Rich Data Types**: Wires in `bdsim` aren't limited to scalars. Seamlessly pass NumPy arrays, dictionaries, or complex objects like `SE3` and `SO3` from the `spatialmath-python` library.
* **Modular & Extensible**: Adding new functionality is straightforward. Create custom blocks by simply subclassing the `Block` class.
* **Hybrid Ecosystem**: Native integration with the **Robotics Toolbox** and **Machine Vision Toolbox** for Python.
* **Powerful Editor**: Includes `bdedit`, a PySide-based graphical editor for visual system design and discovery.
* **Publication Ready**: Export diagrams or simulation data to high-quality formats such as PDF or SVG for use in publications.

## 💻 Quick Start (Python)

You can install `bdsim` directly from PyPI:

```bash
pip install bdsim
```

To include the graphical editor (`bdedit`) and its dependencies:

```bash
pip install bdsim[editor]
```

Install locally with help from the [detailed installation guide](https://petercorke.github.io/bdsim/installation.html), or skip setup and run the [browser-based JupyterLite examples](https://petercorke.github.io/bdsim/lite/lab/index.html?path=notebooks/index.ipynb).

---

## 📐 GNU Octave Package Setup & Usage

This repository includes an Octave package wrapper (`DESCRIPTION`, `INDEX`, `PKG_ADD`, `PKG_DEL`, `post_install.m`, and `inst/bdsim*.m`) that delegates GUI rendering (`bdedit`) and simulation execution (`bdsim.BDSim`) to the repository's local Python virtual environment (`.venv`) via a clean subprocess and `.mat` data bridge—avoiding in-process C-API conflicts with newer Python versions (such as Python 3.14 on Ubuntu 26.04).

### 1. Set Up the Python `.venv` Backend

From the repository root (`~/Documents/GitHub/Code/python/bdsim`):

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
pip install -e ".[editor]"
```

Verify `bdedit` launches cleanly from `.venv`:

```bash
.venv/bin/bdedit
```

### 2. Build the Octave Package Tarball

Ensure `COPYING` exists alongside `DESCRIPTION` (Octave's `pkg` manager requires `COPYING`), then package the repository into a `.tar.gz` archive outside the repo directory:

```bash
cd ~/Documents/GitHub/Code/python/bdsim
cp -n LICENSE COPYING
rm -f ../bdsim-1.4.0.tar.gz
tar -czf ../bdsim-1.4.0.tar.gz --transform 's,^\.,bdsim,' \
    --exclude='.git' --exclude='.venv' --exclude='__pycache__' .
```

### 3. Install & Load in GNU Octave

Start GNU Octave and install the tarball:

```octave
pkg install ~/Documents/GitHub/Code/python/bdsim-1.4.0.tar.gz
pkg load bdsim
```

*(To auto-load `bdsim` every time Octave starts, add `pkg load bdsim;` to your `~/.octaverc` file.)*

### 4. Octave Commands

* **Launch the graphical block diagram editor (`bdedit`), similar to `simulink` in MATLAB:**
  ```octave
  pkg load bdsim
  bdsim                    % opens an empty bdedit canvas
  bdsim ("my_model.bd")    % opens an existing .bd diagram
  ```

* **Run a saved `.bd` model and plot results in Octave:**
  ```octave
  res = bdsim_run ("my_model.bd", 10.0);        % run for T = 10.0 s
  res = bdsim_run ("my_model.bd", 10.0, 0.01);  % optional fixed time step dt
  plot (res.t, res.x);
  xlabel ("Time (s)");
  grid on;
  ```

* **Inspect the active `.venv` Python bridge paths:**
  ```octave
  [py_bin, src_dir] = bdsim_bridge ("get")
  ```

* **Updating after local wrapper edits:**
  Rebuild `../bdsim-1.4.0.tar.gz` from the repo root, then reload in Octave:
  ```octave
  pkg unload bdsim
  pkg install ~/Documents/GitHub/Code/python/bdsim-1.4.0.tar.gz
  pkg load bdsim
  ```

### 5. Git Tracking Note for `.m` Files

The upstream `.gitignore` ignores `*.m` files by default. When adding or updating Octave `.m` functions (`inst/*.m`, `post_install.m`), stage them with `git add -f`:

```bash
git add -f DESCRIPTION INDEX PKG_ADD PKG_DEL COPYING post_install.m \
           inst/bdsim.m inst/bdsim_bridge.m inst/bdsim_run.m
```

---

## Python Example

The power of bdsim lies in its conciseness. The step response of a simple first-order system can be defined and simulated in just a few lines of code:

```python
import bdsim

sim = bdsim.BDSim()
bd = sim.blockdiagram()

# Define blocks
step = bd.STEP(T=1, pos=1)
plant = bd.LTI_SISO(1, [1, 1]) # 1/(s+1)
scope = bd.SCOPE()

# Connect blocks
bd.connect(step, plant)
bd.connect(plant, scope)

bd.compile()
out = sim.run(bd, T=5)
```

## 🔍 Why bdsim?

In contrast to traditional graphical simulation tools, bdsim treats modelling as code. This ensures:

* Better Version Control: No more opaque binary blobs. Your models are searchable, diffable text.

* Seamless Integration: Incorporate SciPy solvers, PyTorch models, or custom robotic vision pipelines directly into your simulation loops.

* Scalability: Programmatically generate massive block diagrams or run large-scale batch simulations on headless servers.

## 📚 Documentation
[Full documentation](https://petercorke.github.io/bdsim/)

Access the [community wiki](https://github.com/petercorke/bdsim/wiki) for deep dives into specific block behaviours and tutorials.