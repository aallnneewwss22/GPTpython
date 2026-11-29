# Development workflow

## Branching strategy

Le développement se fait sur des branches dédiées créées depuis `main`.

Convention :

```
feature/<name>
fix/<name>
```

Les changements sont proposés via Pull Request avant intégration.

## Pull Requests

Chaque évolution doit :

- être développée sur une branche dédiée ;
- passer les vérifications automatiques disponibles ;
- être relue avant fusion dans `main`.

## Releases

Les versions sont préparées après validation des changements sur `main` conformément au document de versioning.
