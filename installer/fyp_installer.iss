[Setup]
AppName=FYP Project
AppVersion=1.0.0
AppPublisher=Your Organization
AppPublisherURL=https://example.com
AppSupportURL=https://example.com
AppUpdatesURL=https://example.com
DefaultDirName={autopf}\FYP Project
DefaultGroupName=FYP Project
OutputBaseFilename=FYP_Project_Installer
OutputDir=c:\fyp\fyp_project\installer\output
SetupIconFile=c:\fyp\fyp_project\assets\app_icon.ico
SourceDir=c:\fyp\fyp_project\build\windows\runner\Release
WizardStyle=modern
UninstallDisplayIcon={app}\fyp_project.exe
LicenseFile=c:\fyp\fyp_project\LICENSE

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "fyp_project.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "*.dll"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "data\flutter_assets\*"; DestDir: "{app}\data\flutter_assets"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "c:\fyp\fyp_project\assets\api_config.txt"; DestDir: "{userdocs}"; DestName: "api_config.txt"; Flags: onlyifdoesntexist

[Icons]
Name: "{group}\FYP Project"; Filename: "{app}\fyp_project.exe"
Name: "{group}\{cm:UninstallProgram,FYP Project}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\FYP Project"; Filename: "{app}\fyp_project.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\fyp_project.exe"; Description: "{cm:LaunchProgram,FYP Project}"; Flags: nowait postinstall skipifsilent
