# Packaging GPTpython

This document describes the current packaging status of GPTpython and the steps used to validate a distributable Python package.

## Building the package

Install the development dependencies:

```powershell
pip install .[dev]
```

Build the package artifacts:

```powershell
python -m build
```

The generated files are created in the `dist/` directory.

## Installing the local package

A local installation can be tested with:

```powershell
pip install .
```

The application can then be started with:

```powershell
python -m gptpython
```

## Current status

The project is prepared for Python package distribution. Publishing to PyPI will be handled separately after finalizing release metadata and the release workflow.
