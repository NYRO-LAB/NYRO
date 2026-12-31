; SPDX-License-Identifier: MPL-2.0
#define Package "..\..\dist\source\package-" + BuildId
#define BuildDir "browser-" + BuildId
#define Client "Software\Clients\StartMenuInternet\NYRO"
#define BrowserId "NYRO.Browser"
#define Capabilities Client + "\Capabilities"
#define ProgId "NYRO.HTML"
#define Handler "Software\Classes\" + ProgId

[Setup]
AppId=NYRO-LAB.NYRO
AppName=NYRO
AppVersion={#ReleaseVersion}
AppPublisher=NYRO-LAB
AppPublisherURL=https://github.com/NYRO-LAB/NYRO
AppUpdatesURL=https://github.com/NYRO-LAB/NYRO/releases
InfoBeforeFile=..\..\docs\privacy.md
UsePreviousTasks=yes
VersionInfoVersion=0.2.1.0
VersionInfoProductVersion=0.2.1.0
VersionInfoProductName=NYRO
VersionInfoProductTextVersion={#ReleaseVersion} Preview
DefaultDirName={localappdata}\Programs\NYRO
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
DisableProgramGroupPage=yes
DisableDirPage=yes
DisableReadyPage=no
ChangesAssociations=yes
CloseApplications=yes
RestartApplications=no
WizardStyle=modern dynamic
SetupIconFile=..\..\src\nyro\nyro.ico
UninstallDisplayIcon={app}\NYRO.exe
OutputBaseFilename=NYRO-Setup-{#ReleaseVersion}-win64
OutputDir=..\..\dist\source\installers
Compression=lzma2/fast
SolidCompression=yes
MinVersion=10.0

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "german"; MessagesFile: "compiler:Languages\German.isl"

[Tasks]
Name: "startupupdates"; Description: "{cm:StartupUpdates}"
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#Package}\engine\*"; DestDir: "{app}\engine"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "{#Package}\{#BuildDir}\*"; DestDir: "{app}\{#BuildDir}"; Flags: ignoreversion recursesubdirs
Source: "{#Package}\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\..\docs\privacy.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Package}\NYRO.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{userprograms}\NYRO"; Filename: "{app}\NYRO.exe"; WorkingDir: "{app}"; AppUserModelID: "{#BrowserId}"
Name: "{userdesktop}\NYRO"; Filename: "{app}\NYRO.exe"; WorkingDir: "{app}"; AppUserModelID: "{#BrowserId}"; Tasks: desktopicon

[Registry]
Root: HKCU; Subkey: "Software\NYRO\Updates"; ValueType: dword; ValueName: "CheckOnStartup"; ValueData: "1"; Tasks: startupupdates; Flags: uninsdeletevalue uninsdeletekeyifempty
Root: HKCU; Subkey: "Software\NYRO\Updates"; ValueType: dword; ValueName: "CheckOnStartup"; ValueData: "0"; Tasks: not startupupdates; Flags: uninsdeletevalue uninsdeletekeyifempty
Root: HKCU; Subkey: "{#Handler}"; ValueType: string; ValueData: "NYRO HTML Document"; Flags: uninsdeletekey
Root: HKCU; Subkey: "{#Handler}"; ValueType: string; ValueName: "URL Protocol"; ValueData: ""
Root: HKCU; Subkey: "{#Handler}\DefaultIcon"; ValueType: string; ValueData: """{app}\NYRO.exe"",0"
Root: HKCU; Subkey: "{#Handler}\shell\open\command"; ValueType: string; ValueData: """{app}\NYRO.exe"" --open ""%1"""
Root: HKCU; Subkey: "{#Handler}\Application"; ValueType: string; ValueName: "ApplicationName"; ValueData: "NYRO"
Root: HKCU; Subkey: "{#Handler}\Application"; ValueType: string; ValueName: "AppUserModelID"; ValueData: "{#BrowserId}"
Root: HKCU; Subkey: "{#Handler}\Application"; ValueType: string; ValueName: "ApplicationIcon"; ValueData: """{app}\NYRO.exe"",0"
Root: HKCU; Subkey: "{#Client}"; ValueType: string; ValueData: "NYRO"; Flags: uninsdeletekey
Root: HKCU; Subkey: "{#Client}"; ValueType: string; ValueName: "InstallPath"; ValueData: "{app}"
Root: HKCU; Subkey: "{#Client}\DefaultIcon"; ValueType: string; ValueData: """{app}\NYRO.exe"",0"
Root: HKCU; Subkey: "{#Client}\shell\open\command"; ValueType: string; ValueData: """{app}\NYRO.exe"""
Root: HKCU; Subkey: "{#Capabilities}"; ValueType: string; ValueName: "ApplicationName"; ValueData: "NYRO"
Root: HKCU; Subkey: "{#Capabilities}"; ValueType: string; ValueName: "ApplicationDescription"; ValueData: "NYRO Browser"
Root: HKCU; Subkey: "{#Capabilities}"; ValueType: string; ValueName: "ApplicationIcon"; ValueData: """{app}\NYRO.exe"",0"
Root: HKCU; Subkey: "{#Capabilities}\Startmenu"; ValueType: string; ValueName: "StartMenuInternet"; ValueData: "NYRO"
Root: HKCU; Subkey: "{#Capabilities}\FileAssociations"; ValueType: string; ValueName: ".htm"; ValueData: "{#ProgId}"
Root: HKCU; Subkey: "{#Capabilities}\FileAssociations"; ValueType: string; ValueName: ".html"; ValueData: "{#ProgId}"
Root: HKCU; Subkey: "{#Capabilities}\URLAssociations"; ValueType: string; ValueName: "http"; ValueData: "{#ProgId}"
Root: HKCU; Subkey: "{#Capabilities}\URLAssociations"; ValueType: string; ValueName: "https"; ValueData: "{#ProgId}"
Root: HKCU; Subkey: "Software\RegisteredApplications"; ValueType: string; ValueName: "NYRO"; ValueData: "{#Capabilities}"; Flags: uninsdeletevalue

[Run]
Filename: "{app}\NYRO.exe"; Description: "{cm:LaunchProgram,NYRO}"; Flags: nowait postinstall skipifsilent
Filename: "{app}\NYRO.exe"; Parameters: "--default-apps"; Description: "{cm:DefaultApps}"; Flags: nowait postinstall skipifsilent unchecked

[CustomMessages]
english.StartupUpdates=Check GitHub for updates at startup and when opening Settings
german.StartupUpdates=Beim Start und beim Öffnen der Einstellungen auf GitHub nach Updates suchen
english.DefaultApps=Open Windows default app settings
german.DefaultApps=Windows-Einstellungen für Standard-Apps öffnen
