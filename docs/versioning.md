# Versioning

## Semantic Versioning (SemVer)

Le projet suit la convention Semantic Versioning (SemVer) :

```
MAJOR.MINOR.PATCH
```

- **MAJOR** : version majeure introduisant des changements incompatibles.
- **MINOR** : ajout de fonctionnalités compatibles.
- **PATCH** : corrections et améliorations compatibles.

## Convention des tags

Les tags Git de version suivent le format :

```
vMAJOR.MINOR.PATCH
```

Exemple :

```
v0.1.0
```

## Création des tags

Les tags de version sont créés uniquement après fusion de la branche de développement dans `main`.

Une version publiée doit donc toujours correspondre à un état validé de la branche `main`.
