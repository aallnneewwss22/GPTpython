# Installation Windows

## Objectif

GPTpython est distribué sous Windows sous la forme d'un installeur graphique
Inno Setup. L'application est préalablement empaquetée par PyInstaller avec son
interpréteur Python et ses dépendances : l'utilisateur final n'a donc pas besoin
d'installer Python.

La distribution cible Windows 10 et Windows 11 en 64 bits.

## Fonctionnalités de l'installeur

L'installeur fournit :

- une installation par défaut dans `%ProgramFiles%\GPTpython` ;
- l'installation de l'exécutable autonome `GPTpython.exe` ;
- un raccourci dans le menu Démarrer ;
- la création facultative d'un raccourci sur le Bureau ;
- une proposition de lancement de GPTpython à la fin de l'installation ;
- une désinstallation gérée par Inno Setup.

Les fichiers installés par l'application sont supprimés lors de la désinstallation.
Les données personnelles créées ultérieurement par l'application ne doivent pas
être stockées dans le répertoire d'installation.

## Génération locale

Prérequis pour construire l'installeur :

- Windows 10 ou Windows 11 64 bits ;
- Python 3.12 ;
- Inno Setup 6.

Depuis la racine du dépôt, installer les dépendances de développement :

```powershell
python -m pip install -e ".[dev]"
```

Construire l'exécutable autonome à partir de la spécification versionnée :

```powershell
python -m PyInstaller --noconfirm --clean packaging/gptpython.spec
```

Le résultat attendu est `dist/GPTpython.exe`. Compiler ensuite l'installeur :

```powershell
iscc /DAppVersion=0.1.0 installer/GPTpython.iss
```

Le résultat est généré dans `Output/GPTpython-installer.exe`.
La version passée à Inno Setup doit correspondre à celle déclarée dans
`pyproject.toml`.

## Génération automatique CI/CD

Le workflow `.github/workflows/windows-installer.yml` s'exécute :

- à la demande (`workflow_dispatch`) ;
- sur les pull requests qui modifient les sources, la configuration de packaging,
  l'installeur ou cette documentation ;
- lors de la publication d'un tag `v*`.

Le pipeline Windows :

1. installe Python 3.12, l'application et les outils de développement ;
2. construit les distributions Python (wheel et sdist) ;
3. construit l'exécutable autonome avec PyInstaller ;
4. vérifie la présence de l'exécutable ;
5. compile l'installeur avec Inno Setup ;
6. vérifie la présence de l'installeur final.

Sur un tag de release, le workflow vérifie également que la version du tag
correspond à celle de `pyproject.toml`, puis publie l'installeur et les
distributions Python dans les assets de la GitHub Release.

## Architecture

- `packaging/gptpython.spec` : définition du bundle PyInstaller ;
- `installer/GPTpython.iss` : installation, raccourcis et désinstallation Inno Setup ;
- `.github/workflows/windows-installer.yml` : construction et validation automatisées.

Le runtime Python et les dépendances Qt sont fournis par le bundle PyInstaller.
L'ajout futur d'un runtime Python distinct ne sera nécessaire que si l'architecture
de packaging évolue.
