param([ValidateSet('Menu','Pause','Resume','Remove')][string]$Action='Menu')
$ErrorActionPreference='Stop'
$root=$PSScriptRoot
$watch=Join-Path $root 'whale-watch.ps1'
$qq=Join-Path $root 'qq-keepalive.ps1'
$on=Join-Path $root 'logs\qq-keepalive.enabled'
$off=Join-Path $root 'logs\qq-keepalive.disabled'
$batch=Join-Path $root 'QQ保活管理.bat'
function HashOf($file){$h=[Security.Cryptography.SHA256]::Create();try{[BitConverter]::ToString($h.ComputeHash([IO.File]::ReadAllBytes($file))).Replace('-','')}finally{$h.Dispose()}}
if($Action -eq 'Menu'){
 $state=if(!(Test-Path -LiteralPath $qq)){'未安装'}elseif(Test-Path -LiteralPath $on){'已启用'}else{'已暂停'}
 Write-Host "QQ 独立保活  |  $state"
 Write-Host '只管理额外的保活检查。鲸鱼、语音守护和 QQ 插件本身保持原状。'
 Write-Host '1  暂停（重启后仍暂停）'
 Write-Host '2  恢复'
 Write-Host '3  卸载并备份'
 Write-Host '0  退出'
 switch (Read-Host '请选择') {
  '1' {$Action='Pause'}
  '2' {$Action='Resume'}
  '3' {$Action='Remove'}
  default {return}
 }
}
if($Action -eq 'Remove' -and (Test-Path -LiteralPath (Join-Path $root 'remove-watch.ps1')) -and !(Test-Path -LiteralPath (Join-Path $root 'watch-ollama.ps1')) -and !(Test-Path -LiteralPath (Join-Path $root 'watch-modules.mjs')) -and !(Test-Path -LiteralPath (Join-Path $root 'watch-host.ps1')) -and !(Test-Path -LiteralPath (Join-Path $root 'watch-edge.ps1'))){
 Write-Host 'QQ 是共享任务最后一项，请在统一卸载菜单选择 3。'
 & (Join-Path $root 'remove-watch.ps1')
 return
}
if($Action -eq 'Remove'){
 Write-Host '将移除独立保活脚本、开关、状态、专用日志和本管理工具。备份保存在 backups 目录。'
 if((Read-Host '输入 YES 确认卸载，其他输入取消') -cne 'YES'){Write-Host '已取消';return}
}
$locks=@()
try{
 foreach($name in 'Local\WhaleLifeWatch-9270','Local\WhaleQQKeepalive9270'){
  $m=New-Object Threading.Mutex($false,$name)
  try{$held=$m.WaitOne(5000)}catch [Threading.AbandonedMutexException]{$held=$true}
  if(!$held){$m.Dispose();throw '巡检正在运行，稍后再试。'}
  $locks+=$m
 }
 if(!(Test-Path -LiteralPath $qq)){throw '未找到 QQ 保活脚本。'}
 if($Action -eq 'Pause'){
  if(Test-Path -LiteralPath $on){[IO.File]::Move($on,$off)}
  Write-Host '已暂停 QQ 独立保活。'
  return
 }
 if((HashOf $qq) -ne '62a4cfb18ff191f76e88587cb533ce6188c2025624633abdc9d281479c38090a'){
  throw '脚本版本发生变化。为保留后续修改，请先暂停，再核对版本。'
 }
 if($Action -eq 'Resume'){
  if(!(Test-Path -LiteralPath $watch) -or !(Select-String -LiteralPath $watch -SimpleMatch 'Invoke-SharedQQ' -Quiet)){throw '请先安装配套的 whalelife-monitor，再启用共享保活。'}
  [IO.Directory]::CreateDirectory((Join-Path $root 'logs'))|Out-Null
  if(Test-Path -LiteralPath $off){[IO.File]::Move($off,$on)}
  if(!(Test-Path -LiteralPath $on)){[IO.File]::WriteAllText($on,'')}
  Write-Host '已启用，下次巡检自动生效。'
  return
 }
 $backup=Join-Path $root ('backups\qq-removed-'+(Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
 [IO.Directory]::CreateDirectory((Join-Path $backup 'logs'))|Out-Null
 $once=Join-Path $root 'qq-keepalive-once.vbs'
 if((Test-Path -LiteralPath $once) -and (HashOf $once) -ne 'ff9c007358df5c3077fd1d1e5cdaaaca721a2fd0959c66b4e2085ddaa49e1bad'){throw '独立启动器已修改，已中止。'}
 $moved=@()
 try{
  foreach($path in @($on,$off,$qq,(Join-Path $root 'logs\qq-keepalive-9270.json'),(Join-Path $root 'logs\qq-keepalive.log'),(Join-Path $root 'qq-keepalive-once.vbs'),$batch,$PSCommandPath)){
   if(Test-Path -LiteralPath $path -PathType Leaf){
    $dest=Join-Path $backup ($path.Substring($root.Length+1))
    [IO.File]::Move($path,$dest)
    $moved+=@([pscustomobject]@{from=$path;to=$dest})
   }
  }

 }catch{
  foreach($item in $moved){[IO.File]::Move($item.to,$item.from)}
  throw
 }
 Write-Host "已卸载 QQ 独立保活。原文件保存在 $backup"
}finally{
 foreach($lock in $locks){$lock.ReleaseMutex();$lock.Dispose()}
}
