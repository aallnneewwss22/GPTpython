# Release validation checklist

Before a release:

- build wheel and sdist;
- run `twine check`;
- install the wheel in a clean environment;
- verify `gptpython.__version__`;
- create Git tag and GitHub Release.
