# bdsim: Block Diagram Simulation for Python & GNU Octave


<div align="center">
  <img src="https://raw.githubusercontent.com/petercorke/bdsim/main/docs/figs/bdsim_logo.png" width="500" alt="bdsim logo">
  <br>
  <strong>A Pythonic block-diagram environment for the simulation and analysis of dynamic systems.</strong>
  <br><br>

<p style="font-size: 1.5em;"><em>Block diagram thinking → Python &amp; GNU Octave coding</em></p>


[![JupyterLite](https://img.shields.io/badge/Try_it_Now-JupyterLite-orange?style=for-the-badge&logo=jupyter)](https://petercorke.github.io/bdsim/lite/lab?path=notebooks/index.ipynb)
  [![PyPI version](https://img.shields.io/pypi/v/bdsim?style=for-the-badge&color=blue)](https://pypi.org/project/bdsim/)
  [![Documentation](https://img.shields.io/badge/Docs-View_Online-blue?style=for-the-badge)](https://petercorke.github.io/bdsim/)

  <p>
    <a href="https://github.com/DeadbeatJeff/bdsim">GitHub</a> •
    <a href="https://github.com/petercorke/bdsim/wiki">Wiki</a> •
    <a href="https://github.com/DeadbeatJeff/bdsim/blob/main/CHANGELOG.md">Changelog</a> •
    <a href="https://petercorke.github.io/bdsim/installation.html">Installation</a>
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

This fork (`DeadbeatJeff/bdsim`) also bundles a native **GNU Octave package wrapper** (`DESCRIPTION`, `INDEX`, `PKG_ADD`, `PKG_DEL`, `post_install.m`, and `inst/*.m`) so `bdsim` can be installed, loaded via `pkg load bdsim`, and launched from Octave in a Simulink-like workflow on both **Ubuntu/Linux** and **Windows**.

## 🚀 Key Features

* **Python-First Workflow**: Define your systems in pure Python code. Use your preferred IDE (like VS Code), manage versions with Git, and integrate with standard unit-testing frameworks.
* **Cross-Platform GNU Octave Integration**: Installable as an Octave package (`pkg install` / `pkg load bdsim`) on Linux and Windows, backed by a local Python `.venv` subprocess bridge (`bdsim` to launch `bdedit`, `bdsim_run` to execute `.bd` diagrams and return native Octave structs, and `bdsim_bridge` to locate the `.venv` interpreter).
* **Rich Data Types**: Wires in `bdsim` aren't limited to scalars. Seamlessly pass NumPy arrays, dictionaries, or complex objects like `SE3` and `SO3` from the `spatialmath-python` library.
* **Modular & Extensible**: Adding new functionality is straightforward. Create custom blocks by simply subclassing the `Block` class.
* **Hybrid Ecosystem**: Native integration with the **Robotics Toolbox** and **Machine Vision Toolbox** for Python.
* **Powerful Editor**: Includes `bdedit`, a PySide6-based graphical editor for visual system design and discovery.
* **Publication Ready**: Export diagrams or simulation data to high-quality formats such as PDF or SVG for use in publications.

## 💻 Quick Start (Python)

You can install `bdsim` directly from PyPI:

```bash
pip install bdsim
