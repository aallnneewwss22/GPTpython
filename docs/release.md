# Release workflow

This document describes the current release preparation process for GPTpython.

## Building release artifacts locally

Install the build tool:

```powershell
python -m pip install build
```

Build the package:

```powershell
python -m build
```

The generated artifacts are placed in `dist/`.

## GitHub Actions

The release workflow builds the package when a version tag is pushed:

```text
v*
```

It can also be started manually from GitHub Actions.

## Publishing

Publishing to PyPI is intentionally not automated yet. A future release step can add trusted publishing or another secure publishing mechanism.
