# Windows compatibility

GPTpython is tested on Windows through GitHub Actions using the `windows-latest` runner.

## Requirements

- Windows 10 or later
- Python 3.12
- Git

## Installation

Clone the repository and install development dependencies:

```powershell
python -m pip install --upgrade pip
pip install .[dev]
```

## Running tests

Run the quality checks locally:

```powershell
ruff check .
black --check .
pytest
```

## Notes

The CI pipeline validates the project on both Linux and Windows to detect platform-specific issues early.
