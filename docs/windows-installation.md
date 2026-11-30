# Installation sous Windows

Ce guide explique comment installer GPTpython sur un PC Windows.

## Prérequis

- Windows 10 ou Windows 11
- Python 3.11 ou supérieur
- Git (recommandé)

Vérifier les installations :

```powershell
python --version
git --version
```

## Télécharger le projet

```powershell
git clone https://github.com/aallnneewwss22/GPTpython.git
cd GPTpython
```

## Créer un environnement virtuel

```powershell
python -m venv .venv
```

Activation PowerShell :

```powershell
.venv\Scripts\Activate.ps1
```

Si PowerShell bloque l'exécution des scripts :

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

## Installer GPTpython

```powershell
python -m pip install --upgrade pip
pip install -e .
```

Pour le développement :

```powershell
pip install -e ".[dev]"
```

## Premier lancement

```powershell
python -m gptpython
```

ou, si l'entrée console est disponible :

```powershell
gptpython
```

## Tests

```powershell
pytest
```
