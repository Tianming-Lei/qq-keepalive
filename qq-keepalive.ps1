param([string]$BaseUrl = 'http://127.0.0.1:9270', [int]$IntervalSeconds = 300, [switch]$Once)
# QQ keepalive: check /api/status; if qq channel is not active, reload it (NapCat restarts with it).
$ErrorActionPreference = 'SilentlyContinue'
$log = 'D:\whalelife\logs\qq-keepalive.log'
function Log([string]$m) { Add-Content -Path $log -Value ("{0} {1}" -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $m) -Encoding UTF8 }
$cycle = {
  try {
    $s = New-Object Microsoft.PowerShell.Commands.WebRequestSession
    Invoke-WebRequest -Uri ($BaseUrl + '/api/login') -Method POST -Body '{"password":""}' -ContentType 'application/json' -WebSession $s -TimeoutSec 10 | Out-Null
    $st = Invoke-RestMethod -Uri ($BaseUrl + '/api/status') -WebSession $s -TimeoutSec 10
    $qq = @($st.plugins) | Where-Object { $_.id -eq 'qq' } | Select-Object -First 1
    if ($qq -and $qq.status -eq 'active') { return }
    Log ("qq not active (status=" + $(if ($qq) { $qq.status } else { 'missing' }) + "), reloading")
    $r = Invoke-WebRequest -Uri ($BaseUrl + '/api/plugin') -Method POST -Body '{"id":"qq","action":"reload"}' -ContentType 'application/json' -WebSession $s -TimeoutSec 60
    Log ("reload HTTP " + $r.StatusCode)
  } catch { Log ("keepalive error: " + $_.Exception.Message) }
}
if ($Once) { & $cycle; exit }
while ($true) { & $cycle; Start-Sleep -Seconds $IntervalSeconds }