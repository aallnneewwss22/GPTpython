# Production workflow

## Objectif

Ce document décrit le processus de passage d'une évolution validée vers une version livrable de GPTpython.

## Cycle de livraison

Le cycle de production suit :

```
feature/*
    ↓
Pull Request
    ↓
main
    ↓
tag SemVer
    ↓
GitHub Release
    ↓
artefact livrable
```

## Version de production

Une version de production correspond à :

- un état validé de la branche `main` ;
- un tag Git conforme à SemVer (`vMAJEUR.MINEUR.CORRECTIF`) ;
- une GitHub Release associée ;
- un artefact identifiable.

## Installation

L'installation doit être reproductible depuis un environnement propre :

```bash
python -m venv .venv
pip install -e .
```

## Validation avant livraison

Avant toute release :

- les tests doivent passer ;
- la CI doit être verte ;
- la documentation doit être à jour.

## Maintenance

Les corrections suivent le même processus :

```
bug
 ↓
branche corrective
 ↓
Pull Request
 ↓
release corrective
```
