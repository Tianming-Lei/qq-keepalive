' QQ keepalive via scheduled task (Once mode): checks channel status, reloads qq plugin if dead.
Dim sh
Set sh = CreateObject("WScript.Shell")
sh.Run "powershell.exe -NoProfile -ExecutionPolicy Bypass -File D:\whalelife\qq-keepalive.ps1 -Once", 0, False