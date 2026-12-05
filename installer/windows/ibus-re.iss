; Установщик I-BUS RE для Windows x64.
;
; Сборка:  ISCC.exe /DAppVersion=0.1.0 installer\windows\ibus-re.iss
; Требует, чтобы dist\ibus-app.exe уже был собран (scripts\build-windows.ps1).
;
; Иконка ставится и установщику (SetupIconFile), и ярлыкам, и записи в
; «Программы и компоненты» (UninstallDisplayIcon) — всё из assets\windows.

#ifndef AppVersion
  #define AppVersion "0.1.0"
#endif
#define AppName "I-BUS RE"
#define AppPublisher "DaVinci Cyber Engineering"
#define AppExe "ibus-app.exe"
#define AppUrl "https://github.com/Ydjin1984/BMW_I-BUS"

[Setup]
; Отдельный GUID приложения: по нему Windows отличает обновление от новой копии
AppId={{7C1B4C2E-9A55-4E0C-9C3D-2F5A6B7C8D90}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher={#AppPublisher}
AppPublisherURL={#AppUrl}
AppSupportURL={#AppUrl}/issues
AppUpdatesURL={#AppUrl}/releases
VersionInfoVersion={#AppVersion}
VersionInfoProductName={#AppName}
VersionInfoCompany={#AppPublisher}
VersionInfoDescription={#AppName} Setup
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
DisableDirPage=auto
UninstallDisplayName={#AppName}
UninstallDisplayIcon={app}\{#AppExe}
SetupIconFile=..\..\assets\windows\ibus-app.ico
OutputDir=..\..\dist\installers
OutputBaseFilename=I-BUS-RE-Setup-{#AppVersion}-x64
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
MinVersion=10.0
ShowLanguageDialog=auto

[Languages]
Name: "russian"; MessagesFile: "compiler:Languages\Russian.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "..\..\dist\ibus-app.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\..\README.md"; DestDir: "{app}"; DestName: "README.md"; Flags: ignoreversion isreadme
Source: "..\..\assets\logo.png"; DestDir: "{app}"; DestName: "logo.png"; Flags: ignoreversion

[Icons]
Name: "{group}\{#AppName}"; Filename: "{app}\{#AppExe}"; IconFilename: "{app}\{#AppExe}"
Name: "{group}\{cm:UninstallProgram,{#AppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExe}"; IconFilename: "{app}\{#AppExe}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExe}"; Description: "{cm:LaunchProgram,{#StringChange(AppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent
