# -*- mode: python ; coding: utf-8 -*-

from pathlib import Path

project_root = Path(SPECPATH).parent.parent
src_path = project_root / "src"
entry_point = src_path / "gptpython" / "__main__.py"

if not entry_point.exists():
    raise FileNotFoundError(f"PyInstaller entry point not found: {entry_point}")


a = Analysis(
    [str(entry_point)],
    pathex=[str(src_path)],
    binaries=[],
    datas=[],
    hiddenimports=[
        "PySide6",
    ],
    hookspath=[],
    hooksconfig={},
    runtime_hooks=[],
    excludes=[],
    noarchive=False,
)

pyz = PYZ(a.pure)

exe = EXE(
    pyz,
    a.scripts,
    a.binaries,
    a.datas,
    [],
    name="GPTpython",
    debug=False,
    bootloader_ignore_signals=False,
    strip=False,
    upx=True,
    console=False,
)
