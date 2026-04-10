#define MyAppName "Ingenio Dinet"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "Dinet"
#define MyAppExeName "Ingenio_Dinet.exe"
#define MySourceDir "C:\Users\ctrlreckcc\Desktop\Erik11\Proyectos\Ingenio_Executable\release\Ingenio_Dinet_2026-03-23_17-38-56"

[Setup]
AppId={{C8DD7F9A-8A82-4D6C-B86B-7E3F6F908A10}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\Ingenio Dinet
DefaultGroupName=Ingenio Dinet
DisableProgramGroupPage=yes
OutputDir=C:\Users\ctrlreckcc\Desktop\Erik11\Proyectos\Ingenio_Executable\installer\output
OutputBaseFilename=Ingenio_Dinet_Setup_1_0_0
Compression=lzma
SolidCompression=yes
WizardStyle=modern
SetupIconFile=C:\Users\ctrlreckcc\Desktop\Erik11\Proyectos\Ingenio_Executable\assets\ingenio_dinet.ico

[Languages]
Name: "spanish"; MessagesFile: "compiler:Languages\Spanish.isl"

[Tasks]
Name: "desktopicon"; Description: "Crear acceso directo en el escritorio"; GroupDescription: "Accesos directos:"

[Files]
Source: "{#MySourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Abrir {#MyAppName}"; Flags: nowait postinstall skipifsilent
