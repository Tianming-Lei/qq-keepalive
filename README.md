# QQ 连接保活

## 2026.12.20.6 共享守护兼容性

单独卸载 QQ 保活时会检查 Ollama 守护组件，保留仍在使用的共享任务。请配合同版本的 whalelife-monitor 或合集使用。Ollama 组件和启用说明由共享守护包提供。

## 2026.12.20.2 更新与卸载

安装后请保留本目录和鲸鱼 backups 下的安装记录。双击本包的 **卸载补丁.bat**，按编号选择匹配的安装记录，输入大写 YES 确认。自定义目录使用 PowerShell 运行 `.\remove-module.ps1 -Root '鲸鱼目录' -ComfyRoot 'ComfyUI目录'`。先关闭对应程序和守护任务，保留脚本供校验。多个包共享文件时按安装的逆序恢复。恢复前会再次备份，发现未知修改即停止。合集按整次安装还原。没有安装记录时不能自动还原手工覆盖的文件。

### QQ 连接管理

使用相同版本的 whalelife-monitor 配合 QQ保活管理.bat。选择 2 启用共享巡检，1 暂停，3 卸载 QQ 保活并备份。共享巡检在断线约 27 秒后复查，重载约 20 秒后再确认。暂停开关仅控制共享入口，先前手工添加的独立任务或循环需要另行关闭。切勿公开配置、日志或备份。


单独运行的 Windows 脚本，依赖已启用的 [QQ 插件](https://github.com/iinukami/whalelife-plugin-qq)。仅连接本机 127.0.0.1。控制台设置了密码时，通过运行进程的 WHALE_CONSOLE_PASSWORD 环境变量提供。不要写入仓库、命令行参数或日志。

- .\qq-keepalive.ps1 -CheckOnly 检查状态，不重载、不写入状态文件。
- .\qq-keepalive.ps1 -Once 检查一次。也可用 qq-keepalive-once.vbs 隐藏窗口执行一次。独立部署时建议每 5 分钟运行，安装器不会创建任务。
- 不传开关则循环运行。仅对持续 disconnected 或插件失败执行重载，至少间隔 25 秒确认两次。默认重载冷却 900 秒。禁用、缺失、停止、连接中、未知状态或登录失败不会触发重载。重载可能重启托管的 NapCat。
- 日志及各端口的状态文件位于脚本旁的 logs 目录。出现 request-error 时检查控制台凭据和服务状态。

脚本会跳过插件内部明确停用的连接。短暂断线由插件自行重连，持续断线需要两次采样才会触发重载。重载请求成功后请再次检查是否已经 online。

## 安装与恢复

2026.12.20 社区修改版，源自 [WhaleLife](https://github.com/iinukami/whalelife)。请保留许可与来源说明。对照版本为 core 0.1.16、gallery 0.1.4、vision 0.5.0、QQ 0.26.0、群聊 0.6.10、Studio 0.2.26。其他版本先手工合并。旧版本可在 before-20261220 标签查看。

下载本仓库 main 或 zip 分支内的模块压缩包，完整解压。在目录中打开 Windows PowerShell。先预检，再停止受影响的程序并应用。默认目录为 D:\whalelife 和 D:\ComfyUI。可用 -Root 和 -ComfyRoot 指定目标，启动器内置路径需另行核对。

```powershell
.\apply.ps1 -DryRun
.\apply.ps1
.\verify.ps1
```

manifest.json 列出源文件、安装位置和已知版本哈希。发现未知版本会停止，不要绕过检查。脚本会备份改动文件到鲸鱼根目录下的 backups 并输出路径。需要回滚时先停止相关程序，再运行 .\apply.ps1 -Restore '对应备份目录'。多模块按安装逆序恢复。校验只能检查一致性，不能证明文件来源。安装后重新启动对应进程。

## 对应文件

| 仓库文件 | 安装位置 |
|---|---|
| qq-keepalive-once.vbs | qq-keepalive-once.vbs |
| qq-keepalive.ps1 | qq-keepalive.ps1 |
| QQ保活管理.bat | QQ保活管理.bat |
| qq-keepalive-manager.ps1 | qq-keepalive-manager.ps1 |
