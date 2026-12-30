; Inno Setup script for ICE. Built by scripts/package-windows.ps1:
;   iscc /DAppVersion=0.1.2 /DSourceDir=dist\ICE /DOutputDir=dist packaging\windows\ice.iss
#ifndef AppVersion
  #define AppVersion "0.1.2"
#endif
#ifndef SourceDir
  #define SourceDir "..\..\dist\ICE"
#endif
#ifndef OutputDir
  #define OutputDir "..\..\dist"
#endif

[Setup]
AppId={{6E1F4C2A-5B7D-4E8A-9C3B-2F6D8A1E4B70}
AppName=ICE
AppVersion={#AppVersion}
AppVerName=ICE {#AppVersion}
AppPublisher=Yuka098
AppPublisherURL=https://github.com/Yuka098/ICE
AppSupportURL=https://github.com/Yuka098/ICE/issues
DefaultDirName={autopf}\ICE
UsePreviousAppDir=no
DefaultGroupName=ICE
DisableProgramGroupPage=yes
; Per-user install by default (no admin prompt); the user may choose all-users.
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir={#OutputDir}
OutputBaseFilename=ICE-{#AppVersion}-windows-x64-setup
SetupIconFile=..\icons\ice.ico
UninstallDisplayIcon={app}\ice.exe
LicenseFile=..\..\LICENSE
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "russian"; MessagesFile: "compiler:Languages\Russian.isl"
Name: "ukrainian"; MessagesFile: "compiler:Languages\Ukrainian.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\ICE"; Filename: "{app}\ice.exe"
Name: "{group}\{cm:UninstallProgram,ICE}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\ICE"; Filename: "{app}\ice.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\ice.exe"; Description: "{cm:LaunchProgram,ICE}"; Flags: nowait postinstall skipifsilent
