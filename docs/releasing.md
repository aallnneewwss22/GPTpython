# Releasing GPTpython

## Release process

The release workflow follows this sequence:

```
modify version
        ↓
commit
        ↓
git tag vX.Y.Z
        ↓
git push origin main --tags
        ↓
GitHub Actions
        ↓
GitHub Release
        ↓
artefacts attached
```

When a tag matching `v*` is pushed, GitHub Actions builds the Python package, verifies the distributions, creates a GitHub Release, and attaches the generated artefacts.

## Future PyPI publication

PyPI publication is prepared but intentionally disabled until the project has a PyPI package.

When PyPI is ready:

- create the PyPI project;
- enable Trusted Publishing;
- enable the publishing workflow.

No code change should be required.
