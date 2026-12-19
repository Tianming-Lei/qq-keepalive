Option Explicit
Dim fs, sh, script
Set fs = CreateObject("Scripting.FileSystemObject")
Set sh = CreateObject("WScript.Shell")
script = fs.BuildPath(fs.GetParentFolderName(WScript.ScriptFullName), "qq-keepalive.ps1")
sh.Run "powershell.exe -NoProfile -ExecutionPolicy Bypass -File """ & script & """ -Once", 0, False
