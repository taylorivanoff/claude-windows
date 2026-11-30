; Startup + claude-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Claude" '"$INSTDIR\Claude.exe"'
  WriteRegStr HKCU "Software\Classes\claude-windows" "" "URL:Claude"
  WriteRegStr HKCU "Software\Classes\claude-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\claude-windows\shell\open\command" "" '"$INSTDIR\Claude.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Claude"
  DeleteRegKey HKCU "Software\Classes\claude-windows"
!macroend
