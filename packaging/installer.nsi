Unicode true
!include "MUI2.nsh"
Name "TV Recordings Copier and Deleter 1.2.0.999"
OutFile "C:\OpenCode\TVRecordingsCopier\dist\TVRecordingsCopierSetup_v1.2.0.999.exe"
InstallDir "$PROGRAMFILES\Team MediaPortal\TV Recordings Copier"
RequestExecutionLevel admin
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_LANGUAGE "English"
Section "TV Recordings Copier TV Server plugin"
  IfFileExists "$PROGRAMFILES64\Team MediaPortal\MediaPortal TV Server\plugins\*.*" 0 +2
    SetOutPath "$PROGRAMFILES64\Team MediaPortal\MediaPortal TV Server\plugins"
    File "C:\OpenCode\TVRecordingsCopier\tools\TV Recordings Copier and Deleter.dll"
  IfFileExists "$PROGRAMFILES32\Team MediaPortal\MediaPortal TV Server\plugins\*.*" 0 +2
    SetOutPath "$PROGRAMFILES32\Team MediaPortal\MediaPortal TV Server\plugins"
    File "C:\OpenCode\TVRecordingsCopier\tools\TV Recordings Copier and Deleter.dll"
  SetOutPath "$INSTDIR"
  WriteUninstaller "$INSTDIR\uninst.exe"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\TVRecordingsCopier" "DisplayName" "TV Recordings Copier and Deleter 1.2.0.999"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\TVRecordingsCopier" "DisplayVersion" "1.2.0.999"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\TVRecordingsCopier" "UninstallString" "$INSTDIR\uninst.exe"
SectionEnd
Section "Uninstall"
  Delete "$PROGRAMFILES64\Team MediaPortal\MediaPortal TV Server\plugins\TV Recordings Copier and Deleter.dll"
  Delete "$PROGRAMFILES32\Team MediaPortal\MediaPortal TV Server\plugins\TV Recordings Copier and Deleter.dll"
  RMDir /r "$INSTDIR"
  DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\TVRecordingsCopier"
SectionEnd
