# Installation Windows

## Objectif

Cette documentation décrit l'architecture prévue pour la distribution Windows de GPTpython.

## Choix d'architecture

L'installeur est basé sur Inno Setup afin de fournir :

- une installation standard dans `%ProgramFiles%` ;
- une désinstallation propre ;
- un raccourci dans le menu Démarrer ;
- une base compatible avec l'ajout futur d'un Python embarqué.

## Génération

Le script source est :

```
installer/GPTpython.iss
```

La génération consiste à compiler ce script avec Inno Setup.

## Évolution future

Une future version pourra intégrer un runtime Python complet afin de permettre une installation sans prérequis Python externe (voir PR29).
