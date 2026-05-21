' Personal Workbench Launcher
' Opens index.html in Chrome --app mode (standalone window, no address bar).
' To enable startup-on-boot: press Win+R, run "shell:startup",
' then copy this .vbs (or a shortcut to it) into the folder that opens.

Option Explicit

Dim WshShell, fso, chromePath, candidatePaths, p, url, cmd, scriptDir

Set WshShell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

' Common Chrome install locations (system-wide and per-user)
candidatePaths = Array( _
    "C:\Program Files\Google\Chrome\Application\chrome.exe", _
    "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe", _
    WshShell.ExpandEnvironmentStrings("%LOCALAPPDATA%") & "\Google\Chrome\Application\chrome.exe" _
)

chromePath = ""
For Each p In candidatePaths
    If fso.FileExists(p) Then
        chromePath = p
        Exit For
    End If
Next

If chromePath = "" Then
    MsgBox "Google Chrome was not found in standard locations." & vbCrLf & _
           "Edit this script and set chromePath manually.", _
           vbCritical, "Personal Workbench"
    WScript.Quit 1
End If

' file:// URL to the workbench (resolved relative to this script's location,
' so the launcher works no matter where the repo is cloned)
scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)
url = "file:///" & Replace(scriptDir, "\", "/") & "/index.html"

' --app  -> standalone window, no address bar / tabs
' --window-size  -> initial window dimensions (pixels)
cmd = """" & chromePath & """ --app=""" & url & """ --window-size=1400,900"

' Run mode 1 = show window normally; False = do not wait for exit
WshShell.Run cmd, 1, False
