; filepath: c:\fyp\fyp_project\installer\fyp_installer.iss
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
SourceDir=c:\fyp\fyp_project\build\windows\runner\Release
WizardStyle=modern
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked
Name: "quicklaunchicon"; Description: "{cm:CreateQuickLaunchIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked; OnlyBelowVersion: 6.1,2.6.1

[Files]
Source: "fyp_project.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "*.dll"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "data\*"; DestDir: "{app}\data"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "c:\fyp\fyp_project\assets\api_config.txt"; DestDir: "{userdocs}"; DestName: "api_config.txt"; Flags: onlyifdoesntexist

[Icons]
Name: "{group}\FYP Project"; Filename: "{app}\fyp_project.exe"; Comment: "FYP Exercise Evaluation Application"
Name: "{group}\{cm:UninstallProgram,FYP Project}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\FYP Project"; Filename: "{app}\fyp_project.exe"; Tasks: desktopicon
Name: "{userappdata}\Microsoft\Internet Explorer\Quick Launch\FYP Project"; Filename: "{app}\fyp_project.exe"; Tasks: quicklaunchicon

[Run]
Filename: "{app}\fyp_project.exe"; Description: "{cm:LaunchProgram,FYP Project}"; Flags: nowait postinstall skipifsilent

[Code]
procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssPostInstall then
  begin
    MsgBox('FYP Project has been installed successfully!' + #13#13 + 
           'API Configuration File: ' + ExpandConstant('{userdocs}\api_config.txt') + #13 +
           'You can edit this file to change the server URL.', 
           mbInformation, MB_OK);
  end;
end;