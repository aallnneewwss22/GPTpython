; GPTpython Windows installer
; PR26 - Initial Inno Setup definition

#define AppName "GPTpython"
#define AppVersion "0.1.0"
#define Publisher "aallnneewwss22"
#define AppExeName "gptpython.exe"

[Setup]
AppId={{GPTpython}}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#Publisher}
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
OutputBaseFilename=GPTpython-installer
Compression=lzma
SolidCompression=yes
WizardStyle=modern

[Files]
; Placeholder for future packaged application files.
; This section will evolve when Python embedding is introduced.

[Icons]
Name: "{group}\{#AppName}"; Filename: "{app}\{#AppExeName}"

[UninstallDelete]
Type: filesandordirs; Name: "{app}"
