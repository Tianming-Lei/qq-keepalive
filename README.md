# WhaleLife 启动 / 停止 / 守护 / 状态（qq-reloader）

无窗口启动、停止、计划任务守护（WhaleLife + 语音服务 5050）、一键状态。QQ 私聊转发与 B 站分享卡片的配套运行层。

## 文件清单

| 文件 | 作用 |
|---|---|
| `启动.bat` | 默认直连启动（清空代理变量，防加速器退出后云端全挂） |
| `启动-走代理.bat` | 可选：探测 127.0.0.1:36600 在监听才设 `WHALE_USE_PROXY=1` 走代理 |
| `start-hidden.vbs` | 无窗口启动；支持 `WHALE_USE_PROXY=1`；写守护标记 |
| `停止WhaleLife.bat` / `stop-whalelife.ps1` | WMI Terminate 停止（node/breeze 杀不掉时唯一可靠路径） |
| `whale-watch.ps1` / `whale-watch-once.vbs` | 守护循环：探活→复探→节流→拉起；顺带管语音服务 5050 |
| `watchdog-on.bat` / `install-watch-task.ps1` / `watch-task-elevate.ps1` | 注册每 5 分钟计划任务（需 UAC） |
| `watchdog-off.bat` / `uninstall-watch-task.ps1` | 卸载 |
| `status.bat` / `status.ps1` | WhaleLife / 守护 / ComfyUI / 语音 / 显存 一屏 |

## 怎么装

直接复制到 `D:\whalelife\`（脚本里的路径默认就是 D:\whalelife）。注册守护任务需要管理员：`watchdog-on.bat`。

## 编码约定（Windows 坑）

- `.ps1` 含中文必须 UTF-8 **带 BOM**（PS 5.1 按 GBK 读会吞引号）
- `.bat` / `.vbs` 一律 ASCII + CRLF（火绒会删含 MSXML 的 VBS）

## 仓库结构

- `main`：实现文件
- `zip`：打包压缩件

## License

MIT
