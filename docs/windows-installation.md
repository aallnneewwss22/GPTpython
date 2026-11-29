# Installing GPTpython on Windows

This guide explains how to install GPTpython on a Windows machine.

## Prerequisites

### Python

Install Python 3.12 or newer from the official Python website.

Verify the installation from PowerShell:

```powershell
python --version
```

### Git

Install Git for Windows.

Verify the installation:

```powershell
git --version
```

## Clone the repository

Open PowerShell and run:

```powershell
git clone https://github.com/aallnneewwss22/GPTpython.git
cd GPTpython
```

## Create a virtual environment

Create a dedicated Python environment:

```powershell
python -m venv .venv
```

Activate it:

```powershell
.venv\Scripts\Activate.ps1
```

If PowerShell blocks script execution, adjust the execution policy according to your Windows security settings.

## Install GPTpython

Upgrade pip:

```powershell
python -m pip install --upgrade pip
```

Install the application:

```powershell
pip install .
```

For development work, install development dependencies:

```powershell
pip install .[dev]
```

## Qt dependencies

GPTpython uses PySide6. A separate Qt installation is not required for the standard Python installation path because the required Qt packages are installed through Python dependencies.

## Running GPTpython

The project is currently under active development. The exact user-facing launch command will be documented here once the application entry point is finalized.

## Running tests

For development installations:

```powershell
pytest
```

The GitHub Actions workflow also validates the project on Windows automatically.
