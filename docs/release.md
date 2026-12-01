# Workflow de publication

Ce document décrit le processus actuel de préparation d'une publication pour GPTpython.

## Génération locale des artefacts de publication

Installer l'outil de construction :

```powershell
python -m pip install build
```

Construire le paquet :

```powershell
python -m build
```

Les artefacts générés sont placés dans `dist/`.

## GitHub Actions

Le workflow de publication construit le paquet lorsqu'un tag de version est envoyé :

```text
v*
```

Il peut également être lancé manuellement depuis GitHub Actions.

## Publication

La publication sur PyPI n'est volontairement pas automatisée pour le moment. Une future étape de release pourra ajouter une publication sécurisée via Trusted Publishing ou un autre mécanisme adapté.
