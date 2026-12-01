# Installation Windows

## Objectif

Cette documentation décrit l'architecture prévue pour la distribution Windows de GPTpython.

## Choix d'architecture

L'installeur est basé sur Inno Setup afin de fournir :

- une installation standard dans `%ProgramFiles%` ;
- une désinstallation propre ;
- un raccourci dans le menu Démarrer ;
- une base compatible avec l'ajout futur d'un Python embarqué.

## Génération locale

Le script source est :

```
installer/GPTpython.iss
```

La génération locale consiste à compiler ce script avec Inno Setup.

## Génération automatique CI/CD

Depuis PR27, GitHub Actions automatise la génération :

- déclenchement manuel ou sur tag `v*` ;
- compilation sur `windows-latest` ;
- construction du package Python ;
- compilation Inno Setup ;
- publication des artefacts.

## Publication GitHub Release

Depuis PR28, lors de la création d'un tag `v*`, le pipeline publie automatiquement :

- le fichier d'installation Windows `.exe` ;
- les fichiers de distribution Python associés ;

dans les assets de la GitHub Release correspondante.

## Évolution future

Une future version pourra intégrer un runtime Python complet afin de permettre une installation sans prérequis Python externe (voir PR29).
